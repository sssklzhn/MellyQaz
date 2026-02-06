const mongoose = require('mongoose');
const Alphabet = require('./models/Alphabet');

mongoose.connect('mongodb://localhost:27017/kazakh_alphabet');

// Полный казахский алфавит (42 буквы)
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
  { letter: 'Ё', language: 'kazakh', pronunciation: 'jo', wordExample: { kazakh: 'Ёлка', russian: 'Ёлка' }, order: 15 },
  { letter: 'Ж', language: 'kazakh', pronunciation: 'ʒ', wordExample: { kazakh: 'Жол', russian: 'Дорога' }, order: 16 },
  { letter: 'З', language: 'kazakh', pronunciation: 'z', wordExample: { kazakh: 'Зер', russian: 'Зерно' }, order: 17 },
  { letter: 'И', language: 'kazakh', pronunciation: 'i', wordExample: { kazakh: 'Ит', russian: 'Собака' }, order: 18 },
  { letter: 'Й', language: 'kazakh', pronunciation: 'j', wordExample: { kazakh: 'Ай', russian: 'Луна' }, order: 19 },
  { letter: 'К', language: 'kazakh', pronunciation: 'k', wordExample: { kazakh: 'Кітап', russian: 'Книга' }, order: 20 },
  { letter: 'Л', language: 'kazakh', pronunciation: 'l', wordExample: { kazakh: 'Лақ', russian: 'Лебедь' }, order: 21 },
  { letter: 'М', language: 'kazakh', pronunciation: 'm', wordExample: { kazakh: 'Мектеп', russian: 'Школа' }, order: 22 },
  { letter: 'Н', language: 'kazakh', pronunciation: 'n', wordExample: { kazakh: 'Нан', russian: 'Хлеб' }, order: 23 },
  { letter: 'О', language: 'kazakh', pronunciation: 'o', wordExample: { kazakh: 'Отау', russian: 'Юрта' }, order: 24 },
  { letter: 'П', language: 'kazakh', pronunciation: 'p', wordExample: { kazakh: 'Парта', russian: 'Парта' }, order: 25 },
  { letter: 'Р', language: 'kazakh', pronunciation: 'r', wordExample: { kazakh: 'Рахат', russian: 'Удовольствие' }, order: 26 },
  { letter: 'С', language: 'kazakh', pronunciation: 's', wordExample: { kazakh: 'Сүт', russian: 'Молоко' }, order: 27 },
  { letter: 'Т', language: 'kazakh', pronunciation: 't', wordExample: { kazakh: 'Тау', russian: 'Гора' }, order: 28 },
  { letter: 'У', language: 'kazakh', pronunciation: 'w', wordExample: { kazakh: 'Ұл', russian: 'Сын' }, order: 29 },
  { letter: 'Ф', language: 'kazakh', pronunciation: 'f', wordExample: { kazakh: 'Футбол', russian: 'Футбол' }, order: 30 },
  { letter: 'Х', language: 'kazakh', pronunciation: 'x', wordExample: { kazakh: 'Халық', russian: 'Народ' }, order: 31 },
  { letter: 'Ц', language: 'kazakh', pronunciation: 'ts', wordExample: { kazakh: 'Цирк', russian: 'Цирк' }, order: 32 },
  { letter: 'Ч', language: 'kazakh', pronunciation: 'tʃ', wordExample: { kazakh: 'Шағын', russian: 'Маленький' }, order: 33 },
  { letter: 'Ш', language: 'kazakh', pronunciation: 'ʃ', wordExample: { kazakh: 'Шаш', russian: 'Волосы' }, order: 34 },
  { letter: 'Щ', language: 'kazakh', pronunciation: 'ɕ', wordExample: { kazakh: 'Щётка', russian: 'Щётка' }, order: 35 },
  { letter: 'Ъ', language: 'kazakh', pronunciation: '', wordExample: { kazakh: 'Ъ', russian: 'Твёрдый знак' }, order: 36 },
  { letter: 'Ы', language: 'kazakh', pronunciation: 'ɯ', wordExample: { kazakh: 'Ыдыс', russian: 'Посуда' }, order: 37 },
  { letter: 'І', language: 'kazakh', pronunciation: 'ɪ', wordExample: { kazakh: 'Іні', russian: 'Младший брат' }, order: 38 },
  { letter: 'Ь', language: 'kazakh', pronunciation: '', wordExample: { kazakh: 'Ь', russian: 'Мягкий знак' }, order: 39 },
  { letter: 'Э', language: 'kazakh', pronunciation: 'e', wordExample: { kazakh: 'Экран', russian: 'Экран' }, order: 40 },
  { letter: 'Ю', language: 'kazakh', pronunciation: 'ju', wordExample: { kazakh: 'Юбка', russian: 'Юбка' }, order: 41 },
  { letter: 'Я', language: 'kazakh', pronunciation: 'ja', wordExample: { kazakh: 'Яблоко', russian: 'Яблоко' }, order: 42 },
];

