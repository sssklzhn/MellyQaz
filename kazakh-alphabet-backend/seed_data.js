const mongoose = require('mongoose');
require('dotenv').config();

// Схема алфавита
const AlphabetSchema = new mongoose.Schema({
  letter: { type: String, required: true },
  language: { type: String, required: true, enum: ['kazakh', 'russian'] },
  pronunciation: { type: String, required: true },
  wordExample: {
    kazakh: { type: String, required: true },
    russian: { type: String, required: true }
  },
  order: { type: Number, required: true },
  difficulty: { type: String, default: 'easy' }
});

// Составной уникальный индекс - буква уникальна в рамках языка
AlphabetSchema.index({ letter: 1, language: 1 }, { unique: true });

const Alphabet = mongoose.model('Alphabet', AlphabetSchema);

// Казахский алфавит (основные буквы)
const kazakhAlphabet = [
  { letter: 'Ә', language: 'kazakh', pronunciation: 'æ', wordExample: { kazakh: 'Әже', russian: 'Бабушка' }, order: 1 },
  { letter: 'Ө', language: 'kazakh', pronunciation: 'œ', wordExample: { kazakh: 'Өрмек', russian: 'Паутина' }, order: 2 },
  { letter: 'Ү', language: 'kazakh', pronunciation: 'y', wordExample: { kazakh: 'Үй', russian: 'Дом' }, order: 3 },
  { letter: 'Ғ', language: 'kazakh', pronunciation: 'ɣ', wordExample: { kazakh: 'Ғарыш', russian: 'Космос' }, order: 4 },
  { letter: 'Қ', language: 'kazakh', pronunciation: 'q', wordExample: { kazakh: 'Қазақ', russian: 'Казах' }, order: 5 },
  { letter: 'Ң', language: 'kazakh', pronunciation: 'ŋ', wordExample: { kazakh: 'Сағат', russian: 'Часы' }, order: 6 },
  { letter: 'Ұ', language: 'kazakh', pronunciation: 'ʊ', wordExample: { kazakh: 'Ұшақ', russian: 'Самолет' }, order: 7 },
  { letter: 'Һ', language: 'kazakh', pronunciation: 'h', wordExample: { kazakh: 'Һинд', russian: 'Индия' }, order: 8 },
  { letter: 'А', language: 'kazakh', pronunciation: 'a', wordExample: { kazakh: 'Алма', russian: 'Яблоко' }, order: 9 },
  { letter: 'Б', language: 'kazakh', pronunciation: 'b', wordExample: { kazakh: 'Бауыр', russian: 'Печень' }, order: 10 },
  { letter: 'В', language: 'kazakh', pronunciation: 'v', wordExample: { kazakh: 'Ваза', russian: 'Ваза' }, order: 11 },
  { letter: 'Г', language: 'kazakh', pronunciation: 'g', wordExample: { kazakh: 'Гүл', russian: 'Цветок' }, order: 12 },
  { letter: 'Д', language: 'kazakh', pronunciation: 'd', wordExample: { kazakh: 'Дос', russian: 'Друг' }, order: 13 },
  { letter: 'Е', language: 'kazakh', pronunciation: 'je', wordExample: { kazakh: 'Ел', russian: 'Страна' }, order: 14 },
  { letter: 'Ж', language: 'kazakh', pronunciation: 'zh', wordExample: { kazakh: 'Жол', russian: 'Дорога' }, order: 15 },
  { letter: 'З', language: 'kazakh', pronunciation: 'z', wordExample: { kazakh: 'Зат', russian: 'Вещь' }, order: 16 },
  { letter: 'И', language: 'kazakh', pronunciation: 'i', wordExample: { kazakh: 'Ине', russian: 'Игла' }, order: 17 },
  { letter: 'Й', language: 'kazakh', pronunciation: 'j', wordExample: { kazakh: 'Ай', russian: 'Луна' }, order: 18 },
  { letter: 'К', language: 'kazakh', pronunciation: 'k', wordExample: { kazakh: 'Кітап', russian: 'Книга' }, order: 19 },
  { letter: 'Л', language: 'kazakh', pronunciation: 'l', wordExample: { kazakh: 'Ләззат', russian: 'Удовольствие' }, order: 20 },
  { letter: 'М', language: 'kazakh', pronunciation: 'm', wordExample: { kazakh: 'Мен', russian: 'Я' }, order: 21 },
  { letter: 'Н', language: 'kazakh', pronunciation: 'n', wordExample: { kazakh: 'Нан', russian: 'Хлеб' }, order: 22 },
  { letter: 'О', language: 'kazakh', pronunciation: 'o', wordExample: { kazakh: 'Отыз', russian: 'Тридцать' }, order: 23 },
  { letter: 'П', language: 'kazakh', pronunciation: 'p', wordExample: { kazakh: 'Парк', russian: 'Парк' }, order: 24 },
  { letter: 'Р', language: 'kazakh', pronunciation: 'r', wordExample: { kazakh: 'Рақат', russian: 'Удовольствие' }, order: 25 },
  { letter: 'С', language: 'kazakh', pronunciation: 's', wordExample: { kazakh: 'Сүт', russian: 'Молоко' }, order: 26 },
  { letter: 'Т', language: 'kazakh', pronunciation: 't', wordExample: { kazakh: 'Тіс', russian: 'Зуб' }, order: 27 },
  { letter: 'У', language: 'kazakh', pronunciation: 'u', wordExample: { kazakh: 'Уыз', russian: 'Пастбище' }, order: 28 },
  { letter: 'Ф', language: 'kazakh', pronunciation: 'f', wordExample: { kazakh: 'Футбол', russian: 'Футбол' }, order: 29 },
  { letter: 'Х', language: 'kazakh', pronunciation: 'kh', wordExample: { kazakh: 'Хат', russian: 'Письмо' }, order: 30 },
  { letter: 'Ц', language: 'kazakh', pronunciation: 'ts', wordExample: { kazakh: 'Цирк', russian: 'Цирк' }, order: 31 },
  { letter: 'Ч', language: 'kazakh', pronunciation: 'ch', wordExample: { kazakh: 'Чай', russian: 'Чай' }, order: 32 },
  { letter: 'Ш', language: 'kazakh', pronunciation: 'sh', wordExample: { kazakh: 'Шаң', russian: 'Пыль' }, order: 33 },
  { letter: 'Ы', language: 'kazakh', pronunciation: 'ɯ', wordExample: { kazakh: 'Ынтымақ', russian: 'Согласие' }, order: 34 },
  { letter: 'І', language: 'kazakh', pronunciation: 'i', wordExample: { kazakh: 'Іні', russian: 'Младший брат' }, order: 35 },
  { letter: 'Э', language: 'kazakh', pronunciation: 'e', wordExample: { kazakh: 'Экран', russian: 'Экран' }, order: 36 },
  { letter: 'Ю', language: 'kazakh', pronunciation: 'ju', wordExample: { kazakh: 'Юбка', russian: 'Юбка' }, order: 37 },
  { letter: 'Я', language: 'kazakh', pronunciation: 'ja', wordExample: { kazakh: 'Ядро', russian: 'Ядро' }, order: 38 },
];

