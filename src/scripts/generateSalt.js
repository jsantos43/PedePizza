// Uso: node src/scripts/generateSalt.js
import bcrypt from 'bcrypt';

// eslint-disable-next-line no-console
console.log(bcrypt.genSaltSync(10));
