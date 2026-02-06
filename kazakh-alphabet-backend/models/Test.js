// const mongoose = require('mongoose');

// const TestSchema = new mongoose.Schema({
//     title: { 
//         kazakh: String,
//         russian: String
//     },
//     questions: [{
//         questionText: {
//             kazakh: String,
//             russian: String
//         },
//         options: [{
//             text: {
//                 kazakh: String,
//                 russian: String
//             },
//             isCorrect: Boolean
//         }],
//         correctAnswer: String,
//         points: { type: Number, default: 10 }
//     }],
//     language: { type: String, required: true },
//     difficulty: { type: String, enum: ['easy', 'medium', 'hard'], default: 'easy' },
//     category: { type: String, enum: ['alphabet', 'words', 'grammar'] }
// });

// module.exports = mongoose.model('Test', TestSchema);
const mongoose = require('mongoose');

const TestSchema = new mongoose.Schema({
  title: {
    kazakh: { type: String, required: true },
    russian: { type: String, required: true }
  },
  description: {
    kazakh: String,
    russian: String
  },
  questions: [{
    question: {
      kazakh: { type: String, required: true },
      russian: { type: String, required: true }
    },
    imageUrl: String,
    audioUrl: String,
    options: [{
      text: {
        kazakh: String,
        russian: String
      },
      isCorrect: { type: Boolean, default: false }
    }],
    correctAnswer: { type: Number, required: true },
    points: { type: Number, default: 10 },
    explanation: {
      kazakh: String,
      russian: String
    }
  }],
  language: { 
    type: String, 
    required: true,
    enum: ['kazakh', 'russian']
  },
  category: {
    type: String,
    enum: ['alphabet', 'vocabulary', 'grammar', 'listening'],
    default: 'alphabet'
  },
  difficulty: {
    type: String,
    enum: ['easy', 'medium', 'hard'],
    default: 'easy'
  },
  duration: { type: Number, default: 300 }, // в секундах
  passingScore: { type: Number, default: 70 }, // минимальный процент
  totalPoints: { type: Number, default: 100 },
  isActive: { type: Boolean, default: true },
  createdAt: { type: Date, default: Date.now }
});

const Test = mongoose.model('Test', TestSchema);

module.exports = Test;