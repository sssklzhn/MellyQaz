// const mongoose = require('mongoose');

// const AlphabetSchema = new mongoose.Schema({
//   letter: { 
//     type: String, 
//     required: true,
//     trim: true 
//   },
//   language: { 
//     type: String, 
//     required: true, 
//     enum: ['kazakh', 'russian'],
//     default: 'kazakh'
//   },
//   pronunciation: { 
//     type: String, 
//     required: true 
//   },
//   wordExample: {
//     kazakh: { 
//       type: String, 
//       required: true,
//       trim: true
//     },
//     russian: { 
//       type: String, 
//       required: true,
//       trim: true
//     }
//   },
//   translation: {
//     english: { 
//       type: String, 
//       trim: true 
//     },
//     russian: { 
//       type: String, 
//       trim: true 
//     }
//   },
//   imageUrl: { 
//     type: String,
//     default: ''
//   },
//   soundUrl: { 
//     type: String,
//     default: ''
//   },
//   order: { 
//     type: Number, 
//     required: true,
//     min: 0
//   },
//   createdAt: { 
//     type: Date, 
//     default: Date.now 
//   },
//   updatedAt: { 
//     type: Date, 
//     default: Date.now 
//   }
// });

// // Обновляем updatedAt при сохранении
// AlphabetSchema.pre('save', function(next) {
//   this.updatedAt = Date.now();
//   next();
// });

// // Создаем индексы для быстрого поиска
// AlphabetSchema.index({ language: 1, order: 1 });
// AlphabetSchema.index({ letter: 1 }, { unique: true });

// const Alphabet = mongoose.model('Alphabet', AlphabetSchema);

// module.exports = Alphabet;

const mongoose = require('mongoose');

const AlphabetSchema = new mongoose.Schema({
  letter: { 
    type: String, 
    required: true,
    trim: true 
  },
  language: { 
    type: String, 
    required: true, 
    enum: ['kazakh', 'russian'],
    default: 'kazakh'
  },
  pronunciation: { 
    type: String, 
    required: true 
  },
  wordExample: {
    kazakh: { 
      type: String, 
      required: true,
      trim: true
    },
    russian: { 
      type: String, 
      required: true,
      trim: true
    }
  },
  imageUrl: { 
    type: String,
    default: ''
  },
  soundUrl: { 
    type: String,
    default: ''
  },
  description: {
    kazakh: String,
    russian: String
  },
  order: { 
    type: Number, 
    required: true,
    min: 0
  },
  difficulty: {
    type: String,
    enum: ['easy', 'medium', 'hard'],
    default: 'easy'
  }
});

const Alphabet = mongoose.model('Alphabet', AlphabetSchema);

module.exports = Alphabet;