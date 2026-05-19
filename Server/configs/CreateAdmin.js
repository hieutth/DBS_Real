
require('dotenv').config();

const User = require('../models/user');
const connection = require('./ConnectDB');

async function addAdmin() {
  try {
    await connection();

    const user = await User.findOne({ email: "admin@gmail.com" });
    if (user) {
      console.log("Admin already exists");
      process.exit(0);
    }

    const result = await User.create({
      name: "Admin",
      email: "admin@gmail.com",
      password: "123456",
      role: "admin"
    });

    console.log(`Admin added with id: ${result._id}`);
    process.exit(0);
  } catch (error) {
    console.error("Error add Admin: ", error);
    process.exit(1);
  }
}

addAdmin();
