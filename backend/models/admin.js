const mongoose = require("mongoose");

const adminSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
  name: String,
  // add any admin-specific fields
}, { timestamps: true });

module.exports = mongoose.model("Admin", adminSchema);