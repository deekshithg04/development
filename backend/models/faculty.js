const mongoose = require("mongoose");

const facultySchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
  name: String,
  dob: Date,
  qualifications: String,
  department: String,
}, { timestamps: true });

module.exports = mongoose.model("Faculty", facultySchema);