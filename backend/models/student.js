const mongoose = require("mongoose");

const studentSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
  name: String,
  dob: Date,
  fatherName: String,
  motherName: String,
  gender: String,
  caste: String,
  category: String,
  joiningType: String,
}, { timestamps: true });

module.exports = mongoose.model("Student", studentSchema);