// Русский алфавит (33 буквы)
const russianAlphabet = [
  { letter: 'А', language: 'russian', pronunciation: 'а', wordExample: { kazakh: 'Алма', russian: 'Яблоко' }, order: 1 },
  { letter: 'Б', language: 'russian', pronunciation: 'б', wordExample: { kazakh: 'Бал', russian: 'Мёд' }, order: 2 },
  { letter: 'В', language: 'russian', pronunciation: 'в', wordExample: { kazakh: 'Ваза', russian: 'Ваза' }, order: 3 },
  { letter: 'Г', language: 'russian', pronunciation: 'г', wordExample: { kazakh: 'Гүл', russian: 'Цветок' }, order: 4 },
  { letter: 'Д', language: 'russian', pronunciation: 'д', wordExample: { kazakh: 'Дос', russian: 'Друг' }, order: 5 },
  { letter: 'Е', language: 'russian', pronunciation: 'е', wordExample: { kazakh: 'Ел', russian: 'Страна' }, order: 6 },
  { letter: 'Ё', language: 'russian', pronunciation: 'ё', wordExample: { kazakh: 'Ёлка', russian: 'Ёлка' }, order: 7 },
  { letter: 'Ж', language: 'russian', pronunciation: 'ж', wordExample: { kazakh: 'Жол', russian: 'Дорога' }, order: 8 },
  { letter: 'З', language: 'russian', pronunciation: 'з', wordExample: { kazakh: 'Зер', russian: 'Зерно' }, order: 9 },
  { letter: 'И', language: 'russian', pronunciation: 'и', wordExample: { kazakh: 'Ит', russian: 'Собака' }, order: 10 },
  { letter: 'Й', language: 'russian', pronunciation: 'й', wordExample: { kazakh: 'Ай', russian: 'Луна' }, order: 11 },
  { letter: 'К', language: 'russian', pronunciation: 'к', wordExample: { kazakh: 'Кітап', russian: 'Книга' }, order: 12 },
  { letter: 'Л', language: 'russian', pronunciation: 'л', wordExample: { kazakh: 'Лақ', russian: 'Лебедь' }, order: 13 },
  { letter: 'М', language: 'russian', pronunciation: 'м', wordExample: { kazakh: 'Мектеп', russian: 'Школа' }, order: 14 },
  { letter: 'Н', language: 'russian', pronunciation: 'н', wordExample: { kazakh: 'Нан', russian: 'Хлеб' }, order: 15 },
  { letter: 'О', language: 'russian', pronunciation: 'о', wordExample: { kazakh: 'Отау', russian: 'Юрта' }, order: 16 },
  { letter: 'П', language: 'russian', pronunciation: 'п', wordExample: { kazakh: 'Парта', russian: 'Парта' }, order: 17 },
  { letter: 'Р', language: 'russian', pronunciation: 'р', wordExample: { kazakh: 'Рахат', russian: 'Удовольствие' }, order: 18 },
  { letter: 'С', language: 'russian', pronunciation: 'с', wordExample: { kazakh: 'Сүт', russian: 'Молоко' }, order: 19 },
  { letter: 'Т', language: 'russian', pronunciation: 'т', wordExample: { kazakh: 'Тау', russian: 'Гора' }, order: 20 },
  { letter: 'У', language: 'russian', pronunciation: 'у', wordExample: { kazakh: 'Ұл', russian: 'Сын' }, order: 21 },
  { letter: 'Ф', language: 'russian', pronunciation: 'ф', wordExample: { kazakh: 'Футбол', russian: 'Футбол' }, order: 22 },
  { letter: 'Х', language: 'russian', pronunciation: 'х', wordExample: { kazakh: 'Халық', russian: 'Народ' }, order: 23 },
  { letter: 'Ц', language: 'russian', pronunciation: 'ц', wordExample: { kazakh: 'Цирк', russian: 'Цирк' }, order: 24 },
  { letter: 'Ч', language: 'russian', pronunciation: 'ч', wordExample: { kazakh: 'Шағын', russian: 'Маленький' }, order: 25 },
  { letter: 'Ш', language: 'russian', pronunciation: 'ш', wordExample: { kazakh: 'Шаш', russian: 'Волосы' }, order: 26 },
  { letter: 'Щ', language: 'russian', pronunciation: 'щ', wordExample: { kazakh: 'Щётка', russian: 'Щётка' }, order: 27 },
  { letter: 'Ъ', language: 'russian', pronunciation: 'твёрдый знак', wordExample: { kazakh: 'Ъ', russian: 'Твёрдый знак' }, order: 28 },
  { letter: 'Ы', language: 'russian', pronunciation: 'ы', wordExample: { kazakh: 'Ыдыс', russian: 'Посуда' }, order: 29 },
  { letter: 'Ь', language: 'russian', pronunciation: 'мягкий знак', wordExample: { kazakh: 'Ь', russian: 'Мягкий знак' }, order: 30 },
  { letter: 'Э', language: 'russian', pronunciation: 'э', wordExample: { kazakh: 'Экран', russian: 'Экран' }, order: 31 },
  { letter: 'Ю', language: 'russian', pronunciation: 'ю', wordExample: { kazakh: 'Юбка', russian: 'Юбка' }, order: 32 },
  { letter: 'Я', language: 'russian', pronunciation: 'я', wordExample: { kazakh: 'Яблоко', russian: 'Яблоко' }, order: 33 },
];

async function seed() {
  try {
    await Alphabet.deleteMany({});
    await Alphabet.insertMany([...kazakhAlphabet, ...russianAlphabet]);
    console.log('База данных успешно заполнена!');
    console.log(`Добавлено ${kazakhAlphabet.length} казахских букв`);
    console.log(`Добавлено ${russianAlphabet.length} русских букв`);
  } catch (error) {
    console.error('Ошибка при заполнении базы данных:', error);
  } finally {
    mongoose.disconnect();
  }
}

seed();