// Русский алфавит
const russianAlphabet = [
  { letter: 'А', language: 'russian', pronunciation: 'a', wordExample: { kazakh: 'Алма', russian: 'Яблоко' }, order: 1 },
  { letter: 'Б', language: 'russian', pronunciation: 'b', wordExample: { kazakh: 'Бал', russian: 'Мёд' }, order: 2 },
  { letter: 'В', language: 'russian', pronunciation: 'v', wordExample: { kazakh: 'Ваза', russian: 'Ваза' }, order: 3 },
  { letter: 'Г', language: 'russian', pronunciation: 'g', wordExample: { kazakh: 'Гүл', russian: 'Цветок' }, order: 4 },
  { letter: 'Д', language: 'russian', pronunciation: 'd', wordExample: { kazakh: 'Дос', russian: 'Друг' }, order: 5 },
  { letter: 'Е', language: 'russian', pronunciation: 'ye', wordExample: { kazakh: 'Ел', russian: 'Страна' }, order: 6 },
  { letter: 'Ё', language: 'russian', pronunciation: 'yo', wordExample: { kazakh: 'Ёлка', russian: 'Ёлка' }, order: 7 },
  { letter: 'Ж', language: 'russian', pronunciation: 'zh', wordExample: { kazakh: 'Жол', russian: 'Дорога' }, order: 8 },
  { letter: 'З', language: 'russian', pronunciation: 'z', wordExample: { kazakh: 'Зат', russian: 'Вещь' }, order: 9 },
  { letter: 'И', language: 'russian', pronunciation: 'i', wordExample: { kazakh: 'Ине', russian: 'Игла' }, order: 10 },
  { letter: 'Й', language: 'russian', pronunciation: 'y', wordExample: { kazakh: 'Ай', russian: 'Луна' }, order: 11 },
  { letter: 'К', language: 'russian', pronunciation: 'k', wordExample: { kazakh: 'Кітап', russian: 'Книга' }, order: 12 },
  { letter: 'Л', language: 'russian', pronunciation: 'l', wordExample: { kazakh: 'Ләззат', russian: 'Удовольствие' }, order: 13 },
  { letter: 'М', language: 'russian', pronunciation: 'm', wordExample: { kazakh: 'Мен', russian: 'Я' }, order: 14 },
  { letter: 'Н', language: 'russian', pronunciation: 'n', wordExample: { kazakh: 'Нан', russian: 'Хлеб' }, order: 15 },
  { letter: 'О', language: 'russian', pronunciation: 'o', wordExample: { kazakh: 'Отыз', russian: 'Тридцать' }, order: 16 },
  { letter: 'П', language: 'russian', pronunciation: 'p', wordExample: { kazakh: 'Парк', russian: 'Парк' }, order: 17 },
  { letter: 'Р', language: 'russian', pronunciation: 'r', wordExample: { kazakh: 'Рақат', russian: 'Удовольствие' }, order: 18 },
  { letter: 'С', language: 'russian', pronunciation: 's', wordExample: { kazakh: 'Сүт', russian: 'Молоко' }, order: 19 },
  { letter: 'Т', language: 'russian', pronunciation: 't', wordExample: { kazakh: 'Тіс', russian: 'Зуб' }, order: 20 },
  { letter: 'У', language: 'russian', pronunciation: 'u', wordExample: { kazakh: 'Уыз', russian: 'Пастбище' }, order: 21 },
  { letter: 'Ф', language: 'russian', pronunciation: 'f', wordExample: { kazakh: 'Футбол', russian: 'Футбол' }, order: 22 },
  { letter: 'Х', language: 'russian', pronunciation: 'kh', wordExample: { kazakh: 'Хат', russian: 'Письмо' }, order: 23 },
  { letter: 'Ц', language: 'russian', pronunciation: 'ts', wordExample: { kazakh: 'Цирк', russian: 'Цирк' }, order: 24 },
  { letter: 'Ч', language: 'russian', pronunciation: 'ch', wordExample: { kazakh: 'Чай', russian: 'Чай' }, order: 25 },
  { letter: 'Ш', language: 'russian', pronunciation: 'sh', wordExample: { kazakh: 'Шаң', russian: 'Пыль' }, order: 26 },
  { letter: 'Щ', language: 'russian', pronunciation: 'shch', wordExample: { kazakh: 'Щит', russian: 'Щит' }, order: 27 },
  { letter: 'Ъ', language: 'russian', pronunciation: 'твердый знак', wordExample: { kazakh: 'Объект', russian: 'Объект' }, order: 28 },
  { letter: 'Ы', language: 'russian', pronunciation: 'y', wordExample: { kazakh: 'Ынтымақ', russian: 'Согласие' }, order: 29 },
  { letter: 'Ь', language: 'russian', pronunciation: 'мягкий знак', wordExample: { kazakh: 'Тень', russian: 'Тень' }, order: 30 },
  { letter: 'Э', language: 'russian', pronunciation: 'e', wordExample: { kazakh: 'Экран', russian: 'Экран' }, order: 31 },
  { letter: 'Ю', language: 'russian', pronunciation: 'yu', wordExample: { kazakh: 'Юбка', russian: 'Юбка' }, order: 32 },
  { letter: 'Я', language: 'russian', pronunciation: 'ya', wordExample: { kazakh: 'Ядро', russian: 'Ядро' }, order: 33 },
];

