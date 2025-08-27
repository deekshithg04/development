const express = require('express'); // <-- ADD THIS
const mongoose = require('mongoose');
const cors = require('cors');
const twilio = require('twilio');
const bcrypt = require('bcryptjs');
const User = require('./models/user'); // 👈 import your schema
const Student = require("./models/student"); // for student-specific fields
const Faculty = require("./models/faculty");
require("dotenv").config();
const app = express();
app.use(cors());
app.use(express.json());

// Test route
app.get('/', (req, res) => {
  res.send('Backend server is running!');
});

// Connect to MongoDB Atlas
mongoose.connect(
process.env.MONGO_URI,
  { useNewUrlParser: true, useUnifiedTopology: true }
)
.then(() => console.log('MongoDB connected'))
.catch(err => console.log(err));

// ------------------- Login route -------------------
app.post('/login', async (req, res) => {
  const { emailOrUsername, password } = req.body;

  try {
    const user = await User.findOne({
      $or: [
        { email: { $regex: `^${emailOrUsername}$`, $options: 'i' } },
        { username: { $regex: `^${emailOrUsername}$`, $options: 'i' } },
      ]
    });

    if (!user) return res.status(401).json({ message: 'Invalid credentials' });

    const isMatch = await bcrypt.compare(password, user.password);
    if (!isMatch) return res.status(401).json({ message: 'Invalid credentials' });

    res.json({ 
      id: user._id.toString(),
      name: user.username,
      email: user.email,
      role: user.role.toLowerCase(),
      mobile: user.mobile
    });
  } catch (err) {
    console.error('Login error:', err);
    res.status(500).json({ message: 'Server error' });
  }
});

// ------------------- Twilio setup -------------------
const client = twilio(
   process.env.TWILIO_ACCOUNT_SID,
  process.env.TWILIO_AUTH_TOKEN
);
const twilioNumber = process.env.TWILIO_NO;

// Send OTP route
app.post('/send-otp', async (req, res) => {
  const { mobile } = req.body;
  if (!mobile) return res.status(400).json({ message: 'Mobile number is required' });

  try {
    const user = await User.findOne({ mobile });
    if (!user) return res.status(404).json({ success: false, message: 'User not found' });

    const otp = Math.floor(100000 + Math.random() * 900000);
    const otpExpiry = new Date(Date.now() + 5 * 60 * 1000); // 5 min expiry

    user.otp = otp;
    user.otpExpiry = otpExpiry;
    await user.save();

    await client.messages.create({
      body: `Your OTP is: ${otp}`,
      from: twilioNumber,
      to: `+91${mobile}`
    });

    res.json({ success: true, message: 'OTP sent' });
  } catch (error) {
    console.error('Failed to send OTP:', error);
    res.status(500).json({ success: false, message: 'Failed to send OTP' });
  }
});

// Verify OTP and reset password
app.post('/verify-otp', async (req, res) => {
  const { mobile, otp, newPassword } = req.body;
  if (!mobile || !otp || !newPassword) {
    return res.status(400).json({ success: false, message: 'All fields are required' });
  }

  try {
    const user = await User.findOne({ mobile });
    if (!user) return res.status(404).json({ success: false, message: 'User not found' });

    if (user.otp !== Number(otp) || user.otpExpiry < new Date()) {
      return res.status(400).json({ success: false, message: 'Invalid or expired OTP' });
    }

    
    user.password = newPassword;

    user.otp = undefined;
    user.otpExpiry = undefined;
    await user.save();

    res.json({ success: true, message: 'Password reset successfully' });
  } catch (error) {
    console.error('Password reset error:', error);
    res.status(500).json({ success: false, message: 'Failed to reset password' });
  }
});


// ------------------- Add User route -------------------
app.post('/add-user', async (req, res) => {
  const { username, password, role, email, mobile, details } = req.body;

  if (!username || !password || !role) {
    return res.status(400).json({ message: "Username, password and role are required" });
  }

  try {
    // 1️⃣ Create User
    const newUser = new User({ username, password, role, email, mobile });
    await newUser.save();

    // 2️⃣ Create role-specific collection
    let roleData;
    if (role === "Student") {
      const Student = require('./models/student');
      roleData = new Student({ userId: newUser._id, ...details });
      await roleData.save();
    } else if (role === "Faculty") {
      const Faculty = require('./models/faculty');
      roleData = new Faculty({ userId: newUser._id, ...details });
      await roleData.save();
    } else if (role === "Admin") {
      const Admin = require('./models/admin');
      roleData = new Admin({ userId: newUser._id, ...details });
      await roleData.save();
    }

    res.json({ success: true, message: "User added successfully" });
  } catch (error) {
    console.error("Add user error:", error);
    res.status(500).json({ success: false, message: "Failed to add user" });
  }
});

// ------------------- Server listen -------------------
app.listen(3000, () => console.log('Server running on http://localhost:3000'));