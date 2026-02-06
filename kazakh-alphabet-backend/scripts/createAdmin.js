// scripts/createAdmin-simple.js
require('dotenv').config({ path: '../.env' });
const { MongoClient } = require('mongodb');
const bcrypt = require('bcryptjs');

async function createAdmin() {
  const client = new MongoClient(process.env.MONGODB_URI || 'mongodb://localhost:27017');
  
  try {
    console.log('🔧 Запуск скрипта создания администратора...');
    
    await client.connect();
    console.log('✅ MongoDB подключен успешно');
    
    const db = client.db('kazakh_alphabet');
    const users = db.collection('users');
    
    const plainPassword = 'AdminMelly2024!';
    const hashedPassword = await bcrypt.hash(plainPassword, 10);
    
    const adminData = {
      username: 'admin_melly',
      email: 'admin@melly.kz',
      password: hashedPassword,
      role: 'admin',
      language: 'kazakh',
      theme: 'unisex',
      balance: 1000,
      profileProgress: {
        alphabetLearned: 42,
        testsCompleted: 50,
        gamesPlayed: 100,
        totalScore: 5000
      },
      isActive: true,
      lastLogin: new Date(),
      createdAt: new Date(),
      updatedAt: new Date()
    };
    
    // Проверяем существующего администратора
    const existingAdmin = await users.findOne({
      $or: [
        { email: adminData.email },
        { username: adminData.username },
        { role: 'admin' }
      ]
    });
    
    if (existingAdmin) {
      console.log('⚠️ Администратор уже существует:');
      console.log(`   👤 Username: ${existingAdmin.username}`);
      console.log(`   📧 Email: ${existingAdmin.email}`);
      console.log(`   🎯 Role: ${existingAdmin.role}`);
      
      if (process.argv.includes('--reset-password')) {
        await users.updateOne(
          { _id: existingAdmin._id },
          { 
            $set: { 
              password: hashedPassword,
              updatedAt: new Date()
            }
          }
        );
        console.log('✅ Пароль администратора обновлен');
        console.log(`   🔑 Новый пароль: ${plainPassword}`);
      }
    } else {
      const result = await users.insertOne(adminData);
      
      console.log('='.repeat(50));
      console.log('✅ АДМИНИСТРАТОР УСПЕШНО СОЗДАН!');
      console.log('='.repeat(50));
      console.log('📋 ДАННЫЕ ДЛЯ ВХОДА:');
      console.log(`   👤 Username: ${adminData.username}`);
      console.log(`   📧 Email: ${adminData.email}`);
      console.log(`   🔑 Пароль: ${plainPassword}`);
      console.log(`   🎯 Роль: ${adminData.role}`);
      console.log(`   💰 Баланс: ${adminData.balance} баллов`);
      console.log(`   🆔 ID: ${result.insertedId}`);
      console.log('='.repeat(50));
      console.log('⚠️  ВАЖНО: Смените пароль после первого входа!');
      console.log('='.repeat(50));
    }
    
    console.log('✨ Скрипт завершен успешно');
    
  } catch (error) {
    console.error('❌ ОШИБКА:', error.message);
    process.exit(1);
  } finally {
    await client.close();
    console.log('🔌 Соединение с базой данных закрыто');
  }
}

createAdmin();