async function seedDatabase() {
  let isConnected = false;
  
  try {
    console.log('🔌 Подключение к MongoDB...');
    
    // Подключение без устаревших опций
    await mongoose.connect(process.env.MONGODB_URI || 'mongodb://127.0.0.1:27017/kazakh_alphabet');
    isConnected = true;
    console.log('✅ Подключено к MongoDB');
    
    console.log('🧹 Очистка базы данных...');
    
    // Проверяем, существует ли коллекция
    const collections = await mongoose.connection.db.listCollections().toArray();
    const collectionExists = collections.some(coll => coll.name === 'alphabets');
    
    if (collectionExists) {
      console.log('🗑️  Удаляю старую коллекцию...');
      await mongoose.connection.db.dropCollection('alphabets');
      console.log('✅ Коллекция удалена');
    } else {
      console.log('📂 Коллекция не существует, создаю новую...');
    }
    
    // Небольшая задержка
    await new Promise(resolve => setTimeout(resolve, 300));
    
    console.log('📝 Заполнение алфавита...');
    
    // Объединяем все буквы
    const allLetters = [...kazakhAlphabet, ...russianAlphabet];
    
    // Используем insertMany с ordered: false для обхода ошибок дубликатов
    try {
      const result = await Alphabet.insertMany(allLetters, { ordered: false });
      console.log(`✅ Успешно добавлено ${result.length} букв`);
    } catch (insertError) {
      // Если есть ошибки дубликатов, продолжаем
      if (insertError.writeErrors && insertError.writeErrors.length > 0) {
        console.log(`⚠️  Добавлено ${insertError.result?.insertedCount || 0} букв`);
        console.log('📌 Некоторые буквы уже существуют, это нормально');
      } else {
        throw insertError;
      }
    }
    
    console.log('\n🎉 База данных успешно заполнена!');
    console.log('='.repeat(50));
    console.log('📊 Статистика:');
    console.log(`• Казахских букв в массиве: ${kazakhAlphabet.length}`);
    console.log(`• Русских букв в массиве: ${russianAlphabet.length}`);
    
    // Показываем примеры данных из базы
    const kazakhCount = await Alphabet.countDocuments({ language: 'kazakh' });
    const russianCount = await Alphabet.countDocuments({ language: 'russian' });
    
    console.log(`• Казахских букв в базе: ${kazakhCount}`);
    console.log(`• Русских букв в базе: ${russianCount}`);
    console.log(`• Всего в базе: ${kazakhCount + russianCount}`);
    console.log('='.repeat(50));
    
    console.log('\n🔍 Примеры добавленных букв:');
    const sampleKazakh = await Alphabet.findOne({ language: 'kazakh' }).sort({ order: 1 });
    const sampleRussian = await Alphabet.findOne({ language: 'russian' }).sort({ order: 1 });
    
    if (sampleKazakh) {
      console.log(`\nКазахская буква: ${sampleKazakh.letter}`);
      console.log(`Произношение: ${sampleKazakh.pronunciation}`);
      console.log(`Пример: ${sampleKazakh.wordExample.kazakh} - ${sampleKazakh.wordExample.russian}`);
    }
    
    if (sampleRussian) {
      console.log(`\nРусская буква: ${sampleRussian.letter}`);
      console.log(`Произношение: ${sampleRussian.pronunciation}`);
      console.log(`Пример: ${sampleRussian.wordExample.kazakh} - ${sampleRussian.wordExample.russian}`);
    }
    
    console.log('\n✅ Готово! Данные успешно загружены.');
    
  } catch (error) {
    console.error('\n❌ Ошибка при заполнении базы данных:');
    console.error(`📌 Сообщение: ${error.message}`);
    
    if (!isConnected) {
      console.error('📌 Проверьте, запущен ли MongoDB сервер');
      console.error('📌 Попробуйте запустить MongoDB командой: mongod');
    }
    
  } finally {
    if (mongoose.connection.readyState === 1) {
      await mongoose.disconnect();
      console.log('\n🔌 Отключение от MongoDB...');
    }
  }
}

// Запускаем скрипт
seedDatabase();