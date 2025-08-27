const mongoose = require('mongoose');
const bcrypt = require('bcryptjs');

mongoose.connect(
  'mongodb+srv://deekshith953519:Likitha%402002@cluster0.nmrsuti.mongodb.net/app?retryWrites=true&w=majority',
  { useNewUrlParser: true, useUnifiedTopology: true }
);

const userSchema = new mongoose.Schema({
  name: String,
  email: String,
  username: String,
  password: String,
  role: String,
  mobile: String,
});

const User = mongoose.model('User', userSchema, 'users');

async function hashPasswords() {
  const users = await User.find({});
  for (let user of users) {
    if (user.password && user.password.length < 60) { // simple check if already hashed
      const salt = await bcrypt.genSalt(10);
      user.password = await bcrypt.hash(user.password, salt);
      await user.save();
      console.log(`Hashed password for ${user.username}`);
    }
  }
  console.log('All passwords updated!');
  mongoose.disconnect();
}

hashPasswords();