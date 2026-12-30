/* eslint-disable no-console */
// Uso: node src/scripts/makeAdmin.js email@exemplo.com
import User from '../models/userModel.js';

const email = process.argv[2];

if (!email) {
  console.error('Uso: node src/scripts/makeAdmin.js email@exemplo.com');
  process.exit(1);
}

try {
  const { matchedCount } = await User.updateOne({ email }, { admin: true });
  if (!matchedCount) throw new Error(`Usuário ${email} não encontrado!`);

  console.log(`${email} agora é admin!`);
  process.exit(0);
} catch (err) {
  console.error(err.message);
  process.exit(1);
}
