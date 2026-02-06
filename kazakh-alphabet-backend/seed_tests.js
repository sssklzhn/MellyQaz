// seed_tests_both_languages.js
const mongoose = require('mongoose');
const Test = require('./models/Test');
require('dotenv').config();

async function seedBothLanguagesTests() {
  try {
    console.log('🔌 Подключение к MongoDB...');
    
    await mongoose.connect(process.env.MONGODB_URI || 'mongodb://127.0.0.1:27017/kazakh_alphabet');
    console.log('✅ Подключено к MongoDB');
    
    console.log('🧹 Очистка старых тестов...');
    await Test.deleteMany({});
    
    console.log('📝 Добавление тестов на двух языках...');
    
    const tests = [
      // ============ ҚАЗАҚША ТЕСТТЕР (language: 'kazakh') ============
      {
        title: {
          kazakh: 'Қазақ әліпбиі',
          russian: 'Казахский алфавит'
        },
        description: {
          kazakh: 'Қазақ әліпбиіндегі арнайы әріптер мен олардың дыбысталуы',
          russian: 'Особые буквы казахского алфавита и их произношение'
        },
        language: 'kazakh',
        category: 'alphabet',
        difficulty: 'easy',
        duration: 300,
        passingScore: 70,
        totalPoints: 100,
        questions: [
          {
            question: {
              kazakh: '«Әже» сөзінің бірінші әрпі қандай?',
              russian: 'Какая первая буква в слове "Әже"?'
            },
            options: [
              { text: { kazakh: 'Ә', russian: 'Ә' }, isCorrect: true },
              { text: { kazakh: 'А', russian: 'А' }, isCorrect: false },
              { text: { kazakh: 'Э', russian: 'Э' }, isCorrect: false },
              { text: { kazakh: 'Е', russian: 'Е' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: '«Ә» әрпі қазақ тілінің ерекше әрпі',
              russian: 'Буква "Ә" - особая казахская буква'
            }
          },
          {
            question: {
              kazakh: '«Үй» сөзі қалай дұрыс дыбысталады?',
              russian: 'Как правильно произносится слово "Үй"?'
            },
            options: [
              { text: { kazakh: '[үй]', russian: '[үй]' }, isCorrect: true },
              { text: { kazakh: '[уй]', russian: '[уй]' }, isCorrect: false },
              { text: { kazakh: '[ой]', russian: '[ой]' }, isCorrect: false },
              { text: { kazakh: '[ый]', russian: '[ый]' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: '«Ү» әрпі «ү» дыбысын береді',
              russian: 'Буква "Ү" дает звук "ү"'
            }
          },
          {
            question: {
              kazakh: 'Қазақ тілінде қандай ерекше әріп бар?',
              russian: 'Какая специальная буква есть в казахском языке?'
            },
            options: [
              { text: { kazakh: 'Қ (қатты "к")', russian: 'Қ (твердый "к")' }, isCorrect: true },
              { text: { kazakh: 'К (жұмсақ "к")', russian: 'К (мягкий "к")' }, isCorrect: false },
              { text: { kazakh: 'Х', russian: 'Х' }, isCorrect: false },
              { text: { kazakh: 'Г', russian: 'Г' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: '«Қ» әрпі қатты "к" дыбысын береді',
              russian: 'Буква "Қ" обозначает твердый звук "к"'
            }
          },
          {
            question: {
              kazakh: '«Өрмек» сөзіндегі бірінші әріп қалай оқылады?',
              russian: 'Как читается первая буква в слове "Өрмек"?'
            },
            options: [
              { text: { kazakh: '[ө]', russian: '[ө]' }, isCorrect: true },
              { text: { kazakh: '[о]', russian: '[о]' }, isCorrect: false },
              { text: { kazakh: '[е]', russian: '[е]' }, isCorrect: false },
              { text: { kazakh: '[э]', russian: '[э]' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: '«Ө» әрпі «ө» дыбысын береді',
              russian: 'Буква "Ө" обозначает звук "ө"'
            }
          }
        ]
      },
      
      // ============ ОРЫСША ТЕСТТЕР (language: 'russian') ============
      {
        title: {
          kazakh: 'Қазақ әліпбиі (орысша)',
          russian: 'Казахский алфавит (на русском)'
        },
        description: {
          kazakh: 'Қазақ әліпбиін орыс тілінде үйрену',
          russian: 'Изучение казахского алфавита на русском языке'
        },
        language: 'russian',
        category: 'alphabet',
        difficulty: 'easy',
        duration: 300,
        passingScore: 70,
        totalPoints: 100,
        questions: [
          {
            question: {
              kazakh: 'Какая первая буква в слове "Әже"?',
              russian: 'Какая первая буква в слове "Әже"?'
            },
            options: [
              { text: { kazakh: 'Ә', russian: 'Ә' }, isCorrect: true },
              { text: { kazakh: 'А', russian: 'А' }, isCorrect: false },
              { text: { kazakh: 'Э', russian: 'Э' }, isCorrect: false },
              { text: { kazakh: 'Е', russian: 'Е' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: 'Буква "Ә" - особая казахская буква',
              russian: 'Буква "Ә" - особая казахская буква'
            }
          },
          {
            question: {
              kazakh: 'Как произносится слово "Үй"?',
              russian: 'Как произносится слово "Үй"?'
            },
            options: [
              { text: { kazakh: '[үй] (как немецкое "ü")', russian: '[үй] (как немецкое "ü")' }, isCorrect: true },
              { text: { kazakh: '[уй]', russian: '[уй]' }, isCorrect: false },
              { text: { kazakh: '[ой]', russian: '[ой]' }, isCorrect: false },
              { text: { kazakh: '[ый]', russian: '[ый]' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: 'Буква "Ү" дает звук "ү"',
              russian: 'Буква "Ү" дает звук "ү"'
            }
          },
          {
            question: {
              kazakh: 'Какая специальная буква есть в казахском языке?',
              russian: 'Какая специальная буква есть в казахском языке?'
            },
            options: [
              { text: { kazakh: 'Қ (твердый "к")', russian: 'Қ (твердый "к")' }, isCorrect: true },
              { text: { kazakh: 'К (мягкий "к")', russian: 'К (мягкий "к")' }, isCorrect: false },
              { text: { kazakh: 'Х', russian: 'Х' }, isCorrect: false },
              { text: { kazakh: 'Г', russian: 'Г' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: 'Буква "Қ" обозначает твердый звук "к"',
              russian: 'Буква "Қ" обозначает твердый звук "к"'
            }
          },
          {
            question: {
              kazakh: 'Как читается первая буква в слове "Өрмек"?',
              russian: 'Как читается первая буква в слове "Өрмек"?'
            },
            options: [
              { text: { kazakh: '[ө]', russian: '[ө]' }, isCorrect: true },
              { text: { kazakh: '[о]', russian: '[о]' }, isCorrect: false },
              { text: { kazakh: '[е]', russian: '[е]' }, isCorrect: false },
              { text: { kazakh: '[э]', russian: '[э]' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: 'Буква "Ө" обозначает звук "ө"',
              russian: 'Буква "Ө" обозначает звук "ө"'
            }
          }
        ]
      },
      
      // ============ ҚАЗАҚША СӨЗДЕР ТЕСТІ ============
      {
        title: {
          kazakh: 'Қазақша сөздер',
          russian: 'Казахские слова'
        },
        description: {
          kazakh: 'Күнделікті қазақша сөздер мен олардың мағыналары',
          russian: 'Повседневные казахские слова и их значения'
        },
        language: 'kazakh',
        category: 'vocabulary',
        difficulty: 'easy',
        duration: 300,
        passingScore: 60,
        totalPoints: 100,
        questions: [
          {
            question: {
              kazakh: '«Алма» деген не?',
              russian: 'Что такое "Алма"?'
            },
            options: [
              { text: { kazakh: 'Жеміс', russian: 'Фрукт' }, isCorrect: true },
              { text: { kazakh: 'Көкөніс', russian: 'Овощ' }, isCorrect: false },
              { text: { kazakh: 'Гүл', russian: 'Цветок' }, isCorrect: false },
              { text: { kazakh: 'Ағаш', russian: 'Дерево' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: '«Алма» - қызыл немесе жасыл түсті, дөңгелек пішінді жеміс',
              russian: '"Алма" - красный или зеленый фрукт круглой формы'
            }
          },
          {
            question: {
              kazakh: '«Үй» сөзі нені білдіреді?',
              russian: 'Что означает слово "Үй"?'
            },
            options: [
              { text: { kazakh: 'Тұратын орын', russian: 'Место жительства' }, isCorrect: true },
              { text: { kazakh: 'Оқу орны', russian: 'Учебное заведение' }, isCorrect: false },
              { text: { kazakh: 'Жұмыс орны', russian: 'Место работы' }, isCorrect: false },
              { text: { kazakh: 'Дәмхана', russian: 'Столовая' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: '«Үй» - адамдар тұратын, ұйықтайтын және дем алатын орын',
              russian: '"Үй" - место, где люди живут, спят и отдыхают'
            }
          },
          {
            question: {
              kazakh: '«Кітап» дегеніміз не?',
              russian: 'Что такое "Кітап"?'
            },
            options: [
              { text: { kazakh: 'Оқуға арналған басылым', russian: 'Издание для чтения' }, isCorrect: true },
              { text: { kazakh: 'Теледидар', russian: 'Телевизор' }, isCorrect: false },
              { text: { kazakh: 'Компьютер', russian: 'Компьютер' }, isCorrect: false },
              { text: { kazakh: 'Газет', russian: 'Газета' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: '«Кітап» - беттерден тұратын, ақпарат қамтитын басылым',
              russian: '"Кітап" - издание, состоящее из страниц и содержащее информацию'
            }
          },
          {
            question: {
              kazakh: '«Су» қандай зат?',
              russian: 'Что такое "Су"?'
            },
            options: [
              { text: { kazakh: 'Сұйық, тәтті емес сусын', russian: 'Жидкий, несладкий напиток' }, isCorrect: true },
              { text: { kazakh: 'Ыстық шай', russian: 'Горячий чай' }, isCorrect: false },
              { text: { kazakh: 'Сүт', russian: 'Молоко' }, isCorrect: false },
              { text: { kazakh: 'Кофе', russian: 'Кофе' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: '«Су» - түссіз, иіссіз, дәмсіз сұйықтық',
              russian: '"Су" - бесцветная, без запаха и вкуса жидкость'
            }
          }
        ]
      },
      
      // ============ ОРЫСША ҚАЗАҚ СӨЗДЕР ТЕСТІ ============
      {
        title: {
          kazakh: 'Қазақша сөздер (орысша)',
          russian: 'Казахские слова (на русском)'
        },
        description: {
          kazakh: 'Қазақша сөздерді орыс тілінде үйрену',
          russian: 'Изучение казахских слов на русском языке'
        },
        language: 'russian',
        category: 'vocabulary',
        difficulty: 'easy',
        duration: 300,
        passingScore: 60,
        totalPoints: 100,
        questions: [
          {
            question: {
              kazakh: 'Что означает слово "Алма"?',
              russian: 'Что означает слово "Алма"?'
            },
            options: [
              { text: { kazakh: 'Фрукт', russian: 'Фрукт' }, isCorrect: true },
              { text: { kazakh: 'Овощ', russian: 'Овощ' }, isCorrect: false },
              { text: { kazakh: 'Цветок', russian: 'Цветок' }, isCorrect: false },
              { text: { kazakh: 'Дерево', russian: 'Дерево' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: 'Слово "Алма" означает фрукт (яблоко)',
              russian: 'Слово "Алма" означает фрукт (яблоко)'
            }
          },
          {
            question: {
              kazakh: 'Что означает слово "Үй"?',
              russian: 'Что означает слово "Үй"?'
            },
            options: [
              { text: { kazakh: 'Дом', russian: 'Дом' }, isCorrect: true },
              { text: { kazakh: 'Школа', russian: 'Школа' }, isCorrect: false },
              { text: { kazakh: 'Магазин', russian: 'Магазин' }, isCorrect: false },
              { text: { kazakh: 'Больница', russian: 'Больница' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: 'Слово "Үй" означает дом',
              russian: 'Слово "Үй" означает дом'
            }
          },
          {
            question: {
              kazakh: 'Что означает слово "Кітап"?',
              russian: 'Что означает слово "Кітап"?'
            },
            options: [
              { text: { kazakh: 'Книга', russian: 'Книга' }, isCorrect: true },
              { text: { kazakh: 'Телевизор', russian: 'Телевизор' }, isCorrect: false },
              { text: { kazakh: 'Компьютер', russian: 'Компьютер' }, isCorrect: false },
              { text: { kazakh: 'Газета', russian: 'Газета' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: 'Слово "Кітап" означает книга',
              russian: 'Слово "Кітап" означает книга'
            }
          },
          {
            question: {
              kazakh: 'Что означает слово "Су"?',
              russian: 'Что означает слово "Су"?'
            },
            options: [
              { text: { kazakh: 'Вода', russian: 'Вода' }, isCorrect: true },
              { text: { kazakh: 'Чай', russian: 'Чай' }, isCorrect: false },
              { text: { kazakh: 'Молоко', russian: 'Молоко' }, isCorrect: false },
              { text: { kazakh: 'Кофе', russian: 'Кофе' }, isCorrect: false }
            ],
            correctAnswer: 0,
            points: 25,
            explanation: {
              kazakh: 'Слово "Су" означает вода',
              russian: 'Слово "Су" означает вода'
            }
          }
        ]
      }
    ];
    
    // Добавляем тесты в базу
    const createdTests = await Test.insertMany(tests);
    
    console.log(`✅ Тесты успешно добавлены: ${createdTests.length} тестов`);
    console.log(`   • Казахские тесты: ${createdTests.filter(t => t.language === 'kazakh').length}`);
    console.log(`   • Русские тесты: ${createdTests.filter(t => t.language === 'russian').length}`);
    
    console.log('\n📊 Статистика по категориям:');
    const categories = ['alphabet', 'vocabulary', 'grammar'];
    categories.forEach(cat => {
      const kazakhCount = createdTests.filter(t => t.category === cat && t.language === 'kazakh').length;
      const russianCount = createdTests.filter(t => t.category === cat && t.language === 'russian').length;
      console.log(`   • ${cat}: ${kazakhCount} қазақша / ${russianCount} орысша`);
    });
    
    console.log('\n🎉 Все тесты успешно добавлены в базу данных!');
    
  } catch (error) {
    console.error('❌ Ошибка при добавлении тестов:', error);
  } finally {
    await mongoose.disconnect();
    console.log('🔌 Отключение от MongoDB...');
  }
}

// Запускаем скрипт
seedBothLanguagesTests();