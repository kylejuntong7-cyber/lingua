import 'package:flutter/material.dart';
import 'spanish_topics_system.dart';

class SpanishTopicsData {
  static List<TopicContent> getAllTopics() {
    return [
      _getSpanishAlphabetTopic(),
      _getSpanishNumbersTopic(),
      _getDaysWeekTopic(),
      _getMonthsYearTopic(),
      _getTellingTimeTopic(),
      _getBasicVocabularyTopic(),
      _getSpanishGrammarTopic(),
      _getGenderNounsTopic(),
      _getBasicPhrasesTourismTopic(),
      _getSentenceConstructionTopic(),
    ];
  }

  // Topic 1: Spanish Alphabet
static TopicContent _getSpanishAlphabetTopic() {
    return TopicContent(
      id: 'spanish_alphabet',
      title: 'Spanish Alphabet',
      description: 'Master the Spanish alphabet and pronunciation with comprehensive phonetic rules',
      color: Colors.blue,
      icon: Icons.text_fields,
      sections: [
        ContentSection(
          id: 'alphabet_basics',
          title: 'Spanish Alphabet Basics',
          content:
              'The Spanish alphabet (el alfabeto español) contains 27 letters, including the distinctive letter "ñ". A key advantage of Spanish is its phonetic consistency - letters are pronounced almost identically every time they appear. The vowels (a, e, i, o, u) produce pure, clean sounds without the diphthongs common in English. Spanish pronunciation follows strict patterns that, once mastered, allow learners to read unfamiliar words with confidence.\n\n'
              'The complete alphabet: A, B, C, D, E, F, G, H, I, J, K, L, M, N, Ñ, O, P, Q, R, S, T, U, V, W, X, Y, Z. In 1994, CH and LL stopped being independent letters and are now treated as combinations.',
          vocabulary: [
            'el alfabeto (alphabet)',
            'la letra (letter)',
            'la pronunciación (pronunciation)',
            'la vocal (vowel)',
            'la consonante (consonant)',
            'consistente (consistent)',
          ],
          examples: [
            ExampleItem(
                spanish: 'A (a)', pronunciation: 'ah', english: 'like "ah" in "father"'),
            ExampleItem(
                spanish: 'E (e)', pronunciation: 'eh', english: 'like "eh" in "met"'),
            ExampleItem(
                spanish: 'I (i)', pronunciation: 'ee', english: 'like "ee" in "meet"'),
            ExampleItem(
                spanish: 'O (o)', pronunciation: 'oh', english: 'like "oh" in "open"'),
            ExampleItem(
                spanish: 'U (u)', pronunciation: 'oo', english: 'like "oo" in "food"'),
          ],
          practice: [
            PracticeItem(
              question: 'How many letters are in the Spanish alphabet?',
              options: ['26 letters', '27 letters', '28 letters', '29 letters'],
              correctAnswer: 1,
              explanation: 'The Spanish alphabet has 27 letters, including the special letter "ñ".',
            ),
            PracticeItem(
              question: 'What distinguishes Spanish vowels from English vowels?',
              options: ['Spanish vowels are longer', 'Spanish vowels are pure sounds without diphthongs', 'Spanish vowels are silent', 'Spanish has no vowels'],
              correctAnswer: 1,
              explanation: 'Spanish vowels are pure, consistent sounds, unlike English which uses diphthongs.',
            ),
          ],
        ),
        ContentSection(
          id: 'special_letters',
          title: 'Special Spanish Letters',
          content:
              'Spanish has unique letters that distinguish it from English:\n\n'
              '• Ñ (eñe): Makes a nasal "ny" sound, like "canyon". Historically developed from medieval "nn" abbreviation.\n'
              '• LL (elle): Pronounced like "y" in most regions (yeísmo), though some areas maintain a "ly" sound.\n'
              '• RR (erre): The famous trilled/rolled R, requiring tongue vibration. A single R at word start or after certain consonants also rolls.\n'
              '• J (jota): Produces a guttural "h" sound from the throat, deeper than English "h".\n\n'
              'Key differences: B and V sound nearly identical (both like "b"). H is always silent.',
          vocabulary: [
            'la eñe (ñ)',
            'la doble ele (ll)',
            'la erre (rr)',
            'el sonido nasal (nasal sound)',
            'el sonido vibrante (trilled sound)',
            'gutural (guttural)',
            'silencioso (silent)',
          ],
          examples: [
            ExampleItem(
                spanish: 'año', pronunciation: 'AH-nyo', english: 'year (ñ = "ny" sound)'),
            ExampleItem(
                spanish: 'calle', pronunciation: 'KAH-yeh', english: 'street (ll = "y" sound)'),
            ExampleItem(
                spanish: 'perro', pronunciation: 'PEH-rroh', english: 'dog (rr = rolled)'),
            ExampleItem(
                spanish: 'hola', pronunciation: 'OH-lah', english: 'hello (h is silent)'),
            ExampleItem(
                spanish: 'jota', pronunciation: 'HOH-tah', english: 'letter j (guttural)'),
          ],
          practice: [
            PracticeItem(
              question: 'Which letter makes a nasal "ny" sound?',
              options: ['n', 'ñ', 'll', 'rr'],
              correctAnswer: 1,
              explanation: 'The letter "ñ" (eñe) makes the nasal "ny" sound, as in "español".',
            ),
            PracticeItem(
              question: 'What is the difference between R and RR?',
              options: ['No difference', 'R is a single tap; RR is trilled', 'R is silent; RR is pronounced', 'RR is louder'],
              correctAnswer: 1,
              explanation: 'A single "R" in the middle of a word is a quick tap, while "RR" is a trilled sound.',
            ),
            PracticeItem(
              question: 'How is the letter "H" pronounced in Spanish?',
              options: ['Like English "h"', 'Always completely silent', 'Like "j"', 'Like "k"'],
              correctAnswer: 1,
              explanation: 'The letter "H" is always completely silent in Spanish.',
            ),
          ],
        ),
        ContentSection(
          id: 'pronunciation_rules',
          title: 'Essential Pronunciation Rules',
          content:
              'Spanish follows predictable pronunciation patterns:\n\n'
              '1. G changes by vowel: Before E/I = "h" sound (gente); before A/O/U = "g" sound (gato)\n'
              '2. C changes by vowel: Before E/I = "s" sound (centro); otherwise = "k" sound (casa)\n'
              '3. Z always sounds like "s" in Latin America; "th" in parts of Spain\n'
              '4. QU (before E/I only) = "k" sound, U is silent (que, qui)\n'
              '5. J always sounds like guttural "h" (juego)\n'
              '6. V and B sound nearly identical (both like "b")\n'
              '7. GU before E/I = "g" sound with silent U (guerra, guitarra)\n'
              '8. X usually = "ks"; in some indigenous words = "h" (México)',
          vocabulary: [
            'la regla (rule)',
            'el sonido (sound)',
            'suave (soft)',
            'fuerte (strong)',
            'seguido de (followed by)',
            'la vocal (vowel)',
            'silencioso (silent)',
          ],
          examples: [
            ExampleItem(
                spanish: 'gato', pronunciation: 'GAH-toh', english: 'cat (g before a = "g")'),
            ExampleItem(
                spanish: 'gente', pronunciation: 'HEN-teh', english: 'people (g before e = "h")'),
            ExampleItem(
                spanish: 'casa', pronunciation: 'KAH-sah', english: 'house (c before a = "k")'),
            ExampleItem(
                spanish: 'centro', pronunciation: 'SEN-troh', english: 'center (c before e = "s")'),
            ExampleItem(
                spanish: 'guerra', pronunciation: 'GEH-rruh', english: 'war (gu before e = "g", u silent)'),
          ],
          practice: [
            PracticeItem(
              question: 'What sound does "G" make before the letter "E"?',
              options: ['Like "g" in "go"', 'Like "h" (guttural)', 'Like "j"', 'Silent'],
              correctAnswer: 1,
              explanation: 'Before "E" or "I", the letter "G" sounds like a guttural "h" (gente, gigante).',
            ),
            PracticeItem(
              question: 'How does "C" change pronunciation?',
              options: ['Always "k"', 'Always "s"', 'Before E/I = "s"; otherwise "k"', 'Always silent'],
              correctAnswer: 2,
              explanation: 'The letter "C" sounds like "s" before E and I, but like "k" before other vowels.',
            ),
            PracticeItem(
              question: 'When is "QU" used in Spanish?',
              options: ['Before all vowels', 'Before A and O only', 'Before E and I only', 'At word end'],
              correctAnswer: 2,
              explanation: 'QU is used exclusively before E and I to produce the "k" sound (que, qui).',
            ),
          ],
        ),
        ContentSection(
          id: 'stress_and_accents',
          title: 'Stress and Accent Marks',
          content:
              'Spanish stress follows predictable patterns:\n\n'
              '• Words ending in vowel, N, or S: stress the penultimate (second-to-last) syllable\n'
              '  Example: CAsA (house), HAble (speak)\n'
              '• Words ending in other consonants: stress the final syllable\n'
              '  Example: caMIÓN (truck), haBAL (talk)\n\n'
              'Accent marks (tildes: á é í ó ú) override these natural patterns or distinguish words:\n'
              '• sí (yes) vs si (if)\n'
              '• él (he/him) vs el (the)\n'
              '• tú (you) vs tu (your)\n'
              '• Interrogatives always have accents: dónde (where), qué (what), cuándo (when)',
          vocabulary: [
            'la acentuación (stress)',
            'la sílaba (syllable)',
            'la penúltima sílaba (penultimate syllable)',
            'la tilde (accent mark)',
            'la distinción (distinction)',
          ],
          examples: [
            ExampleItem(
                spanish: 'CAsA', pronunciation: 'KAH-sah', english: 'house (penultimate stress)'),
            ExampleItem(
                spanish: 'caMIÓN', pronunciation: 'kah-mee-OHN', english: 'truck (final syllable stress)'),
            ExampleItem(
                spanish: 'sí vs si', pronunciation: 'see vs see', english: '"yes" vs "if" - accent shows meaning'),
            ExampleItem(
                spanish: 'él vs el', pronunciation: 'ehl vs ehl', english: '"he/him" vs "the"'),
          ],
          practice: [
            PracticeItem(
              question: 'Which syllable is stressed in words ending with a vowel?',
              options: ['Final syllable', 'Penultimate (second-to-last) syllable', 'First syllable', 'Random'],
              correctAnswer: 1,
              explanation: 'Words ending in vowels, N, or S are typically stressed on the penultimate syllable.',
            ),
            PracticeItem(
              question: 'What does the accent mark on "tú" distinguish?',
              options: ['tu (your)', 'te (you object)', 'tal (such)', 'todo (all)'],
              correctAnswer: 0,
              explanation: 'The accent distinguishes "tú" (you - pronoun) from "tu" (your - possessive).',
            ),
          ],
        ),
        ContentSection(
          id: 'practical_tips',
          title: 'Pronunciation Practice Tips',
          content:
              'Master Spanish pronunciation with these strategies:\n\n'
              '1. MOUTH POSITION: Spanish vowels require a more open, relaxed mouth than English. Practice exaggerating sounds initially.\n\n'
              '2. RECORD YOURSELF: Compare your pronunciation with native speakers to identify areas for improvement.\n\n'
              '3. SHADOWING: Listen to native speakers and simultaneously repeat what they say, mimicking intonation and rhythm.\n\n'
              '4. TONGUE EXERCISES: Practice the rolled R by making "brrrr" sounds or repeating "cero" (zero) rapidly.\n\n'
              '5. MINIMAL PAIRS: Practice word pairs that differ by one sound:\n'
              '   • caro (expensive) vs carro (car)\n'
              '   • pero (but) vs perro (dog)\n\n'
              '6. TONGUE TWISTERS (trabalenguas): "Tres tristes tigres tragaban trigo"\n\n'
              '7. IMMERSION: Watch Spanish movies, listen to music, and expose yourself to natural speech patterns.',
          vocabulary: [
            'la práctica (practice)',
            'la boca (mouth)',
            'la lengua (tongue)',
            'la repetición (repetition)',
            'la entonación (intonation)',
            'el ritmo (rhythm)',
            'trabajalengas (tongue twisters)',
          ],
          examples: [
            ExampleItem(
                spanish: 'caro vs carro',
                pronunciation: 'KAH-roh vs KAH-rroh',
                english: 'expensive vs car - practice R difference'),
            ExampleItem(
                spanish: 'pero vs perro',
                pronunciation: 'PEH-roh vs PEH-rroh',
                english: 'but vs dog - minimal pair'),
            ExampleItem(
                spanish: 'Tres tristes tigres',
                pronunciation: 'Tres TRIS-tes TI-gres',
                english: 'Tongue twister: Three sad tigers'),
          ],
          practice: [
            PracticeItem(
              question: 'What is "shadowing" in pronunciation practice?',
              options: ['Listening to music', 'Simultaneously repeating native speakers', 'Writing down what you hear', 'Reading silently'],
              correctAnswer: 1,
              explanation: 'Shadowing means listening and repeating simultaneously, mimicking intonation and rhythm.',
            ),
            PracticeItem(
              question: 'What are "trabalenguas"?',
              options: ['Spanish verbs', 'Tongue twisters for pronunciation practice', 'Dialects', 'Classical poems'],
              correctAnswer: 1,
              explanation: 'Trabalenguas are tongue twisters designed to practice difficult sound combinations.',
            ),
          ],
        ),
      ],
    );
  }
  
  // Topic 2: Spanish Numbers 
  static TopicContent _getSpanishNumbersTopic() {
    return TopicContent(
      id: 'spanish_numbers',
      title: 'Spanish Numbers',
      description: 'Learn counting and numbers in Spanish',
      color: Colors.orange,
      icon: Icons.calculate,
      sections: [
        ContentSection(
          id: 'numbers_0_20',
          title: 'Numbers 0-20',
          content:
              'Spanish numbers 0-15 must be memorized as they are unique. Numbers 16-19 follow a pattern (dieciséis = diez y seis = ten and six). Unlike English, Spanish numbers 21-29 are written as one word (veintiuno, veintidós). From 31 onwards, numbers are written as three words (treinta y uno = thirty and one).',
          vocabulary: [
            'el número (number)',
            'contar (to count)',
            'cero (zero)',
            'uno (one)',
            'la cantidad (quantity)'
          ],
          examples: [
            ExampleItem(
                spanish: 'cero', pronunciation: 'SEH-roh', english: '0'),
            ExampleItem(spanish: 'uno', pronunciation: 'OO-noh', english: '1'),
            ExampleItem(spanish: 'dos', pronunciation: 'dohs', english: '2'),
            ExampleItem(spanish: 'tres', pronunciation: 'trehs', english: '3'),
            ExampleItem(
                spanish: 'cuatro', pronunciation: 'KWAH-troh', english: '4'),
            ExampleItem(
                spanish: 'cinco', pronunciation: 'SEEN-koh', english: '5'),
            ExampleItem(spanish: 'seis', pronunciation: 'says', english: '6'),
            ExampleItem(
                spanish: 'siete', pronunciation: 'SYEH-teh', english: '7'),
            ExampleItem(
                spanish: 'ocho', pronunciation: 'OH-choh', english: '8'),
            ExampleItem(
                spanish: 'nueve', pronunciation: 'NWEH-veh', english: '9'),
            ExampleItem(spanish: 'diez', pronunciation: 'dyehs', english: '10'),
            ExampleItem(
                spanish: 'veinte', pronunciation: 'VAYN-teh', english: '20'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "7" in Spanish?',
              options: ['seis', 'siete', 'ocho', 'nueve'],
              correctAnswer: 1,
              explanation:
                  'Siete (pronounced SYEH-teh) means seven in Spanish.',
            ),
          ],
        ),
        ContentSection(
          id: 'numbers_21_100',
          title: 'Numbers 21-100',
          content:
              'Numbers 21-29 are one word: veintiuno (21), veintidós (22), etc. From 30 onwards: treinta (30), cuarenta (40), cincuenta (50), sesenta (60), setenta (70), ochenta (80), noventa (90). For numbers in between, use "y" (and): treinta y uno (31), cuarenta y cinco (45). One hundred is "cien" alone or "ciento" before other numbers.',
          vocabulary: [
            'treinta (thirty)',
            'cuarenta (forty)',
            'cincuenta (fifty)',
            'sesenta (sixty)',
            'setenta (seventy)',
            'ochenta (eighty)',
            'noventa (ninety)',
            'cien/ciento (one hundred)'
          ],
          examples: [
            ExampleItem(
                spanish: 'veintiuno',
                pronunciation: 'vayn-tee-OO-noh',
                english: '21'),
            ExampleItem(
                spanish: 'treinta', pronunciation: 'TRAYN-tah', english: '30'),
            ExampleItem(
                spanish: 'cuarenta y cinco',
                pronunciation: 'kwa-REN-tah ee SEEN-koh',
                english: '45'),
            ExampleItem(
                spanish: 'sesenta y ocho',
                pronunciation: 'seh-SEN-tah ee OH-choh',
                english: '68'),
            ExampleItem(
                spanish: 'noventa y nueve',
                pronunciation: 'noh-VEN-tah ee NWEH-veh',
                english: '99'),
            ExampleItem(
                spanish: 'cien', pronunciation: 'syehn', english: '100'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "55" in Spanish?',
              options: [
                'cinco y cinco',
                'cincuenta y cinco',
                'sesenta y cinco',
                'cuarenta y cinco'
              ],
              correctAnswer: 1,
              explanation:
                  'Cincuenta y cinco (50 + 5) means 55 in Spanish. Use "y" to connect tens and ones.',
            ),
          ],
        ),
        ContentSection(
          id: 'large_numbers',
          title: 'Large Numbers (100-1000+)',
          content:
              'Large numbers: ciento (100+), doscientos (200), trescientos (300), cuatrocientos (400), quinientos (500), seiscientos (600), setecientos (700), ochocientos (800), novecientos (900), mil (1,000). Note: cien is used alone, ciento before other numbers. Hundreds agree in gender: doscientas mujeres (200 women).',
          vocabulary: [
            'cien/ciento (hundred)',
            'doscientos (two hundred)',
            'quinientos (five hundred)',
            'mil (thousand)',
            'un millón (one million)'
          ],
          examples: [
            ExampleItem(
                spanish: 'cien',
                pronunciation: 'syehn',
                english: '100 (alone)'),
            ExampleItem(
                spanish: 'ciento diez',
                pronunciation: 'SYEHN-toh dyehs',
                english: '110'),
            ExampleItem(
                spanish: 'doscientos',
                pronunciation: 'dohs-SYEHN-tohs',
                english: '200'),
            ExampleItem(
                spanish: 'quinientos treinta',
                pronunciation: 'kee-NYEHN-tohs TRAYN-tah',
                english: '530'),
            ExampleItem(
                spanish: 'mil', pronunciation: 'meel', english: '1,000'),
            ExampleItem(
                spanish: 'dos mil veinticinco',
                pronunciation: 'dohs meel vayn-tee-SEEN-koh',
                english: '2,025'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "500" in Spanish?',
              options: [
                'cinco cientos',
                'quinientos',
                'cinco mil',
                'cincuenta'
              ],
              correctAnswer: 1,
              explanation: 'Quinientos means 500 in Spanish.',
            ),
          ],
        ),
        ContentSection(
          id: 'numbers_age_phone',
          title: 'Numbers for Age and Phone Numbers',
          content:
              'To tell age: "Tengo [number] años" (I have [number] years). To ask age: "¿Cuántos años tienes?" (informal) or "¿Cuántos años tiene usted?" (formal). Phone numbers are stated digit by digit in Spanish. Addresses use ordinal numbers for floors: primer piso (first floor), segundo piso (second floor).',
          vocabulary: [
            'la edad (age)',
            'tener (to have)',
            'años (years)',
            '¿Cuántos años? (How old?)',
            'el teléfono (telephone)',
            'el número de teléfono (phone number)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Tengo veinticinco años.',
                pronunciation: 'TEN-goh vayn-tee-SEEN-koh AH-nyohs',
                english: 'I am 25 years old.'),
            ExampleItem(
                spanish: '¿Cuántos años tienes?',
                pronunciation: 'KWAN-tohs AH-nyohs TYEH-nehs',
                english: 'How old are you? (informal)'),
            ExampleItem(
                spanish: 'Mi número es cinco-cinco-cinco-uno-dos-tres-cuatro.',
                pronunciation:
                    'mee NOO-meh-roh ehs SEEN-koh SEEN-koh SEEN-koh...',
                english: 'My number is 555-1234.'),
            ExampleItem(
                spanish: 'Vivo en el tercer piso.',
                pronunciation: 'VEE-voh en el tehr-SEHR PEE-soh',
                english: 'I live on the third floor.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "I am 30 years old" in Spanish?',
              options: [
                'Soy treinta años',
                'Tengo treinta años',
                'Estoy treinta años',
                'Tiene treinta años'
              ],
              correctAnswer: 1,
              explanation:
                  'Use "Tengo" (I have) + number + "años" to express age in Spanish.',
            ),
          ],
        ),
        ContentSection(
          id: 'ordinal_numbers',
          title: 'Ordinal Numbers (First, Second, Third...)',
          content:
              'Ordinal numbers indicate position or order. First ten: primero (1st), segundo (2nd), tercero (3rd), cuarto (4th), quinto (5th), sexto (6th), séptimo (7th), octavo (8th), noveno (9th), décimo (10th). Primero and tercero drop the "o" before masculine singular nouns: primer lugar (first place), tercer piso (third floor). Ordinals agree in gender and number: primera clase (first class), segundas oportunidades (second chances).',
          vocabulary: [
            'primero/a (first)',
            'segundo/a (second)',
            'tercero/a (third)',
            'último/a (last)',
            'el lugar (place)',
            'la posición (position)',
            'el orden (order)',
            'la fila (row/line)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Es mi primer día.',
                pronunciation: 'ehs mee pree-MEHR DEE-ah',
                english: 'It\'s my first day.'),
            ExampleItem(
                spanish: 'Vivo en el segundo piso.',
                pronunciation: 'VEE-voh en el seh-GOON-doh PEE-soh',
                english: 'I live on the second floor.'),
            ExampleItem(
                spanish: 'Es la tercera vez.',
                pronunciation: 'ehs lah tehr-SEH-rah vehs',
                english: 'It\'s the third time.'),
            ExampleItem(
                spanish: 'Llegué en quinto lugar.',
                pronunciation: 'yeh-GEH en KEEN-toh loo-GAR',
                english: 'I arrived in fifth place.'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the correct form before a masculine noun: "mi ___ trabajo"?',
              options: ['primero', 'primer', 'primera', 'prime'],
              correctAnswer: 1,
              explanation:
                  'Primero becomes "primer" before masculine singular nouns: mi primer trabajo.',
            ),
          ],
        ),
        ContentSection(
          id: 'money_prices',
          title: 'Money, Prices, and Currency',
          content:
              'Spanish uses different currencies: euro , dólar , peso . To talk about prices: "¿Cuánto cuesta?" (How much does it cost?), "Cuesta [number] euros/dólares/pesos" (It costs X). Use "costar" (to cost) for items. For exact amounts, say: "Son diez euros con cincuenta céntimos" (It\'s 10 euros and 50 cents). In conversation, decimals use "con" or "coma": 5,50€ = "cinco con cincuenta" or "cinco coma cincuenta".',
          vocabulary: [
            'el dinero (money)',
            'el precio (price)',
            'costar (to cost)',
            '¿Cuánto cuesta? (How much?)',
            'caro/a (expensive)',
            'barato/a (cheap)',
            'el cambio (change/exchange)',
            'pagar (to pay)',
            'el euro (euro)',
            'el dólar (dollar)',
            'el peso (peso)',
            'el céntimo (cent)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Cuánto cuesta este libro?',
                pronunciation: 'KWAN-toh KWES-tah EHS-teh LEE-broh',
                english: 'How much does this book cost?'),
            ExampleItem(
                spanish: 'Cuesta veinte euros.',
                pronunciation: 'KWES-tah VAYN-teh EH-oo-rohs',
                english: 'It costs twenty euros.'),
            ExampleItem(
                spanish: 'Son quince dólares con cincuenta.',
                pronunciation: 'sohn KEEN-seh DOH-lah-rehs kon seen-KWEN-tah',
                english: 'It\'s fifteen dollars and fifty cents.'),
            ExampleItem(
                spanish: 'Es muy caro.',
                pronunciation: 'ehs mwee KAH-roh',
                english: 'It\'s very expensive.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you ask "How much does it cost?" in Spanish?',
              options: [
                '¿Cuánto es?',
                '¿Cuánto cuesta?',
                '¿Qué precio?',
                '¿Cómo cuesta?'
              ],
              correctAnswer: 1,
              explanation:
                  '¿Cuánto cuesta? is the standard way to ask about price.',
            ),
          ],
        ),
        ContentSection(
          id: 'time_hours',
          title: 'Numbers for Telling Time',
          content:
              'Time uses numbers with specific patterns. "¿Qué hora es?" (What time is it?). Use "Es la" for 1:00, "Son las" for all other hours. "Es la una" (It\'s 1:00), "Son las tres" (It\'s 3:00). Add minutes: "Son las tres y diez" (3:10), "Son las tres y media" (3:30), "Son las tres y cuarto" (3:15). For "to the hour": "Son las tres menos diez" (2:50/10 to 3). Use "de la mañana" (AM), "de la tarde" (afternoon/early evening), "de la noche" (night).',
          vocabulary: [
            'la hora (hour/time)',
            '¿Qué hora es? (What time is it?)',
            'y (and/past)',
            'menos (less/to)',
            'media (half)',
            'cuarto (quarter)',
            'de la mañana (in the morning)',
            'de la tarde (in the afternoon)',
            'de la noche (at night)',
            'en punto (o\'clock/sharp)',
            'mediodía (noon)',
            'medianoche (midnight)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Qué hora es?',
                pronunciation: 'keh OH-rah ehs',
                english: 'What time is it?'),
            ExampleItem(
                spanish: 'Es la una.',
                pronunciation: 'ehs lah OO-nah',
                english: 'It\'s one o\'clock.'),
            ExampleItem(
                spanish: 'Son las cinco y media.',
                pronunciation: 'sohn lahs SEEN-koh ee MEH-dyah',
                english: 'It\'s 5:30 (half past five).'),
            ExampleItem(
                spanish: 'Son las siete menos cuarto.',
                pronunciation: 'sohn lahs SYEH-teh MEH-nohs KWAR-toh',
                english: 'It\'s 6:45 (quarter to seven).'),
            ExampleItem(
                spanish: 'Son las diez de la noche.',
                pronunciation: 'sohn lahs dyehs deh lah NOH-cheh',
                english: 'It\'s 10:00 at night (10 PM).'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "It\'s 3:15" in Spanish?',
              options: [
                'Es las tres y quince',
                'Son las tres y cuarto',
                'Es la tres y quince',
                'Son la tres y cuarto'
              ],
              correctAnswer: 1,
              explanation:
                  'Use "Son las tres y cuarto" for 3:15. "Cuarto" means quarter.',
            ),
          ],
        ),
        ContentSection(
          id: 'dates_years',
          title: 'Dates, Years, and Centuries',
          content:
              'Dates follow the pattern: day + de + month + de + year. "Hoy es el 15 de mayo de 2025" (Today is May 15, 2025). Use cardinal numbers for dates except "primero" (1st): "el primero de enero" (January 1st), but "el dos de enero" (January 2nd). Years are said as full numbers: 2025 = "dos mil veinticinco". For centuries, use ordinal numbers: "el siglo XXI" = "el siglo veintiuno" (the 21st century).',
          vocabulary: [
            'la fecha (date)',
            'el año (year)',
            'el mes (month)',
            'el día (day)',
            'el siglo (century)',
            'hoy (today)',
            'ayer (yesterday)',
            'mañana (tomorrow)',
            'la década (decade)',
            'el milenio (millennium)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Cuál es la fecha de hoy?',
                pronunciation: 'kwahl ehs lah FEH-chah deh oy',
                english: 'What is today\'s date?'),
            ExampleItem(
                spanish: 'Hoy es el veintiuno de noviembre.',
                pronunciation: 'oy ehs el vayn-tee-OO-noh deh noh-VYEHM-breh',
                english: 'Today is November 21st.'),
            ExampleItem(
                spanish: 'Nací el primero de enero de mil novecientos noventa.',
                pronunciation: 'nah-SEE el pree-MEH-roh deh eh-NEH-roh',
                english: 'I was born on January 1, 1990.'),
            ExampleItem(
                spanish: 'Estamos en el siglo veintiuno.',
                pronunciation: 'ehs-TAH-mohs en el SEE-gloh vayn-tee-OO-noh',
                english: 'We are in the 21st century.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you write "December 25, 2024" in Spanish?',
              options: [
                'el 25 diciembre 2024',
                'el veinticinco de diciembre de dos mil veinticuatro',
                '25/12/2024',
                'diciembre 25 de 2024'
              ],
              correctAnswer: 1,
              explanation:
                  'The proper format is: el + number + de + month + de + year.',
            ),
          ],
        ),
        ContentSection(
          id: 'math_operations',
          title: 'Mathematical Operations',
          content:
              'Basic math in Spanish: "más" (plus/addition), "menos" (minus/subtraction), "por" (times/multiplication), "entre/dividido por" (divided by). "Dos más dos son cuatro" (2+2=4). "Diez menos tres son siete" (10-3=7). "Cinco por cinco son veinticinco" (5×5=25). "Veinte entre cuatro son cinco" (20÷4=5). Use "es" or "son" for "equals". For fractions: "un medio" (1/2), "un tercio" (1/3), "un cuarto" (1/4). Percentages: "por ciento" - "cincuenta por ciento" (50%).',
          vocabulary: [
            'más (plus)',
            'menos (minus)',
            'por (times)',
            'entre/dividido por (divided by)',
            'igual a (equals)',
            'la suma (sum)',
            'la resta (subtraction)',
            'la multiplicación (multiplication)',
            'la división (division)',
            'el porcentaje (percentage)',
            'la fracción (fraction)',
            'el número par (even number)',
            'el número impar (odd number)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Tres más cuatro son siete.',
                pronunciation: 'trehs mahs KWAH-troh sohn SYEH-teh',
                english: 'Three plus four equals seven.'),
            ExampleItem(
                spanish: 'Diez menos seis son cuatro.',
                pronunciation: 'dyehs MEH-nohs says sohn KWAH-troh',
                english: 'Ten minus six equals four.'),
            ExampleItem(
                spanish: 'Ocho por dos son dieciséis.',
                pronunciation: 'OH-choh por dohs sohn dyeh-see-SAYS',
                english: 'Eight times two equals sixteen.'),
            ExampleItem(
                spanish: 'El cincuenta por ciento.',
                pronunciation: 'el seen-KWEN-tah por SYEHN-toh',
                english: 'Fifty percent.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "6 × 7 = 42" in Spanish?',
              options: [
                'Seis y siete es cuarenta y dos',
                'Seis por siete son cuarenta y dos',
                'Seis más siete son cuarenta y dos',
                'Seis entre siete son cuarenta y dos'
              ],
              correctAnswer: 1,
              explanation:
                  'Use "por" for multiplication: Seis por siete son cuarenta y dos.',
            ),
          ],
        ),
        ContentSection(
          id: 'quantities_measurements',
          title: 'Quantities and Measurements',
          content:
              'Express quantities and measurements: "un kilo de" (a kilogram of), "medio kilo" (half a kilo), "un litro de" (a liter of), "una docena de" (a dozen of), "cien gramos" (100 grams). For approximations: "unos/unas" (about/some), "más o menos" (more or less), "aproximadamente" (approximately). Distances: "kilómetros" (kilometers), "metros" (meters), "centímetros" (centimeters). Temperature: "grados" (degrees) - "veinte grados" (20 degrees).',
          vocabulary: [
            'el kilo/kilogramo (kilogram)',
            'el gramo (gram)',
            'el litro (liter)',
            'el metro (meter)',
            'el centímetro (centimeter)',
            'el kilómetro (kilometer)',
            'la docena (dozen)',
            'medio/a (half)',
            'doble (double)',
            'triple (triple)',
            'unos/unas (about/some)',
            'aproximadamente (approximately)',
            'exactamente (exactly)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Necesito medio kilo de tomates.',
                pronunciation: 'neh-seh-SEE-toh MEH-dyoh KEE-loh',
                english: 'I need half a kilo of tomatoes.'),
            ExampleItem(
                spanish: 'Cuesta cinco euros el kilo.',
                pronunciation: 'KWES-tah SEEN-koh EH-oo-rohs el KEE-loh',
                english: 'It costs five euros per kilo.'),
            ExampleItem(
                spanish: 'Vivo a tres kilómetros de aquí.',
                pronunciation: 'VEE-voh ah trehs kee-LOH-meh-trohs',
                english: 'I live three kilometers from here.'),
            ExampleItem(
                spanish: 'Hay unos veinte estudiantes.',
                pronunciation: 'eye OO-nohs VAYN-teh ehs-too-DYAN-tehs',
                english: 'There are about twenty students.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "approximately 100 people"?',
              options: [
                'cien personas exactas',
                'unas cien personas',
                'ciento personas',
                'los cien personas'
              ],
              correctAnswer: 1,
              explanation:
                  'Use "unas" (or "unos") before a number to indicate "approximately".',
            ),
          ],
        ),
      ],
    );
  }

  // Topic 3: Days of the Week 
  static TopicContent _getDaysWeekTopic() {
    return TopicContent(
      id: 'days_week',
      title: 'Days of the Week',
      description: 'Learn the days of the week in Spanish',
      color: Colors.green,
      icon: Icons.calendar_view_week,
      sections: [
        ContentSection(
          id: 'weekdays',
          title: 'Los Días de la Semana',
          content:
              'Spanish days of the week: lunes (Monday), martes (Tuesday), miércoles (Wednesday), jueves (Thursday), viernes (Friday), sábado (Saturday), domingo (Sunday). Unlike English, Spanish days are NOT capitalized unless at the beginning of a sentence. All days except sábado and domingo are masculine. Use "el" for specific days.',
          vocabulary: [
            'el día (day)',
            'la semana (week)',
            'hoy (today)',
            'mañana (tomorrow)',
            'ayer (yesterday)',
            'el fin de semana (weekend)'
          ],
          examples: [
            ExampleItem(
                spanish: 'lunes', pronunciation: 'LOO-nehs', english: 'Monday'),
            ExampleItem(
                spanish: 'martes',
                pronunciation: 'MAR-tehs',
                english: 'Tuesday'),
            ExampleItem(
                spanish: 'miércoles',
                pronunciation: 'MYEHR-koh-lehs',
                english: 'Wednesday'),
            ExampleItem(
                spanish: 'jueves',
                pronunciation: 'HWEH-vehs',
                english: 'Thursday'),
            ExampleItem(
                spanish: 'viernes',
                pronunciation: 'VYEHR-nehs',
                english: 'Friday'),
            ExampleItem(
                spanish: 'sábado',
                pronunciation: 'SAH-bah-doh',
                english: 'Saturday'),
            ExampleItem(
                spanish: 'domingo',
                pronunciation: 'doh-MEEN-goh',
                english: 'Sunday'),
          ],
          practice: [
            PracticeItem(
              question: 'Which day is "miércoles"?',
              options: ['Tuesday', 'Wednesday', 'Thursday', 'Friday'],
              correctAnswer: 1,
              explanation: 'Miércoles is Wednesday in Spanish.',
            ),
          ],
        ),
        ContentSection(
          id: 'using_days',
          title: 'Using Days in Sentences',
          content:
              'To say "on Monday" use "el lunes" (specific day) or "los lunes" (every Monday). "Hoy es lunes" = Today is Monday. Unlike English, no preposition is needed for days. "Trabajo el sábado" = I work on Saturday. "Trabajo los sábados" = I work on Saturdays. Days take masculine article "el/los".',
          vocabulary: [
            'el (the - masculine singular)',
            'los (the - masculine plural)',
            'cada (each)',
            'todos (every)',
            'este (this)',
            'próximo (next)',
            'pasado (last)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Hoy es lunes.',
                pronunciation: 'oy ehs LOO-nehs',
                english: 'Today is Monday.'),
            ExampleItem(
                spanish: 'Trabajo el viernes.',
                pronunciation: 'trah-BAH-hoh el VYEHR-nehs',
                english: 'I work on Friday.'),
            ExampleItem(
                spanish: 'Voy al cine los sábados.',
                pronunciation: 'voy ahl SEE-neh lohs SAH-bah-dohs',
                english: 'I go to the movies on Saturdays.'),
            ExampleItem(
                spanish: 'El próximo martes.',
                pronunciation: 'el PROHK-see-moh MAR-tehs',
                english: 'Next Tuesday.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "I study every Tuesday"?',
              options: [
                'Estudio martes',
                'Estudio el martes',
                'Estudio los martes',
                'Estudio en martes'
              ],
              correctAnswer: 2,
              explanation:
                  'Use "los + day" to express repeated actions on that day: "Estudio los martes".',
            ),
          ],
        ),
        ContentSection(
          id: 'etymology_days',
          title: 'Etymology and Origins',
          content:
              'Spanish days derive from Latin and Roman mythology. Lunes comes from "Luna" (Moon), martes from "Marte" (Mars), miércoles from "Mercurio" (Mercury), jueves from "Júpiter" (Jupiter), viernes from "Venus" (Venus). Sábado comes from Hebrew "Shabbat" (Sabbath), and domingo from Latin "Dominus" (Lord). Understanding these origins helps with memory and reveals cultural connections between languages.',
          vocabulary: [
            'la luna (moon)',
            'el dios (god)',
            'la diosa (goddess)',
            'el planeta (planet)',
            'la mitología (mythology)',
            'el origen (origin)',
            'antiguo/a (ancient)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Lunes es el día de la Luna.',
                pronunciation: 'LOO-nehs ehs el DEE-ah deh lah LOO-nah',
                english: 'Monday is the day of the Moon.'),
            ExampleItem(
                spanish: 'Martes viene de Marte, el dios de la guerra.',
                pronunciation: 'MAR-tehs VYEH-neh deh MAR-teh',
                english: 'Tuesday comes from Mars, the god of war.'),
            ExampleItem(
                spanish: 'Domingo significa "día del Señor".',
                pronunciation: 'doh-MEEN-goh sig-nee-fee-KAH',
                english: 'Sunday means "day of the Lord".'),
          ],
          practice: [
            PracticeItem(
              question: 'Which day is named after Venus?',
              options: ['martes', 'miércoles', 'jueves', 'viernes'],
              correctAnswer: 3,
              explanation: 'Viernes comes from Venus, the Roman goddess of love.',
            ),
          ],
        ),
        ContentSection(
          id: 'time_expressions',
          title: 'Time Expressions with Days',
          content:
              'Combine days with time expressions for natural Spanish. "Ayer fue martes" (Yesterday was Tuesday), "Mañana es jueves" (Tomorrow is Thursday), "Pasado mañana" (day after tomorrow), "Anteayer" (day before yesterday). Use "dentro de" for future: "dentro de dos días" (in two days). "Hace tres días" = three days ago. These expressions are essential for daily conversation.',
          vocabulary: [
            'pasado mañana (day after tomorrow)',
            'anteayer (day before yesterday)',
            'dentro de (within/in)',
            'hace (ago)',
            'fue (was)',
            'será (will be)',
            'era (was/used to be)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Ayer fue domingo.',
                pronunciation: 'ah-YEHR fweh doh-MEEN-goh',
                english: 'Yesterday was Sunday.'),
            ExampleItem(
                spanish: 'Mañana será miércoles.',
                pronunciation: 'mah-NYAH-nah seh-RAH myehr-KOH-lehs',
                english: 'Tomorrow will be Wednesday.'),
            ExampleItem(
                spanish: 'Pasado mañana tengo examen.',
                pronunciation: 'pah-SAH-doh mah-NYAH-nah TEHN-goh',
                english: 'The day after tomorrow I have an exam.'),
            ExampleItem(
                spanish: 'Hace dos días era lunes.',
                pronunciation: 'AH-seh dohs DEE-ahs EH-rah LOO-nehs',
                english: 'Two days ago it was Monday.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "the day after tomorrow"?',
              options: ['mañana', 'pasado mañana', 'ayer', 'anteayer'],
              correctAnswer: 1,
              explanation: 'Pasado mañana means "the day after tomorrow".',
            ),
          ],
        ),
        ContentSection(
          id: 'schedule_routines',
          title: 'Schedules and Weekly Routines',
          content:
              'Describe your weekly routine using days. "De lunes a viernes" (from Monday to Friday), "Entre semana" (during the week/weekdays), "El fin de semana" (the weekend). Use "por la mañana/tarde/noche" to specify time of day. "Los lunes por la mañana voy al gimnasio" = On Monday mornings I go to the gym. This structure is key for discussing work, school, and activities.',
          vocabulary: [
            'de... a... (from... to...)',
            'entre semana (weekdays)',
            'el horario (schedule)',
            'la rutina (routine)',
            'por la mañana (in the morning)',
            'por la tarde (in the afternoon)',
            'por la noche (at night)',
            'temprano (early)',
            'tarde (late)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Trabajo de lunes a viernes.',
                pronunciation: 'trah-BAH-hoh deh LOO-nehs ah VYEHR-nehs',
                english: 'I work from Monday to Friday.'),
            ExampleItem(
                spanish: 'Los miércoles tengo clase de español.',
                pronunciation: 'lohs myehr-KOH-lehs TEHN-goh KLAH-seh',
                english: 'On Wednesdays I have Spanish class.'),
            ExampleItem(
                spanish: 'El sábado por la noche salgo con amigos.',
                pronunciation: 'el SAH-bah-doh por lah NOH-cheh',
                english: 'On Saturday night I go out with friends.'),
            ExampleItem(
                spanish: 'Entre semana me levanto temprano.',
                pronunciation: 'EHN-treh seh-MAH-nah meh leh-VAHN-toh',
                english: 'During the week I wake up early.'),
          ],
          practice: [
            PracticeItem(
              question: 'What does "entre semana" mean?',
              options: ['weekend', 'weekdays', 'every week', 'next week'],
              correctAnswer: 1,
              explanation: 'Entre semana refers to weekdays (Monday to Friday).',
            ),
          ],
        ),
        ContentSection(
          id: 'appointments_plans',
          title: 'Making Plans and Appointments',
          content:
              'Use days to schedule appointments and make plans. "¿Estás libre el jueves?" (Are you free on Thursday?), "Tengo cita el martes" (I have an appointment on Tuesday), "¿Nos vemos el viernes?" (Shall we meet on Friday?). "Este/próximo/pasado" specify which week. "Este viernes" = this Friday, "El viernes pasado" = last Friday. These phrases are crucial for social and professional interactions.',
          vocabulary: [
            'la cita (appointment/date)',
            'libre (free/available)',
            'ocupado/a (busy)',
            'reunirse (to meet)',
            'quedar (to arrange to meet)',
            'cancelar (to cancel)',
            'confirmar (to confirm)',
            'posponer (to postpone)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Estás libre el martes?',
                pronunciation: 'ehs-TAHS LEE-breh el MAR-tehs',
                english: 'Are you free on Tuesday?'),
            ExampleItem(
                spanish: 'Tengo una cita con el doctor el jueves.',
                pronunciation: 'TEHN-goh OO-nah SEE-tah',
                english: 'I have an appointment with the doctor on Thursday.'),
            ExampleItem(
                spanish: '¿Quedamos el sábado?',
                pronunciation: 'keh-DAH-mohs el SAH-bah-doh',
                english: 'Shall we meet on Saturday?'),
            ExampleItem(
                spanish: 'Lo siento, estoy ocupado el miércoles.',
                pronunciation: 'loh SYEHN-toh ehs-TOY oh-koo-PAH-doh',
                english: 'Sorry, I\'m busy on Wednesday.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you ask if someone is free on Friday?',
              options: [
                '¿Tienes viernes?',
                '¿Estás libre el viernes?',
                '¿Hay viernes?',
                '¿Quieres viernes?'
              ],
              correctAnswer: 1,
              explanation: '¿Estás libre el viernes? means "Are you free on Friday?"',
            ),
          ],
        ),
        ContentSection(
          id: 'cultural_notes',
          title: 'Cultural Notes about Days',
          content:
              'In Spanish-speaking countries, Monday is considered the first day of the week (unlike Sunday in some calendars). "Martes 13" is considered unlucky (not Friday 13th). Many businesses close on Sundays or have reduced hours. "La siesta" traditionally happens on weekday afternoons. Weekend social life often extends to Sunday lunch with family. Understanding these cultural practices enriches your language learning and cultural competence.',
          vocabulary: [
            'la tradición (tradition)',
            'la costumbre (custom)',
            'cerrado/a (closed)',
            'abierto/a (open)',
            'la siesta (afternoon nap/rest)',
            'el almuerzo (lunch)',
            'la comida familiar (family meal)',
            'de mala suerte (unlucky)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Los domingos comemos en familia.',
                pronunciation: 'lohs doh-MEEN-gohs koh-MEH-mohs',
                english: 'On Sundays we eat with family.'),
            ExampleItem(
                spanish: 'Muchas tiendas están cerradas el domingo.',
                pronunciation: 'MOO-chahs TYEHN-dahs ehs-TAHN seh-RRAH-dahs',
                english: 'Many stores are closed on Sunday.'),
            ExampleItem(
                spanish: 'Martes 13 es de mala suerte.',
                pronunciation: 'MAR-tehs TREH-seh ehs deh MAH-lah SWEHR-teh',
                english: 'Tuesday the 13th is unlucky.'),
            ExampleItem(
                spanish: 'La semana empieza el lunes.',
                pronunciation: 'lah seh-MAH-nah ehm-PYEH-sah',
                english: 'The week starts on Monday.'),
          ],
          practice: [
            PracticeItem(
              question: 'In Spanish culture, which day is considered unlucky with the 13th?',
              options: ['viernes', 'lunes', 'martes', 'miércoles'],
              correctAnswer: 2,
              explanation: 'In Spanish-speaking countries, Tuesday the 13th (martes 13) is considered unlucky, not Friday the 13th.',
            ),
          ],
        ),
        ContentSection(
          id: 'advanced_expressions',
          title: 'Advanced Day Expressions',
          content:
              'Master advanced expressions: "Un día sí y otro no" (every other day), "Día tras día" (day after day), "Al día siguiente" (the next day), "Cada dos días" (every two days), "Un martes cualquiera" (any Tuesday/just another Tuesday). "De la noche a la mañana" (overnight/suddenly). These idiomatic expressions make your Spanish sound more natural and native-like.',
          vocabulary: [
            'cualquiera (any)',
            'siguiente (next/following)',
            'anterior (previous)',
            'cada dos (every two)',
            'alterno/a (alternating)',
            'consecutivo/a (consecutive)',
            'tras (after)',
            'de repente (suddenly)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Voy al gimnasio un día sí y otro no.',
                pronunciation: 'voy ahl heem-NAH-syoh oon DEE-ah see',
                english: 'I go to the gym every other day.'),
            ExampleItem(
                spanish: 'Día tras día estudia español.',
                pronunciation: 'DEE-ah trahs DEE-ah ehs-TOO-dyah',
                english: 'Day after day he/she studies Spanish.'),
            ExampleItem(
                spanish: 'Al día siguiente me sentía mejor.',
                pronunciation: 'ahl DEE-ah see-GYEHN-teh meh sehn-TEE-ah',
                english: 'The next day I felt better.'),
            ExampleItem(
                spanish: 'Se hizo famoso de la noche a la mañana.',
                pronunciation: 'seh EE-soh fah-MOH-soh deh lah NOH-cheh',
                english: 'He became famous overnight.'),
          ],
          practice: [
            PracticeItem(
              question: 'What does "un día sí y otro no" mean?',
              options: [
                'every day',
                'every other day',
                'never',
                'once a week'
              ],
              correctAnswer: 1,
              explanation: '"Un día sí y otro no" literally means "one day yes and another no" - every other day.',
            ),
          ],
        ),
      ],
    );
  }

  // Topic 4: Months of the Year 
  static TopicContent _getMonthsYearTopic() {
    return TopicContent(
      id: 'months_year',
      title: 'Months of the Year',
      description: 'Master Spanish months and seasons',
      color: Colors.indigo,
      icon: Icons.calendar_month,
      sections: [
        ContentSection(
          id: 'months',
          title: 'Los Meses del Año',
          content:
              'Spanish months are: enero (January), febrero (February), marzo (March), abril (April), mayo (May), junio (June), julio (July), agosto (August), septiembre/setiembre (September), octubre (October), noviembre (November), diciembre (December). Unlike English, Spanish months are NOT capitalized when written in regular text; they are only capitalized at the beginning of sentences or in formal documents. All twelve months are masculine nouns, meaning they are preceded by "el" (the) or masculine adjectives: "el enero pasado" (last January), "el febrero próximo" (next February). To express "in [month]," use the preposition "en" followed by the month: "en enero" (in January), "en junio" (in June). Note that September can be written two ways in Spanish: "septiembre" is the most common form used in most Spanish-speaking countries, while "setiembre" is an alternative form used primarily in Argentina and some other regions. When referring to a specific month in context, you might use "el mes de enero" (the month of January) for emphasis or clarity. The abbreviations for months in Spanish are typically the first three letters followed by a period: ene., feb., mar., abr., may., jun., jul., ago., sep., oct., nov., dic. Understanding month names is essential for discussing dates, scheduling appointments, planning events, and writing in Spanish-speaking contexts.',
          vocabulary: [
            'el mes (month)',
            'el año (year)',
            'la fecha (date)',
            'en (in)',
            'de (of)',
            'el calendario (calendar)',
            'pasado (past/last)',
            'próximo (next)',
            'mensual (monthly)',
            'los meses (months)',
            'cada mes (each month)',
            'una vez al mes (once a month)',
            'cada año (each year)',
            'anual (annual)',
            'bimensual (bimonthly)',
            'la duración (duration)'
          ],
          examples: [
            ExampleItem(
                spanish: 'enero',
                pronunciation: 'eh-NEH-roh',
                english: 'January'),
            ExampleItem(
                spanish: 'febrero',
                pronunciation: 'feh-BREH-roh',
                english: 'February'),
            ExampleItem(
                spanish: 'marzo',
                pronunciation: 'MAR-soh',
                english: 'March'),
            ExampleItem(
                spanish: 'abril',
                pronunciation: 'ah-BREEL',
                english: 'April'),
            ExampleItem(
                spanish: 'mayo',
                pronunciation: 'MAH-yoh',
                english: 'May'),
            ExampleItem(
                spanish: 'junio',
                pronunciation: 'HOO-nyoh',
                english: 'June'),
            ExampleItem(
                spanish: 'julio',
                pronunciation: 'HOO-lyoh',
                english: 'July'),
            ExampleItem(
                spanish: 'agosto',
                pronunciation: 'ah-GOHS-toh',
                english: 'August'),
            ExampleItem(
                spanish: 'septiembre',
                pronunciation: 'sep-TYEM-breh',
                english: 'September (most common)'),
            ExampleItem(
                spanish: 'setiembre',
                pronunciation: 'seh-TYEM-breh',
                english: 'September (used in Argentina and some regions)'),
            ExampleItem(
                spanish: 'octubre',
                pronunciation: 'ok-TOO-breh',
                english: 'October'),
            ExampleItem(
                spanish: 'noviembre',
                pronunciation: 'noh-VYEM-breh',
                english: 'November'),
            ExampleItem(
                spanish: 'diciembre',
                pronunciation: 'dee-SYEM-breh',
                english: 'December'),
            ExampleItem(
                spanish: 'En enero hace frío.',
                pronunciation: 'en eh-NEH-roh AH-seh FREE-oh',
                english: 'In January it is cold. (Using "en" with a month)'),
            ExampleItem(
                spanish: 'Mi cumpleaños es en julio.',
                pronunciation: 'mee koom-pleh-AH-nyohs ehs en HOO-lyoh',
                english: 'My birthday is in July. (Expressing when something occurs)'),
            ExampleItem(
                spanish: 'El mes de marzo tiene 31 días.',
                pronunciation: 'el mehs deh MAR-soh TYEH-neh TRAYN-tah ee OO-noh DEE-ahs',
                english: 'The month of March has 31 days. (Formal reference to a month)'),
            ExampleItem(
                spanish: 'Me encanta el verano porque es en junio, julio y agosto.',
                pronunciation: 'meh en-KAHN-tah el veh-RAH-noh POR-keh ehs en HOO-nyoh HOO-lyoh ee ah-GOHS-toh',
                english: 'I love summer because it is in June, July, and August. (Consecutive months)'),
            ExampleItem(
                spanish: 'El año pasado fui a España en octubre.',
                pronunciation: 'el AH-nyoh pah-SAH-doh FOO-ee ah ehs-PAH-nyah en ok-TOO-breh',
                english: 'Last year I went to Spain in October. (Past time reference)'),
            ExampleItem(
                spanish: 'Tengo una reunión importante en noviembre próximo.',
                pronunciation: 'TEN-goh OO-nah reh-oo-NYOHN eem-pohr-TAHN-teh en noh-VYEM-breh PROHK-see-moh',
                english: 'I have an important meeting next November. (Future time reference)'),
          ],
          practice: [
            PracticeItem(
              question: 'Which month is "julio"?',
              options: ['June', 'July', 'August', 'September'],
              correctAnswer: 1,
              explanation: 'Julio is July in Spanish. Remember: junio (June) and julio (July) are easy to confuse.',
            ),
            PracticeItem(
              question: 'How do you say "in January" in Spanish?',
              options: [
                'en el enero',
                'en enero',
                'al enero',
                'de enero'
              ],
              correctAnswer: 1,
              explanation: 'Use "en enero" to express "in January." You do not need the article "el" after the preposition "en" when referring to a month.',
            ),
            PracticeItem(
              question: 'Are Spanish months capitalized in regular text?',
              options: [
                'Yes, always',
                'No, they are lowercase',
                'Only in formal documents',
                'Only at the beginning of sentences'
              ],
              correctAnswer: 1,
              explanation: 'Spanish months are not capitalized in regular text, unlike in English. For example: "Vamos en febrero" (We are going in February). They are only capitalized at the beginning of a sentence.',
            ),
            PracticeItem(
              question: 'What is the alternative spelling for September used in Argentina?',
              options: [
                'septiembre (only option)',
                'setembre',
                'setiembre',
                'sebriembre'
              ],
              correctAnswer: 2,
              explanation: 'In Argentina and some other regions, "setiembre" is used as an alternative to "septiembre." Both are correct, but "septiembre" is more universally used.',
            ),
            PracticeItem(
              question: 'What article is used before a month?',
              options: [
                'la (feminine)',
                'el (masculine)',
                'los (plural masculine)',
                'Months do not take articles'
              ],
              correctAnswer: 1,
              explanation: 'All months are masculine in Spanish, so they take the masculine article "el" when used with the definite article: "el enero," "el febrero," etc.',
            ),
          ],
        ),
        ContentSection(
          id: 'seasons',
          title: 'Las Estaciones (The Seasons)',
          content:
              'Spanish has four seasons that divide the year: la primavera (spring), el verano (summer), el otoño (autumn/fall), and el invierno (winter). An important grammatical note is that primavera is the only feminine season and takes the feminine article "la," while verano, otoño, and invierno are all masculine and take the masculine article "el." To express "in [season]," use the preposition "en" followed by the season: "en primavera" (in spring), "en verano" (in summer), "en otoño" (in autumn), "en invierno" (in winter). Each season is associated with particular weather conditions and characteristics. Primavera (spring) typically occurs from March to May in the Northern Hemisphere and is characterized by renewal, blooming flowers, mild temperatures, and increasing daylight. Verano (summer) runs from June to August in the Northern Hemisphere and features the warmest temperatures, longest days, and peak vacation season in many countries. Otoño (autumn/fall) spans September to November in the Northern Hemisphere and is known for cooler temperatures, falling leaves, harvests, and shorter days. Invierno (winter) covers December to February in the Northern Hemisphere with the coldest temperatures, shortest days, and often snow in many regions. Critical geographic note: Seasons in the Southern Hemisphere are opposite to those in the Northern Hemisphere. When it is summer (verano) in Spain or Mexico, it is winter (invierno) in Argentina, Chile, Australia, and South Africa. This is important when discussing weather, activities, and seasonal events with people from different parts of the world. Seasonal vocabulary includes "hace calor" (it is hot), "hace frío" (it is cold), "hace viento" (it is windy), "llueve" (it rains), and "nieva" (it snows). Understanding seasons helps you discuss weather, plan activities, understand cultural celebrations tied to seasons, and communicate about travel times.',
          vocabulary: [
            'la primavera (spring)',
            'el verano (summer)',
            'el otoño (autumn)',
            'el invierno (winter)',
            'la estación (season)',
            'el clima (weather/climate)',
            'hace calor (it is hot)',
            'hace frío (it is cold)',
            'hace viento (it is windy)',
            'llueve (it rains)',
            'nieva (it snows)',
            'las hojas (leaves)',
            'la flor (flower)',
            'el hielo (ice)',
            'la nieve (snow)',
            'el hemisferio (hemisphere)',
            'el mes (month)',
            'la temperatura (temperature)',
            'fresco (cool/fresh)',
            'templado (mild/temperate)',
            'cálido (warm/hot)',
            'helado (freezing)',
            'soleado (sunny)',
            'nublado (cloudy)',
            'lluvioso (rainy)'
          ],
          examples: [
            ExampleItem(
                spanish: 'En verano hace calor.',
                pronunciation: 'en veh-RAH-noh AH-seh kah-LOHR',
                english: 'In summer it is hot. (Typical summer weather)'),
            ExampleItem(
                spanish: 'En invierno hace frío.',
                pronunciation: 'en een-VYEHR-noh AH-seh FREE-oh',
                english: 'In winter it is cold. (Typical winter weather)'),
            ExampleItem(
                spanish: 'Me gusta la primavera.',
                pronunciation: 'meh GOOS-tah lah pree-mah-VEH-rah',
                english: 'I like spring. (Expressing preference)'),
            ExampleItem(
                spanish: 'Las hojas caen en otoño.',
                pronunciation: 'lahs OH-hahs KAH-en en oh-TOH-nyoh',
                english: 'Leaves fall in autumn. (Characteristic autumn phenomenon)'),
            ExampleItem(
                spanish: 'En primavera las flores florecen.',
                pronunciation: 'en pree-mah-VEH-rah lahs FLOH-rehs floh-REH-sen',
                english: 'In spring the flowers bloom. (Spring characteristic)'),
            ExampleItem(
                spanish: 'El invierno en Argentina es en junio, julio y agosto.',
                pronunciation: 'el een-VYEHR-noh en ahr-hen-TEE-nah ehs en HOO-nyoh HOO-lyoh ee ah-GOHS-toh',
                english: 'Winter in Argentina is in June, July, and August. (Southern Hemisphere seasons)'),
            ExampleItem(
                spanish: 'En verano hace mucho calor y muchas personas van a la playa.',
                pronunciation: 'en veh-RAH-noh AH-seh MOO-choh kah-LOHR ee MOO-chas pehr-SOH-nahs vahn ah lah PLAH-yah',
                english: 'In summer it is very hot and many people go to the beach. (Seasonal activities)'),
            ExampleItem(
                spanish: '¿Cuál es tu estación favorita?',
                pronunciation: 'kwahl ehs too ehs-tah-SYOHN fah-voh-REE-tah',
                english: 'What is your favorite season? (Asking about preferences)'),
            ExampleItem(
                spanish: 'La primavera es fresca y hermosa.',
                pronunciation: 'lah pree-mah-VEH-rah ehs FREHS-kah ee ehr-MOH-sah',
                english: 'Spring is cool and beautiful. (Describing season characteristics)'),
            ExampleItem(
                spanish: 'En otoño el clima es templado pero comienza a hacer más frío.',
                pronunciation: 'en oh-TOH-nyoh el KLEE-mah ehs tem-PLAH-doh peh-roh koh-MYEHN-sah ah AH-ser mahs FREE-oh',
                english: 'In autumn the weather is mild but it begins to get colder. (Temperature transitions)'),
            ExampleItem(
                spanish: 'Cuando es verano en España, es invierno en Chile.',
                pronunciation: 'KWAHN-doh ehs veh-RAH-noh en ehs-PAH-nyah, ehs een-VYEHR-noh en CHEE-leh',
                english: 'When it is summer in Spain, it is winter in Chile. (Hemispheric contrast)'),
            ExampleItem(
                spanish: 'Nieva en invierno en las montañas.',
                pronunciation: 'nee-EH-vah en een-VYEHR-noh en lahs mohn-TAH-nyahs',
                english: 'It snows in winter in the mountains. (Winter precipitation)'),
          ],
          practice: [
            PracticeItem(
              question: 'Which season is feminine in Spanish?',
              options: ['verano', 'otoño', 'invierno', 'primavera'],
              correctAnswer: 3,
              explanation:
                  'La primavera (spring) is feminine. Other seasons are masculine: el verano, el otoño, el invierno.',
            ),
            PracticeItem(
              question: 'When it is summer in the Northern Hemisphere, what season is it in the Southern Hemisphere?',
              options: ['Spring', 'Summer', 'Autumn', 'Winter'],
              correctAnswer: 3,
              explanation:
                  'When it is summer (verano) in the Northern Hemisphere, it is winter (invierno) in the Southern Hemisphere. The seasons are opposite due to Earth\'s tilt.',
            ),
            PracticeItem(
              question: 'What is the correct preposition to use before a season?',
              options: [
                'a (in/at)',
                'de (of)',
                'en (in)',
                'por (for/during)'
              ],
              correctAnswer: 2,
              explanation:
                  'Use "en" before a season: "en primavera" (in spring), "en verano" (in summer). This is similar to how "en" is used with months.',
            ),
            PracticeItem(
              question: 'How do you say "It is cold in winter" in Spanish?',
              options: [
                'Hace calor en invierno.',
                'Hace frío en invierno.',
                'Es frío en invierno.',
                'Hay frío en invierno.'
              ],
              correctAnswer: 1,
              explanation:
                  '"Hace frío en invierno" is correct. Use "hace" with weather conditions. "Hace calor" (it is hot) and "hace frío" (it is cold) are common weather expressions.',
            ),
            PracticeItem(
              question: 'Which season typically has falling leaves?',
              options: [
                'la primavera',
                'el verano',
                'el otoño',
                'el invierno'
              ],
              correctAnswer: 2,
              explanation:
                  '"El otoño" (autumn/fall) is when leaves fall ("Las hojas caen en otoño"). This is a characteristic feature of this season in the Northern Hemisphere.',
            ),
          ],
        ),
        ContentSection(
          id: 'dates',
          title: 'Expressing Dates',
          content:
              'Spanish date format follows a specific structure: el [day number] de [month] de [year]. For example: "el 15 de mayo de 2025" (May 15, 2025), "el 3 de diciembre de 2024" (December 3, 2024). The definite article "el" is essential and always precedes the day number. One critical exception exists for the first day of the month: use the ordinal number "primero" (first) instead of the cardinal number "uno" (one). Therefore, the correct format for the first of any month is "el primero de [month]," such as "el primero de enero" (January 1st), "el primero de abril" (April 1st). All other days use cardinal numbers: el dos (the 2nd), el tres (the 3rd), el veinticinco (the 25th), el treinta (the 30th), and el treinta y uno (the 31st). To ask what date it is today, use either "¿Qué fecha es hoy?" (What date is today?) or "¿Cuál es la fecha?" (What is the date?). The response follows the same structure: "Hoy es el 20 de septiembre" (Today is September 20th). When writing dates in a more formal or abbreviated context, Spanish-speaking countries may use different formats: some use day/month/year (20/9/2025), while others use month/day/year similar to English. However, when speaking or writing formally, the full format with "el...de...de" is preferred for clarity. Birthdays, important events, and historical dates are typically expressed using this same format. The preposition "de" connects the day to the month and the month to the year. Remember that months are not capitalized in Spanish, so you would write "el 25 de diciembre" (December 25th), not "el 25 de Diciembre." Years are pronounced by breaking them into two parts: "dos mil veinticinco" (2025, literally "two thousand twenty-five") or "mil novecientos noventa y cinco" (1995, literally "one thousand nine hundred ninety-five"). For years 2000-2009, you say "dos mil" followed by the number: "dos mil cinco" (2005). Understanding date expression is essential for scheduling, celebrating birthdays and holidays, understanding historical contexts, filling out forms, and general communication about time-specific events.',
          vocabulary: [
            'la fecha (date)',
            'el día (day)',
            'primero (first)',
            'segundo (second)',
            'tercero (third)',
            '¿Qué fecha es? (What date is it?)',
            '¿Cuál es la fecha? (What is the date?)',
            'hoy (today)',
            'cumpleaños (birthday)',
            'el año (year)',
            'la semana (week)',
            'el mes (month)',
            'ayer (yesterday)',
            'mañana (tomorrow)',
            'pasado (past)',
            'próximo (next)',
            'el aniversario (anniversary)',
            'la fiesta (party/celebration)',
            'la época (era/period)',
            'la historia (history)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Hoy es el 15 de noviembre.',
                pronunciation: 'oy ehs el KEEN-seh deh noh-VYEM-breh',
                english: 'Today is November 15th. (Current date)'),
            ExampleItem(
                spanish: 'Hoy es el 1 de noviembre.',
                pronunciation: 'oy ehs el OO-noh deh noh-VYEM-breh',
                english: 'Today is November 1st. (Using "uno" with cardinal date)'),
            ExampleItem(
                spanish: 'Mi cumpleaños es el primero de mayo.',
                pronunciation:
                    'mee koom-pleh-AH-nyohs ehs el pree-MEH-roh deh MAH-yoh',
                english: 'My birthday is May 1st. (Using "primero" for the 1st)'),
            ExampleItem(
                spanish: '¿Cuál es la fecha de hoy?',
                pronunciation: 'kwahl ehs lah FEH-chah deh oy',
                english: 'What is today\'s date? (Asking for the date)'),
            ExampleItem(
                spanish: '¿Qué fecha es hoy?',
                pronunciation: 'keh FEH-chah ehs oy',
                english: 'What date is it today? (Alternative way to ask)'),
            ExampleItem(
                spanish: 'El 25 de diciembre es Navidad.',
                pronunciation: 'el bayn-tee-SEEN-koh deh dee-SYEM-breh ehs nah-vee-DAHD',
                english: 'December 25th is Christmas. (Holiday date)'),
            ExampleItem(
                spanish: 'Mi hermano nació el 14 de febrero de 1990.',
                pronunciation: 'mee ehr-MAH-noh nah-SYOH el kah-TOHR-seh deh feh-BREH-roh deh meel noh-veh-SYEHN-tohs noh-VEH-nah',
                english: 'My brother was born on February 14, 1990. (Expressing someone\'s birthdate)'),
            ExampleItem(
                spanish: 'La reunión es el 22 de octubre de 2025.',
                pronunciation: 'lah reh-oo-NYOHN ehs el BAYN-tee ee dohs deh ok-TOO-breh deh dohs meel BAYN-tee ee SEEN-koh',
                english: 'The meeting is on October 22, 2025. (Scheduling with date)'),
            ExampleItem(
                spanish: 'Me voy de vacaciones del 1 de julio al 15 de julio.',
                pronunciation: 'meh voy deh vah-kah-SYOH-nehs del OO-noh deh HOO-lyoh ahl KEEN-seh deh HOO-lyoh',
                english: 'I am going on vacation from July 1st to July 15th. (Date range)'),
            ExampleItem(
                spanish: 'El año nuevo es el 1 de enero.',
                pronunciation: 'el AH-nyoh NOO-eh-voh ehs el OO-noh deh eh-NEH-roh',
                english: 'New Year\'s Day is January 1st. (Important holiday date)'),
            ExampleItem(
                spanish: 'Ayer fue el 19 de noviembre y mañana será el 21 de noviembre.',
                pronunciation: 'ah-YEHR foo-eh el deh-ee-ee-NWEH-veh deh noh-VYEM-breh ee mah-NYAH-nah seh-RAH el bayn-tee OO-noh deh noh-VYEM-breh',
                english: 'Yesterday was November 19th and tomorrow will be November 21st. (Relative dates)'),
            ExampleItem(
                spanish: 'Nos casamos el primero de junio de 2010.',
                pronunciation: 'nohs kah-SAH-mohs el pree-MEH-roh deh HOO-nyoh deh dohs meel dyehs',
                english: 'We got married on June 1st, 2010. (Anniversary date)'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "January 1st" in Spanish?',
              options: [
                'el uno de enero',
                'el primero de enero',
                'el primer de enero',
                'enero uno'
              ],
              correctAnswer: 1,
              explanation:
                  'Use "el primero de enero" for the first day of the month. The ordinal "primero" is always used for the 1st, not the cardinal "uno."',
            ),
            PracticeItem(
              question: 'What preposition connects the day to the month in a Spanish date?',
              options: [
                'a',
                'en',
                'de',
                'por'
              ],
              correctAnswer: 2,
              explanation:
                  'The preposition "de" is used to connect the day to the month: "el 15 de noviembre" (November 15th).',
            ),
            PracticeItem(
              question: 'How would you write December 25, 2024 in Spanish date format?',
              options: [
                'el 25-12-2024',
                'el 25 de diciembre de 2024',
                '25/12/2024',
                'diciembre 25 de 2024'
              ],
              correctAnswer: 1,
              explanation:
                  'The proper Spanish date format is "el 25 de diciembre de 2024." While abbreviated formats exist, this full format is most formal and clear.',
            ),
            PracticeItem(
              question: 'Which of these dates uses the correct ordinal number?',
              options: [
                'el dos de marzo',
                'el primero de marzo',
                'el uno de marzo',
                'el primer de marzo'
              ],
              correctAnswer: 1,
              explanation:
                  '"El primero de marzo" is correct. "Primero" (first) is always used for the 1st of any month. "Primer" (short form) is not used for dates.',
            ),
            PracticeItem(
              question: 'How do you ask "What is today\'s date?" in Spanish?',
              options: [
                '¿Qué día es hoy?',
                '¿Qué hora es hoy?',
                '¿Cuál es la fecha?',
                'Both A and C are correct'
              ],
              correctAnswer: 2,
              explanation:
                  '"¿Cuál es la fecha?" is the correct way to ask for today\'s date. "¿Qué día es hoy?" asks for the day of the week, not the date. "¿Qué hora es hoy?" asks for the time.',
            ),
            PracticeItem(
              question: 'What is the article that always precedes the day number in a Spanish date?',
              options: [
                'la',
                'el',
                'un',
                'None (no article needed)'
              ],
              correctAnswer: 1,
              explanation:
                  'The definite article "el" always precedes the day number in Spanish dates: "el 20 de septiembre," "el primero de abril." This article is essential to the date expression.',
            ),
          ],
        ),
      ],
    );
  }

  // Topic 5: Telling Time 
  static TopicContent _getTellingTimeTopic() {
    return TopicContent(
      id: 'telling_time',
      title: 'Telling Time',
      description: 'Learn to tell and ask time in Spanish',
      color: Colors.teal,
      icon: Icons.access_time,
      sections: [
        ContentSection(
          id: 'time_basics',
          title: 'Basic Time Expressions',
          content:
              'To ask the time: "¿Qué hora es?" (What time is it?). The verb "ser" (to be) is used to express time in Spanish, making it unique compared to English. To tell time: use "Es la" (It is) + hour ONLY for 1:00 (singular), or "Son las" (They are) + hour for 2:00 through 12:00 (plural). This distinction is important because "la hora" (hour/time) is feminine singular for one hour, but becomes plural for multiple hours. Use "y" (and/plus) to add minutes from 1-30 minutes past the hour. Use "menos" (minus) for minutes counting down to the next hour (31-59 minutes). Always add "en punto" for emphasis on the exact hour with no minutes (equivalent to "o\'clock"). Important: In 24-hour format (military time), which is commonly used in Spain and some Latin American contexts, you would continue with "las trece" (1 PM), "las catorce" (2 PM), etc., but in casual conversation, most Spanish speakers use 12-hour format with morning/afternoon/night designations.',
          vocabulary: [
            'la hora (hour/time)',
            'el minuto (minute)',
            'el segundo (second)',
            '¿Qué hora es? (What time is it?)',
            'Es la/Son las (It is)',
            'y (and/past)',
            'menos (minus/to)',
            'en punto (sharp/exactly)',
            'ser (to be)',
            'la medianoche (midnight)',
            'el mediodía (noon)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Es la una.',
                pronunciation: 'ehs lah OO-nah',
                english: 'It is 1:00. (Used only for 1 o\'clock - singular)'),
            ExampleItem(
                spanish: 'Es la una en punto.',
                pronunciation: 'ehs lah OO-nah en POON-toh',
                english: 'It is exactly 1:00 sharp.'),
            ExampleItem(
                spanish: 'Son las dos.',
                pronunciation: 'sohn lahs dohs',
                english: 'It is 2:00. (Used for 2 o\'clock and all other hours)'),
            ExampleItem(
                spanish: 'Son las tres en punto.',
                pronunciation: 'sohn lahs trehs en POON-toh',
                english: 'It is 3:00 sharp. (Emphasizes the exact time)'),
            ExampleItem(
                spanish: 'Es mediodía.',
                pronunciation: 'ehs meh-dyoh-DEE-ah',
                english: 'It is noon. (12:00 PM - Special time)'),
            ExampleItem(
                spanish: 'Es medianoche.',
                pronunciation: 'ehs meh-dyah-NOH-cheh',
                english: 'It is midnight. (12:00 AM - Special time)'),
            ExampleItem(
                spanish: 'Son las doce de la noche.',
                pronunciation: 'sohn lahs DOH-seh deh lah NOH-cheh',
                english: 'It is 12:00 at night. (Alternative way to say midnight)'),
            ExampleItem(
                spanish: 'Son las doce del mediodía.',
                pronunciation: 'sohn lahs DOH-seh del meh-dyoh-DEE-ah',
                english: 'It is 12:00 noon. (Alternative way to say noon)'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you ask "What time is it?" in Spanish?',
              options: [
                '¿Cuál hora es?',
                '¿Qué hora es?',
                '¿Qué tiempo es?',
                '¿Cuándo es?'
              ],
              correctAnswer: 1,
              explanation:
                  'The correct way to ask "What time is it?" is "¿Qué hora es?" Note: "¿Cuál hora es?" is incorrect; "¿Qué tiempo es?" means "What is the weather?"; "¿Cuándo es?" means "When is it?"',
            ),
            PracticeItem(
              question: 'Which verb form is correct for 5:00?',
              options: [
                'Es las cinco',
                'Son los cinco',
                'Son las cinco',
                'Es los cinco'
              ],
              correctAnswer: 2,
              explanation:
                  'Use "Son las" for all hours except 1:00. For 5:00, the correct form is "Son las cinco" because cinco (5) is more than one hour.',
            ),
            PracticeItem(
              question: 'What is the special word for midnight in Spanish?',
              options: [
                'la noche oscura',
                'medianoche',
                'las doce',
                'la noche profunda'
              ],
              correctAnswer: 1,
              explanation:
                  'Medianoche specifically means "midnight" (literally "middle of the night"). While "las doce de la noche" also works, medianoche is the direct equivalent.',
            ),
          ],
        ),
        ContentSection(
          id: 'time_minutes',
          title: 'Minutes and Quarters',
          content:
              'Minutes are divided into two main categories in Spanish time-telling. For minutes 1-30 past the hour, use "y" (and) followed by the number of minutes: "Son las dos y diez" means 2:10 (two and ten minutes). For quarter-hour increments, there are specific terms: "y cuarto" (literally "and quarter") represents 15 minutes past the hour, equivalent to quarter past in English; "y media" (literally "and half") represents 30 minutes past the hour, equivalent to half past in English. For minutes 31-59 (after the half-hour), use "menos" (minus) to count backward to the next hour: "Son las cinco menos veinte" means 4:40 (five minus twenty minutes). An alternative term is "y cuarenta" (and 40), so 4:40 could also be "Son las cuatro y cuarenta," though the "menos" construction is more common in Spain. For 15 minutes before the hour, say "menos cuarto" (quarter to): "Son las siete menos cuarto" means 6:45. The "menos" method is considered more elegant and natural in Spanish, especially in Spain and many parts of Latin America, though some regions prefer the direct minute count.',
          vocabulary: [
            'y cuarto (quarter past / 15 minutes)',
            'y media (half past / 30 minutes)',
            'menos cuarto (quarter to / 45 minutes)',
            'en punto (exactly / on the dot)',
            'y (and / plus)',
            'menos (minus / to)',
            'minutos (minutes)',
            'la mitad (half)',
            'el cuarto (quarter)',
            'pasada (past)',
            'faltan (missing/remaining)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Son las dos y cinco.',
                pronunciation: 'sohn lahs dohs ee SEEN-koh',
                english: 'It is 2:05. (2 and 5 minutes)'),
            ExampleItem(
                spanish: 'Son las dos y quince.',
                pronunciation: 'sohn lahs dohs ee KEEN-seh',
                english: 'It is 2:15. (2 and 15 minutes)'),
            ExampleItem(
                spanish: 'Son las tres y cuarto.',
                pronunciation: 'sohn lahs trehs ee KWAR-toh',
                english: 'It is 3:15 (quarter past 3). (More natural than "tres y quince")'),
            ExampleItem(
                spanish: 'Son las cuatro y veinte.',
                pronunciation: 'sohn lahs KWAH-troh ee BAYN-teh',
                english: 'It is 4:20. (4 and 20 minutes)'),
            ExampleItem(
                spanish: 'Son las cinco y media.',
                pronunciation: 'sohn lahs SEEN-koh ee MEH-dyah',
                english: 'It is 5:30 (half past 5). (More natural than "cinco y treinta")'),
            ExampleItem(
                spanish: 'Son las seis y treinta y cinco.',
                pronunciation: 'sohn lahs SEYS ee TRAYN-tah ee SEEN-koh',
                english: 'It is 6:35. (6 and 35 minutes)'),
            ExampleItem(
                spanish: 'Son las siete menos veinte.',
                pronunciation: 'sohn lahs SYEH-teh MEH-nohs BAYN-teh',
                english: 'It is 6:40 (twenty minutes to 7). (Counting backward from next hour)'),
            ExampleItem(
                spanish: 'Son las siete menos cuarto.',
                pronunciation: 'sohn lahs SYEH-teh MEH-nohs KWAR-toh',
                english: 'It is 6:45 (quarter to 7). (15 minutes to 7)'),
            ExampleItem(
                spanish: 'Son las nueve menos diez.',
                pronunciation: 'sohn lahs NWEH-veh MEH-nohs dyehs',
                english: 'It is 8:50 (ten minutes to 9). (Counting backward)'),
            ExampleItem(
                spanish: 'Son las doce menos cinco.',
                pronunciation: 'sohn lahs DOH-seh MEH-nohs SEEN-koh',
                english: 'It is 11:55 (five minutes to 12). (Almost noon or midnight)'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "3:30" in Spanish?',
              options: [
                'Son las tres y treinta',
                'Son las tres y media',
                'Son las tres y mitad',
                'Both A and B are correct'
              ],
              correctAnswer: 3,
              explanation:
                  'Both "Son las tres y treinta" and "Son las tres y media" mean 3:30. However, "y media" is much more natural and commonly used. The word "y mitad" is not used in time-telling.',
            ),
            PracticeItem(
              question: 'Which expression means quarter to 8?',
              options: [
                'Son las ocho y cuarto',
                'Son las ocho menos cuarto',
                'Son las siete y cuarto',
                'Son las nueve menos cuarto'
              ],
              correctAnswer: 1,
              explanation:
                  '"Son las ocho menos cuarto" correctly means 7:45 (quarter to 8, or 8 minus 15 minutes). "Y cuarto" means "quarter past," not "quarter to."',
            ),
            PracticeItem(
              question: 'How do you express 4:40?',
              options: [
                'Son las cuatro y cuarenta',
                'Son las cinco menos veinte',
                'Son las cuatro menos veinte',
                'Both A and B are correct'
              ],
              correctAnswer: 3,
              explanation:
                  'Both "Son las cuatro y cuarenta" (4 and 40) and "Son las cinco menos veinte" (5 minus 20) correctly express 4:40, though the "menos" version is more commonly preferred in Spanish-speaking countries.',
            ),
          ],
        ),
        ContentSection(
          id: 'time_periods',
          title: 'Time Periods of the Day',
          content:
              'Spanish divides the day into distinct periods that are essential for proper time-telling and daily communication. These periods help contextualize times without requiring 24-hour format. "Por la mañana" (in the morning) typically spans from approximately 6:00 AM to 12:00 PM (noon), encompassing dawn and breakfast time through late morning. This is when most people start their workday and attend school. "Por la tarde" (in the afternoon/early evening) typically covers roughly 12:00 PM to 8:00 PM, representing the middle to late part of the day when many have lunch and continue work or studies. In many Spanish-speaking countries, this is also when the main meal (comida) is eaten. "Por la noche" (at night) generally spans from about 8:00 PM to around 6:00 AM the next day, representing the evening and night hours. This period includes dinner time (cena) and sleeping hours. "De la madrugada" (in the early morning/dawn) refers to the pre-dawn hours, typically from midnight (12:00 AM) to about 6:00 AM, and is used for very early morning times or late-night hours. This is the least common period in daily conversation. When stating a specific time, add the period after the time using "de la": "Son las ocho de la mañana" (8:00 in the morning / 8 AM). This construction is essential for clarity and is used in daily speech, appointments, schedules, and official times. Without specifying the time period, the time alone can be ambiguous in a 12-hour context.',
          vocabulary: [
            'la mañana (morning)',
            'la tarde (afternoon/early evening)',
            'la noche (night)',
            'la madrugada (dawn/early morning/wee hours)',
            'de la (of the)',
            'por la (in/during the)',
            'el amanecer (sunrise/dawn)',
            'el atardecer (sunset/dusk)',
            'la medianoche (midnight)',
            'el mediodía (noon)',
            'la aurora (daybreak)',
            'el anochecer (nightfall)',
            'temprano (early)',
            'tarde (late)',
            'al anochecer (at nightfall)',
            'al amanecer (at sunrise)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Son las siete de la mañana.',
                pronunciation: 'sohn lahs SYEH-teh deh lah mah-NYAH-nah',
                english: 'It is 7:00 in the morning (7 AM). (Typical wake-up or breakfast time)'),
            ExampleItem(
                spanish: 'Son las ocho y media de la mañana.',
                pronunciation: 'sohn lahs OH-choh ee MEH-dyah deh lah mah-NYAH-nah',
                english: 'It is 8:30 in the morning (8:30 AM). (School or work starts around this time)'),
            ExampleItem(
                spanish: 'Es mediodía.',
                pronunciation: 'ehs meh-dyoh-DEE-ah',
                english: 'It is noon (12:00 PM). (Lunch or siesta time in many regions)'),
            ExampleItem(
                spanish: 'Son las dos de la tarde.',
                pronunciation: 'sohn lahs dohs deh lah TAR-deh',
                english: 'It is 2:00 in the afternoon (2 PM). (Common lunch or rest time)'),
            ExampleItem(
                spanish: 'Son las cinco de la tarde.',
                pronunciation: 'sohn lahs SEEN-koh deh lah TAR-deh',
                english: 'It is 5:00 in the afternoon (5 PM). (End of workday in some places)'),
            ExampleItem(
                spanish: 'Son las ocho de la noche.',
                pronunciation: 'sohn lahs OH-choh deh lah NOH-cheh',
                english: 'It is 8:00 at night (8 PM). (Evening or dinner time)'),
            ExampleItem(
                spanish: 'Son las nueve de la noche.',
                pronunciation: 'sohn lahs NWEH-veh deh lah NOH-cheh',
                english: 'It is 9:00 at night (9 PM). (Later evening hours)'),
            ExampleItem(
                spanish: 'Son las tres de la madrugada.',
                pronunciation: 'sohn lahs trehs deh lah mah-droo-GAH-dah',
                english: 'It is 3:00 in the early morning (3 AM). (Very early pre-dawn hours)'),
            ExampleItem(
                spanish: 'Son las cinco de la madrugada.',
                pronunciation: 'sohn lahs SEEN-koh deh lah mah-droo-GAH-dah',
                english: 'It is 5:00 in the early morning (5 AM). (Just before dawn)'),
          ],
          practice: [
            PracticeItem(
              question: 'What time period is "por la tarde"?',
              options: ['Morning (6 AM-12 PM)', 'Afternoon/Early Evening (12 PM-8 PM)', 'Night (8 PM-6 AM)', 'Dawn (12 AM-6 AM)'],
              correctAnswer: 1,
              explanation:
                  '"Por la tarde" refers to the afternoon and early evening, roughly from 12:00 PM to 8:00 PM. This is when many people eat their main meal and continue daily activities.',
            ),
            PracticeItem(
              question: 'Which period covers midnight to 6 AM?',
              options: [
                'la mañana',
                'la tarde',
                'la noche',
                'la madrugada'
              ],
              correctAnswer: 3,
              explanation:
                  '"La madrugada" covers the pre-dawn hours from midnight to about 6 AM. It refers to the very early morning hours, often used when people are still sleeping or just waking up.',
            ),
            PracticeItem(
              question: 'How do you say 10:30 AM in Spanish?',
              options: [
                'Son las diez y media de la noche',
                'Son las diez y media de la tarde',
                'Son las diez y media de la mañana',
                'Son las diez y media de la madrugada'
              ],
              correctAnswer: 2,
              explanation:
                  '"Son las diez y media de la mañana" correctly means 10:30 AM. The morning period ("la mañana") is used for times from 6 AM to 12 PM.',
            ),
          ],
        ),
        ContentSection(
          id: 'asking_telling_time',
          title: 'Asking and Telling Specific Times',
          content:
              'When you need to know at what time something happens or when you want to specify when an event occurs, you use the question "¿A qué hora...?" (At what time...?). The "a" is a preposition indicating direction or a specific point in time, and "qué hora" asks "what hour/time." This phrase is used in various contexts: asking when classes start, when stores close, when appointments are scheduled, or when events occur. To answer questions about specific times, use "A la" (at) for 1:00 only (singular) or "A las" (at) for 2:00 through 12:00 (plural). The time itself can include minutes and periods of the day: "La clase es a las nueve de la mañana" (The class is at 9:00 in the morning). Important verbs used with time expressions include "empezar" (to begin/start), "terminar" (to end/finish), "comenzar" (to start/begin - more formal), "salir" (to leave), "llegar" (to arrive), and "cerrar" (to close). These verbs help create complete sentences about when things happen. The preposition "de" is used to specify which time of day (e.g., "de la mañana," "de la tarde"), while "por" is used for general time periods or habitual actions (e.g., "por la mañana" = "in the mornings" regularly). Understanding this distinction is crucial for proper Spanish time communication.',
          vocabulary: [
            '¿A qué hora? (At what time?)',
            'A la/A las (At)',
            'empezar (to begin / to start)',
            'terminar (to end / to finish)',
            'comenzar (to start / to begin - formal)',
            'la clase (class)',
            'el trabajo (work)',
            'la película (movie / film)',
            'la cita (appointment)',
            'la reunión (meeting)',
            'llegar (to arrive)',
            'salir (to leave / to depart)',
            'cerrar (to close)',
            'abrir (to open)',
            'la tienda (store / shop)',
            'el cine (cinema / movie theater)',
            'de (at - for specific times)',
            'por (in/during - for general periods)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿A qué hora empieza la película?',
                pronunciation: 'ah keh OH-rah em-PYEH-sah lah peh-LEE-koo-lah',
                english: 'At what time does the movie start? (Asking about event start time)'),
            ExampleItem(
                spanish: 'La película empieza a las ocho.',
                pronunciation:
                    'lah peh-LEE-koo-lah em-PYEH-sah ah lahs OH-choh',
                english: 'The movie starts at 8:00. (Stating specific start time)'),
            ExampleItem(
                spanish: 'La película empieza a las ocho de la noche.',
                pronunciation:
                    'lah peh-LEE-koo-lah em-PYEH-sah ah lahs OH-choh deh lah NOH-cheh',
                english: 'The movie starts at 8:00 PM. (More specific with time period)'),
            ExampleItem(
                spanish: '¿A qué hora termina tu clase?',
                pronunciation: 'ah keh OH-rah TEHR-mee-nah too KLAH-seh',
                english: 'At what time does your class end?'),
            ExampleItem(
                spanish: 'Mi clase termina a las tres y media.',
                pronunciation: 'mee KLAH-seh TEHR-mee-nah ah lahs trehs ee MEH-dyah',
                english: 'My class ends at 3:30.'),
            ExampleItem(
                spanish: '¿A qué hora cierran?',
                pronunciation: 'ah keh OH-rah SYEH-rran',
                english: 'At what time do they close? (Asking about store/business closing time)'),
            ExampleItem(
                spanish: 'Cierran a las diez de la noche.',
                pronunciation: 'SYEH-rran ah lahs dyehs deh lah NOH-cheh',
                english: 'They close at 10:00 PM. (Stating closing time)'),
            ExampleItem(
                spanish: '¿A qué hora es tu cita con el doctor?',
                pronunciation: 'ah keh OH-rah ehs too SEE-tah kohn el DOHK-tohr',
                english: 'At what time is your appointment with the doctor?'),
            ExampleItem(
                spanish: 'Mi cita es a la una de la tarde.',
                pronunciation: 'mee SEE-tah ehs ah lah OO-nah deh lah TAR-deh',
                english: 'My appointment is at 1:00 PM. (Note: "a la" used for 1 PM)'),
            ExampleItem(
                spanish: '¿A qué hora llegas al trabajo?',
                pronunciation: 'ah keh OH-rah YEH-gahs ahl trah-BAH-hoh',
                english: 'At what time do you arrive at work?'),
            ExampleItem(
                spanish: 'Llego al trabajo a las ocho y cuarto.',
                pronunciation: 'YEH-goh ahl trah-BAH-hoh ah lahs OH-choh ee KWAR-toh',
                english: 'I arrive at work at 8:15.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you ask "At what time?" in Spanish?',
              options: [
                '¿Qué hora?',
                '¿A qué hora?',
                '¿Cuándo hora?',
                '¿Qué tiempo?'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿A qué hora?" is the correct way to ask "At what time?" in Spanish. The "a" is essential for this construction. "¿Qué hora?" (without "a") simply asks "What time is it?" without the "at."',
            ),
            PracticeItem(
              question: 'Which answer is correct for: ¿A qué hora empieza la clase?',
              options: [
                'La clase empieza a la nueve.',
                'La clase empieza a las nueve.',
                'La clase empieza en las nueve.',
                'La clase empieza por las nueve.'
              ],
              correctAnswer: 1,
              explanation:
                  '"La clase empieza a las nueve" is correct. Use "a las" for hours 2-12. The preposition "a" is used to indicate when something happens. "En" and "por" are not used for specific times.',
            ),
            PracticeItem(
              question: 'How do you say "The store closes at 1:00 PM"?',
              options: [
                'La tienda cierra a la una de la tarde.',
                'La tienda cierra a las una de la tarde.',
                'La tienda cierra en la una de la tarde.',
                'La tienda cierra por la una de la tarde.'
              ],
              correctAnswer: 0,
              explanation:
                  '"La tienda cierra a la una de la tarde" is correct. Use "a la" for 1:00. The construction is: "a la" + time + "de la" + time period (tarde, mañana, noche).',
            ),
            PracticeItem(
              question: 'What is the difference between "de la tarde" and "por la tarde"?',
              options: [
                'They mean the same thing',
                '"De la" is for specific times; "por" is for general periods',
                '"Por" is for specific times; "de la" is for general periods',
                '"Por" is only used in questions'
              ],
              correctAnswer: 1,
              explanation:
                  '"De la tarde" is used with specific times: "a las tres de la tarde" (at 3:00 PM). "Por la tarde" refers to the afternoon period in general: "me gusta leer por la tarde" (I like to read in the afternoon). This distinction is important for proper Spanish usage.',
            ),
          ],
        ),
      ],
    );
  }

  // Topic 6: Basic Vocabulary
  static TopicContent _getBasicVocabularyTopic() {
    return TopicContent(
      id: 'basic_vocabulary',
      title: 'Basic Spanish Vocabulary',
      description: 'Essential Spanish words for daily conversation',
      color: Colors.purple,
      icon: Icons.menu_book,
      sections: [
        ContentSection(
          id: 'family_vocabulary',
          title: 'Family Members',
          content:
              'Spanish family vocabulary is essential for personal conversations. LA FAMILIA (family): Core family - el padre/papá (father/dad), la madre/mamá (mother/mom), los padres (parents - both or fathers), el esposo/marido (husband), la esposa/mujer (wife), el hermano (brother), la hermana (sister), los hermanos (siblings/brothers), el hijo (son), la hija (daughter), los hijos (children/sons). Extended family - el abuelo (grandfather), la abuela (grandmother), los abuelos (grandparents), el nieto (grandson), la nieta (granddaughter), el tío (uncle), la tía (aunt), el primo (male cousin), la prima (female cousin), el sobrino (nephew), la sobrina (niece). In-laws - el suegro (father-in-law), la suegra (mother-in-law), el yerno (son-in-law), la nuera (daughter-in-law), el cuñado (brother-in-law), la cuñada (sister-in-law). Other - el padrino (godfather), la madrina (godmother), el novio/la novia (boyfriend/girlfriend or fiancé/fiancée), el prometido/la prometida (fiancé/fiancée). Note: "Los hermanos" can mean siblings (mixed gender) or brothers. Context clarifies meaning.',
          vocabulary: [
            'la familia (family)',
            'el padre/papá (father/dad)',
            'la madre/mamá (mother/mom)',
            'los padres (parents)',
            'el hermano (brother)',
            'la hermana (sister)',
            'los hermanos (siblings/brothers)',
            'el hijo (son)',
            'la hija (daughter)',
            'los hijos (children/sons)',
            'el esposo/marido (husband)',
            'la esposa/mujer (wife)',
            'el abuelo (grandfather)',
            'la abuela (grandmother)',
            'los abuelos (grandparents)',
            'el nieto (grandson)',
            'la nieta (granddaughter)',
            'el tío (uncle)',
            'la tía (aunt)',
            'el primo/la prima (cousin)',
            'el sobrino (nephew)',
            'la sobrina (niece)',
            'el suegro/la suegra (father/mother-in-law)',
            'el yerno (son-in-law)',
            'la nuera (daughter-in-law)',
            'el cuñado/la cuñada (brother/sister-in-law)',
            'el novio/la novia (boyfriend/girlfriend)',
            'el padrino/la madrina (godfather/godmother)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Mi familia es muy grande y unida.',
                pronunciation: 'mee fah-MEE-lyah ehs mwee GRAHN-deh ee oo-NEE-dah',
                english: 'My family is very big and close-knit.'),
            ExampleItem(
                spanish: 'Tengo dos hermanos y una hermana.',
                pronunciation: 'TEN-goh dohs ehr-MAH-nohs ee OO-nah ehr-MAH-nah',
                english: 'I have two brothers and one sister.'),
            ExampleItem(
                spanish: 'Mi padre trabaja en un hotel y mi madre es profesora.',
                pronunciation: 'mee PAH-dreh trah-BAH-hah en oon oh-TEL ee mee MAH-dreh ehs proh-feh-SOH-rah',
                english: 'My father works at a hotel and my mother is a teacher.'),
            ExampleItem(
                spanish: 'Mis abuelos viven en el campo.',
                pronunciation: 'mees ah-BWEH-lohs VEE-ven en el KAHM-poh',
                english: 'My grandparents live in the countryside.'),
            ExampleItem(
                spanish: 'Visito a mis tíos todos los domingos.',
                pronunciation: 'vee-SEE-toh ah mees TEE-ohs TOH-dohs lohs doh-MEEN-gohs',
                english: 'I visit my aunt and uncle every Sunday.'),
            ExampleItem(
                spanish: '¿Cuántos hijos tienes?',
                pronunciation: 'KWAN-tohs EE-hohs TYEH-nes',
                english: 'How many children do you have?'),
            ExampleItem(
                spanish: 'Mi esposa y yo trabajamos en turismo.',
                pronunciation: 'mee es-POH-sah ee yoh trah-bah-HAH-mohs en too-REES-moh',
                english: 'My wife and I work in tourism.'),
            ExampleItem(
                spanish: 'Mis primos vienen de México.',
                pronunciation: 'mees PREE-mohs VYEH-nen deh MEH-hee-koh',
                english: 'My cousins come from Mexico.'),
          ],
          practice: [
            PracticeItem(
              question: 'What is "sister" in Spanish?',
              options: ['la hermana', 'la madre', 'la hija', 'la tía'],
              correctAnswer: 0,
              explanation: '"La hermana" means sister in Spanish. The plural "las hermanas" means sisters.',
            ),
            PracticeItem(
              question: 'How do you say "grandparents" in Spanish?',
              options: ['los padres', 'los tíos', 'los abuelos', 'los primos'],
              correctAnswer: 2,
              explanation: '"Los abuelos" means grandparents. "El abuelo" is grandfather, "la abuela" is grandmother.',
            ),
            PracticeItem(
              question: 'What does "los hermanos" mean?',
              options: ['Only brothers', 'Only sisters', 'Siblings or brothers', 'Parents'],
              correctAnswer: 2,
              explanation: '"Los hermanos" can mean brothers or siblings (mixed gender). "Las hermanas" means sisters specifically.',
            ),
            PracticeItem(
              question: 'How do you say "mother-in-law" in Spanish?',
              options: ['la suegra', 'la cuñada', 'la nuera', 'la madrina'],
              correctAnswer: 0,
              explanation: '"La suegra" means mother-in-law. "El suegro" is father-in-law.',
            ),
          ],
        ),
        ContentSection(
          id: 'places_locations',
          title: 'Places and Locations',
          content:
              'Essential places vocabulary for navigation and conversation. URBAN PLACES: la ciudad (city), el pueblo (town/village), la capital (capital), el centro (downtown/center), el barrio (neighborhood), la calle (street), la avenida (avenue), la plaza (plaza/square), el parque (park), el edificio (building). TOURISM & HOSPITALITY: el hotel (hotel), el hostal (hostel), el resort (resort), la recepción (reception), el lobby (lobby), el restaurante (restaurant), el café (café), el bar (bar), la cafetería (cafeteria), la discoteca (nightclub). TRANSPORTATION: el aeropuerto (airport), la estación (station), la estación de tren (train station), la estación de autobuses (bus station), el puerto (port), la terminal (terminal), la parada (stop), el taxi (taxi stand). ATTRACTIONS: la playa (beach), el museo (museum), el teatro (theater), el cine (cinema/movie theater), el zoológico (zoo), el acuario (aquarium), el parque de diversiones (amusement park), la catedral (cathedral), la iglesia (church), el monumento (monument), las ruinas (ruins). SERVICES: el banco (bank), la oficina (office), el hospital (hospital), la farmacia (pharmacy), la tienda (store), el mercado (market), el supermercado (supermarket), el centro comercial (shopping mall), la gasolinera (gas station), la oficina de correos (post office), la comisaría (police station).',
          vocabulary: [
            'la ciudad (city)',
            'el pueblo (town)',
            'el centro (downtown)',
            'el barrio (neighborhood)',
            'la calle (street)',
            'la plaza (plaza/square)',
            'el parque (park)',
            'el hotel (hotel)',
            'el restaurante (restaurant)',
            'el café (café)',
            'el bar (bar)',
            'el aeropuerto (airport)',
            'la estación (station)',
            'el puerto (port)',
            'la terminal (terminal)',
            'la parada (stop)',
            'la playa (beach)',
            'el museo (museum)',
            'el teatro (theater)',
            'el cine (cinema)',
            'el zoológico (zoo)',
            'la catedral (cathedral)',
            'la iglesia (church)',
            'el banco (bank)',
            'la oficina (office)',
            'el hospital (hospital)',
            'la farmacia (pharmacy)',
            'la tienda (store)',
            'el mercado (market)',
            'el supermercado (supermarket)',
            'el centro comercial (mall)',
            'la gasolinera (gas station)',
            'la comisaría (police station)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Dónde está el hotel más cercano?',
                pronunciation: 'DOHN-deh es-TAH el oh-TEL mahs sehr-KAH-noh',
                english: 'Where is the nearest hotel?'),
            ExampleItem(
                spanish: 'Voy al restaurante del centro.',
                pronunciation: 'voy ahl res-tow-RAHN-teh del SEN-troh',
                english: 'I\'m going to the downtown restaurant.'),
            ExampleItem(
                spanish: 'El aeropuerto está a treinta kilómetros.',
                pronunciation: 'el ah-eh-roh-PWEHR-toh es-TAH ah TREYN-tah kee-LOH-meh-trohs',
                english: 'The airport is thirty kilometers away.'),
            ExampleItem(
                spanish: 'La playa es muy bonita y está cerca.',
                pronunciation: 'lah PLAH-yah ehs mwee boh-NEE-tah ee es-TAH SEHR-kah',
                english: 'The beach is very pretty and is nearby.'),
            ExampleItem(
                spanish: '¿Hay un banco en este barrio?',
                pronunciation: 'ay oon BAHN-koh en ES-teh BAH-rryoh',
                english: 'Is there a bank in this neighborhood?'),
            ExampleItem(
                spanish: 'El museo está en la plaza principal.',
                pronunciation: 'el moo-SEH-oh es-TAH en lah PLAH-sah preen-see-PAHL',
                english: 'The museum is in the main plaza.'),
            ExampleItem(
                spanish: 'Necesito ir a la farmacia y al supermercado.',
                pronunciation: 'neh-seh-SEE-toh eer ah lah far-MAH-syah ee ahl soo-pehr-mehr-KAH-doh',
                english: 'I need to go to the pharmacy and the supermarket.'),
            ExampleItem(
                spanish: 'La estación de tren está al lado del hotel.',
                pronunciation: 'lah es-tah-SYOHN deh tren es-TAH ahl LAH-doh del oh-TEL',
                english: 'The train station is next to the hotel.'),
          ],
          practice: [
            PracticeItem(
              question: 'What is "airport" in Spanish?',
              options: [
                'la estación',
                'el aeropuerto',
                'el puerto',
                'la playa'
              ],
              correctAnswer: 1,
              explanation: '"El aeropuerto" means airport in Spanish. "El puerto" is port, "la estación" is station.',
            ),
            PracticeItem(
              question: 'How do you say "shopping mall" in Spanish?',
              options: ['el mercado', 'la tienda', 'el centro comercial', 'el supermercado'],
              correctAnswer: 2,
              explanation: '"El centro comercial" means shopping mall. "El mercado" is market, "la tienda" is store.',
            ),
            PracticeItem(
              question: 'What is "pharmacy" in Spanish?',
              options: ['la farmacia', 'el hospital', 'la oficina', 'el banco'],
              correctAnswer: 0,
              explanation: '"La farmacia" means pharmacy in Spanish. Important for health-related needs.',
            ),
            PracticeItem(
              question: 'What does "la parada" mean?',
              options: ['The station', 'The stop', 'The airport', 'The street'],
              correctAnswer: 1,
              explanation: '"La parada" means stop (bus stop, taxi stop). "La estación" is station.',
            ),
          ],
        ),
        ContentSection(
          id: 'food_drink',
          title: 'Food and Drink',
          content:
              'Comprehensive food and beverage vocabulary for dining situations. BEVERAGES: el agua (water), el agua mineral (mineral water), el café (coffee), el café con leche (coffee with milk), el café negro (black coffee), el té (tea), el té helado (iced tea), la leche (milk), el jugo/zumo (juice), el jugo de naranja (orange juice), el refresco/la gaseosa (soda), la cerveza (beer), el vino (wine), el vino tinto/blanco (red/white wine), el cóctel (cocktail). BASIC FOODS: el pan (bread), el arroz (rice), la pasta (pasta), las papas/patatas (potatoes), las papas fritas (french fries), la ensalada (salad), la sopa (soup), el huevo (egg), el queso (cheese), la mantequilla (butter). PROTEINS: la carne (meat), el pollo (chicken), el puerco/cerdo (pork), la res/carne de res (beef), el pescado (fish), los mariscos (seafood), el camarón (shrimp), el atún (tuna), el salmón (salmon). FRUITS: las frutas (fruits), la manzana (apple), la naranja (orange), el plátano/banano (banana), la fresa (strawberry), la sandía (watermelon), el mango (mango), la piña (pineapple), la uva (grape). VEGETABLES: las verduras/vegetales (vegetables), la lechuga (lettuce), el tomate (tomato), la cebolla (onion), el ajo (garlic), la zanahoria (carrot), el brócoli (broccoli). MEALS: el desayuno (breakfast), el almuerzo (lunch), la cena (dinner), la merienda (snack), la comida (food/meal). DESSERTS: el postre (dessert), el helado (ice cream), el pastel/la torta (cake), las galletas (cookies), el chocolate (chocolate).',
          vocabulary: [
            'la comida (food/meal)',
            'la bebida (drink/beverage)',
            'el agua (water)',
            'el café (coffee)',
            'el té (tea)',
            'la leche (milk)',
            'el jugo/zumo (juice)',
            'el refresco (soda)',
            'la cerveza (beer)',
            'el vino (wine)',
            'el pan (bread)',
            'el arroz (rice)',
            'la pasta (pasta)',
            'las papas/patatas (potatoes)',
            'la ensalada (salad)',
            'la sopa (soup)',
            'la carne (meat)',
            'el pollo (chicken)',
            'el pescado (fish)',
            'los mariscos (seafood)',
            'las frutas (fruits)',
            'las verduras (vegetables)',
            'la manzana (apple)',
            'la naranja (orange)',
            'el plátano (banana)',
            'el tomate (tomato)',
            'el desayuno (breakfast)',
            'el almuerzo (lunch)',
            'la cena (dinner)',
            'el postre (dessert)',
            'el helado (ice cream)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Quiero un café con leche y pan tostado.',
                pronunciation: 'KYEH-roh oon kah-FEH kohn LEH-cheh ee pahn tohs-TAH-doh',
                english: 'I want a coffee with milk and toasted bread.'),
            ExampleItem(
                spanish: 'Me gusta el pollo con arroz y ensalada.',
                pronunciation: 'meh GOOS-tah el POH-yoh kohn ah-RROHS ee en-sah-LAH-dah',
                english: 'I like chicken with rice and salad.'),
            ExampleItem(
                spanish: 'El desayuno incluye frutas, pan y café.',
                pronunciation: 'el deh-sah-YOO-noh een-KLOO-yeh FROO-tahs, pahn ee kah-FEH',
                english: 'Breakfast includes fruits, bread, and coffee.'),
            ExampleItem(
                spanish: '¿Tienen pescado fresco y mariscos?',
                pronunciation: 'TYEH-nen pes-KAH-doh FRES-koh ee mah-REES-kohs',
                english: 'Do you have fresh fish and seafood?'),
            ExampleItem(
                spanish: 'Para beber, quiero un vino tinto.',
                pronunciation: 'PAH-rah beh-BEHR, KYEH-roh oon VEE-noh TEEN-toh',
                english: 'To drink, I want a red wine.'),
            ExampleItem(
                spanish: 'De postre, me gustaría un helado de chocolate.',
                pronunciation: 'deh POHS-treh, meh goos-tah-REE-ah oon eh-LAH-doh deh choh-koh-LAH-teh',
                english: 'For dessert, I would like a chocolate ice cream.'),
            ExampleItem(
                spanish: 'La sopa de verduras está deliciosa.',
                pronunciation: 'lah SOH-pah deh vehr-DOO-rahs es-TAH deh-lee-SYOH-sah',
                english: 'The vegetable soup is delicious.'),
            ExampleItem(
                spanish: '¿El agua mineral es con gas o sin gas?',
                pronunciation: 'el AH-gwah mee-neh-RAHL es kohn gahs oh seen gahs',
                english: 'Is the mineral water sparkling or still?'),
          ],
          practice: [
            PracticeItem(
              question: 'What is "breakfast" in Spanish?',
              options: ['el almuerzo', 'la cena', 'el desayuno', 'la comida'],
              correctAnswer: 2,
              explanation: '"El desayuno" means breakfast. "El almuerzo" is lunch, "la cena" is dinner.',
            ),
            PracticeItem(
              question: 'How do you say "seafood" in Spanish?',
              options: ['el pescado', 'los mariscos', 'el pollo', 'la carne'],
              correctAnswer: 1,
              explanation: '"Los mariscos" means seafood. "El pescado" is fish specifically.',
            ),
            PracticeItem(
              question: 'What is "ice cream" in Spanish?',
              options: ['el pastel', 'el helado', 'las galletas', 'el chocolate'],
              correctAnswer: 1,
              explanation: '"El helado" means ice cream. "El pastel" is cake, "las galletas" are cookies.',
            ),
            PracticeItem(
              question: 'Which word means both "juice" in different regions?',
              options: ['el café', 'el jugo/zumo', 'el refresco', 'la leche'],
              correctAnswer: 1,
              explanation: '"El jugo" (Latin America) and "el zumo" (Spain) both mean juice. Regional variations are common.',
            ),
          ],
        ),
        ContentSection(
          id: 'colors_descriptions',
          title: 'Colors and Descriptions',
          content:
              'Essential colors and descriptive adjectives for detailed communication. BASIC COLORS: rojo/a (red), azul (blue - doesn\'t change for gender), verde (green - doesn\'t change), amarillo/a (yellow), negro/a (black), blanco/a (white), gris (gray - doesn\'t change), marrón/café (brown - doesn\'t change), rosado/a or rosa (pink), morado/a (purple), anaranjado/a or naranja (orange), dorado/a (golden), plateado/a (silver). Note: Colors ending in -o change to -a for feminine nouns; colors ending in -e or consonants typically don\'t change. SIZE: grande (big/large), pequeño/a (small/little), enorme (enormous), gigante (gigantic), diminuto/a (tiny), mediano/a (medium), largo/a (long), corto/a (short length), alto/a (tall/high), bajo/a (short height), ancho/a (wide), estrecho/a (narrow), gordo/a (fat/thick), delgado/a (thin). QUALITY: bueno/a (good), malo/a (bad), excelente (excellent), perfecto/a (perfect), terrible (terrible), fantástico/a (fantastic), maravilloso/a (marvelous), horrible (horrible). APPEARANCE: bonito/a (pretty), hermoso/a (beautiful), lindo/a (cute/pretty), feo/a (ugly), atractivo/a (attractive), elegante (elegant). AGE/CONDITION: nuevo/a (new), viejo/a (old), antiguo/a (old/ancient), moderno/a (modern), joven (young), fresco/a (fresh), limpio/a (clean), sucio/a (dirty), roto/a (broken). PERSONALITY: simpático/a (nice/friendly), amable (kind), inteligente (intelligent), tonto/a (silly/dumb), divertido/a (fun), aburrido/a (boring), interesante (interesting), trabajador/a (hardworking), perezoso/a (lazy). TEMPERATURE/SENSATION: caliente (hot), frío/a (cold), tibio/a (warm/lukewarm), fresco/a (cool), húmedo/a (humid), seco/a (dry). TASTE: delicioso/a (delicious), rico/a (tasty), sabroso/a (tasty), dulce (sweet), salado/a (salty), amargo/a (bitter), ácido/a (sour), picante (spicy).',
          vocabulary: [
            'el color (color)',
            'rojo/a (red)',
            'azul (blue)',
            'verde (green)',
            'amarillo/a (yellow)',
            'negro/a (black)',
            'blanco/a (white)',
            'gris (gray)',
            'marrón/café (brown)',
            'rosado/a, rosa (pink)',
            'morado/a (purple)',
            'anaranjado/a, naranja (orange)',
            'grande (big)',
            'pequeño/a (small)',
            'largo/a (long)',
            'corto/a (short)',
            'alto/a (tall)',
            'bajo/a (short height)',
            'bueno/a (good)',
            'malo/a (bad)',
            'bonito/a (pretty)',
            'feo/a (ugly)',
            'nuevo/a (new)',
            'viejo/a (old)',
            'limpio/a (clean)',
            'sucio/a (dirty)',
            'caliente (hot)',
            'frío/a (cold)',
            'delicioso/a (delicious)',
            'dulce (sweet)',
            'salado/a (salty)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Tengo un carro rojo y una casa blanca.',
                pronunciation: 'TEN-goh oon KAH-rroh ROH-hoh ee OO-nah KAH-sah BLAHN-kah',
                english: 'I have a red car and a white house.'),
            ExampleItem(
                spanish: 'La habitación es grande y muy limpia.',
                pronunciation: 'lah ah-bee-tah-SYOHN ehs GRAHN-deh ee mwee LEEM-pyah',
                english: 'The room is big and very clean.'),
            ExampleItem(
                spanish: 'El cielo está azul y hace calor.',
                pronunciation: 'el SYEH-loh es-TAH ah-SOOL ee AH-seh kah-LOHR',
                english: 'The sky is blue and it\'s hot.'),
            ExampleItem(
                spanish: 'Necesito una camisa nueva y unos pantalones negros.',
                pronunciation: 'neh-seh-SEE-toh OO-nah kah-MEE-sah NWEH-vah ee OO-nohs pahn-tah-LOH-nes NEH-grohs',
                english: 'I need a new shirt and some black pants.'),
            ExampleItem(
                spanish: 'La comida está deliciosa y no muy picante.',
                pronunciation: 'lah koh-MEE-dah es-TAH deh-lee-SYOH-sah ee noh mwee pee-KAHN-teh',
                english: 'The food is delicious and not very spicy.'),
            ExampleItem(
                spanish: 'Es una persona muy simpática e inteligente.',
                pronunciation: 'ehs OO-nah pehr-SOH-nah mwee seem-PAH-tee-kah eh een-teh-lee-HEN-teh',
                english: 'He/She is a very nice and intelligent person.'),
            ExampleItem(
                spanish: 'Prefiero el café caliente con leche fría.',
                pronunciation: 'preh-FYEH-roh el kah-FEH kah-LYEN-teh kohn LEH-cheh FREE-ah',
                english: 'I prefer hot coffee with cold milk.'),
            ExampleItem(
                spanish: 'Las flores son amarillas, rosadas y moradas.',
                pronunciation: 'lahs FLOH-res sohn ah-mah-REE-yahs, roh-SAH-dahs ee moh-RAH-dahs',
                english: 'The flowers are yellow, pink, and purple.'),
          ],
          practice: [
            PracticeItem(
              question: 'What is "blue" in Spanish?',
              options: ['azul', 'verde', 'rojo', 'negro'],
              correctAnswer: 0,
              explanation: '"Azul" means blue. Note that "azul" doesn\'t change for masculine or feminine.',
            ),
            PracticeItem(
              question: 'How do you say "a small house" in Spanish?',
              options: ['una casa grande', 'una casa pequeña', 'una pequeña casa', 'Both B and C'],
              correctAnswer: 3,
              explanation: 'Both "una casa pequeña" and "una pequeña casa" are correct, though the first is more common.',
            ),
            PracticeItem(
              question: 'What is the feminine form of "blanco"?',
              options: ['blanca', 'blanco', 'blancos', 'blancas'],
              correctAnswer: 0,
              explanation: '"Blanca" is the feminine form. "Blanco" becomes "blanca" for feminine nouns.',
            ),
            PracticeItem(
              question: 'Which color does NOT change for gender?',
              options: ['rojo', 'verde', 'blanco', 'amarillo'],
              correctAnswer: 1,
              explanation: '"Verde" doesn\'t change for gender. Colors like "azul," "verde," and "gris" stay the same.',
            ),
          ],
        ),
        ContentSection(
          id: 'body_health',
          title: 'Body Parts and Health',
          content:
              'Essential vocabulary for health situations and describing physical conditions. BODY PARTS (HEAD): la cabeza (head), el pelo/cabello (hair), la cara (face), los ojos (eyes), la nariz (nose), la boca (mouth), los dientes (teeth), la lengua (tongue), las orejas (ears), el cuello (neck). BODY PARTS (TORSO): el cuerpo (body), el pecho (chest), el estómago (stomach), la espalda (back), el brazo (arm), el codo (elbow), la mano (hand), los dedos (fingers), las piernas (legs), la rodilla (knee), el pie (foot), los dedos del pie (toes). HEALTH & SYMPTOMS: la salud (health), el dolor (pain), la enfermedad (illness), el resfriado (cold), la gripe (flu), la fiebre (fever), la tos (cough), el dolor de cabeza (headache), el dolor de estómago (stomachache), el dolor de garganta (sore throat), la alergia (allergy), la náusea (nausea), el mareo (dizziness), la herida (wound/injury). ACTIONS: doler (to hurt), sentirse (to feel), enfermarse (to get sick), toser (to cough), estornudar (to sneeze). MEDICAL: el médico/doctor (doctor), la enfermera (nurse), el hospital (hospital), la clínica (clinic), la farmacia (pharmacy), la medicina (medicine), la pastilla (pill), el jarabe (syrup), la receta (prescription), la ambulancia (ambulance), la emergencia (emergency).',
          vocabulary: [
            'el cuerpo (body)',
            'la cabeza (head)',
            'el pelo (hair)',
            'los ojos (eyes)',
            'la nariz (nose)',
            'la boca (mouth)',
            'las orejas (ears)',
            'el brazo (arm)',
            'la mano (hand)',
            'los dedos (fingers)',
            'la pierna (leg)',
            'el pie (foot)',
            'el estómago (stomach)',
            'la espalda (back)',
            'la salud (health)',
            'el dolor (pain)',
            'la enfermedad (illness)',
            'el resfriado (cold)',
            'la fiebre (fever)',
            'el dolor de cabeza (headache)',
            'el médico/doctor (doctor)',
            'la enfermera (nurse)',
            'el hospital (hospital)',
            'la farmacia (pharmacy)',
            'la medicina (medicine)',
            'la pastilla (pill)',
            'la emergencia (emergency)',
            'doler (to hurt)',
            'enfermo/a (sick)',
            'sano/a (healthy)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Me duele la cabeza y tengo fiebre.',
                pronunciation: 'meh DWEH-leh lah kah-BEH-sah ee TEN-goh FYEH-breh',
                english: 'My head hurts and I have a fever.'),
            ExampleItem(
                spanish: 'Necesito ir al médico porque me siento mal.',
                pronunciation: 'neh-seh-SEE-toh eer ahl MEH-dee-koh POHR-keh meh SYEN-toh mahl',
                english: 'I need to go to the doctor because I feel bad.'),
            ExampleItem(
                spanish: 'Tengo dolor de estómago desde ayer.',
                pronunciation: 'TEN-goh doh-LOHR deh es-TOH-mah-goh DES-deh ah-YEHR',
                english: 'I have had a stomachache since yesterday.'),
            ExampleItem(
                spanish: '¿Dónde está la farmacia más cercana?',
                pronunciation: 'DOHN-deh es-TAH lah far-MAH-syah mahs sehr-KAH-nah',
                english: 'Where is the nearest pharmacy?'),
            ExampleItem(
                spanish: 'Me corté el dedo y necesito una curita.',
                pronunciation: 'meh kohr-TEH el DEH-doh ee neh-seh-SEE-toh OO-nah koo-REE-tah',
                english: 'I cut my finger and I need a band-aid.'),
            ExampleItem(
                spanish: 'Tengo una alergia a los mariscos.',
                pronunciation: 'TEN-goh OO-nah ah-LEHR-hyah ah lohs mah-REES-kohs',
                english: 'I have an allergy to seafood.'),
            ExampleItem(
                spanish: 'El paciente tiene dolor de garganta y tos.',
                pronunciation: 'el pah-SYEN-teh TYEH-neh doh-LOHR deh gar-GAHN-tah ee tohs',
                english: 'The patient has a sore throat and a cough.'),
            ExampleItem(
                spanish: 'Necesito una receta para esta medicina.',
                pronunciation: 'neh-seh-SEE-toh OO-nah reh-SEH-tah PAH-rah ES-tah meh-dee-SEE-nah',
                english: 'I need a prescription for this medicine.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "I have a headache" in Spanish?',
              options: [
                'Tengo dolor de estómago',
                'Tengo dolor de cabeza',
                'Tengo fiebre',
                'Me duele la pierna'
              ],
              correctAnswer: 1,
              explanation: '"Tengo dolor de cabeza" or "Me duele la cabeza" both mean "I have a headache".',
            ),
            PracticeItem(
              question: 'What is "pharmacy" in Spanish?',
              options: ['el hospital', 'la farmacia', 'la clínica', 'el médico'],
              correctAnswer: 1,
              explanation: '"La farmacia" means pharmacy. This is essential vocabulary for health needs.',
            ),
            PracticeItem(
              question: 'How do you say "I feel sick"?',
              options: ['Me siento bien', 'Me siento mal', 'Estoy feliz', 'Tengo hambre'],
              correctAnswer: 1,
              explanation: '"Me siento mal" means "I feel bad/sick". "Me siento bien" means "I feel good".',
            ),
            PracticeItem(
              question: 'What does "doler" mean?',
              options: ['To feel', 'To hurt', 'To cough', 'To heal'],
              correctAnswer: 1,
              explanation: '"Doler" means "to hurt". Used as: "Me duele la cabeza" (My head hurts).',
            ),
          ],
        ),
        ContentSection(
          id: 'weather_seasons',
          title: 'Weather and Seasons',
          content:
              'Vocabulary for describing climate, weather conditions, and seasons. SEASONS: las estaciones (seasons), la primavera (spring), el verano (summer), el otoño (fall/autumn), el invierno (winter). WEATHER CONDITIONS: el tiempo (weather), el clima (climate), hace calor (it\'s hot), hace frío (it\'s cold), hace fresco (it\'s cool), hace buen tiempo (it\'s nice weather), hace mal tiempo (it\'s bad weather), hace viento (it\'s windy), hace sol (it\'s sunny), está nublado (it\'s cloudy), está despejado (it\'s clear), llueve/está lloviendo (it\'s raining), nieva/está nevando (it\'s snowing). PRECIPITATION: la lluvia (rain), la nieve (snow), la tormenta (storm), el trueno (thunder), el relámpago (lightning), la niebla (fog), el granizo (hail). TEMPERATURE: la temperatura (temperature), caliente (hot), caluroso/a (hot weather), frío/a (cold), templado/a (mild), húmedo/a (humid), seco/a (dry). SKY: el cielo (sky), el sol (sun), la luna (moon), las estrellas (stars), las nubes (clouds), el arcoíris (rainbow). EXPRESSIONS: ¿Qué tiempo hace? (What\'s the weather like?), ¿Cómo está el clima? (How\'s the climate?), Hace buen día (It\'s a nice day). Note: Use "hacer" for temperature and general weather (hace calor), "estar" for conditions (está nublado), and specific verbs for precipitation (llueve, nieva).',
          vocabulary: [
            'el tiempo (weather)',
            'el clima (climate)',
            'las estaciones (seasons)',
            'la primavera (spring)',
            'el verano (summer)',
            'el otoño (fall)',
            'el invierno (winter)',
            'hace calor (it\'s hot)',
            'hace frío (it\'s cold)',
            'hace sol (it\'s sunny)',
            'hace viento (it\'s windy)',
            'llueve (it\'s raining)',
            'nieva (it\'s snowing)',
            'está nublado (it\'s cloudy)',
            'está despejado (it\'s clear)',
            'la lluvia (rain)',
            'la nieve (snow)',
            'la tormenta (storm)',
            'el sol (sun)',
            'las nubes (clouds)',
            'la temperatura (temperature)',
            'caliente (hot)',
            'frío/a (cold)',
            'húmedo/a (humid)',
            'seco/a (dry)',
            'el cielo (sky)',
            'el arcoíris (rainbow)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Qué tiempo hace hoy?',
                pronunciation: 'keh TYEM-poh AH-seh oy',
                english: 'What\'s the weather like today?'),
            ExampleItem(
                spanish: 'Hace mucho calor en verano.',
                pronunciation: 'AH-seh MOO-choh kah-LOHR en veh-RAH-noh',
                english: 'It\'s very hot in summer.'),
            ExampleItem(
                spanish: 'Está lloviendo y hace frío.',
                pronunciation: 'es-TAH yoh-VYEN-doh ee AH-seh FREE-oh',
                english: 'It\'s raining and it\'s cold.'),
            ExampleItem(
                spanish: 'En primavera hace buen tiempo.',
                pronunciation: 'en pree-mah-VEH-rah AH-seh bwen TYEM-poh',
                english: 'In spring the weather is nice.'),
            ExampleItem(
                spanish: 'El cielo está despejado y hace sol.',
                pronunciation: 'el SYEH-loh es-TAH des-peh-HAH-doh ee AH-seh sohl',
                english: 'The sky is clear and it\'s sunny.'),
            ExampleItem(
                spanish: 'Hace mucho viento y está nublado.',
                pronunciation: 'AH-seh MOO-choh VYEN-toh ee es-TAH noo-BLAH-doh',
                english: 'It\'s very windy and cloudy.'),
            ExampleItem(
                spanish: 'La temperatura es perfecta en otoño.',
                pronunciation: 'lah tem-peh-rah-TOO-rah es pehr-FEK-tah en oh-TOH-nyoh',
                english: 'The temperature is perfect in fall.'),
            ExampleItem(
                spanish: 'Nieva mucho en invierno aquí.',
                pronunciation: 'NYEH-vah MOO-choh en een-VYEHR-noh ah-KEE',
                english: 'It snows a lot in winter here.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "It\'s hot" in Spanish?',
              options: ['Hace frío', 'Hace calor', 'Está caliente', 'Hace sol'],
              correctAnswer: 1,
              explanation: '"Hace calor" means "It\'s hot" (weather). Use "hacer" for temperature expressions.',
            ),
            PracticeItem(
              question: 'What is "spring" in Spanish?',
              options: ['el verano', 'el invierno', 'la primavera', 'el otoño'],
              correctAnswer: 2,
              explanation: '"La primavera" is spring. The seasons are: primavera, verano, otoño, invierno.',
            ),
            PracticeItem(
              question: 'How do you say "It\'s raining"?',
              options: ['Hace lluvia', 'Es lluvia', 'Llueve', 'Tiene lluvia'],
              correctAnswer: 2,
              explanation: '"Llueve" or "Está lloviendo" means "It\'s raining". Don\'t use "hacer" with rain.',
            ),
            PracticeItem(
              question: 'What does "está nublado" mean?',
              options: ['It\'s clear', 'It\'s cloudy', 'It\'s sunny', 'It\'s windy'],
              correctAnswer: 1,
              explanation: '"Está nublado" means "It\'s cloudy". "Nublado" comes from "nube" (cloud).',
            ),
          ],
        ),
        ContentSection(
          id: 'numbers_counting',
          title: 'Numbers and Counting',
          content:
              'Complete number system for counting, prices, and quantities. CARDINAL NUMBERS 0-20: cero (0), uno (1), dos (2), tres (3), cuatro (4), cinco (5), seis (6), siete (7), ocho (8), nueve (9), diez (10), once (11), doce (12), trece (13), catorce (14), quince (15), dieciséis (16), diecisiete (17), dieciocho (18), diecinueve (19), veinte (20). TENS: veinte (20), treinta (30), cuarenta (40), cincuenta (50), sesenta (60), setenta (70), ochenta (80), noventa (90). COMPOUND NUMBERS 21-99: veintiuno (21), veintidós (22), treinta y uno (31), cuarenta y cinco (45), noventa y nueve (99). Note: 21-29 are written as one word (veinti-), 31+ use "y" (treinta y uno). HUNDREDS: cien/ciento (100), doscientos (200), trescientos (300), cuatrocientos (400), quinientos (500), seiscientos (600), setecientos (700), ochocientos (800), novecientos (900). Note: Use "cien" for exactly 100, "ciento" for 101-199. Hundreds agree with gender: doscientas personas (200 people - fem.). THOUSANDS: mil (1,000), dos mil (2,000), diez mil (10,000), cien mil (100,000). MILLIONS: un millón (1,000,000), dos millones (2,000,000). ORDINAL NUMBERS: primero/a (1st), segundo/a (2nd), tercero/a (3rd), cuarto/a (4th), quinto/a (5th), sexto/a (6th), séptimo/a (7th), octavo/a (8th), noveno/a (9th), décimo/a (10th). Note: Primero and tercero drop the -o before masculine singular nouns: el primer día (the first day). EXPRESSIONS: ¿Cuántos? (How many?), un poco (a little), mucho/a (a lot), varios/as (several), todos/as (all), ninguno/a (none).',
          vocabulary: [
            'el número (number)',
            'cero (zero)',
            'uno (one)',
            'dos (two)',
            'tres (three)',
            'cuatro (four)',
            'cinco (five)',
            'seis (six)',
            'siete (seven)',
            'ocho (eight)',
            'nueve (nine)',
            'diez (ten)',
            'once (eleven)',
            'doce (twelve)',
            'veinte (twenty)',
            'treinta (thirty)',
            'cuarenta (forty)',
            'cincuenta (fifty)',
            'cien/ciento (one hundred)',
            'mil (one thousand)',
            'un millón (one million)',
            'primero/a (first)',
            'segundo/a (second)',
            'tercero/a (third)',
            'último/a (last)',
            'contar (to count)',
            'la cantidad (quantity)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Tengo veinticinco años.',
                pronunciation: 'TEN-goh veyn-tee-SEEN-koh AH-nyohs',
                english: 'I am twenty-five years old.'),
            ExampleItem(
                spanish: 'La habitación cuesta ciento cincuenta dólares.',
                pronunciation: 'lah ah-bee-tah-SYOHN KWES-tah SYEN-toh seen-KWEN-tah DOH-lah-res',
                english: 'The room costs one hundred fifty dollars.'),
            ExampleItem(
                spanish: 'Hay más de mil turistas en la playa.',
                pronunciation: 'ay mahs deh meel too-REES-tahs en lah PLAH-yah',
                english: 'There are more than a thousand tourists on the beach.'),
            ExampleItem(
                spanish: 'Mi número de teléfono es tres-dos-uno-cinco-cuatro-seis-siete.',
                pronunciation: 'mee NOO-meh-roh deh teh-LEH-foh-noh es trehs-dohs-OO-noh-SEEN-koh-KWAH-troh-seys-SYEH-teh',
                english: 'My phone number is 3-2-1-5-4-6-7.'),
            ExampleItem(
                spanish: 'Es el primer hotel de la ciudad.',
                pronunciation: 'es el pree-MEHR oh-TEL deh lah syoo-DAHD',
                english: 'It\'s the first hotel in the city.'),
            ExampleItem(
                spanish: 'Necesito dos habitaciones para cuatro personas.',
                pronunciation: 'neh-seh-SEE-toh dohs ah-bee-tah-SYOH-nes PAH-rah KWAH-troh pehr-SOH-nahs',
                english: 'I need two rooms for four people.'),
            ExampleItem(
                spanish: 'El tour cuesta quinientos pesos por persona.',
                pronunciation: 'el toor KWES-tah kee-NYEN-tohs PEH-sohs pohr pehr-SOH-nah',
                english: 'The tour costs five hundred pesos per person.'),
            ExampleItem(
                spanish: 'Somos dieciocho estudiantes en la clase.',
                pronunciation: 'SOH-mohs dyeh-syoh-choh es-too-DYAN-tes en lah KLAH-seh',
                english: 'We are eighteen students in the class.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "15" in Spanish?',
              options: ['quince', 'cincuenta', 'catorce', 'dieciséis'],
              correctAnswer: 0,
              explanation: '"Quince" is fifteen. Numbers 11-15 have unique names.',
            ),
            PracticeItem(
              question: 'What is the correct form: "100 dollars"?',
              options: ['ciento dólares', 'cien dólares', 'un ciento dólares', 'cientos dólares'],
              correctAnswer: 1,
              explanation: 'Use "cien" for exactly 100: "cien dólares". Use "ciento" for 101-199.',
            ),
            PracticeItem(
              question: 'How do you write "31" in Spanish?',
              options: ['treinta uno', 'treinta y uno', 'treintiuno', 'treintayuno'],
              correctAnswer: 1,
              explanation: '"Treinta y uno" is correct. Use "y" for numbers 31+. Only 21-29 are one word.',
            ),
            PracticeItem(
              question: 'What is "first" in Spanish (masculine)?',
              options: ['uno', 'primero', 'primer', 'Both B and C'],
              correctAnswer: 3,
              explanation: '"Primero" is used alone, "primer" before masculine singular nouns: "el primer día".',
            ),
          ],
        ),
        ContentSection(
          id: 'clothing_accessories',
          title: 'Clothing and Accessories',
          content:
              'Essential vocabulary for shopping and describing what people wear. TOPS: la ropa (clothing), la camisa (shirt), la camiseta (t-shirt), la blusa (blouse), el suéter (sweater), la chaqueta (jacket), el abrigo (coat), el vestido (dress). BOTTOMS: los pantalones (pants), los jeans/vaqueros (jeans), la falda (skirt), los shorts (shorts). FOOTWEAR: los zapatos (shoes), las sandalias (sandals), las botas (boots), los tenis/zapatillas (sneakers), los calcetines (socks). ACCESSORIES: el sombrero (hat), la gorra (cap), los lentes/gafas (glasses), los lentes de sol (sunglasses), el cinturón (belt), la corbata (tie), la bufanda (scarf), los guantes (gloves), el reloj (watch), el bolso/la cartera (purse/bag), la mochila (backpack), la maleta (suitcase), el paraguas (umbrella). UNDERWEAR/SLEEPWEAR: la ropa interior (underwear), el traje de baño (swimsuit), el pijama (pajamas). JEWELRY: las joyas (jewelry), el collar (necklace), los aretes/pendientes (earrings), el anillo (ring), la pulsera (bracelet). MATERIALS: el algodón (cotton), la lana (wool), el cuero (leather), la seda (silk), el plástico (plastic). VERBS: llevar/usar (to wear), ponerse (to put on), quitarse (to take off), probarse (to try on). SIZES: la talla/el tamaño (size), pequeño/a (small), mediano/a (medium), grande (large), extra grande (extra large).',
          vocabulary: [
            'la ropa (clothing)',
            'la camisa (shirt)',
            'la camiseta (t-shirt)',
            'el pantalón (pants)',
            'los jeans (jeans)',
            'el vestido (dress)',
            'la falda (skirt)',
            'los zapatos (shoes)',
            'las sandalias (sandals)',
            'los tenis (sneakers)',
            'el sombrero (hat)',
            'la gorra (cap)',
            'los lentes (glasses)',
            'el cinturón (belt)',
            'la chaqueta (jacket)',
            'el abrigo (coat)',
            'el suéter (sweater)',
            'el bolso (purse)',
            'la mochila (backpack)',
            'la maleta (suitcase)',
            'el traje de baño (swimsuit)',
            'el collar (necklace)',
            'los aretes (earrings)',
            'la talla (size)',
            'llevar/usar (to wear)',
            'ponerse (to put on)',
            'probarse (to try on)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Necesito una camisa nueva y unos pantalones.',
                pronunciation: 'neh-seh-SEE-toh OO-nah kah-MEE-sah NWEH-vah ee OO-nohs pahn-tah-LOH-nes',
                english: 'I need a new shirt and some pants.'),
            ExampleItem(
                spanish: '¿Dónde están mis zapatos y mi mochila?',
                pronunciation: 'DOHN-deh es-TAHN mees sah-PAH-tohs ee mee moh-CHEE-lah',
                english: 'Where are my shoes and my backpack?'),
            ExampleItem(
                spanish: 'Ella lleva un vestido rojo muy bonito.',
                pronunciation: 'EH-yah YEH-vah oon ves-TEE-doh ROH-hoh mwee boh-NEE-toh',
                english: 'She is wearing a very pretty red dress.'),
            ExampleItem(
                spanish: '¿Puedo probarme esta chaqueta?',
                pronunciation: 'PWEH-doh proh-BAR-meh ES-tah chah-KEH-tah',
                english: 'Can I try on this jacket?'),
            ExampleItem(
                spanish: 'No olvides tu traje de baño para la playa.',
                pronunciation: 'noh ohl-VEE-des too TRAH-heh deh BAH-nyoh PAH-rah lah PLAH-yah',
                english: 'Don\'t forget your swimsuit for the beach.'),
            ExampleItem(
                spanish: '¿Qué talla usa usted?',
                pronunciation: 'keh TAH-yah OO-sah oos-TED',
                english: 'What size do you wear?'),
            ExampleItem(
                spanish: 'Hace frío, ponte el abrigo y la bufanda.',
                pronunciation: 'AH-seh FREE-oh, POHN-teh el ah-BREE-goh ee lah boo-FAHN-dah',
                english: 'It\'s cold, put on the coat and scarf.'),
            ExampleItem(
                spanish: 'Me gustan estos lentes de sol.',
                pronunciation: 'meh GOOS-tahn ES-tohs LEN-tes deh sohl',
                english: 'I like these sunglasses.'),
          ],
          practice: [
            PracticeItem(
              question: 'What is "shoes" in Spanish?',
              options: ['los calcetines', 'los zapatos', 'las botas', 'los tenis'],
              correctAnswer: 1,
              explanation: '"Los zapatos" means shoes. "Las botas" are boots, "los tenis" are sneakers.',
            ),
            PracticeItem(
              question: 'How do you say "I need a swimsuit"?',
              options: [
                'Necesito un traje de baño',
                'Necesito una piscina',
                'Necesito la playa',
                'Necesito nadar'
              ],
              correctAnswer: 0,
              explanation: '"Necesito un traje de baño" means "I need a swimsuit". Essential for beach/pool.',
            ),
            PracticeItem(
              question: 'What does "llevar" mean?',
              options: ['To buy', 'To wear', 'To wash', 'To iron'],
              correctAnswer: 1,
              explanation: '"Llevar" means "to wear" or "to carry". "Ella lleva un vestido" = She is wearing a dress.',
            ),
            PracticeItem(
              question: 'What is "backpack" in Spanish?',
              options: ['la maleta', 'el bolso', 'la mochila', 'la cartera'],
              correctAnswer: 2,
              explanation: '"La mochila" means backpack. "La maleta" is suitcase, "el bolso" is purse.',
            ),
          ],
        ),
      ],
    );
  }

  // Topic 7: Spanish Grammar
  static TopicContent _getSpanishGrammarTopic() {
    return TopicContent(
      id: 'spanish_grammar',
      title: 'Basic Spanish Grammar',
      description: 'Understanding fundamental Spanish sentence structure',
      color: Colors.red,
      icon: Icons.school,
      sections: [
        ContentSection(
          id: 'sentence_structure',
          title: 'Spanish Sentence Structure',
          content:
              'Spanish follows Subject-Verb-Object (SVO) order, similar to English. However, Spanish is more flexible and often omits subject pronouns since the verb conjugation indicates the subject. Key differences from English: 1) Adjectives typically come AFTER nouns (una casa blanca = a white house, NOT blanca casa), though some common adjectives can precede nouns (un buen día = a good day). 2) Spanish doesn\'t use "do/does" for questions - simply use intonation or invert subject-verb: ¿Hablas español? = Do you speak Spanish? 3) Double negatives are standard: No tengo nada = I don\'t have anything (literally "I don\'t have nothing"). 4) The subject can be placed after the verb for emphasis or in questions: Habla Juan = Juan speaks. Word order flexibility allows for emphasis through positioning.',
          vocabulary: [
            'la oración (sentence)',
            'el sujeto (subject)',
            'el verbo (verb)',
            'el objeto (object)',
            'el complemento (complement)',
            'la estructura (structure)',
            'el adjetivo (adjective)',
            'el sustantivo (noun)',
            'la pregunta (question)',
            'la afirmación (statement)',
            'la negación (negation)',
            'el orden (order)',
            'la palabra (word)',
            'la frase (phrase)',
            'flexible (flexible)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Yo hablo español.',
                pronunciation: 'yoh AH-bloh es-pah-NYOHL',
                english: 'I speak Spanish. (Subject + Verb + Object)'),
            ExampleItem(
                spanish: 'Hablo español.',
                pronunciation: 'AH-bloh es-pah-NYOHL',
                english: 'I speak Spanish. (subject omitted - verb shows "I")'),
            ExampleItem(
                spanish: 'María come una manzana roja.',
                pronunciation: 'mah-REE-ah KOH-meh OO-nah man-SAH-nah ROH-hah',
                english: 'María eats a red apple. (adjective after noun)'),
            ExampleItem(
                spanish: '¿Hablas inglés?',
                pronunciation: 'AH-blahs een-GLES',
                english: 'Do you speak English? (question by intonation)'),
            ExampleItem(
                spanish: 'No tengo nada.',
                pronunciation: 'noh TEN-goh NAH-dah',
                english: 'I don\'t have anything. (double negative)'),
            ExampleItem(
                spanish: 'El libro azul está en la mesa.',
                pronunciation: 'el LEE-broh ah-SOOL es-TAH en lah MEH-sah',
                english: 'The blue book is on the table.'),
            ExampleItem(
                spanish: '¿Dónde trabaja tu hermano?',
                pronunciation: 'DOHN-deh trah-BAH-hah too ehr-MAH-noh',
                english: 'Where does your brother work?'),
          ],
          practice: [
            PracticeItem(
              question: 'Where do adjectives usually go in Spanish?',
              options: [
                'Always before the noun',
                'Usually after the noun',
                'Either position',
                'Never used'
              ],
              correctAnswer: 1,
              explanation:
                  'Most Spanish adjectives come after the noun they describe, unlike English. Example: "casa blanca" not "blanca casa".',
            ),
            PracticeItem(
              question: 'Which is correct: "No tengo nada" or "No tengo algo"?',
              options: [
                'No tengo algo',
                'No tengo nada',
                'Both are correct',
                'Neither is correct'
              ],
              correctAnswer: 1,
              explanation:
                  '"No tengo nada" is correct. Spanish uses double negatives: no + verb + negative word.',
            ),
            PracticeItem(
              question: 'Can you omit the subject pronoun in Spanish?',
              options: [
                'Never',
                'Only in formal speech',
                'Yes, very commonly',
                'Only with "yo"'
              ],
              correctAnswer: 2,
              explanation:
                  'Spanish commonly omits subject pronouns because verb conjugations indicate the subject. "Hablo" clearly means "I speak".',
            ),
          ],
        ),
        ContentSection(
          id: 'subject_pronouns',
          title: 'Subject Pronouns',
          content:
              'Spanish subject pronouns: SINGULAR - yo (I), tú (you-informal), usted/Ud. (you-formal), él (he), ella (she). PLURAL - nosotros/nosotras (we masculine/feminine), vosotros/vosotras (you all-Spain informal), ustedes/Uds. (you all-formal, or all in Latin America), ellos/ellas (they masculine/feminine). Important notes: 1) "Tú" is informal for friends, family, children, peers; "usted" is formal for strangers, elders, professionals, showing respect. 2) In Latin America, "ustedes" is used for all "you all" situations. In Spain, "vosotros" is informal and "ustedes" is formal. 3) Gender matters: "nosotros" for all-male or mixed groups; "nosotras" for all-female groups. Same with ellos/ellas and vosotros/vosotras. 4) Subject pronouns are often omitted in Spanish because verb endings indicate the subject, but they\'re used for emphasis or clarity: "Yo hablo español, pero él habla inglés" (I speak Spanish, but he speaks English).',
          vocabulary: [
            'yo (I)',
            'tú (you-informal singular)',
            'usted/Ud. (you-formal singular)',
            'él (he)',
            'ella (she)',
            'nosotros (we-masculine/mixed)',
            'nosotras (we-feminine)',
            'vosotros (you all-informal Spain)',
            'vosotras (you all-feminine Spain)',
            'ustedes/Uds. (you all-formal/Latin America)',
            'ellos (they-masculine/mixed)',
            'ellas (they-feminine)',
            'el pronombre (pronoun)',
            'singular (singular)',
            'plural (plural)',
            'formal (formal)',
            'informal (informal)',
            'masculino (masculine)',
            'femenino (feminine)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Yo soy estudiante.',
                pronunciation: 'yoh soy es-too-DYAN-teh',
                english: 'I am a student.'),
            ExampleItem(
                spanish: 'Tú eres mi amigo.',
                pronunciation: 'too EH-rehs mee ah-MEE-goh',
                english: 'You are my friend. (informal)'),
            ExampleItem(
                spanish: 'Usted es muy amable.',
                pronunciation: 'oos-TED es mwee ah-MAH-bleh',
                english: 'You are very kind. (formal)'),
            ExampleItem(
                spanish: 'Nosotros trabajamos en un hotel.',
                pronunciation: 'noh-SOH-trohs trah-bah-HAH-mohs en oon oh-TEL',
                english: 'We work in a hotel. (masculine or mixed group)'),
            ExampleItem(
                spanish: 'Ellas son de España.',
                pronunciation: 'EH-yahs sohn deh es-PAH-nyah',
                english: 'They are from Spain. (all females)'),
            ExampleItem(
                spanish: 'Ustedes hablan muy bien.',
                pronunciation: 'oos-TEH-des AH-blahn mwee byen',
                english: 'You all speak very well.'),
            ExampleItem(
                spanish: 'Él es médico y ella es profesora.',
                pronunciation: 'el es MEH-dee-koh ee EH-yah es proh-feh-SOH-rah',
                english: 'He is a doctor and she is a teacher.'),
          ],
          practice: [
            PracticeItem(
              question:
                  'Which pronoun would you use with your teacher in Spanish?',
              options: ['tú', 'usted', 'vosotros', 'él'],
              correctAnswer: 1,
              explanation:
                  'Use "usted" for formal situations, including speaking to teachers, elders, or people you don\'t know well.',
            ),
            PracticeItem(
              question: 'Which pronoun means "we" for a group of all women?',
              options: ['nosotros', 'nosotras', 'ellas', 'vosotras'],
              correctAnswer: 1,
              explanation:
                  '"Nosotras" is used for "we" when referring to an all-female group. "Nosotros" is used for all-male or mixed groups.',
            ),
            PracticeItem(
              question: 'In Latin America, how do you say "you all" (informal)?',
              options: ['tú', 'vosotros', 'ustedes', 'usted'],
              correctAnswer: 2,
              explanation:
                  'In Latin America, "ustedes" is used for all "you all" situations, both formal and informal. "Vosotros" is only used in Spain.',
            ),
            PracticeItem(
              question: 'When should you include subject pronouns in Spanish?',
              options: [
                'Always',
                'Never',
                'For emphasis or clarity',
                'Only in questions'
              ],
              correctAnswer: 2,
              explanation:
                  'Subject pronouns are often omitted but used for emphasis or clarity, like contrasting subjects: "Yo hablo español, pero él habla francés".',
            ),
          ],
        ),
        ContentSection(
          id: 'ser_estar',
          title: 'Ser vs. Estar (To Be)',
          content:
              'Spanish has two verbs meaning "to be": SER and ESTAR. This is one of the most challenging concepts for English speakers. SER (permanent/inherent) is used for: 1) Identity/Profession: Soy doctor (I am a doctor), 2) Origin/Nationality: Somos de México (We are from Mexico), 3) Time/Dates: Son las tres (It\'s three o\'clock), Es lunes (It\'s Monday), 4) Characteristics/Descriptions: Ella es alta (She is tall), 5) Possession: Es mi libro (It\'s my book), 6) Material: La mesa es de madera (The table is made of wood), 7) Relationships: Él es mi hermano (He is my brother). ESTAR (temporary/conditional) is used for: 1) Location: Estoy en casa (I am at home), 2) Temporary States: Estoy cansado (I am tired), 3) Emotions: Estamos felices (We are happy), 4) Progressive Actions: Está lloviendo (It is raining), 5) Results of Actions: La puerta está abierta (The door is open). Conjugations - SER: yo soy, tú eres, él/ella/usted es, nosotros somos, ellos/ustedes son. ESTAR: yo estoy, tú estás, él/ella/usted está, nosotros estamos, ellos/ustedes están. Some adjectives change meaning with ser vs estar: ser listo = to be smart; estar listo = to be ready.',
          vocabulary: [
            'ser (to be - permanent/inherent)',
            'estar (to be - temporary/location)',
            'la identidad (identity)',
            'la profesión (profession)',
            'el origen (origin)',
            'la nacionalidad (nationality)',
            'la ubicación (location)',
            'la característica (characteristic)',
            'temporal (temporary)',
            'permanente (permanent)',
            'la emoción (emotion)',
            'el estado (state)',
            'la descripción (description)',
            'la posesión (possession)',
            'el material (material)',
            'la relación (relationship)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Soy estudiante de turismo.',
                pronunciation: 'soy es-too-DYAN-teh deh too-REES-moh',
                english: 'I am a tourism student. (SER - identity/profession)'),
            ExampleItem(
                spanish: 'Estoy en el hotel.',
                pronunciation: 'es-TOY en el oh-TEL',
                english: 'I am at the hotel. (ESTAR - location)'),
            ExampleItem(
                spanish: 'Ella es alta y simpática.',
                pronunciation: 'EH-yah ehs AHL-tah ee seem-PAH-tee-kah',
                english: 'She is tall and nice. (SER - inherent characteristics)'),
            ExampleItem(
                spanish: 'Él está cansado hoy.',
                pronunciation: 'el es-TAH kan-SAH-doh oy',
                english: 'He is tired today. (ESTAR - temporary state)'),
            ExampleItem(
                spanish: 'Son las nueve de la mañana.',
                pronunciation: 'sohn lahs NWEH-veh deh lah mah-NYAH-nah',
                english: 'It\'s nine in the morning. (SER - time)'),
            ExampleItem(
                spanish: 'La comida está deliciosa.',
                pronunciation: 'lah koh-MEE-dah es-TAH deh-lee-SYOH-sah',
                english: 'The food is delicious. (ESTAR - current condition)'),
            ExampleItem(
                spanish: 'Somos de Filipinas.',
                pronunciation: 'SOH-mohs deh fee-lee-PEE-nahs',
                english: 'We are from the Philippines. (SER - origin)'),
            ExampleItem(
                spanish: 'Estamos muy contentos con el servicio.',
                pronunciation: 'es-TAH-mohs mwee kohn-TEN-tohs kohn el sehr-VEE-syoh',
                english: 'We are very happy with the service. (ESTAR - emotion)'),
            ExampleItem(
                spanish: 'Soy listo. / Estoy listo.',
                pronunciation: 'soy LEES-toh / es-TOY LEES-toh',
                english: 'I am smart. / I am ready. (meaning changes!)'),
          ],
          practice: [
            PracticeItem(
              question: 'Which verb do you use to say "I am at the beach"?',
              options: ['ser', 'estar', 'tener', 'hacer'],
              correctAnswer: 1,
              explanation:
                  'Use ESTAR for location: "Estoy en la playa" (I am at the beach). Location always uses ESTAR.',
            ),
            PracticeItem(
              question: 'How do you say "She is a doctor" in Spanish?',
              options: ['Ella está doctora', 'Ella es doctora', 'Ella ser doctora', 'Ella estar doctora'],
              correctAnswer: 1,
              explanation:
                  'Use SER for professions: "Ella es doctora". Professions, identity, and occupations always use SER.',
            ),
            PracticeItem(
              question: 'Which sentence is correct for "I am tired"?',
              options: ['Soy cansado', 'Estoy cansado', 'Ser cansado', 'Es cansado'],
              correctAnswer: 1,
              explanation:
                  '"Estoy cansado" is correct. Use ESTAR for temporary states and conditions like being tired.',
            ),
            PracticeItem(
              question: 'What time expression uses SER?',
              options: ['Location', 'Emotions', 'Time of day', 'Temporary states'],
              correctAnswer: 2,
              explanation:
                  'Time and dates always use SER: "Son las tres" (It\'s three o\'clock), "Es martes" (It\'s Tuesday).',
            ),
          ],
        ),
        ContentSection(
          id: 'basic_verbs',
          title: 'Basic Regular Verbs',
          content:
              'Spanish has three regular verb groups based on infinitive endings: -AR verbs (hablar = to speak, trabajar = to work, estudiar = to study), -ER verbs (comer = to eat, beber = to drink, aprender = to learn), -IR verbs (vivir = to live, escribir = to write, abrir = to open). To conjugate regular verbs: 1) Remove the infinitive ending (-ar, -er, or -ir), 2) Add the appropriate ending for the subject. PRESENT TENSE ENDINGS: -AR verbs: yo -o, tú -as, él/ella/usted -a, nosotros -amos, ellos/ustedes -an. Example: hablar → hablo, hablas, habla, hablamos, hablan. -ER verbs: yo -o, tú -es, él/ella/usted -e, nosotros -emos, ellos/ustedes -en. Example: comer → como, comes, come, comemos, comen. -IR verbs: yo -o, tú -es, él/ella/usted -e, nosotros -imos, ellos/ustedes -en. Example: vivir → vivo, vives, vive, vivimos, viven. NOTE: Most common verbs are IRREGULAR and don\'t follow these patterns: ser (to be), estar (to be), tener (to have), hacer (to do/make), ir (to go), venir (to come), poder (can/to be able), querer (to want), saber (to know), conocer (to know/meet). These must be memorized separately.',
          vocabulary: [
            'el verbo (verb)',
            'regular (regular)',
            'irregular (irregular)',
            'el infinitivo (infinitive)',
            'la conjugación (conjugation)',
            'la terminación (ending)',
            'hablar (to speak/talk)',
            'trabajar (to work)',
            'estudiar (to study)',
            'comer (to eat)',
            'beber (to drink)',
            'aprender (to learn)',
            'vivir (to live)',
            'escribir (to write)',
            'abrir (to open)',
            'tener (to have)',
            'hacer (to do/make)',
            'ir (to go)',
            'venir (to come)',
            'poder (can/to be able)',
            'querer (to want)',
            'saber (to know facts)',
            'conocer (to know people/places)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Yo hablo español. Tú hablas inglés. Él habla francés.',
                pronunciation: 'yoh AH-bloh es-pah-NYOHL. too AH-blahs een-GLES. el AH-blah frahn-SES',
                english: 'I speak Spanish. You speak English. He speaks French.'),
            ExampleItem(
                spanish: 'Nosotros trabajamos en un hotel.',
                pronunciation: 'noh-SOH-trohs trah-bah-HAH-mohs en oon oh-TEL',
                english: 'We work in a hotel. (-AR verb: trabajar)'),
            ExampleItem(
                spanish: 'Ella come en el restaurante.',
                pronunciation: 'EH-yah KOH-meh en el res-tow-RAHN-teh',
                english: 'She eats at the restaurant. (-ER verb: comer)'),
            ExampleItem(
                spanish: 'Ellos viven en la ciudad.',
                pronunciation: 'EH-yohs VEE-ven en lah syoo-DAHD',
                english: 'They live in the city. (-IR verb: vivir)'),
            ExampleItem(
                spanish: 'Yo estudio turismo y trabajo en un hotel.',
                pronunciation: 'yoh es-TOO-dyoh too-REES-moh ee trah-BAH-hoh en oon oh-TEL',
                english: 'I study tourism and work in a hotel.'),
            ExampleItem(
                spanish: '¿Tú bebes café o té?',
                pronunciation: 'too BEH-bes kah-FEH oh teh',
                english: 'Do you drink coffee or tea?'),
            ExampleItem(
                spanish: 'Nosotros aprendemos español todos los días.',
                pronunciation: 'noh-SOH-trohs ah-pren-DEH-mohs es-pah-NYOHL TOH-dohs lohs DEE-ahs',
                english: 'We learn Spanish every day.'),
            ExampleItem(
                spanish: 'Los turistas escriben en el libro de visitas.',
                pronunciation: 'lohs too-REES-tahs es-KREE-ben en el LEE-broh deh vee-SEE-tahs',
                english: 'The tourists write in the guestbook.'),
          ],
          practice: [
            PracticeItem(
              question:
                  'What is the correct conjugation: "Yo ___ español" (hablar)?',
              options: ['habla', 'hablo', 'hablas', 'hablan'],
              correctAnswer: 1,
              explanation:
                  'With "yo", -AR verbs take the ending "-o": yo hablo. Remove -ar and add -o.',
            ),
            PracticeItem(
              question: 'How do you conjugate "comer" (to eat) for "nosotros"?',
              options: ['comen', 'comemos', 'comimos', 'comamos'],
              correctAnswer: 1,
              explanation:
                  'For -ER verbs with "nosotros", use -emos: nosotros comemos. This is present tense.',
            ),
            PracticeItem(
              question: 'Which verb is irregular?',
              options: ['hablar', 'comer', 'vivir', 'ser'],
              correctAnswer: 3,
              explanation:
                  '"Ser" is irregular and doesn\'t follow regular conjugation patterns. It must be memorized: soy, eres, es, somos, son.',
            ),
            PracticeItem(
              question: 'What ending do -IR verbs take with "tú"?',
              options: ['-o', '-es', '-e', '-imos'],
              correctAnswer: 1,
              explanation:
                  '-IR verbs with "tú" take the ending "-es": tú vives, tú escribes, tú abres.',
            ),
          ],
        ),
        ContentSection(
          id: 'articles',
          title: 'Definite and Indefinite Articles',
          content:
              'Spanish articles (words meaning "the" or "a/an") must agree with the noun\'s gender and number. DEFINITE ARTICLES ("the"): el (masculine singular), la (feminine singular), los (masculine plural), las (feminine plural). Examples: el hotel, la habitación, los hoteles, las habitaciones. INDEFINITE ARTICLES ("a/an/some"): un (masculine singular), una (feminine singular), unos (masculine plural), unas (feminine plural). Examples: un taxi, una mesa, unos días, unas maletas. GENDER RULES: Most nouns ending in -o are masculine (el libro), most ending in -a are feminine (la casa). Exceptions: el día (day), el mapa (map), el problema (problem) are masculine; la mano (hand), la foto (photo) are feminine. Nouns ending in -ción, -sión, -dad, -tad are feminine: la estación, la reservación, la ciudad. Nouns ending in -ma from Greek are often masculine: el programa, el sistema, el tema. Always learn nouns with their articles to memorize gender. Plural forms: add -s to vowels (hotel → hoteles), -es to consonants (ciudad → ciudades).',
          vocabulary: [
            'el artículo (article)',
            'definido (definite)',
            'indefinido (indefinite)',
            'el género (gender)',
            'masculino (masculine)',
            'femenino (feminine)',
            'singular (singular)',
            'plural (plural)',
            'el (the - masculine singular)',
            'la (the - feminine singular)',
            'los (the - masculine plural)',
            'las (the - feminine plural)',
            'un (a/an - masculine)',
            'una (a/an - feminine)',
            'unos (some - masculine)',
            'unas (some - feminine)',
            'el sustantivo (noun)',
            'la concordancia (agreement)'
          ],
          examples: [
            ExampleItem(
                spanish: 'El hotel está cerca de la playa.',
                pronunciation: 'el oh-TEL es-TAH SEHR-kah deh lah PLAH-yah',
                english: 'The hotel is near the beach. (el = masc., la = fem.)'),
            ExampleItem(
                spanish: 'Necesito una habitación y un taxi.',
                pronunciation: 'neh-seh-SEE-toh OO-nah ah-bee-tah-SYOHN ee oon TAHK-see',
                english: 'I need a room and a taxi. (una = fem., un = masc.)'),
            ExampleItem(
                spanish: 'Los turistas visitan las playas.',
                pronunciation: 'lohs too-REES-tahs vee-SEE-tahn lahs PLAH-yahs',
                english: 'The tourists visit the beaches. (los = masc. plural, las = fem. plural)'),
            ExampleItem(
                spanish: 'Tengo unos libros y unas revistas.',
                pronunciation: 'TEN-goh OO-nohs LEE-brohs ee OO-nahs reh-VEES-tahs',
                english: 'I have some books and some magazines.'),
            ExampleItem(
                spanish: 'La estación de autobuses está lejos.',
                pronunciation: 'lah es-tah-SYOHN deh ow-toh-BOO-ses es-TAH LEH-hohs',
                english: 'The bus station is far. (estación ends in -ción = feminine)'),
            ExampleItem(
                spanish: 'El día es perfecto para la playa.',
                pronunciation: 'el DEE-ah es pehr-FEK-toh PAH-rah lah PLAH-yah',
                english: 'The day is perfect for the beach. (día ends in -a but is masculine)'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the correct article: "___ habitación"?',
              options: ['el', 'la', 'los', 'las'],
              correctAnswer: 1,
              explanation:
                  '"La habitación" is correct. Words ending in -ción are feminine and use "la" (singular) or "las" (plural).',
            ),
            PracticeItem(
              question: 'Which article goes with "hoteles" (hotels)?',
              options: ['el', 'la', 'los', 'las'],
              correctAnswer: 2,
              explanation:
                  '"Los hoteles" is correct. "Hotel" is masculine, and "los" is used for masculine plural nouns.',
            ),
            PracticeItem(
              question: 'How do you say "a taxi" in Spanish?',
              options: ['el taxi', 'un taxi', 'una taxi', 'la taxi'],
              correctAnswer: 1,
              explanation:
                  '"Un taxi" is correct. "Taxi" is masculine, so use "un" for "a taxi" and "el" for "the taxi".',
            ),
            PracticeItem(
              question: 'Why is it "el día" not "la día"?',
              options: [
                'It\'s a mistake',
                'Día is an exception - masculine despite ending in -a',
                'Both are correct',
                'It depends on the region'
              ],
              correctAnswer: 1,
              explanation:
                  '"Día" is one of several exceptions - it\'s masculine despite ending in -a. Other examples: el mapa, el problema, el sistema.',
            ),
          ],
        ),
        ContentSection(
          id: 'adjectives_agreement',
          title: 'Adjective Agreement',
          content:
              'Spanish adjectives must agree in GENDER and NUMBER with the nouns they describe. GENDER: Adjectives ending in -o change to -a for feminine: rojo/roja (red), nuevo/nueva (new), pequeño/pequeña (small). Adjectives ending in -e or consonants often stay the same: grande (big), fácil (easy), azul (blue) - though some add -a for feminine: español/española, inglés/inglesa. NUMBER: Add -s to adjectives ending in vowels: rojo → rojos, grande → grandes. Add -es to adjectives ending in consonants: fácil → fáciles, azul → azules. POSITION: Most adjectives follow the noun: casa blanca (white house), libro interesante (interesting book). Some common adjectives precede the noun and may change meaning: buen/bueno (good), mal/malo (bad), gran/grande (great/big). Examples: un buen día (a good day) vs. un día bueno (a good day - emphasis), un gran hombre (a great man) vs. un hombre grande (a big man). Common descriptive adjectives: bonito/a (pretty), feo/a (ugly), alto/a (tall), bajo/a (short), gordo/a (fat), delgado/a (thin), joven (young), viejo/a (old), nuevo/a (new), caro/a (expensive), barato/a (cheap).',
          vocabulary: [
            'el adjetivo (adjective)',
            'la concordancia (agreement)',
            'el género (gender)',
            'el número (number)',
            'bueno/a (good)',
            'malo/a (bad)',
            'grande (big/great)',
            'pequeño/a (small)',
            'nuevo/a (new)',
            'viejo/a (old)',
            'bonito/a (pretty)',
            'feo/a (ugly)',
            'alto/a (tall)',
            'bajo/a (short)',
            'rojo/a (red)',
            'azul (blue)',
            'blanco/a (white)',
            'negro/a (black)',
            'fácil (easy)',
            'difícil (difficult)',
            'caro/a (expensive)',
            'barato/a (cheap)',
            'limpio/a (clean)',
            'sucio/a (dirty)'
          ],
          examples: [
            ExampleItem(
                spanish: 'El hotel nuevo es muy grande.',
                pronunciation: 'el oh-TEL NWEH-voh es mwee GRAHN-deh',
                english: 'The new hotel is very big. (masculine singular)'),
            ExampleItem(
                spanish: 'La habitación blanca está limpia.',
                pronunciation: 'lah ah-bee-tah-SYOHN BLAHN-kah es-TAH LEEM-pyah',
                english: 'The white room is clean. (feminine singular)'),
            ExampleItem(
                spanish: 'Los turistas españoles son amables.',
                pronunciation: 'lohs too-REES-tahs es-pah-NYOH-les sohn ah-MAH-bles',
                english: 'The Spanish tourists are kind. (masculine plural)'),
            ExampleItem(
                spanish: 'Las playas bonitas están cerca.',
                pronunciation: 'lahs PLAH-yahs boh-NEE-tahs es-TAHN SEHR-kah',
                english: 'The pretty beaches are nearby. (feminine plural)'),
            ExampleItem(
                spanish: 'Un gran hotel. Un hotel grande.',
                pronunciation: 'oon grahn oh-TEL. oon oh-TEL GRAHN-deh',
                english: 'A great hotel. A big hotel. (position changes meaning)'),
            ExampleItem(
                spanish: 'Tengo un coche rojo y una casa azul.',
                pronunciation: 'TEN-goh oon KOH-cheh ROH-hoh ee OO-nah KAH-sah ah-SOOL',
                english: 'I have a red car and a blue house.'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the feminine form of "pequeño"?',
              options: ['pequeños', 'pequeña', 'pequeñas', 'pequeñe'],
              correctAnswer: 1,
              explanation:
                  '"Pequeña" is the feminine singular form. Adjectives ending in -o change to -a for feminine nouns.',
            ),
            PracticeItem(
              question: 'How do you say "the tall women" in Spanish?',
              options: ['las mujeres altas', 'los mujeres altos', 'la mujer alta', 'las mujeres alto'],
              correctAnswer: 0,
              explanation:
                  '"Las mujeres altas" is correct. "Mujeres" is feminine plural, so the adjective must be "altas" (feminine plural).',
            ),
            PracticeItem(
              question: 'Where does the adjective usually go in "a white house"?',
              options: ['una casa blanca', 'una blanca casa', 'Both are correct', 'Neither is correct'],
              correctAnswer: 0,
              explanation:
                  '"Una casa blanca" is correct. Most Spanish adjectives follow the noun, unlike English.',
            ),
            PracticeItem(
              question: 'What\'s the difference: "un gran hotel" vs "un hotel grande"?',
              options: [
                'No difference',
                'Gran = great, grande = big',
                'Gran = big, grande = great',
                'One is incorrect'
              ],
              correctAnswer: 1,
              explanation:
                  '"Gran" before the noun means "great" (quality), while "grande" after means "big" (size). Position changes meaning.',
            ),
          ],
        ),
        ContentSection(
          id: 'question_words',
          title: 'Question Words (Interrogatives)',
          content:
              'Spanish question words always carry accent marks and are used to ask for information. Essential interrogatives: ¿Qué? (What?), ¿Quién?/¿Quiénes? (Who? - singular/plural), ¿Cuál?/¿Cuáles? (Which?/What? - singular/plural), ¿Dónde? (Where?), ¿Adónde? (To where?), ¿De dónde? (From where?), ¿Cuándo? (When?), ¿Por qué? (Why?), ¿Cómo? (How?/What?), ¿Cuánto/a/os/as? (How much/many?). IMPORTANT DISTINCTIONS: "¿Qué?" asks for definitions or general information: ¿Qué es esto? (What is this?). "¿Cuál?" asks for selection from options: ¿Cuál es tu nombre? (What is your name? - literally "which"). "¿Dónde?" asks location: ¿Dónde está? (Where is it?). "¿Adónde?" asks destination with motion verbs: ¿Adónde vas? (Where are you going?). "¿De dónde?" asks origin: ¿De dónde eres? (Where are you from?). "¿Cuánto?" agrees with nouns: ¿Cuánto dinero? (How much money?), ¿Cuánta agua? (How much water?), ¿Cuántos días? (How many days?), ¿Cuántas personas? (How many people?). Questions can be formed by: 1) Using question words, 2) Inverting subject-verb, 3) Simply using rising intonation. All written questions use inverted question marks: ¿...?',
          vocabulary: [
            '¿Qué? (What?)',
            '¿Quién? (Who? - singular)',
            '¿Quiénes? (Who? - plural)',
            '¿Cuál? (Which?/What? - singular)',
            '¿Cuáles? (Which?/What? - plural)',
            '¿Dónde? (Where?)',
            '¿Adónde? (To where?)',
            '¿De dónde? (From where?)',
            '¿Cuándo? (When?)',
            '¿Por qué? (Why?)',
            '¿Cómo? (How?)',
            '¿Cuánto/a? (How much?)',
            '¿Cuántos/as? (How many?)',
            'la pregunta (question)',
            'la respuesta (answer)',
            'preguntar (to ask)',
            'responder (to answer)',
            'el interrogativo (interrogative)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Qué es esto?',
                pronunciation: 'keh es ES-toh',
                english: 'What is this?'),
            ExampleItem(
                spanish: '¿Dónde está el hotel?',
                pronunciation: 'DOHN-deh es-TAH el oh-TEL',
                english: 'Where is the hotel?'),
            ExampleItem(
                spanish: '¿Cuánto cuesta la habitación?',
                pronunciation: 'KWAN-toh KWES-tah lah ah-bee-tah-SYOHN',
                english: 'How much does the room cost?'),
            ExampleItem(
                spanish: '¿Cuántas personas vienen?',
                pronunciation: 'KWAN-tahs pehr-SOH-nahs VYEH-nen',
                english: 'How many people are coming? (feminine plural)'),
            ExampleItem(
                spanish: '¿De dónde eres?',
                pronunciation: 'deh DOHN-deh EH-res',
                english: 'Where are you from?'),
            ExampleItem(
                spanish: '¿Cómo te llamas?',
                pronunciation: 'KOH-moh teh YAH-mahs',
                english: 'What\'s your name? (How do you call yourself?)'),
            ExampleItem(
                spanish: '¿Adónde vas?',
                pronunciation: 'ah-DOHN-deh vahs',
                english: 'Where are you going (to)?'),
            ExampleItem(
                spanish: '¿Por qué estudias español?',
                pronunciation: 'pohr keh es-TOO-dyahs es-pah-NYOHL',
                english: 'Why do you study Spanish?'),
            ExampleItem(
                spanish: '¿Cuál es tu número de teléfono?',
                pronunciation: 'kwahl es too NOO-meh-roh deh teh-LEH-foh-noh',
                english: 'What is your phone number? (Which is...)'),
          ],
          practice: [
            PracticeItem(
              question: 'Which word asks "Where are you from?"',
              options: ['¿Dónde?', '¿Adónde?', '¿De dónde?', '¿Cuándo?'],
              correctAnswer: 2,
              explanation:
                  '"¿De dónde?" asks about origin/where from. "¿Dónde?" asks location, "¿Adónde?" asks destination.',
            ),
            PracticeItem(
              question: 'How do you ask "How many people?" in Spanish?',
              options: ['¿Cuánto personas?', '¿Cuánta personas?', '¿Cuántos personas?', '¿Cuántas personas?'],
              correctAnswer: 3,
              explanation:
                  '"¿Cuántas personas?" is correct. "Personas" is feminine plural, so use "cuántas" (feminine plural).',
            ),
            PracticeItem(
              question: 'What\'s the difference between "¿Qué?" and "¿Cuál?"',
              options: [
                'No difference',
                'Qué = definition, Cuál = selection',
                'Qué = formal, Cuál = informal',
                'They\'re interchangeable'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿Qué?" asks for definitions/general info. "¿Cuál?" asks for selection/choice. Example: "¿Cuál es tu nombre?" (What/Which is your name?)',
            ),
            PracticeItem(
              question: 'How do you ask "Why?" in Spanish?',
              options: ['¿Por qué?', '¿Porque?', '¿Para qué?', '¿Qué?'],
              correctAnswer: 0,
              explanation:
                  '"¿Por qué?" (two words, with accent) means "Why?". "Porque" (one word, no accent) means "because".',
            ),
          ],
        ),
        ContentSection(
          id: 'possessive_adjectives',
          title: 'Possessive Adjectives',
          content:
              'Possessive adjectives show ownership and must agree with the thing possessed, NOT the possessor. SHORT FORMS (before nouns): mi/mis (my), tu/tus (your-informal), su/sus (your-formal, his, her, its, their), nuestro/a/os/as (our), vuestro/a/os/as (your-Spain informal). AGREEMENT RULES: "Mi" and "tu" only change for plural: mi libro, mis libros (my book/books), tu casa, tus casas (your house/houses). "Nuestro" and "vuestro" change for gender AND number: nuestro hotel (our hotel-masc.), nuestra habitación (our room-fem.), nuestros amigos (our friends-masc. plural), nuestras maletas (our suitcases-fem. plural). "Su" can mean his, her, your (formal), or their: su libro = his/her/your/their book. Context clarifies meaning, or use: el libro de él (his book), el libro de ella (her book), el libro de usted (your book), el libro de ellos (their book). LONG FORMS (after nouns, for emphasis): mío/a/os/as (mine), tuyo/a/os/as (yours), suyo/a/os/as (his/hers/yours/theirs), nuestro/a/os/as (ours), vuestro/a/os/as (yours). Example: un amigo mío (a friend of mine), una amiga tuya (a friend of yours). To say "mine/yours/etc." as pronouns, use: el mío, la mía, los míos, las mías with article.',
          vocabulary: [
            'mi/mis (my)',
            'tu/tus (your-informal)',
            'su/sus (your-formal/his/her/their)',
            'nuestro/a/os/as (our)',
            'vuestro/a/os/as (your-plural Spain)',
            'mío/a/os/as (mine)',
            'tuyo/a/os/as (yours)',
            'suyo/a/os/as (his/hers/yours/theirs)',
            'el poseedor (possessor)',
            'la posesión (possession)',
            'el adjetivo posesivo (possessive adjective)',
            'el pronombre posesivo (possessive pronoun)',
            'de (of)',
            'pertenecer (to belong)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Mi habitación es grande.',
                pronunciation: 'mee ah-bee-tah-SYOHN es GRAHN-deh',
                english: 'My room is big.'),
            ExampleItem(
                spanish: 'Tus maletas están aquí.',
                pronunciation: 'toos mah-LEH-tahs es-TAHN ah-KEE',
                english: 'Your suitcases are here. (informal, plural)'),
            ExampleItem(
                spanish: 'Nuestro hotel está cerca de la playa.',
                pronunciation: 'NWES-troh oh-TEL es-TAH SEHR-kah deh lah PLAH-yah',
                english: 'Our hotel is near the beach. (masculine)'),
            ExampleItem(
                spanish: 'Nuestra reservación es para mañana.',
                pronunciation: 'NWES-trah reh-sehr-vah-SYOHN es PAH-rah mah-NYAH-nah',
                english: 'Our reservation is for tomorrow. (feminine)'),
            ExampleItem(
                spanish: 'Su pasaporte, por favor.',
                pronunciation: 'soo pah-sah-POHR-teh, pohr fah-VOHR',
                english: 'Your passport, please. (formal - could also mean his/her)'),
            ExampleItem(
                spanish: 'El hotel es nuestro. / Es nuestro hotel.',
                pronunciation: 'el oh-TEL es NWES-troh / es NWES-troh oh-TEL',
                english: 'The hotel is ours. / It\'s our hotel.'),
            ExampleItem(
                spanish: 'Un amigo mío trabaja aquí.',
                pronunciation: 'oon ah-MEE-goh MEE-oh trah-BAH-hah ah-KEE',
                english: 'A friend of mine works here. (long form)'),
            ExampleItem(
                spanish: '¿Esta maleta es tuya?',
                pronunciation: 'ES-tah mah-LEH-tah es TOO-yah',
                english: 'Is this suitcase yours? (long form)'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "our rooms" (habitaciones - feminine)?',
              options: ['nuestro habitaciones', 'nuestros habitaciones', 'nuestra habitaciones', 'nuestras habitaciones'],
              correctAnswer: 3,
              explanation:
                  '"Nuestras habitaciones" is correct. "Habitaciones" is feminine plural, so use "nuestras".',
            ),
            PracticeItem(
              question: 'What does "su libro" mean?',
              options: ['My book', 'Your book only', 'His/her/your/their book', 'Our book'],
              correctAnswer: 2,
              explanation:
                  '"Su" can mean his, her, your (formal), or their book. Context determines the exact meaning.',
            ),
            PracticeItem(
              question: 'How do you say "my suitcases" in Spanish?',
              options: ['mi maletas', 'mis maletas', 'mi maleta', 'mís maletas'],
              correctAnswer: 1,
              explanation:
                  '"Mis maletas" is correct. "Mi" becomes "mis" for plural nouns: mi maleta (singular), mis maletas (plural).',
            ),
            PracticeItem(
              question: 'Which form is used AFTER nouns for emphasis?',
              options: ['mi', 'tu', 'mío', 'su'],
              correctAnswer: 2,
              explanation:
                  'Long forms like "mío, tuyo, suyo" come after nouns: "un amigo mío" (a friend of mine). Short forms come before.',
            ),
          ],
        ),
        ContentSection(
          id: 'present_progressive',
          title: 'Present Progressive (Gerund)',
          content:
              'The present progressive expresses actions happening RIGHT NOW, equivalent to English "-ing" forms. FORMATION: estar (conjugated) + gerund (-ando/-iendo). GERUND FORMATION: -AR verbs: remove -ar, add -ando: hablar → hablando (speaking), trabajar → trabajando (working). -ER/-IR verbs: remove -er/-ir, add -iendo: comer → comiendo (eating), escribir → escribiendo (writing). IRREGULAR GERUNDS: leer → leyendo (reading), ir → yendo (going), decir → diciendo (saying), dormir → durmiendo (sleeping), pedir → pidiendo (asking for), venir → viniendo (coming), poder → pudiendo (being able). STEM-CHANGING VERBS: Some -ir verbs change e→i or o→u: servir → sirviendo, preferir → prefiriendo, morir → muriendo. USAGE: Spanish uses present progressive LESS than English. Use it only for actions happening at this moment: "Estoy hablando por teléfono" (I am speaking on the phone right now). For habitual actions or future plans, use simple present: "Trabajo mañana" (I work tomorrow), NOT "Estoy trabajando mañana". Example conjugations with hablar: estoy hablando, estás hablando, está hablando, estamos hablando, están hablando.',
          vocabulary: [
            'el gerundio (gerund)',
            'el presente progresivo (present progressive)',
            'estar + gerundio (to be doing)',
            'hablando (speaking)',
            'trabajando (working)',
            'comiendo (eating)',
            'bebiendo (drinking)',
            'escribiendo (writing)',
            'leyendo (reading)',
            'durmiendo (sleeping)',
            'haciendo (doing/making)',
            'yendo (going)',
            'viniendo (coming)',
            'estudiando (studying)',
            'viviendo (living)',
            'ahora (now)',
            'en este momento (at this moment)',
            'actualmente (currently)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Estoy trabajando en el hotel.',
                pronunciation: 'es-TOY trah-bah-HAHN-doh en el oh-TEL',
                english: 'I am working at the hotel (right now).'),
            ExampleItem(
                spanish: '¿Qué estás haciendo?',
                pronunciation: 'keh es-TAHS ah-SYEN-doh',
                english: 'What are you doing (right now)?'),
            ExampleItem(
                spanish: 'Ella está comiendo en el restaurante.',
                pronunciation: 'EH-yah es-TAH koh-MYEN-doh en el res-tow-RAHN-teh',
                english: 'She is eating at the restaurant (right now).'),
            ExampleItem(
                spanish: 'Estamos estudiando español.',
                pronunciation: 'es-TAH-mohs es-too-DYAN-doh es-pah-NYOHL',
                english: 'We are studying Spanish (right now).'),
            ExampleItem(
                spanish: 'Los turistas están llegando al hotel.',
                pronunciation: 'lohs too-REES-tahs es-TAHN yeh-GAHN-doh ahl oh-TEL',
                english: 'The tourists are arriving at the hotel (right now).'),
            ExampleItem(
                spanish: '¿Estás leyendo el menú?',
                pronunciation: 'es-TAHS leh-YEN-doh el meh-NOO',
                english: 'Are you reading the menu? (irregular: leer → leyendo)'),
            ExampleItem(
                spanish: 'Estoy sirviendo a los clientes.',
                pronunciation: 'es-TOY seer-VYEN-doh ah lohs KLYEN-tes',
                english: 'I am serving the clients. (stem change: e→i)'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the gerund of "hablar"?',
              options: ['habliendo', 'hablando', 'hablendo', 'hablar'],
              correctAnswer: 1,
              explanation:
                  '"Hablando" is correct. -AR verbs form gerunds by removing -ar and adding -ando.',
            ),
            PracticeItem(
              question: 'How do you say "I am eating" in Spanish?',
              options: ['Soy comiendo', 'Estoy comiendo', 'Estar comiendo', 'Tengo comiendo'],
              correctAnswer: 1,
              explanation:
                  '"Estoy comiendo" is correct. Use estar (not ser) + gerund for present progressive.',
            ),
            PracticeItem(
              question: 'What is the gerund of "leer" (to read)?',
              options: ['leendo', 'leyendo', 'leiendo', 'liendo'],
              correctAnswer: 1,
              explanation:
                  '"Leyendo" is correct. "Leer" is irregular: the i changes to y between vowels.',
            ),
            PracticeItem(
              question: 'When should you use present progressive in Spanish?',
              options: [
                'For all present actions',
                'Only for actions happening right now',
                'For future plans',
                'For habitual actions'
              ],
              correctAnswer: 1,
              explanation:
                  'Use present progressive only for actions happening at this very moment, not for habitual or future actions.',
            ),
          ],
        ),
      ],
    );
  }

  // Topic 8: Gender of Nouns
  static TopicContent _getGenderNounsTopic() {
    return TopicContent(
      id: 'gender_nouns',
      title: 'Gender of Spanish Nouns',
      description: 'Understanding masculine and feminine nouns',
      color: Colors.pink,
      icon: Icons.wc,
      sections: [
        ContentSection(
          id: 'gender_intro',
          title: 'Introduction to Gender',
          content:
              'Every Spanish noun has a gender: masculine (el) or feminine (la). Gender is grammatical, not based on logic. You must learn the gender with each noun. Gender affects articles, adjectives, and pronouns. Generally, nouns ending in -o are masculine, nouns ending in -a are feminine, but there are many exceptions.',
          vocabulary: [
            'masculino (masculine)',
            'femenino (feminine)',
            'el género (gender)',
            'el sustantivo (noun)',
            'el artículo (article)'
          ],
          examples: [
            ExampleItem(
                spanish: 'el libro (m)',
                pronunciation: 'el LEE-broh',
                english: 'the book - masculine'),
            ExampleItem(
                spanish: 'la mesa (f)',
                pronunciation: 'lah MEH-sah',
                english: 'the table - feminine'),
            ExampleItem(
                spanish: 'el hotel (m)',
                pronunciation: 'el oh-TEL',
                english: 'the hotel - masculine'),
            ExampleItem(
                spanish: 'la habitación (f)',
                pronunciation: 'lah ah-bee-tah-SYOHN',
                english: 'the room - feminine'),
          ],
          practice: [
            PracticeItem(
              question: 'The word "libro" (book) is:',
              options: ['Masculine', 'Feminine', 'Both', 'Neither'],
              correctAnswer: 0,
              explanation: '"Libro" is masculine: el libro.',
            ),
          ],
        ),
        ContentSection(
          id: 'gender_patterns',
          title: 'Common Gender Patterns',
          content:
              'Gender patterns: MASCULINE endings: -o (el libro), -or (el profesor), -aje (el viaje), -ma (el problema). FEMININE endings: -a (la casa), -ción (la estación), -dad (la ciudad), -tad (la libertad), -ez (la vez). Exceptions: el día (masculine), la mano (feminine), la foto (feminine - short for fotografía).',
          vocabulary: [
            'la terminación (ending)',
            'la regla (rule)',
            'la excepción (exception)',
            'el patrón (pattern)',
            'común (common)'
          ],
          examples: [
            ExampleItem(
                spanish: 'el profesor (m)',
                pronunciation: 'el proh-feh-SOHR',
                english: 'the teacher (-or = masculine)'),
            ExampleItem(
                spanish: 'la estación (f)',
                pronunciation: 'lah es-tah-SYOHN',
                english: 'the station (-ción = feminine)'),
            ExampleItem(
                spanish: 'el problema (m)',
                pronunciation: 'el proh-BLEH-mah',
                english: 'the problem (-ma = masculine exception)'),
            ExampleItem(
                spanish: 'la ciudad (f)',
                pronunciation: 'lah syoo-DAHD',
                english: 'the city (-dad = feminine)'),
          ],
          practice: [
            PracticeItem(
              question: 'Words ending in -ción are usually:',
              options: ['Masculine', 'Feminine', 'Either', 'No gender'],
              correctAnswer: 1,
              explanation: 'Words ending in -ción are typically feminine.',
            ),
          ],
        ),
        ContentSection(
          id: 'articles',
          title: 'Definite and Indefinite Articles',
          content:
              'Spanish articles: DEFINITE (the): el (masculine singular), la (feminine singular), los (masculine plural), las (feminine plural). INDEFINITE (a/an/some): un (masculine singular), una (feminine singular), unos (masculine plural), unas (feminine plural). Articles must agree with noun gender and number.',
          vocabulary: [
            'el artículo definido (definite article)',
            'el artículo indefinido (indefinite article)',
            'singular (singular)',
            'plural (plural)',
            'concordar (to agree)'
          ],
          examples: [
            ExampleItem(
                spanish: 'el/un hotel',
                pronunciation: 'el/oon oh-TEL',
                english: 'the/a hotel'),
            ExampleItem(
                spanish: 'la/una playa',
                pronunciation: 'lah/OO-nah PLAH-yah',
                english: 'the/a beach'),
            ExampleItem(
                spanish: 'los/unos hoteles',
                pronunciation: 'lohs/OO-nohs oh-TEH-lehs',
                english: 'the/some hotels'),
            ExampleItem(
                spanish: 'las/unas playas',
                pronunciation: 'lahs/OO-nahs PLAH-yahs',
                english: 'the/some beaches'),
          ],
          practice: [
            PracticeItem(
              question:
                  'What is the correct article for "habitación" (feminine)?',
              options: ['el', 'la', 'un', 'los'],
              correctAnswer: 1,
              explanation:
                  '"La" is the definite article for feminine singular nouns.',
            ),
          ],
        ),
        ContentSection(
          id: 'plural_formation',
          title: 'Making Nouns Plural',
          content:
              'Plural rules: (1) If noun ends in vowel, add -s: libro → libros, casa → casas. (2) If noun ends in consonant, add -es: hotel → hoteles, ciudad → ciudades. (3) If noun ends in -z, change to -ces: lápiz → lápices. (4) If noun ends in stressed vowel + s, no change: lunes → lunes. Articles and adjectives must also be plural.',
          vocabulary: [
            'el plural (plural)',
            'el singular (singular)',
            'añadir (to add)',
            'cambiar (to change)',
            'la vocal (vowel)',
            'la consonante (consonant)'
          ],
          examples: [
            ExampleItem(
                spanish: 'el libro → los libros',
                pronunciation: 'el LEE-broh → lohs LEE-brohs',
                english: 'the book → the books'),
            ExampleItem(
                spanish: 'la mesa → las mesas',
                pronunciation: 'lah MEH-sah → lahs MEH-sahs',
                english: 'the table → the tables'),
            ExampleItem(
                spanish: 'el hotel → los hoteles',
                pronunciation: 'el oh-TEL → lohs oh-TEH-lehs',
                english: 'the hotel → the hotels'),
            ExampleItem(
                spanish: 'el lápiz → los lápices',
                pronunciation: 'el LAH-pees → lohs LAH-pee-sehs',
                english: 'the pencil → the pencils'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the plural of "el restaurante"?',
              options: [
                'los restaurantes',
                'los restaurants',
                'las restaurantes',
                'el restaurantes'
              ],
              correctAnswer: 0,
              explanation: 'Add -s to nouns ending in vowel: los restaurantes.',
            ),
          ],
        ),
      ],
    );
  }

  // Topic 9: Basic Phrases for Tourism
  static TopicContent _getBasicPhrasesTourismTopic() {
    return TopicContent(
      id: 'basic_phrases_tourism',
      title: 'Basic Phrases for Tourism',
      description: 'Essential phrases for the tourism industry',
      color: Colors.amber,
      icon: Icons.flight,
      sections: [
        ContentSection(
          id: 'greetings_courtesy',
          title: 'Greetings and Courtesy',
          content:
              'Essential polite expressions: Buenos días (Good morning) - used until noon, Buenas tardes (Good afternoon/evening) - used from noon until sunset, Buenas noches (Good night) - used after sunset, Hola (Hello) - informal greeting for any time, Adiós (Goodbye) - formal farewell, Hasta luego (See you later) - casual goodbye, Por favor (Please) - essential for polite requests, Gracias (Thank you), Muchas gracias (Thank you very much), De nada (You\'re welcome), Disculpe/Perdón (Excuse me) - disculpe is more formal, Lo siento (I\'m sorry), Con permiso (Excuse me when passing), Mucho gusto (Nice to meet you), Encantado/a (Delighted to meet you). Always use these to be polite and professional. In tourism, courtesy is paramount. Remember to adjust formality based on context: use "señor" (sir), "señora" (madam), or "señorita" (miss) for extra politeness.',
          vocabulary: [
            'Buenos días (Good morning)',
            'Buenas tardes (Good afternoon)',
            'Buenas noches (Good night)',
            'Hola (Hello)',
            'Adiós (Goodbye)',
            'Hasta luego (See you later)',
            'Por favor (Please)',
            'Gracias (Thank you)',
            'Muchas gracias (Thank you very much)',
            'De nada (You\'re welcome)',
            'Disculpe (Excuse me - formal)',
            'Perdón (Excuse me - informal)',
            'Lo siento (I\'m sorry)',
            'Con permiso (Excuse me when passing)',
            'Mucho gusto (Nice to meet you)',
            'Encantado/a (Delighted)',
            'señor (sir/Mr.)',
            'señora (madam/Mrs.)',
            'señorita (miss/Ms.)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Buenos días, señor. ¿Cómo está usted?',
                pronunciation: 'BWEH-nohs DEE-ahs, seh-NYOHR. KOH-moh es-TAH oos-TED',
                english: 'Good morning, sir. How are you?'),
            ExampleItem(
                spanish: 'Muchas gracias por su ayuda.',
                pronunciation: 'MOO-chahs GRAH-syahs pohr soo ah-YOO-dah',
                english: 'Thank you very much for your help.'),
            ExampleItem(
                spanish: 'Disculpe, ¿dónde está el baño?',
                pronunciation: 'dees-KOOL-peh, DOHN-deh es-TAH el BAH-nyoh',
                english: 'Excuse me, where is the bathroom?'),
            ExampleItem(
                spanish: 'Con permiso, voy a pasar.',
                pronunciation: 'kohn pehr-MEE-soh, voy ah pah-SAHR',
                english: 'Excuse me, I\'m going to pass through.'),
            ExampleItem(
                spanish: 'Mucho gusto en conocerle.',
                pronunciation: 'MOO-choh GOOS-toh en koh-noh-SEHR-leh',
                english: 'Nice to meet you.'),
            ExampleItem(
                spanish: 'Lo siento mucho por el inconveniente.',
                pronunciation: 'loh SYEN-toh MOO-choh pohr el een-kohn-veh-NYEN-teh',
                english: 'I\'m very sorry for the inconvenience.'),
          ],
          practice: [
            PracticeItem(
              question: 'What does "Disculpe" mean?',
              options: ['Thank you', 'Excuse me', 'Goodbye', 'Hello'],
              correctAnswer: 1,
              explanation:
                  '"Disculpe" is the formal way to say "excuse me" in Spanish. Use it when addressing strangers or in professional settings.',
            ),
            PracticeItem(
              question: 'When should you use "Buenas tardes"?',
              options: ['Before noon', 'From noon to sunset', 'After sunset', 'Anytime'],
              correctAnswer: 1,
              explanation:
                  '"Buenas tardes" is used from noon until sunset. After sunset, use "Buenas noches".',
            ),
            PracticeItem(
              question: 'How do you say "Nice to meet you" in Spanish?',
              options: ['Gracias', 'Mucho gusto', 'Por favor', 'De nada'],
              correctAnswer: 1,
              explanation:
                  '"Mucho gusto" literally means "much pleasure" and is used to say "nice to meet you".',
            ),
          ],
        ),
        ContentSection(
          id: 'hotel_phrases',
          title: 'Hotel and Accommodation',
          content:
              'Key hotel phrases: Tengo una reservación (I have a reservation), Mi reservación es a nombre de... (My reservation is under the name of...), Quisiera una habitación (I would like a room), ¿Para cuántas noches? (For how many nights?), ¿Para cuántas personas? (For how many people?), ¿Dónde está el ascensor? (Where is the elevator?), ¿A qué hora es el desayuno? (What time is breakfast?), ¿A qué hora es el check-out? (What time is check-out?), La llave, por favor (The key, please), ¿Hay wifi? (Is there wifi?), ¿Cuál es la contraseña? (What is the password?), ¿Tienen servicio de habitaciones? (Do you have room service?), Necesito toallas extras (I need extra towels), El aire acondicionado no funciona (The air conditioning doesn\'t work), ¿Pueden limpiar la habitación? (Can you clean the room?), ¿Dónde está la piscina? (Where is the pool?), ¿Tienen gimnasio? (Do you have a gym?), Mi habitación es la número... (My room is number...).',
          vocabulary: [
            'el hotel (hotel)',
            'la habitación (room)',
            'la reservación/reserva (reservation)',
            'la llave (key)',
            'la tarjeta (card/key card)',
            'el ascensor (elevator)',
            'las escaleras (stairs)',
            'el desayuno (breakfast)',
            'el check-in (check-in)',
            'el check-out (check-out)',
            'la maleta (suitcase)',
            'el equipaje (luggage)',
            'la piscina (pool)',
            'el gimnasio (gym)',
            'el wifi (wifi)',
            'la contraseña (password)',
            'las toallas (towels)',
            'el aire acondicionado (air conditioning)',
            'la calefacción (heating)',
            'el servicio de habitaciones (room service)',
            'la recepción (reception)',
            'el botones (bellboy)',
            'el estacionamiento (parking)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Tengo una reservación a nombre de García para tres noches.',
                pronunciation:
                    'TEN-goh OO-nah reh-sehr-vah-SYOHN ah NOHM-breh deh gar-SEE-ah PAH-rah trehs NOH-ches',
                english: 'I have a reservation under the name García for three nights.'),
            ExampleItem(
                spanish: 'Quisiera una habitación doble con vista al mar.',
                pronunciation:
                    'kee-SYEH-rah OO-nah ah-bee-tah-SYOHN DOH-bleh kohn VEES-tah ahl mahr',
                english: 'I would like a double room with an ocean view.'),
            ExampleItem(
                spanish: '¿Dónde están los baños del lobby?',
                pronunciation: 'DOHN-deh es-TAHN lohs BAH-nyohs del LOH-bee',
                english: 'Where are the lobby restrooms?'),
            ExampleItem(
                spanish: '¿Tienen servicio de habitaciones las 24 horas?',
                pronunciation:
                    'TYEH-nen sehr-VEE-syoh deh ah-bee-tah-SYOH-nehs lahs veyn-tee-KWAH-troh OH-rahs',
                english: 'Do you have 24-hour room service?'),
            ExampleItem(
                spanish: 'Necesito dos toallas más, por favor.',
                pronunciation: 'neh-seh-SEE-toh dohs toh-AH-yahs mahs, pohr fah-VOHR',
                english: 'I need two more towels, please.'),
            ExampleItem(
                spanish: '¿A qué hora debo dejar la habitación?',
                pronunciation: 'ah keh OH-rah DEH-boh deh-HAHR lah ah-bee-tah-SYOHN',
                english: 'What time do I need to leave the room?'),
            ExampleItem(
                spanish: '¿Pueden guardar mi equipaje hasta la tarde?',
                pronunciation: 'PWEH-den gwar-DAHR mee eh-kee-PAH-heh AHS-tah lah TAR-deh',
                english: 'Can you store my luggage until the afternoon?'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "I have a reservation" in Spanish?',
              options: [
                'Tengo una habitación',
                'Tengo una reservación',
                'Quiero reservar',
                'Necesito una habitación'
              ],
              correctAnswer: 1,
              explanation:
                  '"Tengo una reservación" means "I have a reservation". You can also say "Tengo una reserva".',
            ),
            PracticeItem(
              question: 'What does "¿A qué hora es el check-out?" mean?',
              options: [
                'Where is check-out?',
                'What time is check-out?',
                'Do you have check-out?',
                'I need to check out'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿A qué hora es el check-out?" means "What time is check-out?" This is important for planning your departure.',
            ),
            PracticeItem(
              question: 'How do you ask for extra towels?',
              options: [
                'Necesito toallas extras',
                'Quiero más habitaciones',
                'Tengo toallas',
                '¿Dónde están las toallas?'
              ],
              correctAnswer: 0,
              explanation:
                  '"Necesito toallas extras" means "I need extra towels". "Necesito" (I need) is very useful for making requests.',
            ),
          ],
        ),
        ContentSection(
          id: 'restaurant_phrases',
          title: 'Restaurant and Dining',
          content:
              'Essential dining phrases: Una mesa para dos, por favor (A table for two, please), ¿Tienen mesa disponible? (Do you have a table available?), Tengo una reservación (I have a reservation), La carta/El menú, por favor (The menu, please), ¿Qué recomienda? (What do you recommend?), ¿Cuál es la especialidad de la casa? (What is the house specialty?), Quisiera... (I would like...), Para mí... (For me...), De entrada/plato principal/postre (Appetizer/main course/dessert), ¿Tienen opciones vegetarianas? (Do you have vegetarian options?), Soy alérgico/a a... (I\'m allergic to...), Sin... (Without...), ¿Me puede traer...? (Can you bring me...?), Agua, por favor (Water, please), La cuenta, por favor (The bill, please), ¿Aceptan tarjetas? (Do you accept cards?), Está delicioso (It\'s delicious), ¿Está incluida la propina? (Is the tip included?), ¿Pueden dividir la cuenta? (Can you split the bill?).',
          vocabulary: [
            'el restaurante (restaurant)',
            'la mesa (table)',
            'el menú/la carta (menu)',
            'la cuenta (bill)',
            'la comida (food)',
            'la bebida (drink)',
            'el agua (water)',
            'el vino (wine)',
            'la cerveza (beer)',
            'el café (coffee)',
            'el té (tea)',
            'delicioso/a (delicious)',
            'rico/a (tasty)',
            'la propina (tip)',
            'el camarero/mesero (waiter)',
            'la camarera/mesera (waitress)',
            'la entrada (appetizer)',
            'el plato principal (main course)',
            'el postre (dessert)',
            'vegetariano/a (vegetarian)',
            'vegano/a (vegan)',
            'picante (spicy)',
            'la alergia (allergy)',
            'sin gluten (gluten-free)',
            'la especialidad (specialty)',
            'la reservación (reservation)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Una mesa para cuatro, cerca de la ventana si es posible.',
                pronunciation:
                    'OO-nah MEH-sah PAH-rah KWAH-troh, SEHR-kah deh lah ven-TAH-nah see es poh-SEE-bleh',
                english: 'A table for four, near the window if possible.'),
            ExampleItem(
                spanish: 'Quisiera el arroz con pollo y una ensalada.',
                pronunciation: 'kee-SYEH-rah el ah-RROHS kohn POH-yoh ee OO-nah en-sah-LAH-dah',
                english: 'I would like the rice with chicken and a salad.'),
            ExampleItem(
                spanish: '¿Qué me recomienda de plato principal?',
                pronunciation: 'keh meh reh-koh-MYEN-dah deh PLAH-toh preen-see-PAHL',
                english: 'What do you recommend as a main course?'),
            ExampleItem(
                spanish: 'Soy alérgica a los mariscos.',
                pronunciation: 'soy ah-LEHR-hee-kah ah lohs mah-REES-kohs',
                english: 'I\'m allergic to seafood.'),
            ExampleItem(
                spanish: 'La cuenta, por favor. ¿Aceptan tarjeta?',
                pronunciation: 'lah KWEN-tah, pohr fah-VOHR. ah-SEP-tahn tar-HEH-tah',
                english: 'The bill, please. Do you accept cards?'),
            ExampleItem(
                spanish: '¡Estuvo delicioso! Mis felicitaciones al chef.',
                pronunciation: 'es-TOO-voh deh-lee-SYOH-soh! mees feh-lee-see-tah-SYOH-nes ahl chef',
                english: 'It was delicious! My compliments to the chef.'),
            ExampleItem(
                spanish: '¿Tienen menú en inglés?',
                pronunciation: 'TYEH-nen meh-NOO en een-GLES',
                english: 'Do you have a menu in English?'),
            ExampleItem(
                spanish: '¿Me puede traer un poco más de pan?',
                pronunciation: 'meh PWEH-deh trah-EHR oon POH-koh mahs deh pahn',
                english: 'Can you bring me a little more bread?'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you ask for the bill in Spanish?',
              options: [
                'El menú, por favor',
                'La mesa, por favor',
                'La cuenta, por favor',
                'El precio, por favor'
              ],
              correctAnswer: 2,
              explanation: '"La cuenta, por favor" means "The bill, please". This is essential when you\'re ready to pay.',
            ),
            PracticeItem(
              question: 'What does "¿Qué recomienda?" mean?',
              options: [
                'What do you want?',
                'What do you recommend?',
                'What do you have?',
                'What do you prefer?'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿Qué recomienda?" means "What do you recommend?" This is useful for getting suggestions from the waiter.',
            ),
            PracticeItem(
              question: 'How do you say "I\'m allergic to..." in Spanish?',
              options: [
                'Soy alérgico/a a...',
                'No me gusta...',
                'No quiero...',
                'Sin...'
              ],
              correctAnswer: 0,
              explanation:
                  '"Soy alérgico/a a..." means "I\'m allergic to...". This is critical for communicating food allergies.',
            ),
          ],
        ),
        ContentSection(
          id: 'directions_transport',
          title: 'Directions and Transportation',
          content:
              'Navigation phrases: ¿Dónde está...? (Where is...?), ¿Dónde queda...? (Where is... located?), ¿Cómo llego a...? (How do I get to...?), ¿Cómo voy a...? (How do I go to...?), Gire a la izquierda/derecha (Turn left/right), Doble a la izquierda/derecha (Turn left/right), Siga derecho/recto (Go straight), Continúe derecho (Continue straight), ¿Está cerca? (Is it near?), ¿Está lejos? (Is it far?), ¿A cuántos kilómetros? (How many kilometers?), ¿Cuánto tiempo tarda? (How long does it take?), Busco... (I\'m looking for...), Necesito ir a... (I need to go to...), el taxi (taxi), el Uber (Uber), el autobús (bus), el metro (subway), el tren (train), el aeropuerto (airport), la estación (station), la parada (stop), ¿Cuánto cuesta el taxi? (How much is the taxi?), Lléveme a... (Take me to...), en la esquina (at the corner), al lado de (next to), enfrente de (in front of), detrás de (behind), cerca de (near).',
          vocabulary: [
            '¿Dónde? (where)',
            '¿Cómo? (how)',
            'la izquierda (left)',
            'la derecha (right)',
            'derecho/recto (straight)',
            'cerca (near)',
            'lejos (far)',
            'aquí (here)',
            'allí/allá (there)',
            'el taxi (taxi)',
            'el Uber (Uber)',
            'el autobús/camión (bus)',
            'el metro (subway)',
            'el tren (train)',
            'el avión (airplane)',
            'el aeropuerto (airport)',
            'la estación (station)',
            'la parada (stop)',
            'el boleto/billete (ticket)',
            'la terminal (terminal)',
            'el andén (platform)',
            'la esquina (corner)',
            'la cuadra/manzana (block)',
            'la calle (street)',
            'la avenida (avenue)',
            'el semáforo (traffic light)',
            'el mapa (map)',
            'al lado de (next to)',
            'enfrente de (in front of)',
            'detrás de (behind)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Dónde está la playa más cercana?',
                pronunciation: 'DOHN-deh es-TAH lah PLAH-yah mahs sehr-KAH-nah',
                english: 'Where is the nearest beach?'),
            ExampleItem(
                spanish: '¿Cómo llego al centro histórico?',
                pronunciation: 'KOH-moh YEH-goh ahl SEN-troh ees-TOH-ree-koh',
                english: 'How do I get to the historic center?'),
            ExampleItem(
                spanish: 'Gire a la derecha en el semáforo.',
                pronunciation: 'HEE-reh ah lah deh-REH-chah en el seh-MAH-foh-roh',
                english: 'Turn right at the traffic light.'),
            ExampleItem(
                spanish: 'Continúe derecho por tres cuadras.',
                pronunciation: 'kohn-tee-NOO-eh deh-REH-choh pohr trehs KWAH-drahs',
                english: 'Continue straight for three blocks.'),
            ExampleItem(
                spanish: '¿Está lejos de aquí el museo?',
                pronunciation: 'es-TAH LEH-hohs deh ah-KEE el moo-SEH-oh',
                english: 'Is the museum far from here?'),
            ExampleItem(
                spanish: 'Busco un taxi al aeropuerto.',
                pronunciation: 'BOOS-koh oon TAHK-see ahl ah-eh-roh-PWEHR-toh',
                english: 'I\'m looking for a taxi to the airport.'),
            ExampleItem(
                spanish: '¿Cuánto cuesta el boleto del metro?',
                pronunciation: 'KWAN-toh KWES-tah el boh-LEH-toh del MEH-troh',
                english: 'How much does the metro ticket cost?'),
            ExampleItem(
                spanish: 'La parada de autobús está al lado del hotel.',
                pronunciation: 'lah pah-RAH-dah deh ow-toh-BOOS es-TAH ahl LAH-doh del oh-TEL',
                english: 'The bus stop is next to the hotel.'),
            ExampleItem(
                spanish: 'Lléveme al hotel Marriott, por favor.',
                pronunciation: 'YEH-veh-meh ahl oh-TEL Marriott, pohr fah-VOHR',
                english: 'Take me to the Marriott hotel, please.'),
          ],
          practice: [
            PracticeItem(
              question: 'What does "Gire a la izquierda" mean?',
              options: ['Go straight', 'Turn right', 'Turn left', 'Stop here'],
              correctAnswer: 2,
              explanation: '"Gire a la izquierda" means "Turn left". You can also say "Doble a la izquierda".',
            ),
            PracticeItem(
              question: 'How do you ask "How do I get to...?" in Spanish?',
              options: [
                '¿Dónde está...?',
                '¿Cómo llego a...?',
                '¿Qué es...?',
                '¿Por qué...?'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿Cómo llego a...?" means "How do I get to...?" This is essential for asking directions.',
            ),
            PracticeItem(
              question: 'What does "cerca" mean?',
              options: ['Far', 'Near', 'Here', 'There'],
              correctAnswer: 1,
              explanation:
                  '"Cerca" means "near" or "close". Its opposite is "lejos" (far).',
            ),
          ],
        ),
        ContentSection(
          id: 'tourism_services',
          title: 'Tourism Services and Information',
          content:
              'Service phrases: ¿En qué puedo ayudarle/servirle? (How can I help you?), ¿Necesita ayuda? (Do you need help?), ¿Puedo ayudarle con algo? (Can I help you with something?), Un momento, por favor (One moment, please), Enseguida (Right away), Ahora mismo (Right now), Aquí tiene (Here you are), Bienvenido/a (Welcome), Bienvenidos (Welcome - plural), Que tenga un buen día (Have a good day), Que disfrute su estadía (Enjoy your stay), Que tenga un excelente viaje (Have an excellent trip), ¿Tiene preguntas? (Do you have questions?), Con mucho gusto (With pleasure), Por supuesto (Of course), Claro que sí (Of course yes), No hay problema (No problem), Lo siento (I\'m sorry), Disculpe las molestias (Sorry for the inconvenience), ¿Puedo ver su pasaporte? (Can I see your passport?), ¿Necesita un recibo? (Do you need a receipt?), ¿Desea algo más? (Would you like anything else?), Estamos a su disposición (We are at your service), Si necesita algo, avíseme (If you need anything, let me know).',
          vocabulary: [
            'ayudar (to help)',
            'servir (to serve)',
            '¿En qué puedo ayudarle? (How can I help?)',
            'necesitar (to need)',
            'Bienvenido/a (Welcome)',
            'un momento (one moment)',
            'enseguida (right away)',
            'con mucho gusto (with pleasure)',
            'por supuesto (of course)',
            'el problema (problem)',
            'la molestia (inconvenience)',
            'el pasaporte (passport)',
            'la identificación (ID)',
            'el recibo (receipt)',
            'la información (information)',
            'el mapa (map)',
            'el folleto (brochure)',
            'el tour/la excursión (tour)',
            'la guía (guide)',
            'la reserva (reservation)',
            'disponible (available)',
            'ocupado/a (busy/occupied)',
            'cerrado/a (closed)',
            'abierto/a (open)',
            'el horario (schedule)',
            'disfrutar (to enjoy)',
            'la estadía (stay)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Bienvenidos al hotel. ¿En qué puedo ayudarles?',
                pronunciation: 'byehn-veh-NEE-dohs ahl oh-TEL. en keh PWEH-doh ah-yoo-DAR-les',
                english: 'Welcome to the hotel. How can I help you?'),
            ExampleItem(
                spanish: '¿En qué puedo servirle hoy?',
                pronunciation: 'en keh PWEH-doh sehr-VEER-leh oy',
                english: 'How can I help you today?'),
            ExampleItem(
                spanish: 'Un momento, por favor. Enseguida lo atiendo.',
                pronunciation: 'oon moh-MEN-toh, pohr fah-VOHR. en-seh-GEE-dah loh ah-TYEN-doh',
                english: 'One moment, please. I\'ll be right with you.'),
            ExampleItem(
                spanish: 'Que tenga un excelente día y disfrute su estadía.',
                pronunciation: 'keh TEN-gah oon ek-seh-LEN-teh DEE-ah ee dees-FROO-teh soo es-tah-DEE-ah',
                english: 'Have an excellent day and enjoy your stay.'),
            ExampleItem(
                spanish: 'Con mucho gusto. ¿Necesita algo más?',
                pronunciation: 'kohn MOO-choh GOOS-toh. neh-seh-SEE-tah AHL-goh mahs',
                english: 'With pleasure. Do you need anything else?'),
            ExampleItem(
                spanish: 'Lo siento mucho por el inconveniente. Enseguida lo resolvemos.',
                pronunciation: 'loh SYEN-toh MOO-choh pohr el een-kohn-veh-NYEN-teh. en-seh-GEE-dah loh reh-sohl-VEH-mohs',
                english: 'I\'m very sorry for the inconvenience. We\'ll resolve it right away.'),
            ExampleItem(
                spanish: 'Estamos a su disposición las 24 horas.',
                pronunciation: 'es-TAH-mohs ah soo dees-poh-see-SYOHN lahs veyn-tee-KWAH-troh OH-rahs',
                english: 'We are at your service 24 hours.'),
            ExampleItem(
                spanish: '¿Puedo ver su pasaporte y tarjeta de crédito, por favor?',
                pronunciation: 'PWEH-doh vehr soo pah-sah-POHR-teh ee tar-HEH-tah deh KREH-dee-toh, pohr fah-VOHR',
                english: 'Can I see your passport and credit card, please?'),
            ExampleItem(
                spanish: 'Tenemos tours disponibles todos los días.',
                pronunciation: 'teh-NEH-mohs toors dees-poh-NEE-bles TOH-dohs lohs DEE-ahs',
                english: 'We have tours available every day.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "Welcome" in Spanish?',
              options: ['Adiós', 'Gracias', 'Bienvenido/a', 'Por favor'],
              correctAnswer: 2,
              explanation: '"Bienvenido/a" means "Welcome" in Spanish. Use "Bienvenidos" for multiple people.',
            ),
            PracticeItem(
              question: 'What does "Con mucho gusto" mean?',
              options: [
                'With pleasure',
                'Good morning',
                'One moment',
                'Thank you'
              ],
              correctAnswer: 0,
              explanation:
                  '"Con mucho gusto" means "With pleasure" and shows willingness to help. It\'s very polite and commonly used in tourism.',
            ),
            PracticeItem(
              question: 'How do you say "Right away" in Spanish?',
              options: ['Un momento', 'Enseguida', 'Despacio', 'Mañana'],
              correctAnswer: 1,
              explanation:
                  '"Enseguida" means "right away" or "immediately". It shows promptness and good service.',
            ),
            PracticeItem(
              question: 'What does "Que disfrute su estadía" mean?',
              options: [
                'Have a good trip',
                'Enjoy your stay',
                'See you later',
                'Welcome'
              ],
              correctAnswer: 1,
              explanation:
                  '"Que disfrute su estadía" means "Enjoy your stay". This is a warm farewell used in hotels and accommodations.',
            ),
          ],
        ),
        ContentSection(
          id: 'numbers_money',
          title: 'Numbers and Money',
          content:
              'Essential numbers and currency phrases: Numbers 1-10: uno, dos, tres, cuatro, cinco, seis, siete, ocho, nueve, diez. Numbers 11-20: once, doce, trece, catorce, quince, dieciséis, diecisiete, dieciocho, diecinueve, veinte. Tens: veinte (20), treinta (30), cuarenta (40), cincuenta (50), cien (100), mil (1000). Money phrases: ¿Cuánto cuesta? (How much does it cost?), ¿Cuál es el precio? (What is the price?), Es muy caro (It\'s very expensive), ¿Tiene algo más barato? (Do you have something cheaper?), ¿Aceptan tarjetas de crédito? (Do you accept credit cards?), ¿Aceptan efectivo? (Do you accept cash?), ¿Dónde puedo cambiar dinero? (Where can I exchange money?), ¿Cuál es el tipo de cambio? (What is the exchange rate?), el dólar (dollar), el euro (euro), el peso (peso), los billetes (bills), las monedas (coins), el cambio (change/exchange), el cajero automático (ATM), la propina (tip).',
          vocabulary: [
            'uno (one)',
            'dos (two)',
            'tres (three)',
            'cuatro (four)',
            'cinco (five)',
            'seis (six)',
            'siete (seven)',
            'ocho (eight)',
            'nueve (nine)',
            'diez (ten)',
            'veinte (twenty)',
            'treinta (thirty)',
            'cien (one hundred)',
            'mil (one thousand)',
            'el dinero (money)',
            'el precio (price)',
            'caro/a (expensive)',
            'barato/a (cheap)',
            'gratis (free)',
            'el descuento (discount)',
            'la tarjeta (card)',
            'el efectivo (cash)',
            'el dólar (dollar)',
            'el euro (euro)',
            'el peso (peso)',
            'los billetes (bills)',
            'las monedas (coins)',
            'el cambio (change/exchange)',
            'el cajero automático (ATM)',
            'el banco (bank)',
            'la propina (tip)',
            'el recibo (receipt)',
            'pagar (to pay)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Cuánto cuesta una habitación por noche?',
                pronunciation: 'KWAN-toh KWES-tah OO-nah ah-bee-tah-SYOHN pohr NOH-cheh',
                english: 'How much does a room cost per night?'),
            ExampleItem(
                spanish: 'Son cincuenta dólares por persona.',
                pronunciation: 'sohn seen-KWEN-tah DOH-lah-res pohr pehr-SOH-nah',
                english: 'It\'s fifty dollars per person.'),
            ExampleItem(
                spanish: '¿Aceptan tarjetas de crédito o solo efectivo?',
                pronunciation: 'ah-SEP-tahn tar-HEH-tahs deh KREH-dee-toh oh SOH-loh eh-fek-TEE-voh',
                english: 'Do you accept credit cards or only cash?'),
            ExampleItem(
                spanish: '¿Dónde está el cajero automático más cercano?',
                pronunciation: 'DOHN-deh es-TAH el kah-HEH-roh ow-toh-MAH-tee-koh mahs sehr-KAH-noh',
                english: 'Where is the nearest ATM?'),
            ExampleItem(
                spanish: 'Necesito cambiar dólares a pesos.',
                pronunciation: 'neh-seh-SEE-toh kahm-BYAR DOH-lah-res ah PEH-sohs',
                english: 'I need to exchange dollars to pesos.'),
            ExampleItem(
                spanish: '¿Está incluida la propina?',
                pronunciation: 'es-TAH een-kloo-EE-dah lah proh-PEE-nah',
                english: 'Is the tip included?'),
            ExampleItem(
                spanish: 'Aquí tiene el cambio y su recibo.',
                pronunciation: 'ah-KEE TYEH-neh el KAHM-byoh ee soo reh-SEE-boh',
                english: 'Here is your change and your receipt.'),
            ExampleItem(
                spanish: 'El total es doscientos treinta pesos.',
                pronunciation: 'el toh-TAHL es dohs-SYEN-tohs TREYN-tah PEH-sohs',
                english: 'The total is two hundred thirty pesos.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you ask "How much does it cost?" in Spanish?',
              options: [
                '¿Dónde cuesta?',
                '¿Cuánto cuesta?',
                '¿Qué cuesta?',
                '¿Por qué cuesta?'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿Cuánto cuesta?" means "How much does it cost?" This is one of the most important phrases for tourists.',
            ),
            PracticeItem(
              question: 'What does "Es muy caro" mean?',
              options: [
                'It\'s very cheap',
                'It\'s very expensive',
                'It\'s very good',
                'It\'s very bad'
              ],
              correctAnswer: 1,
              explanation:
                  '"Es muy caro" means "It\'s very expensive". The opposite is "Es muy barato" (It\'s very cheap).',
            ),
            PracticeItem(
              question: 'How do you say "ATM" in Spanish?',
              options: [
                'El banco',
                'El dinero',
                'El cajero automático',
                'La tarjeta'
              ],
              correctAnswer: 2,
              explanation:
                  '"El cajero automático" means "ATM". You can also say just "el cajero".',
            ),
          ],
        ),
        ContentSection(
          id: 'emergencies_problems',
          title: 'Emergencies and Problems',
          content:
              'Emergency phrases: ¡Ayuda! (Help!), ¡Socorro! (Help!), ¡Emergencia! (Emergency!), Necesito ayuda (I need help), Llame a la policía (Call the police), Llame a una ambulancia (Call an ambulance), ¡Llame al 911! (Call 911!), Estoy perdido/a (I\'m lost), Me siento mal (I feel sick), Necesito un médico (I need a doctor), Necesito ir al hospital (I need to go to the hospital), Me robaron (I was robbed), Perdí mi pasaporte (I lost my passport), Perdí mi billetera (I lost my wallet), No funciona (It doesn\'t work), Hay un problema (There is a problem), ¿Dónde está la embajada? (Where is the embassy?), ¿Dónde está la comisaría? (Where is the police station?), Soy turista (I\'m a tourist), No hablo mucho español (I don\'t speak much Spanish), ¿Habla inglés? (Do you speak English?).',
          vocabulary: [
            'la ayuda (help)',
            'la emergencia (emergency)',
            'la policía (police)',
            'la ambulancia (ambulance)',
            'el médico/doctor (doctor)',
            'el hospital (hospital)',
            'la farmacia (pharmacy)',
            'perdido/a (lost)',
            'enfermo/a (sick)',
            'el problema (problem)',
            'el robo (robbery/theft)',
            'el pasaporte (passport)',
            'la billetera (wallet)',
            'el bolso (purse/bag)',
            'la maleta (suitcase)',
            'el seguro (insurance)',
            'la embajada (embassy)',
            'el consulado (consulate)',
            'la comisaría (police station)',
            'el accidente (accident)',
            'peligroso/a (dangerous)',
            'seguro/a (safe)',
            'urgente (urgent)',
            'importante (important)',
            'funcionar (to work/function)',
            'robar (to rob/steal)',
            'perder (to lose)'
          ],
          examples: [
            ExampleItem(
                spanish: '¡Ayuda! Necesito un médico urgente.',
                pronunciation: 'ah-YOO-dah! neh-seh-SEE-toh oon MEH-dee-koh oor-HEN-teh',
                english: 'Help! I need a doctor urgently.'),
            ExampleItem(
                spanish: 'Estoy perdida. ¿Puede ayudarme?',
                pronunciation: 'es-TOY pehr-DEE-dah. PWEH-deh ah-yoo-DAR-meh',
                english: 'I\'m lost. Can you help me?'),
            ExampleItem(
                spanish: 'Me robaron el pasaporte y la billetera.',
                pronunciation: 'meh roh-BAH-rohn el pah-sah-POHR-teh ee lah bee-yeh-TEH-rah',
                english: 'They stole my passport and wallet.'),
            ExampleItem(
                spanish: '¿Dónde está el hospital más cercano?',
                pronunciation: 'DOHN-deh es-TAH el ohs-pee-TAHL mahs sehr-KAH-noh',
                english: 'Where is the nearest hospital?'),
            ExampleItem(
                spanish: 'El aire acondicionado no funciona.',
                pronunciation: 'el AY-reh ah-kohn-dee-syoh-NAH-doh noh foon-SYOH-nah',
                english: 'The air conditioning doesn\'t work.'),
            ExampleItem(
                spanish: 'Necesito contactar a la embajada americana.',
                pronunciation: 'neh-seh-SEE-toh kohn-tahk-TAHR ah lah em-bah-HAH-dah ah-meh-ree-KAH-nah',
                english: 'I need to contact the American embassy.'),
            ExampleItem(
                spanish: 'Perdí mi maleta en el aeropuerto.',
                pronunciation: 'pehr-DEE mee mah-LEH-tah en el ah-eh-roh-PWEHR-toh',
                english: 'I lost my suitcase at the airport.'),
            ExampleItem(
                spanish: 'Soy turista y no hablo bien español. ¿Habla inglés?',
                pronunciation: 'soy too-REES-tah ee noh AH-bloh byen es-pah-NYOHL. AH-blah een-GLES',
                english: 'I\'m a tourist and I don\'t speak Spanish well. Do you speak English?'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "Help!" in Spanish?',
              options: ['¡Hola!', '¡Ayuda!', '¡Adiós!', '¡Gracias!'],
              correctAnswer: 1,
              explanation:
                  '"¡Ayuda!" or "¡Socorro!" both mean "Help!" These are critical emergency phrases to know.',
            ),
            PracticeItem(
              question: 'What does "Estoy perdido/a" mean?',
              options: [
                'I\'m tired',
                'I\'m lost',
                'I\'m happy',
                'I\'m sick'
              ],
              correctAnswer: 1,
              explanation:
                  '"Estoy perdido/a" means "I\'m lost". Use "perdido" if you\'re male, "perdida" if you\'re female.',
            ),
            PracticeItem(
              question: 'How do you say "It doesn\'t work" in Spanish?',
              options: [
                'No funciona',
                'No está',
                'No quiero',
                'No tengo'
              ],
              correctAnswer: 0,
              explanation:
                  '"No funciona" means "It doesn\'t work". This is useful for reporting problems with equipment or facilities.',
            ),
          ],
        ),
        ContentSection(
          id: 'time_dates',
          title: 'Time and Dates',
          content:
              'Time and date expressions: ¿Qué hora es? (What time is it?), Son las... (It\'s... o\'clock), Es la una (It\'s one o\'clock), ¿A qué hora? (At what time?), la mañana (morning), la tarde (afternoon/evening), la noche (night), hoy (today), mañana (tomorrow), ayer (yesterday), ahora (now), más tarde (later), temprano (early), tarde (late), lunes (Monday), martes (Tuesday), miércoles (Wednesday), jueves (Thursday), viernes (Friday), sábado (Saturday), domingo (Sunday), enero (January), febrero (February), marzo (March), abril (April), mayo (May), junio (June), julio (July), agosto (August), septiembre (September), octubre (October), noviembre (November), diciembre (December). Time expressions: media hora (half hour), un cuarto de hora (quarter hour), en punto (o\'clock sharp).',
          vocabulary: [
            '¿Qué hora es? (What time is it?)',
            'la hora (hour/time)',
            'el minuto (minute)',
            'la mañana (morning)',
            'la tarde (afternoon)',
            'la noche (night)',
            'el mediodía (noon)',
            'la medianoche (midnight)',
            'hoy (today)',
            'mañana (tomorrow)',
            'ayer (yesterday)',
            'ahora (now)',
            'después (after)',
            'antes (before)',
            'temprano (early)',
            'tarde (late)',
            'el día (day)',
            'la semana (week)',
            'el mes (month)',
            'el año (year)',
            'el fin de semana (weekend)',
            'lunes (Monday)',
            'martes (Tuesday)',
            'miércoles (Wednesday)',
            'jueves (Thursday)',
            'viernes (Friday)',
            'sábado (Saturday)',
            'domingo (Sunday)',
            'el horario (schedule)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿A qué hora es el check-out?',
                pronunciation: 'ah keh OH-rah es el check-out',
                english: 'What time is check-out?'),
            ExampleItem(
                spanish: 'El tour empieza a las nueve de la mañana.',
                pronunciation: 'el tour em-PYEH-sah ah lahs NWEH-veh deh lah mah-NYAH-nah',
                english: 'The tour starts at nine in the morning.'),
            ExampleItem(
                spanish: 'El desayuno es de siete a diez.',
                pronunciation: 'el deh-sah-YOO-noh es deh SYEH-teh ah DYEHS',
                english: 'Breakfast is from seven to ten.'),
            ExampleItem(
                spanish: 'Vuelvo mañana por la tarde.',
                pronunciation: 'VWEL-voh mah-NYAH-nah pohr lah TAR-deh',
                english: 'I\'ll return tomorrow afternoon.'),
            ExampleItem(
                spanish: 'Llegamos el viernes a las tres de la tarde.',
                pronunciation: 'yeh-GAH-mohs el VYEHR-nes ah lahs trehs deh lah TAR-deh',
                english: 'We arrive on Friday at three in the afternoon.'),
            ExampleItem(
                spanish: '¿Está abierto los domingos?',
                pronunciation: 'es-TAH ah-BYEHR-toh lohs doh-MEEN-gohs',
                english: 'Is it open on Sundays?'),
            ExampleItem(
                spanish: 'Tengo una reservación para el quince de julio.',
                pronunciation: 'TEN-goh OO-nah reh-sehr-vah-SYOHN PAH-rah el KEEN-seh deh HOO-lyoh',
                english: 'I have a reservation for July 15th.'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you ask "What time is it?" in Spanish?',
              options: [
                '¿Qué día es?',
                '¿Qué hora es?',
                '¿Dónde está?',
                '¿Cómo es?'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿Qué hora es?" means "What time is it?" This is essential for asking about time.',
            ),
            PracticeItem(
              question: 'What day comes after "miércoles"?',
              options: ['martes', 'jueves', 'viernes', 'lunes'],
              correctAnswer: 1,
              explanation:
                  '"Jueves" (Thursday) comes after "miércoles" (Wednesday).',
            ),
            PracticeItem(
              question: 'What does "mañana" mean?',
              options: ['Yesterday', 'Today', 'Tomorrow', 'Now'],
              correctAnswer: 2,
              explanation:
                  '"Mañana" means "tomorrow". It can also mean "morning" depending on context.',
            ),
          ],
        ),
      ],
    );
  }

  // Topic 10: Sentence Construction and Negation 
  static TopicContent _getSentenceConstructionTopic() {
    return TopicContent(
      id: 'sentence_construction',
      title: 'Sentence Construction',
      description: 'Building sentences and negation in Spanish',
      color: Colors.deepOrange,
      icon: Icons.construction,
      sections: [
        ContentSection(
          id: 'affirmative_sentences',
          title: 'Affirmative Sentences',
          content:
              'Spanish affirmative sentences follow the Subject + Verb + Complement pattern, though this can be flexible. Subject pronouns (yo, tú, él/ella) are often omitted since verb conjugations clearly indicate who is performing the action. This makes Spanish more economical than English.\n\n'
              'Word Order Flexibility: While Subject-Verb-Object is standard, Spanish allows variation for emphasis. "Trabajo en un hotel" and "En un hotel trabajo" are both correct, with the second emphasizing location.\n\n'
              'Agreement Rules: All adjectives must agree in gender (masculine/feminine) and number (singular/plural) with the nouns they modify. "El hotel grande" (masculine singular) becomes "Los hoteles grandes" (masculine plural).\n\n'
              'Intensifiers: Use "muy" (very) before adjectives for emphasis, "mucho" (a lot/much) after verbs, and "bastante" (quite/rather) for moderate emphasis. Example: "Trabajo mucho" (I work a lot) vs "Es muy grande" (It\'s very big).\n\n'
              'Professional Context: In tourism, clear affirmative statements build customer confidence. Always use complete sentences in formal settings rather than one-word answers.',
          vocabulary: [
            'la oración afirmativa (affirmative sentence)',
            'el sujeto (subject)',
            'el verbo (verb)',
            'el complemento (complement)',
            'muy (very)',
            'mucho (a lot/much)',
            'bastante (quite/rather)',
            'el adjetivo (adjective)',
            'la concordancia (agreement)',
            'el orden (order)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Yo hablo español e inglés.',
                pronunciation: 'yoh AH-bloh es-pah-NYOHL eh een-GLEHS',
                english: 'I speak Spanish and English.'),
            ExampleItem(
                spanish: 'El hotel es muy grande y moderno.',
                pronunciation: 'el oh-TEL ehs mooy GRAN-deh ee moh-DEHR-noh',
                english: 'The hotel is very big and modern.'),
            ExampleItem(
                spanish: 'Nosotros trabajamos mucho en temporada alta.',
                pronunciation:
                    'noh-SOH-trohs trah-bah-HAH-mohs MOO-choh en tem-poh-RAH-dah AHL-tah',
                english: 'We work a lot during high season.'),
            ExampleItem(
                spanish: 'La comida del restaurante está deliciosa.',
                pronunciation:
                    'lah koh-MEE-dah del res-tow-RAHN-teh es-TAH deh-lee-SYOH-sah',
                english: 'The restaurant\'s food is delicious.'),
            ExampleItem(
                spanish: 'Las habitaciones tienen vista al mar.',
                pronunciation:
                    'lahs ah-bee-tah-SYOH-nehs TYEH-nen VEES-tah al mar',
                english: 'The rooms have an ocean view.'),
            ExampleItem(
                spanish: 'Los huéspedes están muy contentos con el servicio.',
                pronunciation:
                    'lohs WES-peh-dehs es-TAHN mooy kohn-TEN-tohs kohn el sehr-VEE-syoh',
                english: 'The guests are very happy with the service.'),
          ],
          practice: [
            PracticeItem(
              question: 'Where does "muy" (very) go in a sentence?',
              options: [
                'After the adjective',
                'Before the adjective',
                'Before the verb',
                'At the end'
              ],
              correctAnswer: 1,
              explanation:
                  '"Muy" goes before the adjective: "muy grande" (very big), "muy bonito" (very pretty).',
            ),
            PracticeItem(
              question: 'Which is correct: "El hotel grande" or "El grande hotel"?',
              options: [
                'El grande hotel',
                'El hotel grande',
                'Both are correct',
                'Neither is correct'
              ],
              correctAnswer: 1,
              explanation:
                  'In Spanish, most adjectives come AFTER the noun: "El hotel grande" (The big hotel).',
            ),
            PracticeItem(
              question: 'What goes after a verb to mean "a lot"?',
              options: ['muy', 'mucho', 'grande', 'bastante'],
              correctAnswer: 1,
              explanation:
                  '"Mucho" goes after verbs: "Trabajo mucho" (I work a lot). "Muy" goes before adjectives.',
            ),
            PracticeItem(
              question: 'Can you omit the subject pronoun "yo" in Spanish?',
              options: [
                'No, never',
                'Yes, because verb endings show the subject',
                'Only in questions',
                'Only in negative sentences'
              ],
              correctAnswer: 1,
              explanation:
                  'Yes! "Hablo español" is correct without "yo" because the verb ending "-o" indicates first person.',
            ),
          ],
        ),
        ContentSection(
          id: 'negative_sentences',
          title: 'Negative Sentences with "No"',
          content:
              'Spanish negation is remarkably simple compared to English. To make any sentence negative, place "no" directly before the conjugated verb. There\'s no need for auxiliary verbs like "don\'t" or "doesn\'t" in English.\n\n'
              'Basic Pattern: No + verb + complement. Example: "Hablo inglés" (I speak English) becomes "No hablo inglés" (I don\'t speak English).\n\n'
              'Emphasis: For stronger emphasis, you can use "No, no..." at the beginning: "No, no hablo inglés" (No, I don\'t speak English). This is common in spoken Spanish when correcting someone or declining something politely.\n\n'
              'With Object Pronouns: When object pronouns are present, "no" still goes before everything: "No lo tengo" (I don\'t have it), "No me gusta" (I don\'t like it).\n\n'
              'Professional Usage: In tourism, clear negative responses prevent misunderstandings. Always follow a negative with an alternative when possible: "No tengo esa habitación, pero tengo otra similar" (I don\'t have that room, but I have another similar one).\n\n'
              'Common Mistakes: Don\'t place "no" after the verb (incorrect: "Hablo no inglés"). Don\'t use auxiliary verbs (incorrect: "No hago hablar inglés").',
          vocabulary: [
            'no (no/not)',
            'la negación (negation)',
            'negativo/a (negative)',
            'nunca (never)',
            'jamás (never/ever)',
            'tampoco (neither/either)',
            'todavía no (not yet)',
            'ya no (no longer)',
            'ni (nor/not even)'
          ],
          examples: [
            ExampleItem(
                spanish: 'No hablo inglés muy bien.',
                pronunciation: 'noh AH-bloh een-GLEHS mooy byen',
                english: 'I don\'t speak English very well.'),
            ExampleItem(
                spanish: 'No tengo ninguna reservación a ese nombre.',
                pronunciation:
                    'noh TEN-goh neen-GOO-nah reh-sehr-vah-SYOHN ah EH-seh NOHM-breh',
                english: 'I don\'t have any reservation under that name.'),
            ExampleItem(
                spanish: 'Ella no trabaja los fines de semana.',
                pronunciation:
                    'EH-yah noh trah-BAH-hah lohs FEE-nehs deh seh-MAH-nah',
                english: 'She doesn\'t work on weekends.'),
            ExampleItem(
                spanish: 'El restaurante no está abierto todavía.',
                pronunciation:
                    'el res-tow-RAHN-teh noh es-TAH ah-BYEHR-toh toh-dah-VEE-ah',
                english: 'The restaurant is not open yet.'),
            ExampleItem(
                spanish: 'No aceptamos efectivo, solo tarjetas.',
                pronunciation:
                    'noh ah-sep-TAH-mohs eh-fek-TEE-voh, SOH-loh tar-HEH-tahs',
                english: 'We don\'t accept cash, only cards.'),
            ExampleItem(
                spanish: 'Ya no tenemos habitaciones disponibles.',
                pronunciation:
                    'yah noh teh-NEH-mohs ah-bee-tah-SYOH-nehs dees-poh-NEE-blehs',
                english: 'We no longer have available rooms.'),
            ExampleItem(
                spanish: 'Lo siento, no lo entiendo.',
                pronunciation: 'loh SYEN-toh, noh loh en-TYEN-doh',
                english: 'I\'m sorry, I don\'t understand it.'),
          ],
          practice: [
            PracticeItem(
              question: 'Where does "no" go to make a sentence negative?',
              options: [
                'At the end',
                'Before the subject',
                'Before the verb',
                'After the verb'
              ],
              correctAnswer: 2,
              explanation:
                  'Place "no" directly before the verb to make a sentence negative: "No hablo" (I don\'t speak).',
            ),
            PracticeItem(
              question: 'How do you say "I don\'t have it" in Spanish?',
              options: [
                'No lo tengo',
                'No tengo lo',
                'Lo no tengo',
                'Tengo no lo'
              ],
              correctAnswer: 0,
              explanation:
                  '"No lo tengo" - "no" comes before the object pronoun "lo" and verb "tengo".',
            ),
            PracticeItem(
              question: 'What does "ya no" mean?',
              options: [
                'Not yet',
                'Never',
                'No longer',
                'Not even'
              ],
              correctAnswer: 2,
              explanation:
                  '"Ya no" means "no longer" or "not anymore": "Ya no trabajo aquí" (I no longer work here).',
            ),
            PracticeItem(
              question: 'Which is the correct negative sentence?',
              options: [
                'Hablo no español',
                'No hago hablar español',
                'No hablo español',
                'Hablo español no'
              ],
              correctAnswer: 2,
              explanation:
                  '"No hablo español" is correct. Simply place "no" before the verb - no auxiliary verbs needed!',
            ),
          ],
        ),
        ContentSection(
          id: 'other_negatives',
          title: 'Other Negative Words',
          content:
              'Spanish has several negative words beyond "no" that add nuance to negation. A unique feature of Spanish is the use of "double negatives" - which actually reinforce the negative meaning rather than canceling it out as in English.\n\n'
              'Key Negative Words:\n'
              '• Nunca / Jamás (never) - "Jamás" is more emphatic\n'
              '• Nada (nothing/anything in negatives)\n'
              '• Nadie (nobody/anybody in negatives)\n'
              '• Ninguno/a/os/as (none/not any) - agrees in gender and number\n'
              '• Tampoco (neither/either in negatives)\n'
              '• Ni...ni (neither...nor)\n'
              '• Ni siquiera (not even)\n\n'
              'Double Negative Pattern: No + verb + negative word. Example: "No veo nada" (I don\'t see anything - literally "I don\'t see nothing"). Both negatives are required!\n\n'
              'Alternative Pattern: If the negative word comes BEFORE the verb, "no" is not needed: "Nunca hablo inglés" (I never speak English) vs "No hablo nunca inglés" (I don\'t ever speak English).\n\n'
              'Ninguno becomes "ningún" before masculine singular nouns: "ningún problema" (no problem), but "ninguna habitación" (no room).\n\n'
              'Professional Context: Use "ninguno" politely: "No tengo ninguna queja" (I have no complaints). Use "tampoco" to agree with negative statements: "No me gusta el calor." "A mí tampoco." (I don\'t like heat. Me neither.)',
          vocabulary: [
            'nunca (never)',
            'jamás (never/ever)',
            'nada (nothing)',
            'nadie (nobody)',
            'tampoco (neither/either)',
            'ninguno/a (none/not any)',
            'ni...ni (neither...nor)',
            'ni siquiera (not even)',
            'alguno/a (some/any)',
            'siempre (always)'
          ],
          examples: [
            ExampleItem(
                spanish: 'Nunca he estado en España.',
                pronunciation: 'NOON-kah eh es-TAH-doh en es-PAH-nyah',
                english: 'I have never been to Spain.'),
            ExampleItem(
                spanish: 'No hay nadie en la recepción ahora.',
                pronunciation:
                    'noh ay NAH-dyeh en lah reh-sep-SYOHN ah-OH-rah',
                english: 'There is nobody at the reception now.'),
            ExampleItem(
                spanish: 'No quiero nada, gracias.',
                pronunciation: 'noh KYEH-roh NAH-dah, GRAH-syahs',
                english: 'I don\'t want anything, thank you.'),
            ExampleItem(
                spanish: 'No tengo ni tiempo ni dinero para viajar.',
                pronunciation:
                    'noh TEN-goh nee TYEM-poh nee dee-NEH-roh PAH-rah vyah-HAR',
                english: 'I have neither time nor money to travel.'),
            ExampleItem(
                spanish: 'No hay ninguna habitación disponible.',
                pronunciation:
                    'noh ay neen-GOO-nah ah-bee-tah-SYOHN dees-poh-NEE-bleh',
                english: 'There is no available room.'),
            ExampleItem(
                spanish: 'Tampoco acepto cheques.',
                pronunciation: 'tam-POH-koh ah-SEP-toh CHEH-kehs',
                english: 'I don\'t accept checks either.'),
            ExampleItem(
                spanish: 'No viene nadie nunca a esta hora.',
                pronunciation: 'noh VYEH-neh NAH-dyeh NOON-kah ah ES-tah OH-rah',
                english: 'Nobody ever comes at this hour.'),
            ExampleItem(
                spanish: 'Ni siquiera sé su nombre.',
                pronunciation: 'nee see-KYEH-rah seh soo NOHM-breh',
                english: 'I don\'t even know his/her name.'),
          ],
          practice: [
            PracticeItem(
              question: 'Which negative word means "never"?',
              options: ['nada', 'nunca', 'nadie', 'ninguno'],
              correctAnswer: 1,
              explanation:
                  '"Nunca" means "never" in Spanish. "Jamás" is a stronger synonym.',
            ),
            PracticeItem(
              question: 'How do you say "I don\'t see anything"?',
              options: [
                'No veo algo',
                'Veo nada',
                'No veo nada',
                'Nada veo no'
              ],
              correctAnswer: 2,
              explanation:
                  '"No veo nada" uses the double negative pattern: no + verb + nada.',
            ),
            PracticeItem(
              question: 'What does "tampoco" mean?',
              options: [
                'Also/too',
                'Neither/either (negative)',
                'Never',
                'Nothing'
              ],
              correctAnswer: 1,
              explanation:
                  '"Tampoco" means "neither" or "either" in negative contexts. "Yo tampoco" = "Me neither".',
            ),
            PracticeItem(
              question: 'Which is correct before a masculine noun?',
              options: [
                'ninguno problema',
                'ninguna problema',
                'ningún problema',
                'ningunos problema'
              ],
              correctAnswer: 2,
              explanation:
                  '"Ningún" is used before masculine singular nouns: "ningún problema" (no problem).',
            ),
            PracticeItem(
              question: 'If "nunca" comes before the verb, do you need "no"?',
              options: [
                'Yes, always',
                'No, it\'s optional',
                'Yes, but only in questions',
                'No, "no" is not needed'
              ],
              correctAnswer: 3,
              explanation:
                  'When "nunca" comes before the verb, "no" is not needed: "Nunca trabajo" (I never work).',
            ),
          ],
        ),
        ContentSection(
          id: 'questions',
          title: 'Forming Questions',
          content:
              'Spanish has three main ways to form questions, each appropriate for different contexts and formality levels.\n\n'
              '1. INTONATION METHOD (most casual):\n'
              'Simply raise your voice at the end of a statement. This is common in spoken Spanish: "¿Hablas español?" (rising tone). The word order stays the same as affirmative sentences.\n\n'
              '2. INVERSION METHOD (more formal):\n'
              'Invert the subject and verb: "¿Tiene usted una reservación?" (Do you have a reservation?). Common in professional settings.\n\n'
              '3. QUESTION WORDS (interrogatives):\n'
              'All question words carry an accent mark to distinguish them from relative pronouns:\n'
              '• ¿Qué? (What?) - most common\n'
              '• ¿Quién/Quiénes? (Who?) - singular/plural\n'
              '• ¿Dónde? (Where?)\n'
              '• ¿Cuándo? (When?)\n'
              '• ¿Por qué? (Why?) - note: "porque" = because\n'
              '• ¿Cómo? (How?)\n'
              '• ¿Cuánto/a/os/as? (How much/many?) - agrees in gender/number\n'
              '• ¿Cuál/Cuáles? (Which/What?) - for choices\n\n'
              'Critical Rule: ALWAYS use inverted question marks ¿ at the beginning and ? at the end. This helps readers know a question is coming.\n\n'
              'Combining Interrogatives: You can use multiple question words: "¿Desde cuándo y hasta cuándo?" (From when until when?)\n\n'
              'Professional Tip: Tag questions (like "right?" in English) use "¿verdad?", "¿no?", or "¿cierto?": "Es su primera visita, ¿verdad?" (It\'s your first visit, right?)',
          vocabulary: [
            '¿Qué? (What?)',
            '¿Quién/Quiénes? (Who?)',
            '¿Dónde? (Where?)',
            '¿Cuándo? (When?)',
            '¿Por qué? (Why?)',
            '¿Cómo? (How?)',
            '¿Cuánto/a/os/as? (How much/many?)',
            '¿Cuál/Cuáles? (Which?)',
            '¿A qué hora? (At what time?)',
            '¿De dónde? (From where?)',
            '¿Para qué? (What for?)',
            '¿Verdad? (Right?)'
          ],
          examples: [
            ExampleItem(
                spanish: '¿Habla usted español?',
                pronunciation: 'AH-blah oos-TED es-pah-NYOHL',
                english: 'Do you speak Spanish? (formal)'),
            ExampleItem(
                spanish: '¿Dónde está el baño, por favor?',
                pronunciation: 'DOHN-deh es-TAH el BAH-nyoh, pohr fah-VOHR',
                english: 'Where is the bathroom, please?'),
            ExampleItem(
                spanish: '¿Cómo se llama usted?',
                pronunciation: 'KOH-moh seh YAH-mah oos-TED',
                english: 'What is your name? (formal)'),
            ExampleItem(
                spanish: '¿Cuánto cuesta la habitación por noche?',
                pronunciation:
                    'KWAN-toh KWES-tah lah ah-bee-tah-SYOHN pohr NOH-cheh',
                english: 'How much does the room cost per night?'),
            ExampleItem(
                spanish: '¿A qué hora es el desayuno?',
                pronunciation: 'ah keh OH-rah ehs el deh-sah-YOO-noh',
                english: 'At what time is breakfast?'),
            ExampleItem(
                spanish: '¿Cuál es su número de habitación?',
                pronunciation: 'kwal ehs soo NOO-meh-roh deh ah-bee-tah-SYOHN',
                english: 'What is your room number?'),
            ExampleItem(
                spanish: '¿Por qué está cerrado el restaurante?',
                pronunciation:
                    'pohr keh es-TAH seh-RRAH-doh el res-tow-RAHN-teh',
                english: 'Why is the restaurant closed?'),
            ExampleItem(
                spanish: '¿De dónde es usted?',
                pronunciation: 'deh DOHN-deh ehs oos-TED',
                english: 'Where are you from?'),
            ExampleItem(
                spanish: '¿Necesita algo más?',
                pronunciation: 'neh-seh-SEE-tah AHL-goh mahs',
                english: 'Do you need anything else?'),
          ],
          practice: [
            PracticeItem(
              question: 'Which question word means "Where"?',
              options: ['¿Qué?', '¿Dónde?', '¿Cuándo?', '¿Cómo?'],
              correctAnswer: 1,
              explanation:
                  '"¿Dónde?" means "Where?" in Spanish. Don\'t confuse with "¿Cuándo?" (When?).',
            ),
            PracticeItem(
              question: 'What\'s the difference between "qué" and "que"?',
              options: [
                'No difference',
                'Qué is a question, que is not',
                'Qué is formal, que is informal',
                'They\'re in different tenses'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿Qué?" (with accent) is a question word. "Que" (no accent) means "that" or "which".',
            ),
            PracticeItem(
              question: 'How do you ask "How much does it cost?"',
              options: [
                '¿Cuánto cuesta?',
                '¿Cómo cuesta?',
                '¿Qué cuesta?',
                '¿Dónde cuesta?'
              ],
              correctAnswer: 0,
              explanation:
                  '"¿Cuánto cuesta?" is correct. "Cuánto" = How much, "cuesta" = does it cost.',
            ),
            PracticeItem(
              question: 'Which is NOT a way to form questions in Spanish?',
              options: [
                'Raising intonation',
                'Inverting subject and verb',
                'Using question words',
                'Adding "do/does" before the verb'
              ],
              correctAnswer: 3,
              explanation:
                  'Spanish doesn\'t use auxiliary verbs like "do/does" for questions. Just use intonation, inversion, or question words.',
            ),
            PracticeItem(
              question: 'What do you add to a statement to make it a tag question?',
              options: [
                '¿sí?',
                '¿verdad?',
                '¿bueno?',
                '¿tal vez?'
              ],
              correctAnswer: 1,
              explanation:
                  'Add "¿verdad?" (right?), "¿no?" or "¿cierto?" to make tag questions: "Es bonito, ¿verdad?"',
            ),
          ],
        ),
        ContentSection(
          id: 'practical_sentences',
          title: 'Practical Tourism Sentences',
          content:
              'Apply all sentence construction principles in real tourism contexts. Professional communication requires combining subjects, verbs, complements with proper negation and question formation.\n\n'
              'AFFIRMATIVE RESPONSES:\n'
              'Always be clear and complete in affirmative statements. Provide helpful details: "Sí, tengo disponibilidad para esas fechas. Tenemos habitaciones dobles y suites." (Yes, I have availability for those dates. We have double rooms and suites.)\n\n'
              'NEGATIVE RESPONSES WITH ALTERNATIVES:\n'
              'When giving negative information, immediately offer solutions: "No, no aceptamos American Express, pero sí aceptamos Visa y MasterCard" (No, we don\'t accept American Express, but we do accept Visa and MasterCard).\n\n'
              'PROFESSIONAL QUESTIONS:\n'
              'Use formal question structures with guests: "¿En qué puedo ayudarle?" (How may I help you?), "¿Tiene alguna preferencia?" (Do you have any preference?)\n\n'
              'EXPLAINING SITUATIONS:\n'
              'Combine sentence types to explain complex situations: "Su habitación no está lista todavía porque la limpieza no ha terminado. ¿Le gustaría esperar en el bar? No hay ningún cargo." (Your room is not ready yet because cleaning hasn\'t finished. Would you like to wait at the bar? There is no charge.)\n\n'
              'COURTESY PHRASES:\n'
              'Soften negative information with courtesy: "Lo siento, pero...", "Desafortunadamente...", "Me temo que..."',
          vocabulary: [
            'la disponibilidad (availability)',
            'aceptar (to accept)',
            'la tarjeta (card)',
            'el piso (floor)',
            'listo/a (ready)',
            'todavía (still/yet)',
            'la preferencia (preference)',
            'el cargo (charge)',
            'la limpieza (cleaning)',
            'desafortunadamente (unfortunately)',
            'me temo que (I\'m afraid that)',
            'en seguida (right away)',
            'enseguida (immediately)'
          ],
          examples: [
            ExampleItem(
                spanish:
                    'Sí, tenemos habitaciones disponibles con vista al mar.',
                pronunciation:
                    'see, teh-NEH-mohs ah-bee-tah-SYOH-nehs dees-poh-NEE-blehs kohn VEES-tah al mar',
                english: 'Yes, we have available rooms with ocean view.'),
            ExampleItem(
                spanish:
                    'No, el restaurante no abre los lunes, pero el servicio de habitaciones sí está disponible.',
                pronunciation:
                    'noh, el res-tow-RAHN-teh noh AH-breh lohs LOO-nehs, PEH-roh el sehr-VEE-syoh deh ah-bee-tah-SYOH-nehs see es-TAH dees-poh-NEE-bleh',
                english:
                    'No, the restaurant doesn\'t open on Mondays, but room service is available.'),
            ExampleItem(
                spanish: '¿Necesita ayuda con su equipaje o prefiere llevarlo usted?',
                pronunciation:
                    'neh-seh-SEE-tah ah-YOO-dah kohn soo eh-kee-PAH-heh oh preh-FYEH-reh yeh-VAR-loh oos-TED',
                english:
                    'Do you need help with your luggage or do you prefer to carry it yourself?'),
            ExampleItem(
                spanish:
                    'El desayuno está incluido en el precio y se sirve de 7 a 10.',
                pronunciation:
                    'el deh-sah-YOO-noh es-TAH een-kloo-EE-doh en el PREH-syoh ee seh SEER-veh deh SYEH-teh ah dyehs',
                english:
                    'Breakfast is included in the price and is served from 7 to 10.'),
            ExampleItem(
                spanish:
                    'Lo siento, no tengo ninguna habitación individual, solo dobles.',
                pronunciation:
                    'loh SYEN-toh, noh TEN-goh neen-GOO-nah ah-bee-tah-SYOHN een-dee-vee-DWAHL, SOH-loh DOH-blehs',
                english:
                    'I\'m sorry, I don\'t have any single rooms, only doubles.'),
            ExampleItem(
                spanish:
                    '¿A qué nombre está la reservación? No la encuentro en el sistema.',
                pronunciation:
                    'ah keh NOHM-breh es-TAH lah reh-sehr-vah-SYOHN? noh lah en-KWEN-troh en el sees-TEH-mah',
                english:
                    'Under what name is the reservation? I can\'t find it in the system.'),
            ExampleItem(
                spanish:
                    'Su habitación todavía no está lista, pero ya casi terminan la limpieza.',
                pronunciation:
                    'soo ah-bee-tah-SYOHN toh-dah-VEE-ah noh es-TAH LEES-tah, PEH-roh yah KAH-see tehr-MEE-nahn lah leem-PYEH-sah',
                english:
                    'Your room is not ready yet, but they are almost finished with the cleaning.'),
            ExampleItem(
                spanish:
                    '¿Cuántas noches se va a quedar? ¿Y cuántas personas son?',
                pronunciation:
                    'KWAN-tahs NOH-chehs seh vah ah keh-DAR? ee KWAN-tahs pehr-SOH-nahs sohn',
                english:
                    'How many nights are you going to stay? And how many people?'),
            ExampleItem(
                spanish:
                    'No hay ningún problema. Le cambio la habitación en seguida.',
                pronunciation:
                    'noh ay neen-GOON proh-BLEH-mah. leh KAM-byoh lah ah-bee-tah-SYOHN en seh-GEE-dah',
                english:
                    'There is no problem. I\'ll change your room right away.'),
            ExampleItem(
                spanish:
                    '¿Prefiere una habitación en el piso alto o en el piso bajo?',
                pronunciation:
                    'preh-FYEH-reh OO-nah ah-bee-tah-SYOHN en el PEE-soh AHL-toh oh en el PEE-soh BAH-hoh',
                english:
                    'Do you prefer a room on a high floor or a low floor?'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "We don\'t accept cards"?',
              options: [
                'No aceptamos tarjetas',
                'Aceptamos no tarjetas',
                'No tarjetas aceptamos',
                'Tarjetas no aceptamos'
              ],
              correctAnswer: 0,
              explanation:
                  '"No aceptamos tarjetas" - place "no" before the verb. Professional tip: always offer alternatives!',
            ),
            PracticeItem(
              question: 'What does "todavía no" mean?',
              options: [
                'Not anymore',
                'Not yet',
                'Never',
                'Not at all'
              ],
              correctAnswer: 1,
              explanation:
                  '"Todavía no" means "not yet": "La habitación todavía no está lista" (The room is not ready yet).',
            ),
            PracticeItem(
              question: 'How do you politely start a negative response?',
              options: [
                'No',
                'Nunca',
                'Lo siento, pero...',
                'Imposible'
              ],
              correctAnswer: 2,
              explanation:
                  '"Lo siento, pero..." (I\'m sorry, but...) softens negative information professionally.',
            ),
            PracticeItem(
              question: 'Which is more professional for "Do you need help?"',
              options: [
                '¿Necesitas ayuda?',
                '¿Necesita ayuda?',
                '¿Ayuda?',
                '¿Quieres ayuda?'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿Necesita ayuda?" uses formal "usted" form, appropriate for guests. "Necesitas" is informal.',
            ),
            PracticeItem(
              question: 'Complete: "El desayuno está _____ en el precio"',
              options: [
                'dentro',
                'incluido',
                'junto',
                'con'
              ],
              correctAnswer: 1,
              explanation:
                  '"Incluido" (included) is correct: "El desayuno está incluido en el precio" (Breakfast is included in the price).',
            ),
            PracticeItem(
              question: 'How do you say "right away" in Spanish?',
              options: [
                'ahora mismo',
                'en seguida',
                'inmediatamente',
                'All of the above'
              ],
              correctAnswer: 3,
              explanation:
                  'All three expressions work: "ahora mismo", "en seguida", and "inmediatamente" all mean "right away/immediately".',
            ),
          ],
        ),
        ContentSection(
          id: 'sentence_combinations',
          title: 'Combining Sentence Structures',
          content:
              'Advanced communication requires smoothly combining affirmative, negative, and interrogative sentences in natural conversation flows.\n\n'
              'COMPOUND SENTENCES WITH CONJUNCTIONS:\n'
              '• Y (and) - becomes "e" before words starting with "i" or "hi": "español e inglés"\n'
              '• O (or) - becomes "u" before words starting with "o" or "ho": "siete u ocho"\n'
              '• Pero (but) - contrasts two ideas: "Es caro pero muy bueno"\n'
              '• Sino (but rather) - used after negative to correct: "No es azul sino verde"\n'
              '• Porque (because) - explains reasons: "Está cerrado porque es lunes"\n\n'
              'COMPLEX PROFESSIONAL RESPONSES:\n'
              'String together multiple sentence types for complete communication: "¿Desea una habitación con vista? Tengo una disponible en el quinto piso, pero es un poco más cara. ¿Le interesa o prefiere una habitación estándar?"\n\n'
              'TRANSITION WORDS:\n'
              '• Además (furthermore/also)\n'
              '• Sin embargo (however)\n'
              '• Por lo tanto (therefore)\n'
              '• En cambio (on the other hand)\n'
              '• También (also/too)\n\n'
              'POLITE REQUEST PATTERNS:\n'
              'Use conditional or "poder" for politeness: "¿Podría ayudarme?" (Could you help me?), "Me gustaría reservar..." (I would like to reserve...)',
          vocabulary: [
            'y/e (and)',
            'o/u (or)',
            'pero (but)',
            'sino (but rather)',
            'porque (because)',
            'además (furthermore)',
            'sin embargo (however)',
            'por lo tanto (therefore)',
            'también (also)',
            'tampoco (neither)',
            'aunque (although)',
            'mientras (while)'
          ],
          examples: [
            ExampleItem(
                spanish:
                    'Hablo español e inglés, pero no hablo francés.',
                pronunciation:
                    'AH-bloh es-pah-NYOHL eh een-GLEHS, PEH-roh noh AH-bloh frahn-SEHS',
                english:
                    'I speak Spanish and English, but I don\'t speak French.'),
            ExampleItem(
                spanish:
                    'El hotel no está lejos sino muy cerca de la playa.',
                pronunciation:
                    'el oh-TEL noh es-TAH LEH-hohs SEE-noh mooy SEHR-kah deh lah PLAH-yah',
                english:
                    'The hotel is not far but rather very close to the beach.'),
            ExampleItem(
                spanish:
                    '¿Prefiere pagar en efectivo o con tarjeta? Aceptamos las dos.',
                pronunciation:
                    'preh-FYEH-reh pah-GAR en eh-fek-TEE-voh oh kohn tar-HEH-tah? ah-sep-TAH-mohs lahs dohs',
                english:
                    'Do you prefer to pay cash or by card? We accept both.'),
            ExampleItem(
                spanish:
                    'La habitación tiene aire acondicionado, además tiene balcón con vista.',
                pronunciation:
                    'lah ah-bee-tah-SYOHN TYEH-neh AH-ee-reh ah-kohn-dee-syoh-NAH-doh, ah-deh-MAHS TYEH-neh bal-KOHN kohn VEES-tah',
                english:
                    'The room has air conditioning, furthermore it has a balcony with a view.'),
            ExampleItem(
                spanish:
                    'El restaurante está cerrado hoy porque es día festivo.',
                pronunciation:
                    'el res-tow-RAHN-teh es-TAH seh-RRAH-doh oy POHR-keh ehs DEE-ah fes-TEE-voh',
                english:
                    'The restaurant is closed today because it\'s a holiday.'),
            ExampleItem(
                spanish:
                    'No tengo habitaciones dobles, sin embargo, tengo una suite disponible.',
                pronunciation:
                    'noh TEN-goh ah-bee-tah-SYOH-nehs DOH-blehs, seen em-BAR-goh, TEN-goh OO-nah sweet dees-poh-NEE-bleh',
                english:
                    'I don\'t have double rooms, however, I have a suite available.'),
            ExampleItem(
                spanish:
                    '¿Podría darme una habitación más tranquila? Esta tiene mucho ruido.',
                pronunciation:
                    'poh-DREE-ah DAR-meh OO-nah ah-bee-tah-SYOHN mahs trahn-KEE-lah? ES-tah TYEH-neh MOO-choh RWEE-doh',
                english:
                    'Could you give me a quieter room? This one has a lot of noise.'),
          ],
          practice: [
            PracticeItem(
              question: 'When does "y" change to "e"?',
              options: [
                'Before words starting with "a"',
                'Before words starting with "i" or "hi"',
                'Before words starting with "e"',
                'It never changes'
              ],
              correctAnswer: 1,
              explanation:
                  '"Y" becomes "e" before words starting with "i" or "hi": "padre e hijo" (father and son).',
            ),
            PracticeItem(
              question: 'What\'s the difference between "pero" and "sino"?',
              options: [
                'No difference',
                '"Sino" is more formal',
                '"Sino" corrects after a negative',
                '"Pero" is only for questions'
              ],
              correctAnswer: 2,
              explanation:
                  '"Sino" is used after negatives to correct: "No es caro sino barato" (It\'s not expensive but rather cheap).',
            ),
            PracticeItem(
              question: 'Which word means "furthermore"?',
              options: ['además', 'tampoco', 'aunque', 'mientras'],
              correctAnswer: 0,
              explanation:
                  '"Además" means "furthermore" or "in addition", used to add information.',
            ),
            PracticeItem(
              question: 'How do you make a polite request?',
              options: [
                'Use command form',
                'Use "¿Podría...?"',
                'Use "¿Tienes que...?"',
                'Use "Necesito"'
              ],
              correctAnswer: 1,
              explanation:
                  '"¿Podría...?" (Could you...?) is very polite. Also use "¿Puede...?" or "Me gustaría..."',
            ),
          ],
        ),
        ContentSection(
          id: 'common_errors',
          title: 'Common Errors to Avoid',
          content:
              'Understanding common mistakes helps improve your Spanish sentence construction, especially in professional tourism contexts.\n\n'
              'ERROR 1: WORD ORDER WITH NEGATIVES\n'
              '✗ Incorrect: "Hablo no español"\n'
              '✓ Correct: "No hablo español"\n'
              'Always place "no" BEFORE the verb, never after.\n\n'
              'ERROR 2: FORGETTING GENDER/NUMBER AGREEMENT\n'
              '✗ Incorrect: "La hotel es grande"\n'
              '✓ Correct: "El hotel es grande"\n'
              'Hotel is masculine. Adjectives must agree: "Los hoteles grandes".\n\n'
              'ERROR 3: USING ENGLISH QUESTION STRUCTURE\n'
              '✗ Incorrect: "¿Hace usted hablar español?"\n'
              '✓ Correct: "¿Habla usted español?"\n'
              'No auxiliary verbs needed - just use the main verb.\n\n'
              'ERROR 4: DOUBLE NEGATIVES (MISSING SECOND NEGATIVE)\n'
              '✗ Incorrect: "No veo algo"\n'
              '✓ Correct: "No veo nada"\n'
              'Use negative words (nada, nunca, nadie) with "no".\n\n'
              'ERROR 5: WRONG QUESTION MARK PLACEMENT\n'
              '✗ Incorrect: "Dónde está el baño?"\n'
              '✓ Correct: "¿Dónde está el baño?"\n'
              'Always use inverted ¿ at the beginning.\n\n'
              'ERROR 6: CONFUSING "MUY" AND "MUCHO"\n'
              '✗ Incorrect: "Trabajo muy"\n'
              '✓ Correct: "Trabajo mucho"\n'
              'Muy = before adjectives; Mucho = after verbs.\n\n'
              'ERROR 7: OMITTING ACCENT MARKS ON QUESTION WORDS\n'
              '✗ Incorrect: "¿Donde está?"\n'
              '✓ Correct: "¿Dónde está?"\n'
              'Question words always have accent marks.',
          vocabulary: [
            'el error (error/mistake)',
            'correcto/a (correct)',
            'incorrecto/a (incorrect)',
            'la gramática (grammar)',
            'la concordancia (agreement)',
            'el acento (accent)',
            'la mayúscula (capital letter)',
            'la minúscula (lowercase letter)',
            'el signo de puntuación (punctuation mark)'
          ],
          examples: [
            ExampleItem(
                spanish: '✓ No trabajo los domingos.',
                pronunciation: 'noh trah-BAH-hoh lohs doh-MEEN-gohs',
                english: 'I don\'t work on Sundays. (Correct)'),
            ExampleItem(
                spanish: '✗ Trabajo no los domingos.',
                pronunciation: 'trah-BAH-hoh noh lohs doh-MEEN-gohs',
                english: 'INCORRECT - wrong word order'),
            ExampleItem(
                spanish: '✓ La habitación es muy grande.',
                pronunciation: 'lah ah-bee-tah-SYOHN ehs mooy GRAN-deh',
                english: 'The room is very big. (Correct)'),
            ExampleItem(
                spanish: '✗ La habitación es mucho grande.',
                pronunciation: 'lah ah-bee-tah-SYOHN ehs MOO-choh GRAN-deh',
                english: 'INCORRECT - use "muy" before adjectives'),
            ExampleItem(
                spanish: '✓ ¿Cuánto cuesta la habitación?',
                pronunciation: 'KWAN-toh KWES-tah lah ah-bee-tah-SYOHN',
                english: 'How much does the room cost? (Correct)'),
            ExampleItem(
                spanish: '✗ Cuanto cuesta la habitación?',
                pronunciation: 'KWAN-toh KWES-tah lah ah-bee-tah-SYOHN',
                english: 'INCORRECT - missing ¿ and accent on "Cuánto"'),
          ],
          practice: [
            PracticeItem(
              question: 'Which sentence is correct?',
              options: [
                'Hablo no inglés',
                'No hablo inglés',
                'Hablo inglés no',
                'Inglés no hablo'
              ],
              correctAnswer: 1,
              explanation:
                  '"No hablo inglés" is correct. "No" always goes before the verb.',
            ),
            PracticeItem(
              question: 'Which is correct?',
              options: [
                'Es muy grande',
                'Es mucho grande',
                'Es grande muy',
                'Grande es muy'
              ],
              correctAnswer: 0,
              explanation:
                  '"Es muy grande" is correct. Use "muy" before adjectives, "mucho" after verbs.',
            ),
            PracticeItem(
              question: 'Identify the error: "No veo algo aquí"',
              options: [
                'Should be "No algo veo"',
                'Should be "No veo nada"',
                'Should be "Veo no algo"',
                'It\'s correct'
              ],
              correctAnswer: 1,
              explanation:
                  'Should be "No veo nada" (I don\'t see anything). Use negative words with "no".',
            ),
            PracticeItem(
              question: 'Which has correct punctuation?',
              options: [
                'Donde está el hotel?',
                '¿Donde está el hotel?',
                '¿Dónde está el hotel?',
                'Dónde está el hotel?'
              ],
              correctAnswer: 2,
              explanation:
                  '"¿Dónde está el hotel?" - needs both ¿ and ? plus accent on "Dónde".',
            ),
          ],
        ),
      ],
    );
  }

  // LESSON TOPICS

  // Lesson 1: Introduction to Spanish Language and Hispanic Culture
  static List<TopicContent> getLesson1Topics() {
    return [
      TopicContent(
        id: 'hispanic_culture',
        title: 'Introduction to Hispanic Culture',
        description:
            'Understanding Hispanic culture and Spanish-speaking world',
        color: Colors.deepPurple,
        icon: Icons.public,
        sections: [
          ContentSection(
            id: 'hispanic_overview',
            title: 'Hispanic Culture Overview',
            content:
                'Hispanic culture encompasses 21 countries where Spanish is the official language, spanning Europe, the Americas, and Africa. With over 500 million native speakers, Spanish is the world\'s second most spoken language. Hispanic culture is rich in traditions, music, dance (flamenco, salsa, tango), art (Picasso, Dalí, Frida Kahlo), literature (García Márquez, Cervantes), and cuisine (paella, tacos, empanadas). Understanding this culture is essential for tourism professionals.',
            vocabulary: [
              'la cultura (culture)',
              'hispano/a (Hispanic)',
              'la tradición (tradition)',
              'el idioma (language)',
              'el país (country)',
              'el arte (art)',
              'la música (music)',
              'la comida (food)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'España es el país de origen del español.',
                  pronunciation:
                      'es-PAH-nyah ehs el pah-EES deh oh-REE-hen del es-pah-NYOHL',
                  english: 'Spain is the country of origin of Spanish.'),
              ExampleItem(
                  spanish: 'La cultura hispana es muy rica.',
                  pronunciation:
                      'lah kool-TOO-rah ees-PAH-nah ehs mooy RREE-kah',
                  english: 'Hispanic culture is very rich.'),
              ExampleItem(
                  spanish: 'Me gusta la música latina.',
                  pronunciation: 'meh GOO-stah lah MOO-see-kah lah-TEE-nah',
                  english: 'I like Latin music.'),
            ],
            practice: [
              PracticeItem(
                question: 'How many native Spanish speakers are there worldwide?',
                options: [
                  '300 million',
                  '500 million',
                  '700 million',
                  '1 billion'
                ],
                correctAnswer: 1,
                explanation:
                    'There are over 500 million native Spanish speakers worldwide.',
              ),
            ],
          ),
          ContentSection(
            id: 'spanish_speaking_countries',
            title: 'Spanish-Speaking Countries',
            content:
                'Major Spanish-speaking countries: EUROPE: España (Spain). AMERICAS: México (Mexico), Guatemala, Honduras, El Salvador, Nicaragua, Costa Rica, Panamá, Colombia, Venezuela, Ecuador, Perú, Bolivia, Chile, Argentina, Uruguay, Paraguay, Cuba, República Dominicana, Puerto Rico. AFRICA: Guinea Ecuatorial. Each country has unique dialects, customs, and cultural contributions.',
            vocabulary: [
              'hispanohablante (Spanish-speaking)',
              'el país (country)',
              'la bandera (flag)',
              'la capital (capital)',
              'la población (population)',
              'el continente (continent)',
              'la región (region)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'México',
                  pronunciation: 'MEH-hee-koh',
                  english: 'Mexico - 130 million people'),
              ExampleItem(
                  spanish: 'España',
                  pronunciation: 'es-PAH-nyah',
                  english: 'Spain - birthplace of Spanish'),
              ExampleItem(
                  spanish: 'Argentina',
                  pronunciation: 'ahr-hen-TEE-nah',
                  english: 'Argentina - famous for tango'),
              ExampleItem(
                  spanish: 'Colombia',
                  pronunciation: 'koh-LOHM-byah',
                  english: 'Colombia - coffee and emeralds'),
            ],
            practice: [
              PracticeItem(
                question: 'How many Spanish-speaking countries are there?',
                options: [
                  '15 countries',
                  '21 countries',
                  '25 countries',
                  '30 countries'
                ],
                correctAnswer: 1,
                explanation:
                    'There are 21 countries where Spanish is the official language.',
              ),
              PracticeItem(
                question: 'Which continent has the most Spanish-speaking countries?',
                options: [
                  'Europe',
                  'Africa',
                  'The Americas',
                  'Asia'
                ],
                correctAnswer: 2,
                explanation:
                    'The Americas has 19 Spanish-speaking countries, from Mexico to Argentina.',
              ),
            ],
          ),
          ContentSection(
            id: 'spanish_tourism_importance',
            title: 'Spanish in the Tourism Industry',
            content:
                'Spanish is the second most studied language globally and crucial for tourism. Spain receives 85+ million tourists annually, making it the world\'s second most visited country. Latin American countries (Mexico, Argentina, Peru) are rapidly growing tourist destinations. Spanish-speaking tourists are significant consumers of hospitality services. Knowing Spanish opens career opportunities in hotels, airlines, cruise lines, tour operations, and international business.',
            vocabulary: [
              'el turismo (tourism)',
              'la hospitalidad (hospitality)',
              'el turista (tourist)',
              'el destino (destination)',
              'viajar (to travel)',
              'el hotel (hotel)',
              'la industria (industry)',
              'el negocio (business)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El turismo en España es muy importante.',
                  pronunciation:
                      'el too-REES-moh en es-PAH-nyah ehs mooy eem-pohr-TAHN-teh',
                  english: 'Tourism in Spain is very important.'),
              ExampleItem(
                  spanish: 'Los turistas visitan muchos países hispanos.',
                  pronunciation:
                      'lohs too-REES-tahs vee-SEE-tahn MOO-chohs pah-EE-sehs ees-PAH-nohs',
                  english: 'Tourists visit many Hispanic countries.'),
              ExampleItem(
                  spanish: 'Trabajo en un hotel internacional.',
                  pronunciation:
                      'trah-BAH-hoh en oon oh-TEL een-tehr-nah-syoh-NAHL',
                  english: 'I work in an international hotel.'),
            ],
            practice: [
              PracticeItem(
                question:
                    'Which country is the second most visited in the world?',
                options: ['Mexico', 'Spain', 'Argentina', 'Colombia'],
                correctAnswer: 1,
                explanation:
                    'Spain is the world\'s second most visited country with 85+ million tourists annually.',
              ),
              PracticeItem(
                question:
                    'Why is Spanish important in the tourism industry?',
                options: [
                  'It sounds beautiful',
                  'It opens career opportunities and helps serve Spanish-speaking tourists',
                  'It is easy to learn',
                  'Everyone speaks it'
                ],
                correctAnswer: 1,
                explanation:
                    'Spanish is crucial for tourism careers and serving the large market of Spanish-speaking travelers.',
              ),
            ],
          ),
          ContentSection(
            id: 'hispanic_traditions',
            title: 'Hispanic Traditions and Celebrations',
            content:
                'Hispanic culture is known for vibrant celebrations and traditions: DÍA DE LOS MUERTOS (Day of the Dead - Mexico) honors deceased loved ones with colorful altars and offerings. SEMANA SANTA (Holy Week) features elaborate processions throughout Spain and Latin America. CARNAVAL celebrations (especially in Brazil, but also Spanish-speaking countries) include parades, costumes, and dancing. LA TOMATINA (Spain) is a famous tomato-throwing festival. LAS FALLAS (Valencia, Spain) features massive artistic sculptures that are burned. QUINCEAÑERA celebrates a girl\'s 15th birthday in Latin America. Understanding these traditions helps tourism professionals better serve Hispanic guests and promote cultural tourism.',
            vocabulary: [
              'la fiesta (party/celebration)',
              'la celebración (celebration)',
              'la costumbre (custom)',
              'el festival (festival)',
              'tradicional (traditional)',
              'celebrar (to celebrate)',
              'la familia (family)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El Día de los Muertos es una tradición mexicana.',
                  pronunciation:
                      'el DEE-ah deh lohs MWEHR-tohs ehs OO-nah trah-dee-SYOHN meh-hee-KAH-nah',
                  english: 'Day of the Dead is a Mexican tradition.'),
              ExampleItem(
                  spanish: 'Celebramos muchas fiestas en España.',
                  pronunciation:
                      'seh-leh-BRAH-mohs MOO-chahs FYEHS-tahs en es-PAH-nyah',
                  english: 'We celebrate many festivals in Spain.'),
              ExampleItem(
                  spanish: 'La familia es muy importante en la cultura hispana.',
                  pronunciation:
                      'lah fah-MEE-lyah ehs mooy eem-pohr-TAHN-teh en lah kool-TOO-rah ees-PAH-nah',
                  english: 'Family is very important in Hispanic culture.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "Día de los Muertos"?',
                options: [
                  'A Mexican holiday honoring deceased loved ones',
                  'A Spanish dance festival',
                  'A food celebration',
                  'A music concert'
                ],
                correctAnswer: 0,
                explanation:
                    'Día de los Muertos (Day of the Dead) is a Mexican tradition honoring deceased family members.',
              ),
              PracticeItem(
                question: 'What is a Quinceañera?',
                options: [
                  'A wedding ceremony',
                  'A 15th birthday celebration for girls',
                  'A graduation party',
                  'A religious festival'
                ],
                correctAnswer: 1,
                explanation:
                    'A Quinceañera celebrates a girl\'s 15th birthday, marking her transition to womanhood in Latin American culture.',
              ),
            ],
          ),
          ContentSection(
            id: 'hispanic_cuisine',
            title: 'Hispanic Cuisine and Gastronomy',
            content:
                'Hispanic cuisine varies by region but shares common elements. SPAIN: paella (rice dish), tapas (small plates), jamón ibérico (cured ham), gazpacho (cold soup). MEXICO: tacos, enchiladas, mole, guacamole, tamales. ARGENTINA: asado (barbecue), empanadas, dulce de leche. PERU: ceviche, causa, lomo saltado. CARIBBEAN: arroz con pollo, tostones, ropa vieja. Common ingredients include rice, beans, corn, tomatoes, peppers, cilantro, lime, and various meats. Understanding regional dishes helps tourism workers recommend restaurants and food experiences to travelers.',
            vocabulary: [
              'la comida (food)',
              'el plato (dish/plate)',
              'el restaurante (restaurant)',
              'delicioso/a (delicious)',
              'el ingrediente (ingredient)',
              'cocinar (to cook)',
              'la receta (recipe)',
              'típico/a (typical)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'La paella es un plato típico de España.',
                  pronunciation:
                      'lah pah-EH-yah ehs oon PLAH-toh TEE-pee-koh deh es-PAH-nyah',
                  english: 'Paella is a typical dish from Spain.'),
              ExampleItem(
                  spanish: 'Me encantan los tacos mexicanos.',
                  pronunciation:
                      'meh en-KAHN-tahn lohs TAH-kohs meh-hee-KAH-nohs',
                  english: 'I love Mexican tacos.'),
              ExampleItem(
                  spanish: 'El ceviche peruano es delicioso.',
                  pronunciation:
                      'el seh-VEE-cheh peh-roo-AH-noh ehs deh-lee-SYOH-soh',
                  english: 'Peruvian ceviche is delicious.'),
            ],
            practice: [
              PracticeItem(
                question: 'Which country is famous for paella?',
                options: ['Mexico', 'Spain', 'Argentina', 'Peru'],
                correctAnswer: 1,
                explanation:
                    'Paella is a traditional rice dish from Spain, specifically from the Valencia region.',
              ),
              PracticeItem(
                question: 'What is ceviche?',
                options: [
                  'A grilled meat dish',
                  'A raw fish dish marinated in citrus',
                  'A rice dish',
                  'A dessert'
                ],
                correctAnswer: 1,
                explanation:
                    'Ceviche is a popular dish in Peru and other coastal countries, made with raw fish marinated in lime juice.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'spanish_language_intro',
        title: 'Introduction to Spanish Language',
        description: 'Beginning your Spanish language journey',
        color: Colors.blue,
        icon: Icons.language,
        sections: [
          ContentSection(
            id: 'why_learn_spanish',
            title: 'Why Learn Spanish?',
            content:
                'Spanish is the 2nd most spoken native language globally (after Mandarin) and the 4th most spoken overall. Benefits include: career advancement in tourism/hospitality, access to Hispanic culture (literature, music, film), better travel experiences, business opportunities in Spanish-speaking markets. Spanish is relatively easy for English speakers - shares Latin roots, phonetic spelling, and similar sentence structure.',
            vocabulary: [
              'aprender (to learn)',
              'hablar (to speak)',
              'estudiar (to study)',
              'la lengua (language)',
              'el español (Spanish language)',
              'importante (important)',
              'útil (useful)',
              'necesario (necessary)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Aprendo español.',
                  pronunciation: 'ah-PREN-doh es-pah-NYOHL',
                  english: 'I am learning Spanish.'),
              ExampleItem(
                  spanish: 'El español es un idioma hermoso.',
                  pronunciation:
                      'el es-pah-NYOHL ehs oon ee-DYOH-mah ehr-MOH-soh',
                  english: 'Spanish is a beautiful language.'),
              ExampleItem(
                  spanish: 'Hablo un poco de español.',
                  pronunciation: 'AH-bloh oon POH-koh deh es-pah-NYOHL',
                  english: 'I speak a little Spanish.'),
            ],
            practice: [
              PracticeItem(
                question: 'What ranking does Spanish have among native languages?',
                options: [
                  '1st most spoken',
                  '2nd most spoken',
                  '3rd most spoken',
                  '5th most spoken'
                ],
                correctAnswer: 1,
                explanation:
                    'Spanish is the 2nd most spoken native language globally, after Mandarin Chinese.',
              ),
            ],
          ),
          ContentSection(
            id: 'spanish_pronunciation',
            title: 'Spanish Pronunciation Basics',
            content:
                'Spanish pronunciation is consistent - letters almost always sound the same. Key features: 5 pure vowel sounds (a, e, i, o, u), rolled R sound (rr), silent H, different J sound (like strong "h"), ñ sound (like "ny"), clear syllable stress patterns. Spanish is phonetic - if you can spell it, you can say it! Accent marks (á, é, í, ó, ú) show stress placement.',
            vocabulary: [
              'la pronunciación (pronunciation)',
              'el sonido (sound)',
              'la vocal (vowel)',
              'el acento (accent)',
              'pronunciar (to pronounce)',
              'la letra (letter)',
              'deletrear (to spell)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Hola',
                  pronunciation: 'OH-lah',
                  english: 'Hello'),
              ExampleItem(
                  spanish: 'Gracias',
                  pronunciation: 'GRAH-syahs',
                  english: 'Thank you'),
              ExampleItem(
                  spanish: '¿Cómo estás?',
                  pronunciation: 'KOH-moh es-TAHS',
                  english: 'How are you? (informal)'),
              ExampleItem(
                  spanish: '¿Cómo está usted?',
                  pronunciation: 'KOH-moh es-TAH oo-STED',
                  english: 'How are you? (formal)'),
            ],
            practice: [
              PracticeItem(
                question: 'How many pure vowel sounds does Spanish have?',
                options: ['3', '5', '7', '10'],
                correctAnswer: 1,
                explanation:
                    'Spanish has 5 pure vowel sounds: a, e, i, o, u, which are always pronounced consistently.',
              ),
              PracticeItem(
                question: 'What is true about the letter H in Spanish?',
                options: [
                  'It sounds like English H',
                  'It is always silent',
                  'It sounds like J',
                  'It changes based on position'
                ],
                correctAnswer: 1,
                explanation:
                    'The letter H is always silent in Spanish, as in "hola" (hello).',
              ),
            ],
          ),
          ContentSection(
            id: 'basic_greetings',
            title: 'Basic Greetings and Introductions',
            content:
                'Essential greetings for everyday interaction: BUENOS DÍAS (good morning), BUENAS TARDES (good afternoon), BUENAS NOCHES (good evening/night), HOLA (hello - informal), ¿CÓMO ESTÁS? (how are you - informal), ¿CÓMO ESTÁ USTED? (how are you - formal), MUCHO GUSTO (nice to meet you), ¿CÓMO TE LLAMAS? (what\'s your name - informal), ME LLAMO... (my name is...). Note the difference between TÚ (informal you) and USTED (formal you) - use usted with elders, customers, and formal situations.',
            vocabulary: [
              'buenos días (good morning)',
              'buenas tardes (good afternoon)',
              'buenas noches (good evening/night)',
              'hola (hello)',
              'adiós (goodbye)',
              'hasta luego (see you later)',
              'por favor (please)',
              'de nada (you\'re welcome)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Buenos días, señor.',
                  pronunciation: 'BWEH-nohs DEE-ahs, seh-NYOHR',
                  english: 'Good morning, sir.'),
              ExampleItem(
                  spanish: '¿Cómo te llamas?',
                  pronunciation: 'KOH-moh teh YAH-mahs',
                  english: 'What\'s your name? (informal)'),
              ExampleItem(
                  spanish: 'Me llamo María.',
                  pronunciation: 'meh YAH-moh mah-REE-ah',
                  english: 'My name is María.'),
              ExampleItem(
                  spanish: 'Mucho gusto.',
                  pronunciation: 'MOO-choh GOO-stoh',
                  english: 'Nice to meet you.'),
            ],
            practice: [
              PracticeItem(
                question: 'When should you use "usted" instead of "tú"?',
                options: [
                  'With friends',
                  'With children',
                  'In formal situations and with elders',
                  'Never'
                ],
                correctAnswer: 2,
                explanation:
                    'Use "usted" in formal situations, with elders, customers, and people you don\'t know well.',
              ),
              PracticeItem(
                question: 'What is the appropriate greeting in the evening?',
                options: [
                  'Buenos días',
                  'Buenas tardes',
                  'Buenas noches',
                  'Hola'
                ],
                correctAnswer: 2,
                explanation:
                    'Buenas noches is used in the evening and night as both a greeting and farewell.',
              ),
            ],
          ),
          ContentSection(
            id: 'spanish_alphabet_intro',
            title: 'The Spanish Alphabet',
            content:
                'The Spanish alphabet has 27 letters: A, B, C, D, E, F, G, H, I, J, K, L, M, N, Ñ, O, P, Q, R, S, T, U, V, W, X, Y, Z. The letter Ñ is unique to Spanish. Key pronunciation differences from English: J sounds like a strong H, LL sounds like Y, V sounds like B, H is always silent, R can be rolled (especially RR). Spanish is phonetic - once you learn the sounds, you can pronounce any word correctly by reading it.',
            vocabulary: [
              'el alfabeto (alphabet)',
              'la letra (letter)',
              'la vocal (vowel)',
              'la consonante (consonant)',
              'pronunciar (to pronounce)',
              'leer (to read)',
              'escribir (to write)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'A, B, C, D, E, F, G...',
                  pronunciation: 'ah, beh, seh, deh, eh, EH-feh, heh...',
                  english: 'Spanish alphabet letters'),
              ExampleItem(
                  spanish: 'Ñ - España',
                  pronunciation: 'EH-nyeh - es-PAH-nyah',
                  english: 'The unique Spanish letter - Spain'),
              ExampleItem(
                  spanish: 'Jalapeño',
                  pronunciation: 'hah-lah-PEH-nyoh',
                  english: 'Hot pepper (shows J and Ñ sounds)'),
            ],
            practice: [
              PracticeItem(
                question: 'How many letters are in the Spanish alphabet?',
                options: ['26', '27', '28', '29'],
                correctAnswer: 1,
                explanation:
                    'The Spanish alphabet has 27 letters, including the unique letter Ñ.',
              ),
              PracticeItem(
                question: 'Which letter is unique to Spanish?',
                options: ['J', 'Ñ', 'LL', 'RR'],
                correctAnswer: 1,
                explanation:
                    'Ñ (eñe) is the unique letter in Spanish, making the "ny" sound as in "mañana".',
              ),
            ],
          ),
          ContentSection(
            id: 'numbers_1_to_20',
            title: 'Numbers 1-20 in Spanish',
            content:
                'Learning numbers is essential for tourism: prices, room numbers, times, dates. 0=cero, 1=uno, 2=dos, 3=tres, 4=cuatro, 5=cinco, 6=seis, 7=siete, 8=ocho, 9=nueve, 10=diez, 11=once, 12=doce, 13=trece, 14=catorce, 15=quince, 16=dieciséis, 17=diecisiete, 18=dieciocho, 19=diecinueve, 20=veinte. Notice patterns: 16-19 are combinations of "diez y..." (ten and...). Numbers are crucial for handling reservations, giving directions, and pricing.',
            vocabulary: [
              'el número (number)',
              'contar (to count)',
              'cuánto/a (how much)',
              'cuántos/as (how many)',
              'el precio (price)',
              'la cantidad (quantity)',
              'primero (first)',
              'segundo (second)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'uno, dos, tres',
                  pronunciation: 'OO-noh, dohs, trehs',
                  english: 'one, two, three'),
              ExampleItem(
                  spanish: 'La habitación número cinco.',
                  pronunciation:
                      'lah ah-bee-tah-SYOHN NOO-meh-roh SEEN-koh',
                  english: 'Room number five.'),
              ExampleItem(
                  spanish: '¿Cuánto cuesta?',
                  pronunciation: 'KWAHN-toh KWES-tah',
                  english: 'How much does it cost?'),
              ExampleItem(
                  spanish: 'Diez dólares.',
                  pronunciation: 'dyehs DOH-lah-rehs',
                  english: 'Ten dollars.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "15" in Spanish?',
                options: ['quinto', 'quince', 'cinco', 'cincuenta'],
                correctAnswer: 1,
                explanation:
                    'Quince is the Spanish word for 15. Don\'t confuse it with cinco (5) or cincuenta (50).',
              ),
              PracticeItem(
                question: 'What pattern do numbers 16-19 follow?',
                options: [
                  'Random names',
                  'Combinations of diez y... (ten and...)',
                  'All end in -enta',
                  'All start with ve-'
                ],
                correctAnswer: 1,
                explanation:
                    'Numbers 16-19 combine diez (ten) with the single digits: dieciséis (16), diecisiete (17), etc.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'spanish_communication_basics',
        title: 'Basic Spanish Communication',
        description: 'Essential phrases and polite expressions',
        color: Colors.green,
        icon: Icons.chat,
        sections: [
          ContentSection(
            id: 'polite_expressions',
            title: 'Polite Expressions and Courtesy',
            content:
                'Politeness is highly valued in Hispanic culture. Essential expressions: POR FAVOR (please), GRACIAS (thank you), DE NADA (you\'re welcome), PERDÓN/DISCULPE (excuse me/sorry), LO SIENTO (I\'m sorry), CON PERMISO (with your permission - when passing by), SALUD (bless you - after sneeze), BUEN PROVECHO (enjoy your meal). Always use SEÑOR (Mr./sir), SEÑORA (Mrs./ma\'am), SEÑORITA (Miss) with surnames or alone as respectful address.',
            vocabulary: [
              'por favor (please)',
              'gracias (thank you)',
              'de nada (you\'re welcome)',
              'perdón (excuse me/sorry)',
              'lo siento (I\'m sorry)',
              'disculpe (excuse me - formal)',
              'con permiso (excuse me - passing)',
              'señor (Mr./sir)',
              'señora (Mrs./ma\'am)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Por favor, una habitación.',
                  pronunciation: 'pohr fah-VOHR, OO-nah ah-bee-tah-SYOHN',
                  english: 'A room, please.'),
              ExampleItem(
                  spanish: 'Muchas gracias, señor.',
                  pronunciation: 'MOO-chahs GRAH-syahs, seh-NYOHR',
                  english: 'Thank you very much, sir.'),
              ExampleItem(
                  spanish: 'Disculpe, ¿dónde está el baño?',
                  pronunciation: 'dees-KOOL-peh, DOHN-deh es-TAH el BAH-nyoh',
                  english: 'Excuse me, where is the bathroom?'),
              ExampleItem(
                  spanish: 'Con permiso.',
                  pronunciation: 'kohn pehr-MEE-soh',
                  english: 'Excuse me (when passing by someone).'),
            ],
            practice: [
              PracticeItem(
                question: 'What do you say when passing by someone?',
                options: ['Perdón', 'Gracias', 'Con permiso', 'Hola'],
                correctAnswer: 2,
                explanation:
                    'Con permiso is used when you need to pass by someone or enter their space.',
              ),
              PracticeItem(
                question: 'How do you respond to "Gracias"?',
                options: ['Hola', 'Adiós', 'De nada', 'Perdón'],
                correctAnswer: 2,
                explanation:
                    'De nada (you\'re welcome) is the standard response to gracias (thank you).',
              ),
            ],
          ),
          ContentSection(
            id: 'asking_questions',
            title: 'Asking Basic Questions',
            content:
                'Question words (interrogativos) are essential: ¿QUÉ? (what?), ¿QUIÉN? (who?), ¿DÓNDE? (where?), ¿CUÁNDO? (when?), ¿POR QUÉ? (why?), ¿CÓMO? (how?), ¿CUÁNTO/A? (how much?), ¿CUÁNTOS/AS? (how many?). Note: Question words always have accent marks. Spanish questions begin with inverted question mark (¿) and end with regular question mark (?). Common tourist questions: ¿Dónde está...? (Where is...?), ¿Cuánto cuesta? (How much does it cost?), ¿Habla inglés? (Do you speak English?).',
            vocabulary: [
              '¿qué? (what?)',
              '¿quién? (who?)',
              '¿dónde? (where?)',
              '¿cuándo? (when?)',
              '¿por qué? (why?)',
              '¿cómo? (how?)',
              '¿cuánto? (how much?)',
              '¿cuál? (which?)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Dónde está el hotel?',
                  pronunciation: 'DOHN-deh es-TAH el oh-TEL',
                  english: 'Where is the hotel?'),
              ExampleItem(
                  spanish: '¿Cuánto cuesta la habitación?',
                  pronunciation:
                      'KWAHN-toh KWES-tah lah ah-bee-tah-SYOHN',
                  english: 'How much does the room cost?'),
              ExampleItem(
                  spanish: '¿Habla usted inglés?',
                  pronunciation: 'AH-blah oo-STED een-GLEHS',
                  english: 'Do you speak English? (formal)'),
              ExampleItem(
                  spanish: '¿Qué hora es?',
                  pronunciation: 'keh OH-rah ehs',
                  english: 'What time is it?'),
            ],
            practice: [
              PracticeItem(
                question: 'Which punctuation marks frame Spanish questions?',
                options: [
                  'Regular question marks only',
                  'Inverted (¿) at start and regular (?) at end',
                  'Exclamation marks',
                  'No special punctuation'
                ],
                correctAnswer: 1,
                explanation:
                    'Spanish questions always begin with ¿ and end with ? to clearly mark questions.',
              ),
              PracticeItem(
                question: 'What does "¿Dónde está...?" mean?',
                options: [
                  'How much is...?',
                  'Where is...?',
                  'When is...?',
                  'Who is...?'
                ],
                correctAnswer: 1,
                explanation:
                    '¿Dónde está...? means "Where is...?" and is one of the most useful tourist phrases.',
              ),
            ],
          ),
          ContentSection(
            id: 'yes_no_phrases',
            title: 'Affirmative and Negative Expressions',
            content:
                'Basic affirmative and negative responses: SÍ (yes), NO (no), CLARO/CLARO QUE SÍ (of course), TAL VEZ (maybe), QUIZÁS (perhaps), NUNCA (never), SIEMPRE (always), TAMBIÉN (also/too), TAMPOCO (neither/not either), A VECES (sometimes). Double negatives are standard in Spanish: "No tengo nada" (I don\'t have nothing = I have nothing). Understanding these expressions helps tourism workers confirm or decline requests appropriately.',
            vocabulary: [
              'sí (yes)',
              'no (no)',
              'claro (of course)',
              'tal vez (maybe)',
              'nunca (never)',
              'siempre (always)',
              'también (also/too)',
              'tampoco (neither)',
              'nada (nothing)',
              'algo (something)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Sí, tenemos habitaciones disponibles.',
                  pronunciation:
                      'see, teh-NEH-mohs ah-bee-tah-SYOH-nehs dees-poh-NEE-blehs',
                  english: 'Yes, we have rooms available.'),
              ExampleItem(
                  spanish: 'No, lo siento.',
                  pronunciation: 'noh, loh SYEN-toh',
                  english: 'No, I\'m sorry.'),
              ExampleItem(
                  spanish: 'Claro que sí.',
                  pronunciation: 'KLAH-roh keh see',
                  english: 'Of course (yes).'),
              ExampleItem(
                  spanish: 'No tengo nada.',
                  pronunciation: 'noh TEN-goh NAH-dah',
                  english: 'I don\'t have anything (double negative is correct).'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "of course" in Spanish?',
                options: ['Por favor', 'Claro', 'Nunca', 'Tal vez'],
                correctAnswer: 1,
                explanation:
                    'Claro or claro que sí means "of course" - a strong affirmative response.',
              ),
              PracticeItem(
                question: 'Are double negatives correct in Spanish?',
                options: [
                  'No, they\'re always wrong',
                  'Yes, they\'re standard grammar',
                  'Only in formal speech',
                  'Only in questions'
                ],
                correctAnswer: 1,
                explanation:
                    'Double negatives are grammatically correct in Spanish: "No tengo nada" (I don\'t have anything).',
              ),
            ],
          ),
          ContentSection(
            id: 'common_verbs',
            title: 'Essential Common Verbs',
            content:
                'Key verbs for basic communication: SER (to be - permanent), ESTAR (to be - temporary/location), TENER (to have), HACER (to do/make), IR (to go), VENIR (to come), HABLAR (to speak), NECESITAR (to need), QUERER (to want), PODER (to be able to/can). These verbs are irregular and must be memorized. Basic conjugations: SOY (I am), TENGO (I have), HABLO (I speak), NECESITO (I need), QUIERO (I want). Understanding these verbs enables basic sentence formation.',
            vocabulary: [
              'ser (to be - permanent)',
              'estar (to be - temporary)',
              'tener (to have)',
              'hacer (to do/make)',
              'ir (to go)',
              'hablar (to speak)',
              'necesitar (to need)',
              'querer (to want)',
              'poder (can/to be able)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Soy María.',
                  pronunciation: 'soy mah-REE-ah',
                  english: 'I am María. (permanent identity)'),
              ExampleItem(
                  spanish: 'Estoy en el hotel.',
                  pronunciation: 'es-TOY en el oh-TEL',
                  english: 'I am at the hotel. (temporary location)'),
              ExampleItem(
                  spanish: 'Tengo una reservación.',
                  pronunciation: 'TEN-goh OO-nah reh-sehr-vah-SYOHN',
                  english: 'I have a reservation.'),
              ExampleItem(
                  spanish: 'Necesito ayuda.',
                  pronunciation: 'neh-seh-SEE-toh ah-YOO-dah',
                  english: 'I need help.'),
              ExampleItem(
                  spanish: 'Quiero una habitación.',
                  pronunciation: 'KYEH-roh OO-nah ah-bee-tah-SYOHN',
                  english: 'I want a room.'),
            ],
            practice: [
              PracticeItem(
                question: 'Which verb do you use for permanent characteristics?',
                options: ['estar', 'ser', 'tener', 'hacer'],
                correctAnswer: 1,
                explanation:
                    'SER is used for permanent characteristics: Soy estudiante (I am a student).',
              ),
              PracticeItem(
                question: 'Which verb do you use for location?',
                options: ['ser', 'estar', 'ir', 'venir'],
                correctAnswer: 1,
                explanation:
                    'ESTAR is used for location: Estoy en Madrid (I am in Madrid).',
              ),
              PracticeItem(
                question: 'How do you say "I need" in Spanish?',
                options: ['Necesita', 'Necesito', 'Necesitas', 'Necesitamos'],
                correctAnswer: 1,
                explanation:
                    'Necesito is the "I" form (first person singular) of necesitar (to need).',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'tourism_vocabulary_basics',
        title: 'Basic Tourism Vocabulary',
        description: 'Essential words for the tourism industry',
        color: Colors.orange,
        icon: Icons.luggage,
        sections: [
          ContentSection(
            id: 'hotel_vocabulary',
            title: 'Hotel and Accommodation Terms',
            content:
                'Essential hotel vocabulary: EL HOTEL (hotel), LA HABITACIÓN (room), LA RESERVACIÓN/RESERVA (reservation), LA RECEPCIÓN (reception/front desk), EL/LA RECEPCIONISTA (receptionist), LA LLAVE (key), LA TARJETA (card/keycard), EL EQUIPAJE (luggage), LA MALETA (suitcase), EL ASCENSOR (elevator), LA ESCALERA (stairs), EL BAÑO (bathroom), LA CAMA (bed), INDIVIDUAL/DOBLE (single/double), CON VISTA (with a view). These terms are crucial for front desk operations.',
            vocabulary: [
              'el hotel (hotel)',
              'la habitación (room)',
              'la reservación (reservation)',
              'la recepción (reception)',
              'la llave (key)',
              'el equipaje (luggage)',
              'la maleta (suitcase)',
              'el ascensor (elevator)',
              'la cama (bed)',
              'el baño (bathroom)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Tengo una reservación.',
                  pronunciation: 'TEN-goh OO-nah reh-sehr-vah-SYOHN',
                  english: 'I have a reservation.'),
              ExampleItem(
                  spanish: 'Quisiera una habitación doble.',
                  pronunciation:
                      'kee-SYEH-rah OO-nah ah-bee-tah-SYOHN DOH-bleh',
                  english: 'I would like a double room.'),
              ExampleItem(
                  spanish: '¿Dónde está el ascensor?',
                  pronunciation: 'DOHN-deh es-TAH el ah-sen-SOHR',
                  english: 'Where is the elevator?'),
              ExampleItem(
                  spanish: 'La llave de la habitación, por favor.',
                  pronunciation:
                      'lah YAH-veh deh lah ah-bee-tah-SYOHN, pohr fah-VOHR',
                  english: 'The room key, please.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "la habitación"?',
                options: ['The hotel', 'The room', 'The reservation', 'The key'],
                correctAnswer: 1,
                explanation:
                    'La habitación means "the room" - essential hotel vocabulary.',
              ),
              PracticeItem(
                question: 'How do you say "luggage" in Spanish?',
                options: ['La llave', 'La maleta', 'El equipaje', 'La cama'],
                correctAnswer: 2,
                explanation:
                    'El equipaje means "luggage" (general). La maleta is "suitcase" (specific).',
              ),
            ],
          ),
          ContentSection(
            id: 'travel_vocabulary',
            title: 'Travel and Transportation Terms',
            content:
                'Transportation vocabulary: EL AEROPUERTO (airport), EL AVIÓN (airplane), EL VUELO (flight), LA TERMINAL (terminal), LA PUERTA (gate), EL BOLETO/BILLETE (ticket), EL PASAPORTE (passport), LA VISA (visa), EL TAXI (taxi), EL AUTOBÚS (bus), EL TREN (train), LA ESTACIÓN (station), EL METRO (subway), ALQUILAR (to rent), EL COCHE/CARRO (car), LLEGADA (arrival), SALIDA (departure). These terms help tourism workers assist travelers with transportation needs.',
            vocabulary: [
              'el aeropuerto (airport)',
              'el avión (airplane)',
              'el vuelo (flight)',
              'el boleto (ticket)',
              'el pasaporte (passport)',
              'el taxi (taxi)',
              'el autobús (bus)',
              'el tren (train)',
              'la estación (station)',
              'alquilar (to rent)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Dónde está el aeropuerto?',
                  pronunciation: 'DOHN-deh es-TAH el ah-eh-roh-PWEHR-toh',
                  english: 'Where is the airport?'),
              ExampleItem(
                  spanish: 'Necesito un taxi.',
                  pronunciation: 'neh-seh-SEE-toh oon TAHK-see',
                  english: 'I need a taxi.'),
              ExampleItem(
                  spanish: '¿A qué hora sale el vuelo?',
                  pronunciation: 'ah keh OH-rah SAH-leh el VWEH-loh',
                  english: 'What time does the flight leave?'),
              ExampleItem(
                  spanish: 'Quiero alquilar un coche.',
                  pronunciation: 'KYEH-roh ahl-kee-LAHR oon KOH-cheh',
                  english: 'I want to rent a car.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "el aeropuerto"?',
                options: ['The airplane', 'The airport', 'The ticket', 'The station'],
                correctAnswer: 1,
                explanation:
                    'El aeropuerto means "the airport" - el avión is "the airplane".',
              ),
              PracticeItem(
                question: 'How do you say "to rent" in Spanish?',
                options: ['viajar', 'comprar', 'alquilar', 'vender'],
                correctAnswer: 2,
                explanation:
                    'Alquilar means "to rent" - useful for car rentals and accommodations.',
              ),
            ],
          ),
          ContentSection(
            id: 'restaurant_vocabulary',
            title: 'Restaurant and Dining Terms',
            content:
                'Dining vocabulary: EL RESTAURANTE (restaurant), EL MENÚ/LA CARTA (menu), EL/LA CAMARERO/A (waiter/waitress), LA MESA (table), LA CUENTA (bill/check), LA PROPINA (tip), EL DESAYUNO (breakfast), EL ALMUERZO (lunch), LA CENA (dinner), VEGETARIANO/A (vegetarian), ALÉRGICO/A (allergic), LA BEBIDA (drink), EL AGUA (water), EL VINO (wine), LA CERVEZA (beer), EL CAFÉ (coffee). Understanding these terms helps serve dining guests effectively.',
            vocabulary: [
              'el restaurante (restaurant)',
              'el menú (menu)',
              'el camarero (waiter)',
              'la mesa (table)',
              'la cuenta (bill)',
              'el desayuno (breakfast)',
              'el almuerzo (lunch)',
              'la cena (dinner)',
              'la bebida (drink)',
              'el agua (water)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Una mesa para dos, por favor.',
                  pronunciation: 'OO-nah MEH-sah PAH-rah dohs, pohr fah-VOHR',
                  english: 'A table for two, please.'),
              ExampleItem(
                  spanish: 'El menú, por favor.',
                  pronunciation: 'el meh-NOO, pohr fah-VOHR',
                  english: 'The menu, please.'),
              ExampleItem(
                  spanish: 'La cuenta, por favor.',
                  pronunciation: 'lah KWEN-tah, pohr fah-VOHR',
                  english: 'The bill, please.'),
              ExampleItem(
                  spanish: 'Soy vegetariano/a.',
                  pronunciation: 'soy veh-heh-tah-RYAH-noh/nah',
                  english: 'I am vegetarian.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "la cuenta" mean?',
                options: ['The menu', 'The table', 'The bill/check', 'The tip'],
                correctAnswer: 2,
                explanation:
                    'La cuenta means "the bill" or "the check" in a restaurant.',
              ),
              PracticeItem(
                question: 'How do you say "breakfast" in Spanish?',
                options: ['el almuerzo', 'la cena', 'el desayuno', 'la comida'],
                correctAnswer: 2,
                explanation:
                    'El desayuno is breakfast, el almuerzo is lunch, and la cena is dinner.',
              ),
            ],
          ),
        ],
      ),
    ];
  }

  // Lesson 2: Spanish Alphabets and Numbers 
  static List<TopicContent> getLesson2Topics() {
    return [
      TopicContent(
        id: 'alphabet_complete',
        title: 'Complete Spanish Alphabet',
        description: 'Mastering all Spanish letters and sounds',
        color: Colors.cyan,
        icon: Icons.spellcheck,
        sections: [
          ContentSection(
            id: 'full_alphabet',
            title: 'The Complete Spanish Alphabet',
            content:
                'The Spanish alphabet has 27 letters: A, B, C, D, E, F, G, H, I, J, K, L, M, N, Ñ, O, P, Q, R, S, T, U, V, W, X, Y, Z. Each letter has a Spanish name: A (a), B (be), C (ce), D (de), E (e), F (efe), G (ge), H (hache), I (i), J (jota), K (ka), L (ele), M (eme), N (ene), Ñ (eñe), O (o), P (pe), Q (cu), R (erre), S (ese), T (te), U (u), V (uve/ve), W (doble uve), X (equis), Y (i griega/ye), Z (zeta).',
            vocabulary: [
              'el alfabeto (alphabet)',
              'la letra (letter)',
              'el abecedario (alphabet/ABCs)',
              'deletrear (to spell)',
              'la ortografía (spelling)',
              'mayúscula (capital letter)',
              'minúscula (lowercase letter)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'A, B, C, D, E, F, G',
                  pronunciation: 'ah, beh, seh, deh, eh, EH-feh, heh',
                  english: 'First seven letters'),
              ExampleItem(
                  spanish: 'H, I, J, K, L, M, N, Ñ',
                  pronunciation:
                      'AH-cheh, ee, HOH-tah, kah, EH-leh, EH-meh, EH-neh, EH-nyeh',
                  english: 'Next eight letters'),
              ExampleItem(
                  spanish: 'O, P, Q, R, S, T, U',
                  pronunciation: 'oh, peh, koo, EH-rreh, EH-seh, teh, oo',
                  english: 'Next seven letters'),
              ExampleItem(
                  spanish: 'V, W, X, Y, Z',
                  pronunciation:
                      'oo-veh, DOH-bleh OO-veh, EH-kees, ee gree-EH-gah, SEH-tah',
                  english: 'Last five letters'),
            ],
            practice: [
              PracticeItem(
                question: 'How is the letter "J" pronounced in Spanish?',
                options: [
                  'Like English "j"',
                  'Like "HOH-tah"',
                  'Like "yay"',
                  'Silent'
                ],
                correctAnswer: 1,
                explanation:
                    'The Spanish letter "J" is called "jota" (HOH-tah) and sounds like a strong "h".',
              ),
              PracticeItem(
                question: 'What is the unique letter in the Spanish alphabet?',
                options: ['J', 'Ñ', 'K', 'W'],
                correctAnswer: 1,
                explanation:
                    'Ñ (eñe) is the unique letter that distinguishes Spanish from other Latin-alphabet languages.',
              ),
            ],
          ),
          ContentSection(
            id: 'special_letters_detail',
            title: 'Special Spanish Letters in Detail',
            content:
                'Ñ (eñe): The most distinctive Spanish letter, represents a palatal nasal sound. Examples: español, señor, mañana. LL (doble ele): Traditionally pronounced like "ly" but in most dialects now sounds like "y". Examples: llamo, lluvia, pollo. RR (doble erre): Strong rolled R sound, requires tongue vibration. Examples: carro, perro, arroz. Single R at beginning of word or after N, L, S also rolls strongly.',
            vocabulary: [
              'la eñe (ñ)',
              'la doble ele (ll)',
              'la doble erre (rr)',
              'especial (special)',
              'típico (typical)',
              'único (unique)',
              'el sonido (sound)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'España',
                  pronunciation: 'es-PAH-nyah',
                  english: 'Spain (note the ñ sound)'),
              ExampleItem(
                  spanish: 'me llamo',
                  pronunciation: 'meh YAH-moh',
                  english: 'my name is (note the ll)'),
              ExampleItem(
                  spanish: 'perro',
                  pronunciation: 'PEH-rroh',
                  english: 'dog (note the rolled rr)'),
              ExampleItem(
                  spanish: 'señor',
                  pronunciation: 'seh-NYOHR',
                  english: 'mister/sir'),
            ],
            practice: [
              PracticeItem(
                question: 'What is the difference between "pero" and "perro"?',
                options: [
                  'No difference',
                  '"pero" (but) has single r; "perro" (dog) has rolled rr',
                  'They mean the same',
                  'Only spelling differs'
                ],
                correctAnswer: 1,
                explanation:
                    'Pero (but) has a single tap R, while perro (dog) has a strongly rolled RR - different pronunciation and meaning.',
              ),
            ],
          ),
          ContentSection(
            id: 'vowels_pronunciation',
            title: 'Spanish Vowels and Pure Sounds',
            content:
                'Spanish has 5 vowel sounds that are always pronounced the same: A (ah - like "father"), E (eh - like "met"), I (ee - like "meet"), O (oh - like "open"), U (oo - like "food"). Unlike English, Spanish vowels are pure sounds without diphthongs. This consistency makes Spanish pronunciation predictable. Vowels never change sound based on position or surrounding letters. Mastering these 5 sounds is fundamental to proper Spanish pronunciation.',
            vocabulary: [
              'la vocal (vowel)',
              'el sonido puro (pure sound)',
              'corto (short)',
              'largo (long)',
              'consistente (consistent)',
              'siempre (always)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'A - papa, casa, mañana',
                  pronunciation: 'PAH-pah, KAH-sah, mah-NYAH-nah',
                  english: 'A always sounds like "ah"'),
              ExampleItem(
                  spanish: 'E - me, café, leche',
                  pronunciation: 'meh, kah-FEH, LEH-cheh',
                  english: 'E always sounds like "eh"'),
              ExampleItem(
                  spanish: 'I - sí, libro, tranquilo',
                  pronunciation: 'see, LEE-broh, trahn-KEE-loh',
                  english: 'I always sounds like "ee"'),
              ExampleItem(
                  spanish: 'O - hola, poco, todo',
                  pronunciation: 'OH-lah, POH-koh, TOH-doh',
                  english: 'O always sounds like "oh"'),
              ExampleItem(
                  spanish: 'U - tú, mucho, uno',
                  pronunciation: 'too, MOO-choh, OO-noh',
                  english: 'U always sounds like "oo"'),
            ],
            practice: [
              PracticeItem(
                question: 'How many vowel sounds does Spanish have?',
                options: ['3', '5', '7', '10'],
                correctAnswer: 1,
                explanation:
                    'Spanish has 5 pure vowel sounds: A, E, I, O, U, always pronounced consistently.',
              ),
              PracticeItem(
                question: 'Do Spanish vowels change sound based on position?',
                options: [
                  'Yes, frequently',
                  'No, they are always consistent',
                  'Only in formal speech',
                  'Only at word endings'
                ],
                correctAnswer: 1,
                explanation:
                    'Spanish vowels are pure and consistent - they always sound the same regardless of position.',
              ),
            ],
          ),
          ContentSection(
            id: 'consonant_pronunciation',
            title: 'Consonant Pronunciation Rules',
            content:
                'Key consonant rules: H is always silent (hola, hotel). J sounds like strong English "h" (jota, juego). G before E/I = "h" sound (gente); before A/O/U = "g" sound (gato). C before E/I = "s" sound (centro); otherwise = "k" sound (casa). QU (before E/I only) = "k" sound, U is silent (que, quiero). Z = "s" sound in Latin America (zapato). V and B sound nearly identical (vaca, boca). X usually = "ks" (taxi, examen).',
            vocabulary: [
              'la consonante (consonant)',
              'silencioso (silent)',
              'fuerte (strong)',
              'suave (soft)',
              'la regla (rule)',
              'el patrón (pattern)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'hola, hotel, hospital',
                  pronunciation: 'OH-lah, oh-TEL, ohs-pee-TAHL',
                  english: 'H is always silent'),
              ExampleItem(
                  spanish: 'gato vs gente',
                  pronunciation: 'GAH-toh vs HEN-teh',
                  english: 'G changes: "g" sound vs "h" sound'),
              ExampleItem(
                  spanish: 'casa vs centro',
                  pronunciation: 'KAH-sah vs SEN-troh',
                  english: 'C changes: "k" sound vs "s" sound'),
              ExampleItem(
                  spanish: 'quiero, que',
                  pronunciation: 'KYEH-roh, keh',
                  english: 'QU = "k" sound, U is silent'),
            ],
            practice: [
              PracticeItem(
                question: 'How is the H pronounced in "hola"?',
                options: [
                  'Like English "h"',
                  'Silent',
                  'Like "j"',
                  'Like "k"'
                ],
                correctAnswer: 1,
                explanation:
                    'H is always silent in Spanish: hola sounds like "OH-lah".',
              ),
              PracticeItem(
                question: 'When does G sound like English "h"?',
                options: [
                  'Always',
                  'Before E and I',
                  'Before A, O, U',
                  'Never'
                ],
                correctAnswer: 1,
                explanation:
                    'G sounds like "h" before E and I (gente, gigante), but like "g" before A, O, U (gato, gota).',
              ),
            ],
          ),
          ContentSection(
            id: 'spelling_practice',
            title: 'Spelling and Dictation',
            content:
                'Being able to spell words aloud is essential for tourism (names, emails, addresses). Use letter names when spelling: José = jota-o-ese-é (with accent). María = eme-a-erre-i con acento-a. Hotel = hache-o-te-e-ele. Practice common scenarios: spelling names, email addresses (arroba for @, punto for .), room numbers, confirmation codes. Remember to specify accents: "con acento" or "con tilde".',
            vocabulary: [
              'deletrear (to spell)',
              'el nombre (name)',
              'el apellido (last name)',
              'el correo electrónico (email)',
              'la dirección (address)',
              'arroba (@)',
              'punto (.)',
              'con acento (with accent)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'José: jota-o-ese-e con acento',
                  pronunciation: 'HOH-tah oh EH-seh eh kohn ah-SEN-toh',
                  english: 'Spelling José with accent mark'),
              ExampleItem(
                  spanish: 'María: eme-a-erre-i con acento-a',
                  pronunciation:
                      'EH-meh ah EH-rreh ee kohn ah-SEN-toh ah',
                  english: 'Spelling María with accent mark'),
              ExampleItem(
                  spanish: 'hotel@email.com',
                  pronunciation:
                      'hache-o-te-e-ele arroba email punto com',
                  english: 'Spelling an email address'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "@" symbol when spelling emails?',
                options: ['at', 'arroba', 'punto', 'guion'],
                correctAnswer: 1,
                explanation:
                    'In Spanish, @ is called "arroba" when spelling email addresses.',
              ),
              PracticeItem(
                question: 'How do you indicate an accent mark when spelling?',
                options: [
                  'Ignore it',
                  'Say "con acento" or "con tilde"',
                  'Say "mayúscula"',
                  'Say "grande"'
                ],
                correctAnswer: 1,
                explanation:
                    'When spelling aloud, say "con acento" or "con tilde" to indicate an accent mark (á, é, í, ó, ú).',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'numbers_comprehensive',
        title: 'Spanish Numbers - Complete System',
        description: 'Mastering all Spanish numbers',
        color: Colors.orange,
        icon: Icons.onetwothree,
        sections: [
          ContentSection(
            id: 'numbers_0_to_20',
            title: 'Numbers 0-20',
            content:
                'Foundation numbers that must be memorized: 0 (cero), 1 (uno), 2 (dos), 3 (tres), 4 (cuatro), 5 (cinco), 6 (seis), 7 (siete), 8 (ocho), 9 (nueve), 10 (diez), 11 (once), 12 (doce), 13 (trece), 14 (catorce), 15 (quince), 16 (dieciséis), 17 (diecisiete), 18 (dieciocho), 19 (diecinueve), 20 (veinte). Note: 16-19 are combinations of diez (ten) plus the unit digit.',
            vocabulary: [
              'cero (zero)',
              'uno (one)',
              'dos (two)',
              'tres (three)',
              'cuatro (four)',
              'cinco (five)',
              'diez (ten)',
              'veinte (twenty)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Tengo cinco maletas.',
                  pronunciation: 'TEN-goh SEEN-koh mah-LEH-tahs',
                  english: 'I have five suitcases.'),
              ExampleItem(
                  spanish: 'La habitación número doce.',
                  pronunciation: 'lah ah-bee-tah-SYOHN NOO-meh-roh DOH-seh',
                  english: 'Room number twelve.'),
              ExampleItem(
                  spanish: 'Son dieciocho dólares.',
                  pronunciation: 'sohn dyeh-see-OH-choh DOH-lah-rehs',
                  english: 'It\'s eighteen dollars.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "13" in Spanish?',
                options: ['trece', 'tres', 'treinta', 'doce'],
                correctAnswer: 0,
                explanation: 'Trece is thirteen. Tres (3), treinta (30), doce (12).',
              ),
              PracticeItem(
                question: 'What pattern do numbers 16-19 follow?',
                options: [
                  'Random names',
                  'Diez + unit digit',
                  'Veinte + unit',
                  'No pattern'
                ],
                correctAnswer: 1,
                explanation:
                    'Numbers 16-19 combine diez (10) with unit digits: dieciséis (16), diecisiete (17), etc.',
              ),
            ],
          ),
          ContentSection(
            id: 'numbers_21_to_99',
            title: 'Numbers 21-99',
            content:
                'Tens: 20 (veinte), 30 (treinta), 40 (cuarenta), 50 (cincuenta), 60 (sesenta), 70 (setenta), 80 (ochenta), 90 (noventa). Pattern for 21-29: can write as one word (veintiuno, veintidós...) or three (veinte y uno). From 31+: always three words with "y" (and): treinta y uno (31), cuarenta y dos (42), cincuenta y tres (53), etc. Uno becomes un before masculine nouns: veintiún dólares (21 dollars).',
            vocabulary: [
              'veinte (twenty)',
              'treinta (thirty)',
              'cuarenta (forty)',
              'cincuenta (fifty)',
              'sesenta (sixty)',
              'setenta (seventy)',
              'ochenta (eighty)',
              'noventa (ninety)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'veinticinco',
                  pronunciation: 'vayn-tee-SEEN-koh',
                  english: 'twenty-five (one word or veinte y cinco)'),
              ExampleItem(
                  spanish: 'treinta y seis',
                  pronunciation: 'TRAYN-tah ee says',
                  english: 'thirty-six'),
              ExampleItem(
                  spanish: 'setenta y siete',
                  pronunciation: 'seh-TEN-tah ee SYEH-teh',
                  english: 'seventy-seven'),
              ExampleItem(
                  spanish: 'noventa y nueve',
                  pronunciation: 'noh-VEN-tah ee NWEH-veh',
                  english: 'ninety-nine'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "48" in Spanish?',
                options: [
                  'cuatro ocho',
                  'cuarenta y ocho',
                  'cuatrocientos ocho',
                  'cuarentiocho'
                ],
                correctAnswer: 1,
                explanation:
                    'Cuarenta y ocho (40 and 8) = 48. Use base + y + unit pattern.',
              ),
              PracticeItem(
                question: 'What connects the tens and units in numbers 31+?',
                options: ['Nothing', 'y (and)', 'con', 'más'],
                correctAnswer: 1,
                explanation:
                    'Use "y" (and) to connect tens and units: treinta y cinco (35).',
              ),
            ],
          ),
          ContentSection(
            id: 'numbers_hundreds',
            title: 'Hundreds (100-900)',
            content:
                'Hundreds have gender agreement: 100 (cien - alone, ciento - before other numbers), 200 (doscientos/doscientas), 300 (trescientos/trescientas), 400 (cuatrocientos/cuatrocientas), 500 (quinientos/quinientas), 600 (seiscientos/seiscientas), 700 (setecientos/setecientas), 800 (ochocientos/ochocientas), 900 (novecientos/novecientas). Use masculine form with masculine nouns, feminine with feminine nouns.',
            vocabulary: [
              'cien (one hundred - alone)',
              'ciento (hundred - before numbers)',
              'doscientos (two hundred)',
              'quinientos (five hundred)',
              'mil (thousand)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'cien personas',
                  pronunciation: 'syehn pehr-SOH-nahs',
                  english: '100 people (exactly 100)'),
              ExampleItem(
                  spanish: 'ciento cincuenta',
                  pronunciation: 'SYEHN-toh seen-KWEN-tah',
                  english: '150 (100 + 50)'),
              ExampleItem(
                  spanish: 'doscientas habitaciones',
                  pronunciation: 'dohs-SYEHN-tahs ah-bee-tah-SYOH-nehs',
                  english: '200 rooms (feminine noun)'),
              ExampleItem(
                  spanish: 'trescientos dólares',
                  pronunciation: 'trehs-SYEHN-tohs DOH-lah-rehs',
                  english: '300 dollars (masculine noun)'),
            ],
            practice: [
              PracticeItem(
                question: 'When do you use "cien" vs "ciento"?',
                options: [
                  'Randomly',
                  '"cien" alone; "ciento" before other numbers',
                  '"ciento" is always correct',
                  'They are the same'
                ],
                correctAnswer: 1,
                explanation:
                    'Use "cien" for exactly 100, but "ciento" when followed by more: ciento uno (101).',
              ),
              PracticeItem(
                question: 'Do hundreds change for gender?',
                options: [
                  'No, never',
                  'Yes, from 200-900',
                  'Only for 100',
                  'Only in formal speech'
                ],
                correctAnswer: 1,
                explanation:
                    'Hundreds 200-900 change: doscientos (m) vs doscientas (f). 100 (cien/ciento) doesn\'t change.',
              ),
            ],
          ),
          ContentSection(
            id: 'numbers_system_complete',
            title: 'Complete Number System (0-1000+)',
            content:
                'Spanish numbers follow logical patterns. 0-15 are unique and must be memorized. 16-29 can be written as one word or three. From 30+, use base + y + unit. Hundreds use specific forms that agree in gender. Pattern: ciento uno (101), doscientos dos (202), etc. Mil (1,000) doesn\'t change form. Un millón (1,000,000) requires "de" before noun: un millón de pesos.',
            vocabulary: [
              'el número (number)',
              'cero (zero)',
              'cien/ciento (hundred)',
              'mil (thousand)',
              'millón (million)',
              'contar (to count)',
              'cuánto (how much)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'quince, dieciséis, diecisiete',
                  pronunciation: 'KEEN-seh, dyeh-see-SAYS, dyeh-see-SYEH-teh',
                  english: '15, 16, 17'),
              ExampleItem(
                  spanish: 'treinta y uno',
                  pronunciation: 'TRAYN-tah ee OO-noh',
                  english: '31'),
              ExampleItem(
                  spanish: 'ciento cincuenta',
                  pronunciation: 'SYEHN-toh seen-KWEN-tah',
                  english: '150'),
              ExampleItem(
                  spanish: 'mil quinientos',
                  pronunciation: 'meel kee-NYEHN-tohs',
                  english: '1,500'),
              ExampleItem(
                  spanish: 'dos mil veintitrés',
                  pronunciation: 'dohs meel vayn-tee-TREHS',
                  english: '2,023 (year or number)'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "316" in Spanish?',
                options: [
                  'tres cien dieciséis',
                  'trescientos dieciséis',
                  'tres cientos y seis',
                  'trecientos diez y seis'
                ],
                correctAnswer: 1,
                explanation: 'Trescientos dieciséis = 300 + 16 = 316.',
              ),
              PracticeItem(
                question: 'What comes before a noun after "un millón"?',
                options: ['Nothing', 'de', 'y', 'con'],
                correctAnswer: 1,
                explanation:
                    'Un millón de pesos (one million pesos) - "de" is required before the noun.',
              ),
            ],
          ),
          ContentSection(
            id: 'ordinal_numbers',
            title: 'Ordinal Numbers (1st-10th)',
            content:
                'Ordinal numbers indicate position/order: 1st (primero/a), 2nd (segundo/a), 3rd (tercero/a), 4th (cuarto/a), 5th (quinto/a), 6th (sexto/a), 7th (séptimo/a), 8th (octavo/a), 9th (noveno/a), 10th (décimo/a). These agree in gender and number with nouns. Primero and tercero shorten to primer and tercer before masculine singular nouns. Used for floors, positions, rankings. Example: el primer piso (first floor), la segunda puerta (second door).',
            vocabulary: [
              'primero/a (first)',
              'segundo/a (second)',
              'tercero/a (third)',
              'cuarto/a (fourth)',
              'quinto/a (fifth)',
              'último/a (last)',
              'el piso (floor)',
              'la posición (position)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'el primer piso',
                  pronunciation: 'el pree-MEHR PEE-soh',
                  english: 'the first floor'),
              ExampleItem(
                  spanish: 'la segunda habitación',
                  pronunciation: 'lah seh-GOON-dah ah-bee-tah-SYOHN',
                  english: 'the second room'),
              ExampleItem(
                  spanish: 'el tercer día',
                  pronunciation: 'el tehr-SEHR DEE-ah',
                  english: 'the third day'),
              ExampleItem(
                  spanish: 'la quinta avenida',
                  pronunciation: 'lah KEEN-tah ah-veh-NEE-dah',
                  english: 'Fifth Avenue'),
            ],
            practice: [
              PracticeItem(
                question: 'What happens to "primero" before masculine nouns?',
                options: [
                  'Nothing',
                  'Becomes "primer"',
                  'Becomes "primera"',
                  'Becomes "uno"'
                ],
                correctAnswer: 1,
                explanation:
                    'Primero shortens to "primer" before masculine singular nouns: el primer día (the first day).',
              ),
              PracticeItem(
                question: 'Do ordinal numbers agree in gender?',
                options: [
                  'No',
                  'Yes, they agree with the noun',
                  'Only 1st and 3rd',
                  'Only in plural'
                ],
                correctAnswer: 1,
                explanation:
                    'Ordinal numbers agree: segundo piso (m), segunda puerta (f).',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'practical_numbers_usage',
        title: 'Using Numbers in Tourism Context',
        description: 'Applying numbers in real tourism situations',
        color: Colors.purple,
        icon: Icons.calculate,
        sections: [
          ContentSection(
            id: 'telling_time',
            title: 'Telling Time in Spanish',
            content:
                'Time expressions: ¿Qué hora es? (What time is it?), Es la una (It\'s 1:00 - singular), Son las dos/tres/etc. (It\'s 2:00/3:00/etc. - plural), y cuarto (quarter past), y media (half past), menos cuarto (quarter to), de la mañana (AM/morning), de la tarde (PM/afternoon), de la noche (PM/evening-night). Use 24-hour clock for formal schedules. Examples: Son las tres y media (3:30), Son las cinco menos cuarto (4:45).',
            vocabulary: [
              '¿Qué hora es? (What time is it?)',
              'la hora (hour/time)',
              'y media (half past)',
              'y cuarto (quarter past)',
              'menos cuarto (quarter to)',
              'de la mañana (AM)',
              'de la tarde (PM afternoon)',
              'de la noche (PM evening)',
              'mediodía (noon)',
              'medianoche (midnight)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Es la una.',
                  pronunciation: 'ehs lah OO-nah',
                  english: 'It\'s 1:00 (one o\'clock).'),
              ExampleItem(
                  spanish: 'Son las tres y media.',
                  pronunciation: 'sohn lahs trehs ee MEH-dyah',
                  english: 'It\'s 3:30 (three thirty).'),
              ExampleItem(
                  spanish: 'Son las cinco menos cuarto.',
                  pronunciation: 'sohn lahs SEEN-koh MEH-nohs KWAR-toh',
                  english: 'It\'s 4:45 (quarter to five).'),
              ExampleItem(
                  spanish: 'El vuelo sale a las siete de la mañana.',
                  pronunciation:
                      'el VWEH-loh SAH-leh ah lahs SYEH-teh deh lah mah-NYAH-nah',
                  english: 'The flight leaves at 7:00 AM.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "It\'s 2:30"?',
                options: [
                  'Es la dos y media',
                  'Son las dos y media',
                  'Son las dos y treinta',
                  'Es las dos y media'
                ],
                correctAnswer: 1,
                explanation:
                    'Son las dos y media - use "son las" for all hours except 1:00.',
              ),
              PracticeItem(
                question: 'What does "menos cuarto" mean in time?',
                options: [
                  'Quarter past',
                  'Quarter to',
                  'Half past',
                  'Fifteen minutes'
                ],
                correctAnswer: 1,
                explanation:
                    'Menos cuarto means "quarter to" - Son las cinco menos cuarto = 4:45 (quarter to five).',
              ),
            ],
          ),
          ContentSection(
            id: 'dates_calendar',
            title: 'Dates and Calendar',
            content:
                'Date format: el + number + de + month + de + year. Example: el 15 de marzo de 2024 (March 15, 2024). Months: enero (January), febrero (February), marzo (March), abril (April), mayo (May), junio (June), julio (July), agosto (August), septiembre (September), octubre (October), noviembre (November), diciembre (December). Days: lunes (Monday), martes (Tuesday), miércoles (Wednesday), jueves (Thursday), viernes (Friday), sábado (Saturday), domingo (Sunday). Use cardinal numbers (dos, tres) not ordinal, except for 1st: el primero de enero.',
            vocabulary: [
              'la fecha (date)',
              'el día (day)',
              'el mes (month)',
              'el año (year)',
              'hoy (today)',
              'mañana (tomorrow)',
              'ayer (yesterday)',
              'la semana (week)',
              'el calendario (calendar)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Hoy es lunes, el quince de marzo.',
                  pronunciation: 'oy ehs LOO-nehs, el KEEN-seh deh MAHR-soh',
                  english: 'Today is Monday, March 15th.'),
              ExampleItem(
                  spanish: 'Mi reservación es para el veinte de julio.',
                  pronunciation:
                      'mee reh-sehr-vah-SYOHN ehs PAH-rah el VAYN-teh deh HOO-lyoh',
                  english: 'My reservation is for July 20th.'),
              ExampleItem(
                  spanish: 'el primero de enero de dos mil veinticuatro',
                  pronunciation:
                      'el pree-MEH-roh deh eh-NEH-roh deh dohs meel vayn-tee-KWAH-troh',
                  english: 'January 1st, 2024'),
              ExampleItem(
                  spanish: '¿Qué día es hoy?',
                  pronunciation: 'keh DEE-ah ehs oy',
                  english: 'What day is today?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "March 5th" in Spanish?',
                options: [
                  'el cinco marzo',
                  'el cinco de marzo',
                  'marzo cinco',
                  'el quinto de marzo'
                ],
                correctAnswer: 1,
                explanation:
                    'El cinco de marzo - use cardinal numbers (cinco) not ordinal, except for the 1st.',
              ),
              PracticeItem(
                question: 'Which day comes after "miércoles"?',
                options: ['martes', 'jueves', 'viernes', 'lunes'],
                correctAnswer: 1,
                explanation:
                    'Jueves (Thursday) comes after miércoles (Wednesday).',
              ),
            ],
          ),
          ContentSection(
            id: 'money_prices',
            title: 'Money and Prices',
            content:
                'Essential for tourism: ¿Cuánto cuesta? (How much does it cost?), ¿Cuánto es? (How much is it?), El precio (the price), Caro/a (expensive), Barato/a (cheap), Gratis (free). Currency: el dólar (dollar), el peso (peso), el euro (euro), la moneda (currency/coin), el billete (bill/banknote), el cambio (change/exchange), la tarjeta de crédito (credit card), el efectivo (cash). Example: Son cincuenta dólares (It\'s 50 dollars), Cuesta veinte euros (It costs 20 euros).',
            vocabulary: [
              '¿Cuánto cuesta? (How much does it cost?)',
              'el precio (price)',
              'caro (expensive)',
              'barato (cheap)',
              'gratis (free)',
              'el dólar (dollar)',
              'el euro (euro)',
              'la tarjeta (card)',
              'el efectivo (cash)',
              'el cambio (change)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Cuánto cuesta la habitación?',
                  pronunciation: 'KWAHN-toh KWES-tah lah ah-bee-tah-SYOHN',
                  english: 'How much does the room cost?'),
              ExampleItem(
                  spanish: 'Cuesta cien dólares por noche.',
                  pronunciation: 'KWES-tah syehn DOH-lah-rehs pohr NOH-cheh',
                  english: 'It costs 100 dollars per night.'),
              ExampleItem(
                  spanish: '¿Aceptan tarjetas de crédito?',
                  pronunciation:
                      'ah-SEP-tahn tahr-HEH-tahs deh KREH-dee-toh',
                  english: 'Do you accept credit cards?'),
              ExampleItem(
                  spanish: 'El desayuno es gratis.',
                  pronunciation: 'el deh-sah-YOO-noh ehs GRAH-tees',
                  english: 'Breakfast is free.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you ask "How much does it cost?"',
                options: [
                  '¿Cuántos cuesta?',
                  '¿Cuánto cuesta?',
                  '¿Cómo cuesta?',
                  '¿Qué cuesta?'
                ],
                correctAnswer: 1,
                explanation:
                    '¿Cuánto cuesta? is the correct way to ask about price (how much).',
              ),
              PracticeItem(
                question: 'What is "efectivo"?',
                options: ['Credit card', 'Cash', 'Check', 'Change'],
                correctAnswer: 1,
                explanation:
                    'Efectivo means cash. Tarjeta is card, cambio is change.',
              ),
            ],
          ),
          ContentSection(
            id: 'phone_room_numbers',
            title: 'Phone Numbers and Room Numbers',
            content:
                'Phone numbers are stated digit by digit in Spanish-speaking countries. Example: 555-1234 = cinco-cinco-cinco, uno-dos-tres-cuatro. For room numbers, use ordinal numbers for floors (primer piso, segundo piso) and cardinal numbers for room numbers (habitación doscientos cinco = room 205). When giving confirmation numbers or reference codes, spell clearly: "A-123" = "a mayúscula, uno-dos-tres". Use "guion" for hyphen, "barra" for slash.',
            vocabulary: [
              'el teléfono (telephone)',
              'el número de teléfono (phone number)',
              'la habitación (room)',
              'el número de habitación (room number)',
              'el piso (floor)',
              'el código (code)',
              'la confirmación (confirmation)',
              'guion (hyphen)',
              'barra (slash)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Mi número es cinco-cinco-cinco-uno-dos-tres-cuatro.',
                  pronunciation:
                      'mee NOO-meh-roh ehs SEEN-koh SEEN-koh SEEN-koh OO-noh dohs trehs KWAH-troh',
                  english: 'My number is 555-1234.'),
              ExampleItem(
                  spanish: 'Habitación trescientos quince.',
                  pronunciation: 'ah-bee-tah-SYOHN trehs-SYEHN-tohs KEEN-seh',
                  english: 'Room 315.'),
              ExampleItem(
                  spanish: 'En el tercer piso.',
                  pronunciation: 'en el tehr-SEHR PEE-soh',
                  english: 'On the third floor.'),
              ExampleItem(
                  spanish: 'El código de confirmación: A-B-C-uno-dos-tres.',
                  pronunciation:
                      'el KOH-dee-goh deh kohn-feer-mah-SYOHN: ah-beh-seh-OO-noh-dohs-trehs',
                  english: 'The confirmation code: ABC-123.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say phone number 777-8888?',
                options: [
                  'setenta y siete, ochenta y ocho',
                  'siete-siete-siete, ocho-ocho-ocho-ocho',
                  'setecientos setenta y siete',
                  'triple siete, cuatro ocho'
                ],
                correctAnswer: 1,
                explanation:
                    'Say phone numbers digit by digit: siete-siete-siete, ocho-ocho-ocho-ocho.',
              ),
              PracticeItem(
                question: 'What number do you use for room 405?',
                options: [
                  'Ordinal: cuarta piso cinco',
                  'Cardinal: cuatrocientos cinco',
                  'Ordinal: cuarto cinco',
                  'Cardinal: cuarenta y cinco'
                ],
                correctAnswer: 1,
                explanation:
                    'Use cardinal numbers for room numbers: habitación cuatrocientos cinco (room 405).',
              ),
            ],
          ),
          ContentSection(
            id: 'quantities_measurements',
            title: 'Quantities and Measurements',
            content:
                'Useful expressions for tourism: Mucho/a (much/many), Poco/a (little/few), Todo/a (all), Algunos/as (some), Varios/as (several), Ninguno/a (none). Measurements: el kilo/kilogramo (kilogram), el litro (liter), el metro (meter), el centímetro (centimeter), la milla (mile), el galón (gallon). Asking quantities: ¿Cuántos días? (How many days?), ¿Cuántas personas? (How many people?), ¿Cuánto tiempo? (How much time?).',
            vocabulary: [
              'mucho/a (much/many)',
              'poco/a (little/few)',
              'todo/a (all)',
              'algunos/as (some)',
              'varios/as (several)',
              'ninguno/a (none)',
              '¿cuántos/as? (how many?)',
              'la cantidad (quantity)',
              'más (more)',
              'menos (less)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Cuántas noches?',
                  pronunciation: 'KWAHN-tahs NOH-chehs',
                  english: 'How many nights?'),
              ExampleItem(
                  spanish: 'Tres noches.',
                  pronunciation: 'trehs NOH-chehs',
                  english: 'Three nights.'),
              ExampleItem(
                  spanish: '¿Cuántas personas?',
                  pronunciation: 'KWAHN-tahs pehr-SOH-nahs',
                  english: 'How many people?'),
              ExampleItem(
                  spanish: 'Dos adultos y un niño.',
                  pronunciation: 'dohs ah-DOOL-tohs ee oon NEEN-yoh',
                  english: 'Two adults and one child.'),
              ExampleItem(
                  spanish: 'Tengo mucho equipaje.',
                  pronunciation: 'TEN-goh MOO-choh eh-kee-PAH-heh',
                  english: 'I have a lot of luggage.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you ask "How many nights?"',
                options: [
                  '¿Cuánto noches?',
                  '¿Cuántas noches?',
                  '¿Cuántos noches?',
                  '¿Cómo noches?'
                ],
                correctAnswer: 1,
                explanation:
                    '¿Cuántas noches? - use "cuántas" (feminine plural) because "noches" is feminine.',
              ),
              PracticeItem(
                question: 'What does "poco equipaje" mean?',
                options: [
                  'A lot of luggage',
                  'Little luggage',
                  'No luggage',
                  'Some luggage'
                ],
                correctAnswer: 1,
                explanation:
                    'Poco/a means "little" or "few" - poco equipaje = little luggage.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'pronunciation_practice',
        title: 'Alphabet & Number Pronunciation Practice',
        description: 'Mastering pronunciation through practice',
        color: Colors.teal,
        icon: Icons.record_voice_over,
        sections: [
          ContentSection(
            id: 'common_name_spelling',
            title: 'Spelling Common Names and Places',
            content:
                'Practice spelling tourist-related names and places: MADRID (eme-a-de-erre-i-de), BARCELONA (be-a-erre-ce-e-ele-o-ene-a), MÉXICO (eme-e con acento-equis-i-ce-o), JOSÉ (jota-o-ese-e con acento), MARÍA (eme-a-erre-i con acento-a), HOTEL (hache-o-te-e-ele). Spelling practice helps with names, email addresses, booking confirmations, and location references. Always clarify accents and special letters.',
            vocabulary: [
              'deletrear (to spell)',
              'el nombre (name)',
              'el lugar (place)',
              'la ciudad (city)',
              'el apellido (surname)',
              'mayúscula (capital letter)',
              'minúscula (lowercase)',
              'con acento (with accent)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'MADRID: eme-a-de-erre-i-de',
                  pronunciation: 'EH-meh ah deh EH-rreh ee deh',
                  english: 'Spelling Madrid'),
              ExampleItem(
                  spanish: 'JOSÉ: jota-o-ese-e con acento',
                  pronunciation: 'HOH-tah oh EH-seh eh kohn ah-SEN-toh',
                  english: 'Spelling José with accent'),
              ExampleItem(
                  spanish: 'SEÑOR: ese-e-eñe-o-erre',
                  pronunciation: 'EH-seh eh EH-nyeh oh EH-rreh',
                  english: 'Spelling señor'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you spell "hotel" in Spanish?',
                options: [
                  'hache-o-te-e-ele',
                  'ache-o-te-e-ele',
                  'h-o-t-e-l',
                  'ho-tel'
                ],
                correctAnswer: 0,
                explanation:
                    'Use Spanish letter names: hache-o-te-e-ele (H-O-T-E-L).',
              ),
            ],
          ),
          ContentSection(
            id: 'number_pronunciation_drills',
            title: 'Number Pronunciation Drills',
            content:
                'Practice common tourism numbers for fluency: Hotel prices (cien, doscientos, quinientos dólares), Room numbers (habitación doscientos quince), Phone numbers (digit by digit), Dates (el quince de marzo), Times (las tres y media), Flight numbers (vuelo número siete-cero-tres). Regular practice builds confidence and speed in real situations. Focus on clear pronunciation of similar-sounding numbers: treinta (30) vs trece (13), cuarenta (40) vs catorce (14), cincuenta (50) vs quince (15).',
            vocabulary: [
              'practicar (to practice)',
              'la pronunciación (pronunciation)',
              'claro (clear)',
              'rápido (fast)',
              'despacio (slow)',
              'repetir (to repeat)',
              'el ejercicio (exercise)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'treinta (30) vs trece (13)',
                  pronunciation: 'TRAYN-tah vs TREH-seh',
                  english: 'Common confusion pair'),
              ExampleItem(
                  spanish: 'cuarenta (40) vs catorce (14)',
                  pronunciation: 'kwah-REN-tah vs kah-TOHR-seh',
                  english: 'Another confusion pair'),
              ExampleItem(
                  spanish: 'cincuenta (50) vs quince (15)',
                  pronunciation: 'seen-KWEN-tah vs KEEN-seh',
                  english: 'Practice distinguishing these'),
            ],
            practice: [
              PracticeItem(
                question: 'Which number is "trece"?',
                options: ['3', '13', '30', '300'],
                correctAnswer: 1,
                explanation:
                    'Trece is 13. Tres (3), treinta (30), trescientos (300).',
              ),
              PracticeItem(
                question: 'What is the difference between treinta and trece?',
                options: [
                  'No difference',
                  'Treinta (30) has stress on first syllable; trece (13) on second',
                  'Only spelling',
                  'They mean the same'
                ],
                correctAnswer: 1,
                explanation:
                    'TRAYN-tah (30) vs TREH-seh (13) - different stress patterns help distinguish them.',
              ),
            ],
          ),
          ContentSection(
            id: 'practical_scenarios',
            title: 'Practical Tourism Scenarios',
            content:
                'Real-world practice combining alphabet and numbers: TAKING RESERVATIONS (name spelling, dates, room numbers, phone numbers), GIVING DIRECTIONS (street names, building numbers, floor levels), HANDLING PAYMENTS (prices, credit card numbers, confirmation codes), SCHEDULING (dates, times, flight numbers). Example dialogue: "Su nombre, por favor" (Your name, please) - "María López, eme-a-erre-i con acento-a ele-o-pe-e-zeta" (María López, spelled). Practice these scenarios builds practical fluency.',
            vocabulary: [
              'la reservación (reservation)',
              'la dirección (address/direction)',
              'el pago (payment)',
              'el horario (schedule)',
              'confirmar (to confirm)',
              'la información (information)',
              'el detalle (detail)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Su nombre completo, por favor?',
                  pronunciation: 'soo NOHM-breh kohm-PLEH-toh, pohr fah-VOHR',
                  english: 'Your full name, please?'),
              ExampleItem(
                  spanish: 'La habitación doscientos quince en el segundo piso.',
                  pronunciation:
                      'lah ah-bee-tah-SYOHN dohs-SYEHN-tohs KEEN-seh en el seh-GOON-doh PEE-soh',
                  english: 'Room 215 on the second floor.'),
              ExampleItem(
                  spanish: 'Son ciento cincuenta dólares por noche.',
                  pronunciation:
                      'sohn SYEHN-toh seen-KWEN-tah DOH-lah-rehs pohr NOH-cheh',
                  english: 'It\'s 150 dollars per night.'),
              ExampleItem(
                  spanish: 'El check-in es a las tres de la tarde.',
                  pronunciation: 'el check-in ehs ah lahs trehs deh lah TAHR-deh',
                  english: 'Check-in is at 3:00 PM.'),
            ],
            practice: [
              PracticeItem(
                question: 'A guest asks "¿Cuánto cuesta por noche?" What do they want?',
                options: [
                  'The room number',
                  'The price per night',
                  'The check-in time',
                  'The floor level'
                ],
                correctAnswer: 1,
                explanation:
                    '¿Cuánto cuesta por noche? means "How much does it cost per night?" - asking about price.',
              ),
            ],
          ),
        ],
      ),
    ];
  }

  // Lesson 3: Days, Months, and Time 
  static List<TopicContent> getLesson3Topics() {
    return [
      TopicContent(
        id: 'days_of_week',
        title: 'Days of the Week',
        description: 'Mastering Spanish days of the week',
        color: Colors.indigo,
        icon: Icons.event,
        sections: [
          ContentSection(
            id: 'week_days_complete',
            title: 'Complete Days of the Week',
            content:
                'Spanish days of the week: LUNES (Monday), MARTES (Tuesday), MIÉRCOLES (Wednesday), JUEVES (Thursday), VIERNES (Friday), SÁBADO (Saturday), DOMINGO (Sunday). Key points: Days are NOT capitalized in Spanish (unlike English). Days are masculine and use "el" (el lunes, el martes). To say "on Monday" use "el lunes", but "on Mondays" (regularly) uses "los lunes". The week traditionally starts on Monday in Spanish-speaking countries, not Sunday.',
            vocabulary: [
              'lunes (Monday)',
              'martes (Tuesday)',
              'miércoles (Wednesday)',
              'jueves (Thursday)',
              'viernes (Friday)',
              'sábado (Saturday)',
              'domingo (Sunday)',
              'el día (day)',
              'la semana (week)',
              'el fin de semana (weekend)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Hoy es lunes.',
                  pronunciation: 'oy ehs LOO-nehs',
                  english: 'Today is Monday.'),
              ExampleItem(
                  spanish: 'El hotel está abierto los lunes.',
                  pronunciation: 'el oh-TEL es-TAH ah-BYEHR-toh lohs LOO-nehs',
                  english: 'The hotel is open on Mondays (every Monday).'),
              ExampleItem(
                  spanish: 'Mi vuelo es el viernes.',
                  pronunciation: 'mee VWEH-loh ehs el VYEHR-nehs',
                  english: 'My flight is on Friday.'),
              ExampleItem(
                  spanish: 'El fin de semana trabajo.',
                  pronunciation: 'el feen deh seh-MAH-nah trah-BAH-hoh',
                  english: 'I work on the weekend.'),
            ],
            practice: [
              PracticeItem(
                question: 'Are days of the week capitalized in Spanish?',
                options: [
                  'Yes, always',
                  'No, they are lowercase',
                  'Only at sentence start',
                  'Only formal writing'
                ],
                correctAnswer: 1,
                explanation:
                    'Days of the week are NOT capitalized in Spanish (except at sentence start): hoy es lunes.',
              ),
              PracticeItem(
                question: 'How do you say "on Mondays" (every Monday)?',
                options: ['el lunes', 'los lunes', 'en lunes', 'por lunes'],
                correctAnswer: 1,
                explanation:
                    'Use "los lunes" for recurring events (every Monday), but "el lunes" for a specific Monday.',
              ),
              PracticeItem(
                question: 'What is "el fin de semana"?',
                options: ['The week', 'The weekend', 'The end', 'Friday'],
                correctAnswer: 1,
                explanation:
                    'El fin de semana means "the weekend" - Saturday and Sunday.',
              ),
            ],
          ),
          ContentSection(
            id: 'days_usage_tourism',
            title: 'Using Days in Tourism Contexts',
            content:
                'Common tourism expressions with days: ¿Qué día es hoy? (What day is today?), ¿Qué días está abierto? (What days are you open?), Estamos cerrados los domingos (We are closed on Sundays), El check-in es los lunes y viernes (Check-in is on Mondays and Fridays), De lunes a viernes (From Monday to Friday), Entre semana (During the week/weekdays), Todos los días (Every day), Días laborables (Weekdays/working days), Días festivos (Holidays/public holidays).',
            vocabulary: [
              'abierto (open)',
              'cerrado (closed)',
              'todos los días (every day)',
              'entre semana (during the week)',
              'el horario (schedule)',
              'laborable (working day)',
              'festivo (holiday)',
              'disponible (available)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Qué días está abierto el restaurante?',
                  pronunciation:
                      'keh DEE-ahs es-TAH ah-BYEHR-toh el reh-stow-RAHN-teh',
                  english: 'What days is the restaurant open?'),
              ExampleItem(
                  spanish: 'Estamos abiertos de lunes a sábado.',
                  pronunciation:
                      'es-TAH-mohs ah-BYEHR-tohs deh LOO-nehs ah SAH-bah-doh',
                  english: 'We are open from Monday to Saturday.'),
              ExampleItem(
                  spanish: 'El servicio está disponible todos los días.',
                  pronunciation:
                      'el sehr-VEE-syoh es-TAH dees-poh-NEE-bleh TOH-dohs lohs DEE-ahs',
                  english: 'The service is available every day.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "de lunes a viernes" mean?',
                options: [
                  'On Monday and Friday',
                  'From Monday to Friday',
                  'Not Monday or Friday',
                  'Before Friday'
                ],
                correctAnswer: 1,
                explanation:
                    'De lunes a viernes means "from Monday to Friday" - the weekdays.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'months_seasons',
        title: 'Months and Seasons',
        description: 'Complete guide to Spanish months and seasons',
        color: Colors.amber,
        icon: Icons.wb_sunny,
        sections: [
          ContentSection(
            id: 'months_complete',
            title: 'The Twelve Months',
            content:
                'Spanish months: ENERO (January), FEBRERO (February), MARZO (March), ABRIL (April), MAYO (May), JUNIO (June), JULIO (July), AGOSTO (August), SEPTIEMBRE (September), OCTUBRE (October), NOVIEMBRE (November), DICIEMBRE (December). Important: Months are NOT capitalized in Spanish (unless at sentence start). All months are masculine (el enero, el mes de febrero). To say "in January" use "en enero".',
            vocabulary: [
              'enero (January)',
              'febrero (February)',
              'marzo (March)',
              'abril (April)',
              'mayo (May)',
              'junio (June)',
              'julio (July)',
              'agosto (August)',
              'septiembre (September)',
              'octubre (October)',
              'noviembre (November)',
              'diciembre (December)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Mi cumpleaños es en marzo.',
                  pronunciation: 'mee koom-pleh-AH-nyohs ehs en MAHR-soh',
                  english: 'My birthday is in March.'),
              ExampleItem(
                  spanish: 'Vamos de vacaciones en julio.',
                  pronunciation: 'VAH-mohs deh vah-kah-SYOH-nehs en HOO-lyoh',
                  english: 'We go on vacation in July.'),
              ExampleItem(
                  spanish: 'El hotel abre en mayo.',
                  pronunciation: 'el oh-TEL AH-breh en MAH-yoh',
                  english: 'The hotel opens in May.'),
              ExampleItem(
                  spanish: 'Diciembre es el último mes del año.',
                  pronunciation:
                      'dee-SYEM-breh ehs el OOL-tee-moh mehs del AH-nyoh',
                  english: 'December is the last month of the year.'),
            ],
            practice: [
              PracticeItem(
                question: 'Are months capitalized in Spanish?',
                options: [
                  'Yes, always',
                  'No, they are lowercase',
                  'Only proper months',
                  'Only in dates'
                ],
                correctAnswer: 1,
                explanation:
                    'Months are NOT capitalized in Spanish: enero, febrero, marzo (except at sentence start).',
              ),
              PracticeItem(
                question: 'How do you say "in June"?',
                options: ['el junio', 'en junio', 'por junio', 'de junio'],
                correctAnswer: 1,
                explanation: 'Use "en junio" to say "in June" - en + month name.',
              ),
              PracticeItem(
                question: 'Which month comes after agosto?',
                options: ['julio', 'octubre', 'septiembre', 'noviembre'],
                correctAnswer: 2,
                explanation:
                    'Septiembre (September) comes after agosto (August).',
              ),
            ],
          ),
          ContentSection(
            id: 'seasons',
            title: 'The Four Seasons',
            content:
                'Spanish seasons: LA PRIMAVERA (Spring), EL VERANO (Summer), EL OTOÑO (Fall/Autumn), EL INVIERNO (Winter). Note: Primavera is feminine, while the other three are masculine. To say "in spring" use "en primavera". Seasons in the Southern Hemisphere are opposite to Northern Hemisphere. Example: When it\'s summer (verano) in Spain (June-August), it\'s winter (invierno) in Argentina. This is important for tourism planning.',
            vocabulary: [
              'la primavera (spring)',
              'el verano (summer)',
              'el otoño (fall/autumn)',
              'el invierno (winter)',
              'la estación (season)',
              'el clima (weather/climate)',
              'la temperatura (temperature)',
              'cálido (warm)',
              'frío (cold)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Me gusta la primavera.',
                  pronunciation: 'meh GOO-stah lah pree-mah-VEH-rah',
                  english: 'I like spring.'),
              ExampleItem(
                  spanish: 'En verano hace mucho calor.',
                  pronunciation: 'en veh-RAH-noh AH-seh MOO-choh kah-LOHR',
                  english: 'In summer it\'s very hot.'),
              ExampleItem(
                  spanish: 'El otoño es hermoso en Nueva Inglaterra.',
                  pronunciation:
                      'el oh-TOH-nyoh ehs ehr-MOH-soh en NWEH-vah een-glah-TEH-rrah',
                  english: 'Fall is beautiful in New England.'),
              ExampleItem(
                  spanish: 'Nieva mucho en invierno.',
                  pronunciation: 'NYEH-vah MOO-choh en een-VYEHR-noh',
                  english: 'It snows a lot in winter.'),
            ],
            practice: [
              PracticeItem(
                question: 'Which season is feminine in Spanish?',
                options: [
                  'el verano',
                  'la primavera',
                  'el otoño',
                  'el invierno'
                ],
                correctAnswer: 1,
                explanation:
                    'La primavera is feminine, while verano, otoño, and invierno are masculine.',
              ),
              PracticeItem(
                question:
                    'When it\'s summer in Spain, what season is it in Argentina?',
                options: ['Summer', 'Winter', 'Spring', 'Fall'],
                correctAnswer: 1,
                explanation:
                    'Argentina is in the Southern Hemisphere, so seasons are opposite - winter when Spain has summer.',
              ),
            ],
          ),
          ContentSection(
            id: 'dates_writing',
            title: 'Writing and Saying Dates',
            content:
                'Spanish date format: el + number + de + month + de + year. Example: el 15 de marzo de 2024 (March 15, 2024). Use cardinal numbers (dos, tres, cuatro) NOT ordinal numbers, EXCEPT for the first of the month: el primero de enero (January 1st). When writing dates numerically, use day/month/year format (15/03/2024), NOT month/day/year like US format. To ask the date: ¿Qué fecha es hoy? or ¿A cuántos estamos? (What\'s today\'s date?).',
            vocabulary: [
              'la fecha (date)',
              'el primero (the first)',
              '¿Qué fecha es? (What\'s the date?)',
              '¿A cuántos estamos? (What date is it?)',
              'el día (day)',
              'el mes (month)',
              'el año (year)',
              'nacimiento (birth)',
              'llegada (arrival)',
              'salida (departure)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Hoy es el quince de marzo.',
                  pronunciation: 'oy ehs el KEEN-seh deh MAHR-soh',
                  english: 'Today is March 15th.'),
              ExampleItem(
                  spanish: 'Mi reservación es para el primero de julio.',
                  pronunciation:
                      'mee reh-sehr-vah-SYOHN ehs PAH-rah el pree-MEH-roh deh HOO-lyoh',
                  english: 'My reservation is for July 1st.'),
              ExampleItem(
                  spanish: 'Llegamos el veinte de diciembre de dos mil veinticuatro.',
                  pronunciation:
                      'yeh-GAH-mohs el VAYN-teh deh dee-SYEM-breh deh dohs meel vayn-tee-KWAH-troh',
                  english: 'We arrive on December 20, 2024.'),
              ExampleItem(
                  spanish: '¿Qué fecha es hoy?',
                  pronunciation: 'keh FEH-chah ehs oy',
                  english: 'What\'s today\'s date?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "July 15th" in Spanish?',
                options: [
                  'julio quince',
                  'el quince de julio',
                  'el quinto de julio',
                  '15 julio'
                ],
                correctAnswer: 1,
                explanation:
                    'El quince de julio - use cardinal number (quince), not ordinal.',
              ),
              PracticeItem(
                question: 'Which date uses an ordinal number?',
                options: [
                  'March 5th',
                  'January 1st',
                  'December 25th',
                  'All dates'
                ],
                correctAnswer: 1,
                explanation:
                    'Only the 1st of the month uses ordinal: el primero de enero (January 1st).',
              ),
              PracticeItem(
                question: 'What is the Spanish numeric date format?',
                options: [
                  'month/day/year',
                  'day/month/year',
                  'year/month/day',
                  'month/year/day'
                ],
                correctAnswer: 1,
                explanation:
                    'Spanish uses day/month/year (15/03/2024), not US month/day/year format.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'calendar_complete',
        title: 'Spanish Calendar System',
        description: 'Complete guide to Spanish calendar',
        color: Colors.green,
        icon: Icons.calendar_today,
        sections: [
          ContentSection(
            id: 'calendar_expressions',
            title: 'Calendar Expressions and Usage',
            content:
                'Important calendar expressions: hoy (today), ayer (yesterday), mañana (tomorrow), anteayer (day before yesterday), pasado mañana (day after tomorrow), esta semana (this week), la semana pasada (last week), la próxima semana (next week), este mes (this month), el mes pasado (last month), el próximo mes (next month), este año (this year), el año pasado (last year), el próximo año (next year).',
            vocabulary: [
              'hoy (today)',
              'ayer (yesterday)',
              'mañana (tomorrow)',
              'anteayer (day before yesterday)',
              'pasado mañana (day after tomorrow)',
              'la semana (week)',
              'el mes (month)',
              'el año (year)',
              'pasado (past/last)',
              'próximo (next)',
              'este/esta (this)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Hoy es viernes.',
                  pronunciation: 'oy ehs VYEHR-nehs',
                  english: 'Today is Friday.'),
              ExampleItem(
                  spanish: 'Ayer llegué al hotel.',
                  pronunciation: 'ah-YEHR yeh-GEH ahl oh-TEL',
                  english: 'Yesterday I arrived at the hotel.'),
              ExampleItem(
                  spanish: 'Mañana voy al aeropuerto.',
                  pronunciation: 'mah-NYAH-nah voy ahl ah-eh-roh-PWEHR-toh',
                  english: 'Tomorrow I\'m going to the airport.'),
              ExampleItem(
                  spanish: 'La próxima semana tengo vacaciones.',
                  pronunciation:
                      'lah PROHK-see-mah seh-MAH-nah TEN-goh vah-kah-SYOH-nehs',
                  english: 'Next week I have vacation.'),
              ExampleItem(
                  spanish: 'El mes pasado viajé a España.',
                  pronunciation: 'el mehs pah-SAH-doh vyah-HEH ah es-PAH-nyah',
                  english: 'Last month I traveled to Spain.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "pasado mañana"?',
                options: [
                  'Yesterday',
                  'Day after tomorrow',
                  'Last morning',
                  'Past tomorrow'
                ],
                correctAnswer: 1,
                explanation:
                    'Pasado mañana means "day after tomorrow" - the day after mañana (tomorrow).',
              ),
              PracticeItem(
                question: 'How do you say "last week"?',
                options: [
                  'la próxima semana',
                  'la semana pasada',
                  'esta semana',
                  'la semana última'
                ],
                correctAnswer: 1,
                explanation:
                    'La semana pasada means "last week" - pasado/a means "past/last".',
              ),
            ],
          ),
          ContentSection(
            id: 'frequency_expressions',
            title: 'Frequency and Time Expressions',
            content:
                'Expressing frequency: siempre (always), casi siempre (almost always), frecuentemente (frequently), a menudo (often), a veces (sometimes), de vez en cuando (from time to time), rara vez (rarely), casi nunca (almost never), nunca (never), cada día (every day), cada semana (every week), cada mes (every month), una vez (once), dos veces (twice), tres veces (three times), muchas veces (many times).',
            vocabulary: [
              'siempre (always)',
              'nunca (never)',
              'a veces (sometimes)',
              'frecuentemente (frequently)',
              'a menudo (often)',
              'rara vez (rarely)',
              'cada (each/every)',
              'una vez (once)',
              'dos veces (twice)',
              'muchas veces (many times)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Siempre desayuno a las ocho.',
                  pronunciation: 'SYEM-preh deh-sah-YOO-noh ah lahs OH-choh',
                  english: 'I always have breakfast at eight.'),
              ExampleItem(
                  spanish: 'A veces viajo por trabajo.',
                  pronunciation: 'ah VEH-sehs VYAH-hoh pohr trah-BAH-hoh',
                  english: 'Sometimes I travel for work.'),
              ExampleItem(
                  spanish: 'Voy al gimnasio tres veces por semana.',
                  pronunciation:
                      'voy ahl heem-NAH-syoh trehs VEH-sehs pohr seh-MAH-nah',
                  english: 'I go to the gym three times per week.'),
              ExampleItem(
                  spanish: 'Nunca trabajo los domingos.',
                  pronunciation: 'NOON-kah trah-BAH-hoh lohs doh-MEEN-gohs',
                  english: 'I never work on Sundays.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "a menudo" mean?',
                options: ['Never', 'Always', 'Often', 'Once'],
                correctAnswer: 2,
                explanation: 'A menudo means "often" - frequently or regularly.',
              ),
              PracticeItem(
                question: 'How do you say "three times"?',
                options: ['tres veces', 'veces tres', 'tres vez', 'trece veces'],
                correctAnswer: 0,
                explanation:
                    'Tres veces means "three times" - vez (singular), veces (plural).',
              ),
            ],
          ),
          ContentSection(
            id: 'making_appointments',
            title: 'Making Appointments and Reservations',
            content:
                'Booking and scheduling expressions: ¿Tiene disponibilidad? (Do you have availability?), Quisiera hacer una reservación (I would like to make a reservation), ¿Para qué fecha? (For what date?), ¿Para cuántas personas? (For how many people?), ¿A qué hora? (At what time?), ¿Por cuántas noches? (For how many nights?), Del... al... (From... to...), Confirmar la reservación (To confirm the reservation), Cancelar (To cancel), Cambiar la fecha (To change the date).',
            vocabulary: [
              'la reservación (reservation)',
              'disponibilidad (availability)',
              'confirmar (to confirm)',
              'cancelar (to cancel)',
              'cambiar (to change)',
              'la fecha (date)',
              '¿para cuándo? (for when?)',
              '¿cuántas noches? (how many nights?)',
              'del... al... (from... to...)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Quisiera hacer una reservación para el viernes.',
                  pronunciation:
                      'kee-SYEH-rah ah-SEHR OO-nah reh-sehr-vah-SYOHN PAH-rah el VYEHR-nehs',
                  english: 'I would like to make a reservation for Friday.'),
              ExampleItem(
                  spanish: 'Del quince al veinte de julio.',
                  pronunciation: 'del KEEN-seh ahl VAYN-teh deh HOO-lyoh',
                  english: 'From the 15th to the 20th of July.'),
              ExampleItem(
                  spanish: '¿Para cuántas personas?',
                  pronunciation: 'PAH-rah KWAHN-tahs pehr-SOH-nahs',
                  english: 'For how many people?'),
              ExampleItem(
                  spanish: 'Necesito cambiar la fecha.',
                  pronunciation: 'neh-seh-SEE-toh kahm-BYAHR lah FEH-chah',
                  english: 'I need to change the date.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "del 5 al 10" mean?',
                options: [
                  'On the 5th and 10th',
                  'From the 5th to the 10th',
                  'Before the 5th',
                  'After the 10th'
                ],
                correctAnswer: 1,
                explanation:
                    'Del... al... means "from... to..." - del 5 al 10 = from the 5th to the 10th.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'telling_time',
        title: 'Telling Time in Spanish',
        description: 'Complete guide to expressing time',
        color: Colors.deepOrange,
        icon: Icons.access_time,
        sections: [
          ContentSection(
            id: 'basic_time_expressions',
            title: 'Basic Time Expressions',
            content:
                'Asking and telling time: ¿Qué hora es? (What time is it?), Es la una (It\'s 1:00 - singular), Son las dos/tres/cuatro... (It\'s 2:00/3:00/4:00... - plural), y (and/past), menos (to/before), en punto (on the dot/sharp), y cuarto (quarter past), y media (half past), menos cuarto (quarter to), mediodía (noon), medianoche (midnight). Example: Son las tres y cuarto (It\'s 3:15).',
            vocabulary: [
              '¿Qué hora es? (What time is it?)',
              'la hora (hour/time)',
              'es la una (it\'s 1:00)',
              'son las... (it\'s... [2-12])',
              'y (and/past)',
              'menos (to/minus)',
              'en punto (sharp/on the dot)',
              'y cuarto (quarter past)',
              'y media (half past)',
              'menos cuarto (quarter to)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Es la una.',
                  pronunciation: 'ehs lah OO-nah',
                  english: 'It\'s 1:00.'),
              ExampleItem(
                  spanish: 'Son las tres y media.',
                  pronunciation: 'sohn lahs trehs ee MEH-dyah',
                  english: 'It\'s 3:30.'),
              ExampleItem(
                  spanish: 'Son las cinco y cuarto.',
                  pronunciation: 'sohn lahs SEEN-koh ee KWAR-toh',
                  english: 'It\'s 5:15.'),
              ExampleItem(
                  spanish: 'Son las seis menos cuarto.',
                  pronunciation: 'sohn lahs says MEH-nohs KWAR-toh',
                  english: 'It\'s 5:45 (quarter to six).'),
              ExampleItem(
                  spanish: 'Son las doce en punto.',
                  pronunciation: 'sohn lahs DOH-seh en POON-toh',
                  english: 'It\'s 12:00 sharp.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "It\'s 1:00"?',
                options: [
                  'Son la una',
                  'Es la una',
                  'Son las una',
                  'Es las una'
                ],
                correctAnswer: 1,
                explanation:
                    'Es la una (singular) for 1:00, but "son las..." (plural) for all other hours.',
              ),
              PracticeItem(
                question: 'What does "menos cuarto" indicate?',
                options: [
                  'Quarter past',
                  'Quarter to',
                  'Half past',
                  'On the dot'
                ],
                correctAnswer: 1,
                explanation:
                    'Menos cuarto means "quarter to" - Son las cinco menos cuarto = 4:45.',
              ),
            ],
          ),
          ContentSection(
            id: 'time_of_day',
            title: 'Time of Day Expressions',
            content:
                'Specifying time of day: de la mañana (in the morning/AM), de la tarde (in the afternoon/PM), de la noche (in the evening-night/PM), por la mañana (in the morning - general), por la tarde (in the afternoon - general), por la noche (at night - general). Use "de la" when giving specific time, "por la" when speaking generally. Example: El vuelo sale a las 7 de la mañana (The flight leaves at 7 AM), but Trabajo por la mañana (I work in the morning - generally).',
            vocabulary: [
              'de la mañana (AM/in the morning)',
              'de la tarde (PM/in the afternoon)',
              'de la noche (PM/in the evening)',
              'por la mañana (in the morning - general)',
              'por la tarde (in the afternoon - general)',
              'por la noche (at night - general)',
              'temprano (early)',
              'tarde (late)',
              'al amanecer (at dawn)',
              'al atardecer (at dusk)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El desayuno es a las ocho de la mañana.',
                  pronunciation:
                      'el deh-sah-YOO-noh ehs ah lahs OH-choh deh lah mah-NYAH-nah',
                  english: 'Breakfast is at 8:00 AM.'),
              ExampleItem(
                  spanish: 'La reunión es a las tres de la tarde.',
                  pronunciation:
                      'lah reh-oo-NYOHN ehs ah lahs trehs deh lah TAHR-deh',
                  english: 'The meeting is at 3:00 PM.'),
              ExampleItem(
                  spanish: 'Me gusta caminar por la mañana.',
                  pronunciation: 'meh GOO-stah kah-mee-NAHR pohr lah mah-NYAH-nah',
                  english: 'I like to walk in the morning (generally).'),
              ExampleItem(
                  spanish: 'El show empieza a las nueve de la noche.',
                  pronunciation:
                      'el show em-PYEH-sah ah lahs NWEH-veh deh lah NOH-cheh',
                  english: 'The show starts at 9:00 PM.'),
            ],
            practice: [
              PracticeItem(
                question: 'When do you use "de la" vs "por la" for time of day?',
                options: [
                  'They\'re the same',
                  '"de la" for specific times; "por la" for general',
                  '"por la" for specific times only',
                  'No difference'
                ],
                correctAnswer: 1,
                explanation:
                    'Use "de la" with specific clock times (a las 3 de la tarde), but "por la" for general time periods (por la tarde).',
              ),
              PracticeItem(
                question: 'What time period does "de la tarde" cover?',
                options: [
                  'Morning',
                  'Afternoon (roughly 12pm-7pm)',
                  'Night',
                  'Dawn'
                ],
                correctAnswer: 1,
                explanation:
                    'De la tarde covers afternoon hours, roughly from noon to early evening (12pm-7pm).',
              ),
            ],
          ),
          ContentSection(
            id: 'schedule_vocabulary',
            title: 'Schedules and Timetables',
            content:
                'Schedule-related vocabulary: el horario (schedule/timetable), la hora de llegada (arrival time), la hora de salida (departure time), puntual (punctual/on time), con retraso (delayed), adelantado (early/ahead), a tiempo (on time), el itinerario (itinerary), el horario de atención (hours of operation), abrir (to open), cerrar (to close), empezar/comenzar (to start/begin), terminar (to finish/end), durar (to last), desde... hasta... (from... until...).',
            vocabulary: [
              'el horario (schedule)',
              'la llegada (arrival)',
              'la salida (departure)',
              'puntual (punctual)',
              'con retraso (delayed)',
              'abrir (to open)',
              'cerrar (to close)',
              'empezar (to start)',
              'terminar (to finish)',
              'desde... hasta... (from... until...)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Cuál es el horario del restaurante?',
                  pronunciation: 'kwahl ehs el oh-RAH-ryoh del reh-stow-RAHN-teh',
                  english: 'What is the restaurant\'s schedule?'),
              ExampleItem(
                  spanish: 'Abrimos desde las nueve hasta las seis.',
                  pronunciation:
                      'ah-BREE-mohs DEHS-deh lahs NWEH-veh AH-stah lahs says',
                  english: 'We open from 9:00 until 6:00.'),
              ExampleItem(
                  spanish: 'El vuelo está con retraso.',
                  pronunciation: 'el VWEH-loh es-TAH kohn reh-TRAH-soh',
                  english: 'The flight is delayed.'),
              ExampleItem(
                  spanish: 'La excursión dura tres horas.',
                  pronunciation: 'lah eks-koor-SYOHN DOO-rah trehs OH-rahs',
                  english: 'The excursion lasts three hours.'),
              ExampleItem(
                  spanish: 'El check-out es a las once en punto.',
                  pronunciation: 'el check-out ehs ah lahs OHN-seh en POON-toh',
                  english: 'Check-out is at 11:00 sharp.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "con retraso" mean?',
                options: ['On time', 'Delayed', 'Early', 'Cancelled'],
                correctAnswer: 1,
                explanation:
                    'Con retraso means "delayed" - the flight/service is running late.',
              ),
              PracticeItem(
                question: 'How do you say "from 9 to 5"?',
                options: [
                  'de nueve a cinco',
                  'desde las nueve hasta las cinco',
                  'por nueve hasta cinco',
                  'Both A and B'
                ],
                correctAnswer: 3,
                explanation:
                    'Both work: "de... a..." or "desde... hasta..." mean "from... to/until..."',
              ),
            ],
          ),
          ContentSection(
            id: 'duration_expressions',
            title: 'Duration and Time Periods',
            content:
                'Expressing duration: ¿Cuánto tiempo? (How long?), durante (during/for), por (for - duration), hace (ago), desde hace (for - ongoing), hasta (until), un rato (a while), un momento (a moment), una hora (an hour), media hora (half an hour), dos horas (two hours), todo el día (all day), toda la noche (all night), toda la semana (all week). Examples: Estudio español por dos años (I study Spanish for two years), Vivo aquí desde hace cinco años (I\'ve lived here for five years).',
            vocabulary: [
              '¿Cuánto tiempo? (How long?)',
              'durante (during)',
              'por (for - duration)',
              'hace (ago)',
              'desde hace (for - ongoing)',
              'hasta (until)',
              'un rato (a while)',
              'un momento (a moment)',
              'media hora (half hour)',
              'todo el día (all day)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Cuánto tiempo dura el vuelo?',
                  pronunciation: 'KWAHN-toh TYEM-poh DOO-rah el VWEH-loh',
                  english: 'How long does the flight last?'),
              ExampleItem(
                  spanish: 'Dura tres horas.',
                  pronunciation: 'DOO-rah trehs OH-rahs',
                  english: 'It lasts three hours.'),
              ExampleItem(
                  spanish: 'Trabajo aquí desde hace dos años.',
                  pronunciation:
                      'trah-BAH-hoh ah-KEE DEHS-deh AH-seh dohs AH-nyohs',
                  english: 'I\'ve been working here for two years.'),
              ExampleItem(
                  spanish: 'Llegué hace una semana.',
                  pronunciation: 'yeh-GEH AH-seh OO-nah seh-MAH-nah',
                  english: 'I arrived a week ago.'),
              ExampleItem(
                  spanish: 'Estaré aquí hasta el viernes.',
                  pronunciation: 'es-tah-REH ah-KEE AH-stah el VYEHR-nehs',
                  english: 'I\'ll be here until Friday.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "two hours ago"?',
                options: [
                  'en dos horas',
                  'hace dos horas',
                  'por dos horas',
                  'desde dos horas'
                ],
                correctAnswer: 1,
                explanation:
                    'Hace dos horas means "two hours ago" - hace = ago in time expressions.',
              ),
              PracticeItem(
                question: 'What\'s the difference between "por" and "desde hace"?',
                options: [
                  'No difference',
                  '"por" = completed duration; "desde hace" = ongoing duration',
                  'They mean the same',
                  '"desde hace" is formal only'
                ],
                correctAnswer: 1,
                explanation:
                    '"Por" for completed actions (estudié por 2 años), "desde hace" for ongoing (estudio desde hace 2 años).',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'time_tourism_contexts',
        title: 'Time in Tourism Contexts',
        description: 'Practical time expressions for tourism',
        color: Colors.pink,
        icon: Icons.business_center,
        sections: [
          ContentSection(
            id: 'hotel_schedules',
            title: 'Hotel Times and Schedules',
            content:
                'Essential hotel time expressions: la hora de check-in (check-in time), la hora de check-out (check-out time), el horario del desayuno (breakfast hours), el horario de la piscina (pool hours), el servicio de habitaciones (room service - 24 horas/24 hours), la recepción (reception - always specify hours), el horario del gimnasio (gym hours), late check-out (salida tardía), early check-in (entrada temprana). Standard times: Check-in: 3:00 PM (15:00), Check-out: 11:00 AM (11:00).',
            vocabulary: [
              'el check-in (check-in)',
              'el check-out (check-out)',
              'el desayuno (breakfast)',
              'la piscina (pool)',
              'el gimnasio (gym)',
              'la recepción (reception)',
              'el servicio (service)',
              '24 horas (24 hours)',
              'temprano (early)',
              'tardío (late)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El check-in es a las tres de la tarde.',
                  pronunciation: 'el check-in ehs ah lahs trehs deh lah TAHR-deh',
                  english: 'Check-in is at 3:00 PM.'),
              ExampleItem(
                  spanish: 'El desayuno se sirve de siete a diez.',
                  pronunciation:
                      'el deh-sah-YOO-noh seh SEER-veh deh SYEH-teh ah dyehs',
                  english: 'Breakfast is served from 7:00 to 10:00.'),
              ExampleItem(
                  spanish: '¿Tienen servicio de habitaciones 24 horas?',
                  pronunciation:
                      'TYEH-nen sehr-VEE-syoh deh ah-bee-tah-SYOH-nehs vayn-tee-KWAH-troh OH-rahs',
                  english: 'Do you have 24-hour room service?'),
              ExampleItem(
                  spanish: '¿Puedo hacer un late check-out?',
                  pronunciation: 'PWEH-doh ah-SEHR oon late check-out',
                  english: 'Can I do a late check-out?'),
            ],
            practice: [
              PracticeItem(
                question: 'What is standard check-out time?',
                options: ['9:00 AM', '11:00 AM', '3:00 PM', '12:00 PM'],
                correctAnswer: 1,
                explanation:
                    'Standard check-out is typically 11:00 AM (las once de la mañana).',
              ),
              PracticeItem(
                question: 'How do you say "24-hour service"?',
                options: [
                  'servicio todo el día',
                  'servicio 24 horas',
                  'servicio siempre',
                  'servicio continuo'
                ],
                correctAnswer: 1,
                explanation:
                    'Servicio 24 horas (or servicio de 24 horas) means 24-hour service.',
              ),
            ],
          ),
          ContentSection(
            id: 'transportation_times',
            title: 'Transportation Schedules',
            content:
                'Transportation time expressions: la hora de salida (departure time), la hora de llegada (arrival time), el horario del vuelo (flight schedule), abordar (to board), el abordaje (boarding), la puerta de embarque (boarding gate), en punto (on time/sharp), con retraso (delayed), cancelado (cancelled), el tiempo de vuelo (flight time/duration), la escala (layover/stopover), la conexión (connection). Example: El vuelo sale a las seis en punto (The flight leaves at 6:00 sharp).',
            vocabulary: [
              'la salida (departure)',
              'la llegada (arrival)',
              'el vuelo (flight)',
              'abordar (to board)',
              'el abordaje (boarding)',
              'la puerta (gate)',
              'cancelado (cancelled)',
              'la escala (layover)',
              'la conexión (connection)',
              'el tren (train)',
              'el autobús (bus)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿A qué hora sale el vuelo?',
                  pronunciation: 'ah keh OH-rah SAH-leh el VWEH-loh',
                  english: 'What time does the flight leave?'),
              ExampleItem(
                  spanish: 'El abordaje comienza a las cinco y media.',
                  pronunciation:
                      'el ah-bohr-DAH-heh koh-MYEN-sah ah lahs SEEN-koh ee MEH-dyah',
                  english: 'Boarding begins at 5:30.'),
              ExampleItem(
                  spanish: 'El tren llega a las dos de la tarde.',
                  pronunciation: 'el trehn YEH-gah ah lahs dohs deh lah TAHR-deh',
                  english: 'The train arrives at 2:00 PM.'),
              ExampleItem(
                  spanish: 'Tengo una escala de dos horas.',
                  pronunciation: 'TEN-goh OO-nah es-KAH-lah deh dohs OH-rahs',
                  english: 'I have a two-hour layover.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "abordar"?',
                options: ['To arrive', 'To board', 'To cancel', 'To delay'],
                correctAnswer: 1,
                explanation:
                    'Abordar means "to board" (a plane, train, bus). El abordaje is "boarding".',
              ),
              PracticeItem(
                question: 'What is "una escala"?',
                options: [
                  'A flight',
                  'A layover/stopover',
                  'A gate',
                  'A delay'
                ],
                correctAnswer: 1,
                explanation:
                    'Una escala is a layover or stopover during a journey with connections.',
              ),
            ],
          ),
          ContentSection(
            id: 'restaurant_times',
            title: 'Restaurant and Dining Times',
            content:
                'Dining time expressions: el horario del restaurante (restaurant hours), la hora de la comida (meal time), la reservación (reservation), ¿Para qué hora? (For what time?), abrir (to open), cerrar (to close), el servicio continuo (continuous service), la hora pico (rush hour/peak time), la última orden (last order). Spanish meal times differ: Desayuno (7-10am), Almuerzo/Comida (2-4pm - main meal), Cena (9-11pm). Restaurants often close between lunch and dinner.',
            vocabulary: [
              'el restaurante (restaurant)',
              'la comida (meal/lunch)',
              'la reservación (reservation)',
              'abrir (to open)',
              'cerrar (to close)',
              'el desayuno (breakfast)',
              'el almuerzo (lunch)',
              'la cena (dinner)',
              'la última orden (last order)',
              'el menú (menu)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿A qué hora abre el restaurante?',
                  pronunciation: 'ah keh OH-rah AH-breh el reh-stow-RAHN-teh',
                  english: 'What time does the restaurant open?'),
              ExampleItem(
                  spanish: 'Tengo una reservación para las ocho.',
                  pronunciation:
                      'TEN-goh OO-nah reh-sehr-vah-SYOHN PAH-rah lahs OH-choh',
                  english: 'I have a reservation for 8:00.'),
              ExampleItem(
                  spanish: 'La cocina cierra a las once de la noche.',
                  pronunciation:
                      'lah koh-SEE-nah SYEH-rrah ah lahs OHN-seh deh lah NOH-cheh',
                  english: 'The kitchen closes at 11:00 PM.'),
              ExampleItem(
                  spanish: 'La comida se sirve desde la una hasta las cuatro.',
                  pronunciation:
                      'lah koh-MEE-dah seh SEER-veh DEHS-deh lah OO-nah AH-stah lahs KWAH-troh',
                  english: 'Lunch is served from 1:00 until 4:00.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is the main meal time in Spain?',
                options: [
                  'Breakfast (7-9am)',
                  'Lunch (2-4pm)',
                  'Dinner (6-8pm)',
                  'Late snack'
                ],
                correctAnswer: 1,
                explanation:
                    'La comida/el almuerzo (lunch, 2-4pm) is the main meal in Spanish culture.',
              ),
              PracticeItem(
                question: 'When is dinner typically served in Spain?',
                options: ['5-7pm', '6-8pm', '9-11pm', '7-9pm'],
                correctAnswer: 2,
                explanation:
                    'La cena (dinner) in Spain is typically served late, from 9-11pm.',
              ),
            ],
          ),
          ContentSection(
            id: 'asking_about_time',
            title: 'Asking About Times and Schedules',
            content:
                'Questions about time and schedules: ¿Qué hora es? (What time is it?), ¿A qué hora...? (At what time...?), ¿Cuándo...? (When...?), ¿A qué hora abre/cierra? (What time do you open/close?), ¿Cuánto tiempo dura? (How long does it last?), ¿Hasta qué hora...? (Until what time...?), ¿Desde qué hora...? (From what time...?), ¿Cuál es el horario de...? (What is the schedule for...?). These questions are essential for tourism professionals.',
            vocabulary: [
              '¿Qué hora es? (What time is it?)',
              '¿A qué hora? (At what time?)',
              '¿Cuándo? (When?)',
              '¿Cuánto tiempo? (How long?)',
              '¿Hasta qué hora? (Until what time?)',
              '¿Desde qué hora? (From what time?)',
              '¿Cuál es el horario? (What\'s the schedule?)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿A qué hora sale el autobús?',
                  pronunciation: 'ah keh OH-rah SAH-leh el ow-toh-BOOS',
                  english: 'What time does the bus leave?'),
              ExampleItem(
                  spanish: '¿Hasta qué hora está abierta la piscina?',
                  pronunciation:
                      'AH-stah keh OH-rah es-TAH ah-BYEHR-tah lah pee-SEE-nah',
                  english: 'Until what time is the pool open?'),
              ExampleItem(
                  spanish: '¿Cuánto tiempo dura la excursión?',
                  pronunciation: 'KWAHN-toh TYEM-poh DOO-rah lah eks-koor-SYOHN',
                  english: 'How long does the excursion last?'),
              ExampleItem(
                  spanish: '¿Cuál es el horario del museo?',
                  pronunciation: 'kwahl ehs el oh-RAH-ryoh del moo-SEH-oh',
                  english: 'What is the museum\'s schedule?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you ask "At what time?"',
                options: ['¿Qué hora?', '¿A qué hora?', '¿Cuándo hora?', '¿Dónde hora?'],
                correctAnswer: 1,
                explanation:
                    '¿A qué hora? means "At what time?" - used for specific times.',
              ),
              PracticeItem(
                question: 'What question asks about duration?',
                options: [
                  '¿Qué hora es?',
                  '¿A qué hora?',
                  '¿Cuánto tiempo dura?',
                  '¿Cuándo?'
                ],
                correctAnswer: 2,
                explanation:
                    '¿Cuánto tiempo dura? asks "How long does it last?" - asking about duration.',
              ),
            ],
          ),
        ],
      ),
    ];
  }

  // Lesson 4: Spanish Vocabulary and Grammar 
  static List<TopicContent> getLesson4Topics() {
    return [
      TopicContent(
        id: 'tourism_vocabulary',
        title: 'Tourism Industry Vocabulary',
        description: 'Essential words for hospitality professionals',
        color: Colors.purple,
        icon: Icons.business_center,
        sections: [
          ContentSection(
            id: 'hotel_vocabulary',
            title: 'Complete Hotel Vocabulary',
            content:
                'Comprehensive hotel terms: la recepción (reception), el/la recepcionista (receptionist), la reservación/reserva (reservation), el check-in (check-in), el check-out (check-out), la habitación simple/sencilla (single room), la habitación doble (double room), la suite (suite), el servicio de habitaciones (room service), la limpieza (housekeeping), el botones (bellboy), el conserje (concierge), la llave (key), la tarjeta (keycard), el ascensor (elevator), las escaleras (stairs), el pasillo (hallway), la planta baja (ground floor), el piso (floor).',
            vocabulary: [
              'el alojamiento (accommodation)',
              'hospedarse (to stay/lodge)',
              'disponible (available)',
              'ocupado/a (occupied)',
              'completo/a (full/booked)',
              'libre (free/available)',
              'la amenidad (amenity)',
              'las instalaciones (facilities)',
              'incluido (included)',
              'el huésped (guest)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Tiene habitaciones disponibles?',
                  pronunciation:
                      'TYEH-neh ah-bee-tah-SYOH-nehs dees-poh-NEE-blehs',
                  english: 'Do you have available rooms?'),
              ExampleItem(
                  spanish: 'El hotel está completo.',
                  pronunciation: 'el oh-TEL es-TAH kohm-PLEH-toh',
                  english: 'The hotel is full.'),
              ExampleItem(
                  spanish: 'Quisiera una habitación doble con vista al mar.',
                  pronunciation:
                      'kee-SYEH-rah OO-nah ah-bee-tah-SYOHN DOH-bleh kohn VEES-tah ahl mahr',
                  english: 'I would like a double room with ocean view.'),
              ExampleItem(
                  spanish: 'El desayuno está incluido.',
                  pronunciation: 'el deh-sah-YOO-noh es-TAH een-kloo-EE-doh',
                  english: 'Breakfast is included.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "completo" mean in hotel context?',
                options: ['Complete', 'Full/booked', 'Empty', 'Available'],
                correctAnswer: 1,
                explanation:
                    'Completo means "full" or "fully booked" - no rooms available.',
              ),
              PracticeItem(
                question: 'What is "el botones"?',
                options: ['The button', 'The bellboy', 'The receptionist', 'The key'],
                correctAnswer: 1,
                explanation:
                    'El botones is the bellboy/bellhop who helps with luggage.',
              ),
            ],
          ),
          ContentSection(
            id: 'restaurant_vocabulary',
            title: 'Restaurant and Food Service Vocabulary',
            content:
                'Restaurant terms: el restaurante (restaurant), el café (café), la cafetería (cafeteria), el bar (bar), el menú/la carta (menu), el plato (dish/plate), el entrante/aperitivo (appetizer), el plato principal (main course), el postre (dessert), la bebida (drink), el/la camarero/a (waiter/waitress), el/la mesero/a (server - Latin America), la cuenta (bill/check), la propina (tip), la reservación (reservation), una mesa para... (a table for...), el servicio (service), delicioso/a (delicious).',
            vocabulary: [
              'pedir (to order)',
              'servir (to serve)',
              'recomendar (to recommend)',
              'traer (to bring)',
              'la especialidad (specialty)',
              'vegetariano/a (vegetarian)',
              'vegano/a (vegan)',
              'sin gluten (gluten-free)',
              'alérgico/a (allergic)',
              'picante (spicy)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Qué me recomienda?',
                  pronunciation: 'keh meh reh-koh-MYEN-dah',
                  english: 'What do you recommend?'),
              ExampleItem(
                  spanish: 'Quisiera pedir el plato del día.',
                  pronunciation: 'kee-SYEH-rah peh-DEER el PLAH-toh del DEE-ah',
                  english: 'I would like to order the dish of the day.'),
              ExampleItem(
                  spanish: 'Soy alérgico a los mariscos.',
                  pronunciation: 'soy ah-LEHR-hee-koh ah lohs mah-REES-kohs',
                  english: 'I\'m allergic to seafood.'),
              ExampleItem(
                  spanish: 'La cuenta, por favor.',
                  pronunciation: 'lah KWEN-tah, pohr fah-VOHR',
                  english: 'The bill, please.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you ask for the bill in a restaurant?',
                options: [
                  'El menú, por favor',
                  'La cuenta, por favor',
                  'La propina, por favor',
                  'El plato, por favor'
                ],
                correctAnswer: 1,
                explanation:
                    'La cuenta, por favor means "The bill, please" - to request payment.',
              ),
              PracticeItem(
                question: 'What is "el plato principal"?',
                options: [
                  'The appetizer',
                  'The main course',
                  'The dessert',
                  'The plate'
                ],
                correctAnswer: 1,
                explanation:
                    'El plato principal is the main course/entrée of the meal.',
              ),
            ],
          ),
          ContentSection(
            id: 'travel_transportation_vocab',
            title: 'Travel and Transportation Vocabulary',
            content:
                'Transportation terms: el aeropuerto (airport), el avión (airplane), el vuelo (flight), la aerolínea (airline), el boleto/billete (ticket), el pasaporte (passport), la visa (visa), el equipaje (luggage), la maleta (suitcase), el equipaje de mano (carry-on), facturar (to check in luggage), la terminal (terminal), la puerta de embarque (boarding gate), el asiento (seat), la ventana (window), el pasillo (aisle), el tren (train), el autobús (bus), el taxi (taxi), alquilar un coche (to rent a car), el metro (subway).',
            vocabulary: [
              'viajar (to travel)',
              'el viaje (trip/journey)',
              'el/la viajero/a (traveler)',
              'el destino (destination)',
              'la llegada (arrival)',
              'la salida (departure)',
              'el retraso (delay)',
              'cancelado (cancelled)',
              'directo (direct)',
              'la escala (layover/stopover)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Dónde está la puerta de embarque?',
                  pronunciation: 'DOHN-deh es-TAH lah PWEHR-tah deh em-BAHR-keh',
                  english: 'Where is the boarding gate?'),
              ExampleItem(
                  spanish: 'Necesito facturar dos maletas.',
                  pronunciation: 'neh-seh-SEE-toh fahk-too-RAHR dohs mah-LEH-tahs',
                  english: 'I need to check in two suitcases.'),
              ExampleItem(
                  spanish: 'Prefiero un asiento de ventana.',
                  pronunciation: 'preh-FYEH-roh oon ah-SYEN-toh deh ven-TAH-nah',
                  english: 'I prefer a window seat.'),
              ExampleItem(
                  spanish: 'El vuelo está con retraso.',
                  pronunciation: 'el VWEH-loh es-TAH kohn reh-TRAH-soh',
                  english: 'The flight is delayed.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "facturar" mean in travel context?',
                options: [
                  'To buy',
                  'To check in luggage',
                  'To cancel',
                  'To board'
                ],
                correctAnswer: 1,
                explanation:
                    'Facturar means to check in luggage at the airport counter.',
              ),
              PracticeItem(
                question: 'What is "el equipaje de mano"?',
                options: [
                  'Checked luggage',
                  'Carry-on luggage',
                  'Hand baggage claim',
                  'Luggage cart'
                ],
                correctAnswer: 1,
                explanation:
                    'El equipaje de mano is carry-on luggage that you take on the plane.',
              ),
            ],
          ),
          ContentSection(
            id: 'tourist_attractions_vocab',
            title: 'Tourist Attractions and Activities',
            content:
                'Tourism attractions vocabulary: el museo (museum), la galería de arte (art gallery), el monumento (monument), la catedral (cathedral), la iglesia (church), el castillo (castle), el palacio (palace), la playa (beach), la montaña (mountain), el parque (park), el jardín (garden), el mercado (market), la tienda (shop/store), el centro comercial (shopping mall), la excursión (excursion/tour), el guía turístico (tour guide), el mapa (map), la información turística (tourist information), el recuerdo/souvenir (souvenir), la entrada (entrance/admission ticket).',
            vocabulary: [
              'visitar (to visit)',
              'ver (to see)',
              'conocer (to get to know/visit for first time)',
              'explorar (to explore)',
              'disfrutar (to enjoy)',
              'tomar fotos (to take photos)',
              'la cultura (culture)',
              'histórico/a (historic)',
              'antiguo/a (ancient/old)',
              'moderno/a (modern)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Dónde está el museo de arte?',
                  pronunciation: 'DOHN-deh es-TAH el moo-SEH-oh deh AHR-teh',
                  english: 'Where is the art museum?'),
              ExampleItem(
                  spanish: 'Quiero visitar la catedral.',
                  pronunciation: 'KYEH-roh vee-see-TAHR lah kah-teh-DRAHL',
                  english: 'I want to visit the cathedral.'),
              ExampleItem(
                  spanish: '¿Cuánto cuesta la entrada?',
                  pronunciation: 'KWAHN-toh KWES-tah lah en-TRAH-dah',
                  english: 'How much does admission cost?'),
              ExampleItem(
                  spanish: 'Me gustaría hacer una excursión.',
                  pronunciation: 'meh goo-stah-REE-ah ah-SEHR OO-nah eks-koor-SYOHN',
                  english: 'I would like to take a tour.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "la entrada" in tourist context?',
                options: [
                  'The entrance only',
                  'The admission ticket/entry',
                  'The exit',
                  'The door'
                ],
                correctAnswer: 1,
                explanation:
                    'La entrada can mean both "entrance" and "admission ticket" in tourism.',
              ),
              PracticeItem(
                question: 'What\'s the difference between "visitar" and "conocer"?',
                options: [
                  'No difference',
                  '"Visitar" is general visit; "conocer" is to get to know/visit for first time',
                  'They mean the same',
                  '"Conocer" is only for people'
                ],
                correctAnswer: 1,
                explanation:
                    'Visitar = to visit (general); conocer = to get to know or visit for the first time.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'basic_grammar',
        title: 'Basic Spanish Grammar',
        description: 'Essential grammar rules for communication',
        color: Colors.teal,
        icon: Icons.menu_book,
        sections: [
          ContentSection(
            id: 'nouns_gender',
            title: 'Nouns and Gender',
            content:
                'Spanish nouns have gender (masculine or feminine). Generally: Words ending in -O are masculine (el libro, el baño), words ending in -A are feminine (la casa, la mesa). Exceptions exist: el día (day), el mapa (map) are masculine; la mano (hand), la foto (photo) are feminine. Some words ending in -E or consonants can be either gender and must be memorized. Use EL for masculine singular, LA for feminine singular, LOS for masculine plural, LAS for feminine plural.',
            vocabulary: [
              'masculino (masculine)',
              'femenino (feminine)',
              'el (the - masculine singular)',
              'la (the - feminine singular)',
              'los (the - masculine plural)',
              'las (the - feminine plural)',
              'un (a/an - masculine)',
              'una (a/an - feminine)',
              'unos (some - masculine plural)',
              'unas (some - feminine plural)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'el hotel, la habitación',
                  pronunciation: 'el oh-TEL, lah ah-bee-tah-SYOHN',
                  english: 'the hotel (m), the room (f)'),
              ExampleItem(
                  spanish: 'un restaurante, una mesa',
                  pronunciation: 'oon reh-stow-RAHN-teh, OO-nah MEH-sah',
                  english: 'a restaurant (m), a table (f)'),
              ExampleItem(
                  spanish: 'los pasaportes, las maletas',
                  pronunciation: 'lohs pah-sah-POHR-tehs, lahs mah-LEH-tahs',
                  english: 'the passports (m), the suitcases (f)'),
            ],
            practice: [
              PracticeItem(
                question: 'What is the gender of "el día"?',
                options: [
                  'Feminine (ends in -a)',
                  'Masculine (exception to the rule)',
                  'Neutral',
                  'Either'
                ],
                correctAnswer: 1,
                explanation:
                    'El día is masculine despite ending in -a - it\'s an exception.',
              ),
              PracticeItem(
                question: 'What article goes with "habitación"?',
                options: ['el', 'la', 'los', 'las'],
                correctAnswer: 1,
                explanation:
                    'La habitación - feminine singular (ends in -ión, which is feminine).',
              ),
            ],
          ),
          ContentSection(
            id: 'plurals',
            title: 'Making Plurals',
            content:
                'Plural formation rules: Add -S to words ending in vowel (hotel → hoteles, BUT: café → cafés). Add -ES to words ending in consonant (ciudad → ciudades, hotel → hoteles). Words ending in -Z change to -CES (lápiz → lápices, vez → veces). Accents may change in plurals to maintain stress. The article must also become plural: el → los, la → las, un → unos, una → unas.',
            vocabulary: [
              'singular (singular)',
              'plural (plural)',
              'el/los (the - masculine)',
              'la/las (the - feminine)',
              'un/unos (a/some - masculine)',
              'una/unas (a/some - feminine)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'el turista → los turistas',
                  pronunciation: 'el too-REES-tah → lohs too-REES-tahs',
                  english: 'the tourist → the tourists'),
              ExampleItem(
                  spanish: 'la habitación → las habitaciones',
                  pronunciation: 'lah ah-bee-tah-SYOHN → lahs ah-bee-tah-SYOH-nehs',
                  english: 'the room → the rooms'),
              ExampleItem(
                  spanish: 'el hotel → los hoteles',
                  pronunciation: 'el oh-TEL → lohs oh-TEH-lehs',
                  english: 'the hotel → the hotels'),
              ExampleItem(
                  spanish: 'una vez → unas veces',
                  pronunciation: 'OO-nah vehs → OO-nahs VEH-sehs',
                  english: 'one time → some times'),
            ],
            practice: [
              PracticeItem(
                question: 'What is the plural of "el avión"?',
                options: [
                  'los avións',
                  'los aviones',
                  'las aviones',
                  'los avionis'
                ],
                correctAnswer: 1,
                explanation:
                    'Los aviones - add -es to consonant-ending words, accent drops.',
              ),
              PracticeItem(
                question: 'What happens to words ending in -Z in plural?',
                options: [
                  'Add -s',
                  'Change Z to C and add -es',
                  'Add -es only',
                  'No change'
                ],
                correctAnswer: 1,
                explanation:
                    'Z changes to C before adding -es: lápiz → lápices, vez → veces.',
              ),
            ],
          ),
          ContentSection(
            id: 'adjectives',
            title: 'Adjectives and Agreement',
            content:
                'Adjectives must agree in gender and number with the noun they describe. Masculine singular: -o (pequeño), feminine singular: -a (pequeña), masculine plural: -os (pequeños), feminine plural: -as (pequeñas). Adjectives ending in -E or consonants don\'t change for gender (grande, fácil), but still add -S/-ES for plural. Position: Most adjectives come AFTER the noun (el hotel grande), but some common ones come before (buen hotel, mal día). Adjectives of quantity always come before (muchos turistas, pocos días).',
            vocabulary: [
              'grande (big)',
              'pequeño/a (small)',
              'bueno/a (good)',
              'malo/a (bad)',
              'bonito/a (pretty)',
              'feo/a (ugly)',
              'caro/a (expensive)',
              'barato/a (cheap)',
              'nuevo/a (new)',
              'viejo/a (old)',
              'mucho/a (much/many)',
              'poco/a (little/few)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'un hotel grande, una habitación pequeña',
                  pronunciation:
                      'oon oh-TEL GRAHN-deh, OO-nah ah-bee-tah-SYOHN peh-KEH-nyah',
                  english: 'a big hotel, a small room'),
              ExampleItem(
                  spanish: 'los hoteles caros, las habitaciones baratas',
                  pronunciation:
                      'lohs oh-TEH-lehs KAH-rohs, lahs ah-bee-tah-SYOH-nehs bah-RAH-tahs',
                  english: 'the expensive hotels, the cheap rooms'),
              ExampleItem(
                  spanish: 'un buen restaurante',
                  pronunciation: 'oon bwehn reh-stow-RAHN-teh',
                  english: 'a good restaurant (buen before masculine singular noun)'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "the expensive hotels"?',
                options: [
                  'los hoteles caro',
                  'los hoteles caros',
                  'las hoteles caros',
                  'los hotel caros'
                ],
                correctAnswer: 1,
                explanation:
                    'Los hoteles caros - adjective agrees with masculine plural noun.',
              ),
              PracticeItem(
                question: 'Where do most adjectives go in Spanish?',
                options: [
                  'Before the noun',
                  'After the noun',
                  'Either position',
                  'No specific position'
                ],
                correctAnswer: 1,
                explanation:
                    'Most adjectives come AFTER the noun: el hotel grande, la mesa pequeña.',
              ),
            ],
          ),
          ContentSection(
            id: 'present_tense',
            title: 'Present Tense - Regular Verbs',
            content:
                'Spanish verbs end in -AR, -ER, or -IR. Regular present tense: -AR verbs (hablar - to speak): hablo, hablas, habla, hablamos, habláis, hablan. -ER verbs (comer - to eat): como, comes, come, comemos, coméis, comen. -IR verbs (vivir - to live): vivo, vives, vive, vivimos, vivís, viven. Remove the infinitive ending and add the appropriate ending for the subject. Present tense in Spanish can mean "I speak," "I am speaking," or "I do speak."',
            vocabulary: [
              'hablar (to speak)',
              'trabajar (to work)',
              'viajar (to travel)',
              'comer (to eat)',
              'beber (to drink)',
              'vivir (to live)',
              'escribir (to write)',
              'el verbo (verb)',
              'regular (regular)',
              'la conjugación (conjugation)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Yo hablo español.',
                  pronunciation: 'yoh AH-bloh es-pah-NYOHL',
                  english: 'I speak Spanish.'),
              ExampleItem(
                  spanish: 'Ellos trabajan en el hotel.',
                  pronunciation: 'EH-yohs trah-BAH-hahn en el oh-TEL',
                  english: 'They work in the hotel.'),
              ExampleItem(
                  spanish: 'Nosotros comemos a las dos.',
                  pronunciation: 'noh-SOH-trohs koh-MEH-mohs ah lahs dohs',
                  english: 'We eat at 2:00.'),
              ExampleItem(
                  spanish: 'Tú vives en Madrid.',
                  pronunciation: 'too VEE-vehs en mah-DREED',
                  english: 'You live in Madrid.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you conjugate "hablar" for "yo"?',
                options: ['hablo', 'habla', 'hablas', 'hablan'],
                correctAnswer: 0,
                explanation:
                    'Yo hablo - first person singular of hablar (AR verb → -o ending).',
              ),
              PracticeItem(
                question: 'What is the "nosotros" form of "comer"?',
                options: ['como', 'comes', 'comemos', 'comen'],
                correctAnswer: 2,
                explanation:
                    'Nosotros comemos - first person plural of comer (ER verb → -emos ending).',
              ),
            ],
          ),
          ContentSection(
            id: 'ser_estar',
            title: 'SER vs ESTAR (To Be)',
            content:
                'Spanish has two verbs for "to be": SER (permanent/identity): soy, eres, es, somos, sois, son. Used for: identity, profession, origin, characteristics, time, dates. ESTAR (temporary/location): estoy, estás, está, estamos, estáis, están. Used for: location, temporary conditions, progressive actions (-ando/-iendo). Example: Soy profesor (I am a teacher - identity) vs Estoy cansado (I am tired - temporary condition). Location uses ESTAR: Estoy en el hotel.',
            vocabulary: [
              'ser (to be - permanent)',
              'estar (to be - temporary/location)',
              'la ubicación (location)',
              'la condición (condition)',
              'permanente (permanent)',
              'temporal (temporary)',
              'la identidad (identity)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Soy recepcionista.',
                  pronunciation: 'soy reh-sep-syoh-NEES-tah',
                  english: 'I am a receptionist. (SER - profession)'),
              ExampleItem(
                  spanish: 'Estoy en la recepción.',
                  pronunciation: 'es-TOY en lah reh-sep-SYOHN',
                  english: 'I am at the reception. (ESTAR - location)'),
              ExampleItem(
                  spanish: 'El hotel es grande.',
                  pronunciation: 'el oh-TEL ehs GRAHN-deh',
                  english: 'The hotel is big. (SER - characteristic)'),
              ExampleItem(
                  spanish: 'La habitación está limpia.',
                  pronunciation: 'lah ah-bee-tah-SYOHN es-TAH LEEM-pyah',
                  english: 'The room is clean. (ESTAR - condition)'),
            ],
            practice: [
              PracticeItem(
                question: 'Which verb expresses location?',
                options: ['SER', 'ESTAR', 'Both', 'Neither'],
                correctAnswer: 1,
                explanation:
                    'ESTAR is used for location: Estoy en Madrid, El hotel está en el centro.',
              ),
              PracticeItem(
                question: '"Soy de España" uses SER because...',
                options: [
                  'Location',
                  'Origin/identity',
                  'Temporary condition',
                  'Random choice'
                ],
                correctAnswer: 1,
                explanation:
                    'SER is used for origin and identity: Soy de España (I am from Spain).',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'question_words',
        title: 'Questions and Question Words',
        description: 'Forming questions in Spanish',
        color: Colors.orange,
        icon: Icons.help,
        sections: [
          ContentSection(
            id: 'interrogatives',
            title: 'Question Words (Interrogatives)',
            content:
                'Spanish question words always have accents: ¿QUÉ? (what?), ¿QUIÉN/QUIÉNES? (who? - singular/plural), ¿DÓNDE? (where?), ¿CUÁNDO? (when?), ¿POR QUÉ? (why?), ¿CÓMO? (how?), ¿CUÁNTO/A? (how much?), ¿CUÁNTOS/AS? (how many?), ¿CUÁL/CUÁLES? (which/what? - singular/plural). Spanish questions begin with inverted question mark (¿) and end with regular question mark (?). Question words are followed by verb-subject inversion.',
            vocabulary: [
              '¿Qué? (What?)',
              '¿Quién? (Who?)',
              '¿Dónde? (Where?)',
              '¿Cuándo? (When?)',
              '¿Por qué? (Why?)',
              '¿Cómo? (How?)',
              '¿Cuánto? (How much?)',
              '¿Cuál? (Which?)',
              'la pregunta (question)',
              'preguntar (to ask)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Qué desea?',
                  pronunciation: 'keh deh-SEH-ah',
                  english: 'What would you like?'),
              ExampleItem(
                  spanish: '¿Dónde está el baño?',
                  pronunciation: 'DOHN-deh es-TAH el BAH-nyoh',
                  english: 'Where is the bathroom?'),
              ExampleItem(
                  spanish: '¿Cuánto cuesta?',
                  pronunciation: 'KWAHN-toh KWES-tah',
                  english: 'How much does it cost?'),
              ExampleItem(
                  spanish: '¿Cuántas personas?',
                  pronunciation: 'KWAHN-tahs pehr-SOH-nahs',
                  english: 'How many people?'),
            ],
            practice: [
              PracticeItem(
                question: 'Which question word asks about quantity?',
                options: ['¿Qué?', '¿Cuánto/a?', '¿Dónde?', '¿Cómo?'],
                correctAnswer: 1,
                explanation:
                    '¿Cuánto/a? (how much?) and ¿Cuántos/as? (how many?) ask about quantity.',
              ),
              PracticeItem(
                question: 'Do Spanish question words have accents?',
                options: [
                  'No, never',
                  'Yes, always',
                  'Only sometimes',
                  'Only in formal writing'
                ],
                correctAnswer: 1,
                explanation:
                    'Question words ALWAYS have accents: qué, dónde, cuándo, cómo, etc.',
              ),
            ],
          ),
          ContentSection(
            id: 'yes_no_questions',
            title: 'Yes/No Questions',
            content:
                'Forming yes/no questions: Simply invert subject and verb OR use rising intonation with statement word order. Example: ¿Habla usted español? (Do you speak Spanish?) OR Usted habla español? (You speak Spanish? - with rising intonation). Add question marks: ¿...? Both methods are correct. Common yes/no questions in tourism: ¿Tiene reservación? (Do you have a reservation?), ¿Acepta tarjetas? (Do you accept cards?), ¿Está incluido? (Is it included?).',
            vocabulary: [
              'sí (yes)',
              'no (no)',
              '¿verdad? (right?/true?)',
              '¿cierto? (right?)',
              '¿no? (right?)',
              'la respuesta (answer)',
              'responder (to answer)',
              'contestar (to answer)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Tiene disponibilidad?',
                  pronunciation: 'TYEH-neh dees-poh-nee-bee-lee-DAHD',
                  english: 'Do you have availability?'),
              ExampleItem(
                  spanish: '¿Habla inglés?',
                  pronunciation: 'AH-blah een-GLEHS',
                  english: 'Do you speak English?'),
              ExampleItem(
                  spanish: '¿Está incluido el desayuno?',
                  pronunciation: 'es-TAH een-kloo-EE-doh el deh-sah-YOO-noh',
                  english: 'Is breakfast included?'),
              ExampleItem(
                  spanish: 'Usted trabaja aquí, ¿verdad?',
                  pronunciation: 'oo-STED trah-BAH-hah ah-KEE, vehr-DAHD',
                  english: 'You work here, right?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you form a yes/no question in Spanish?',
                options: [
                  'Add "do" at the beginning',
                  'Invert subject-verb OR use rising intonation',
                  'Only change punctuation',
                  'Add "es" before verb'
                ],
                correctAnswer: 1,
                explanation:
                    'Invert subject-verb (¿Tiene usted...?) OR use rising intonation (¿Usted tiene...?).',
              ),
              PracticeItem(
                question: 'What does "¿verdad?" at the end of a statement mean?',
                options: [
                  'False?',
                  'Right?/Isn\'t it?',
                  'Why?',
                  'When?'
                ],
                correctAnswer: 1,
                explanation:
                    '¿Verdad? means "right?" or "isn\'t it?" - seeking confirmation.',
              ),
            ],
          ),
          ContentSection(
            id: 'negative_sentences',
            title: 'Negative Sentences',
            content:
                'Making negative sentences: Place NO before the verb. Example: No hablo francés (I don\'t speak French). Double negatives are CORRECT in Spanish: No tengo nada (I don\'t have anything - literally "I don\'t have nothing"). Common negative words: no (no/not), nada (nothing), nadie (nobody), nunca (never), tampoco (neither/not either), ninguno/a (none), ni...ni (neither...nor). When negative words come AFTER the verb, use NO before verb. When they come BEFORE the verb, omit NO.',
            vocabulary: [
              'no (no/not)',
              'nada (nothing)',
              'nadie (nobody)',
              'nunca (never)',
              'jamás (never/ever)',
              'tampoco (neither/not either)',
              'ninguno/a (none)',
              'ni...ni (neither...nor)',
              'todavía no (not yet)',
              'ya no (no longer)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'No tengo reservación.',
                  pronunciation: 'noh TEN-goh reh-sehr-vah-SYOHN',
                  english: 'I don\'t have a reservation.'),
              ExampleItem(
                  spanish: 'No hay habitaciones disponibles.',
                  pronunciation: 'noh ay ah-bee-tah-SYOH-nehs dees-poh-NEE-blehs',
                  english: 'There are no available rooms.'),
              ExampleItem(
                  spanish: 'Nunca he estado en España.',
                  pronunciation: 'NOON-kah eh es-TAH-doh en es-PAH-nyah',
                  english: 'I have never been to Spain.'),
              ExampleItem(
                  spanish: 'No conozco a nadie aquí.',
                  pronunciation: 'noh koh-NOHS-koh ah NAH-dyeh ah-KEE',
                  english: 'I don\'t know anyone here.'),
            ],
            practice: [
              PracticeItem(
                question: 'Are double negatives correct in Spanish?',
                options: [
                  'No, always wrong',
                  'Yes, they are standard',
                  'Only in informal speech',
                  'Only in questions'
                ],
                correctAnswer: 1,
                explanation:
                    'Double negatives are CORRECT: No tengo nada (I don\'t have anything).',
              ),
              PracticeItem(
                question: 'Where does "no" go to make a sentence negative?',
                options: [
                  'At the end',
                  'Before the verb',
                  'After the verb',
                  'At the beginning of sentence'
                ],
                correctAnswer: 1,
                explanation:
                    'Place NO directly before the verb: No hablo, no tengo, no es.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'common_verbs',
        title: 'Common Irregular Verbs',
        description: 'Essential irregular verbs for communication',
        color: Colors.red,
        icon: Icons.trending_up,
        sections: [
          ContentSection(
            id: 'irregular_verbs_intro',
            title: 'Introduction to Irregular Verbs',
            content:
                'Irregular verbs don\'t follow standard conjugation patterns and must be memorized. The most common irregular verbs in Spanish are: SER (to be - permanent), ESTAR (to be - temporary/location), TENER (to have), IR (to go), HACER (to do/make), PODER (can/to be able), QUERER (to want), VENIR (to come), DECIR (to say/tell), VER (to see). These verbs are used constantly in daily conversation and tourism contexts.',
            vocabulary: [
              'irregular (irregular)',
              'memorizar (to memorize)',
              'el verbo (verb)',
              'la conjugación (conjugation)',
              'importante (important)',
              'común (common)',
              'frecuente (frequent)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Tengo una pregunta.',
                  pronunciation: 'TEN-goh OO-nah preh-GOON-tah',
                  english: 'I have a question. (TENER)'),
              ExampleItem(
                  spanish: 'Voy al aeropuerto.',
                  pronunciation: 'voy ahl ah-eh-roh-PWEHR-toh',
                  english: 'I\'m going to the airport. (IR)'),
              ExampleItem(
                  spanish: 'Quiero una habitación.',
                  pronunciation: 'KYEH-roh OO-nah ah-bee-tah-SYOHN',
                  english: 'I want a room. (QUERER)'),
            ],
            practice: [
              PracticeItem(
                question: 'What makes a verb "irregular"?',
                options: [
                  'It\'s rare',
                  'It doesn\'t follow standard conjugation patterns',
                  'It has no meaning',
                  'It\'s only used formally'
                ],
                correctAnswer: 1,
                explanation:
                    'Irregular verbs don\'t follow the regular -AR, -ER, -IR patterns and must be memorized.',
              ),
            ],
          ),
          ContentSection(
            id: 'tener_verb',
            title: 'TENER (To Have)',
            content:
                'TENER conjugation: tengo (I have), tienes (you have - informal), tiene (he/she/you have - formal), tenemos (we have), tenéis (you all have - Spain), tienen (they/you all have). TENER is used for possession, age, and expressions: tener hambre (to be hungry), tener sed (to be thirsty), tener calor/frío (to be hot/cold), tener sueño (to be sleepy), tener razón (to be right), tener que + infinitive (to have to...).',
            vocabulary: [
              'tener (to have)',
              'tener hambre (to be hungry)',
              'tener sed (to be thirsty)',
              'tener calor (to be hot)',
              'tener frío (to be cold)',
              'tener sueño (to be sleepy)',
              'tener miedo (to be afraid)',
              'tener razón (to be right)',
              'tener que (to have to)',
              'tener...años (to be...years old)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Tengo veinte años.',
                  pronunciation: 'TEN-goh VAYN-teh AH-nyohs',
                  english: 'I am twenty years old.'),
              ExampleItem(
                  spanish: 'Tengo hambre.',
                  pronunciation: 'TEN-goh AHM-breh',
                  english: 'I am hungry (I have hunger).'),
              ExampleItem(
                  spanish: 'Tienes que hacer una reservación.',
                  pronunciation: 'TYEH-nehs keh ah-SEHR OO-nah reh-sehr-vah-SYOHN',
                  english: 'You have to make a reservation.'),
              ExampleItem(
                  spanish: '¿Tienen habitaciones disponibles?',
                  pronunciation: 'TYEH-nen ah-bee-tah-SYOH-nehs dees-poh-NEE-blehs',
                  english: 'Do you have available rooms?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "I am hungry" in Spanish?',
                options: [
                  'Soy hambre',
                  'Tengo hambre',
                  'Estoy hambre',
                  'Hago hambre'
                ],
                correctAnswer: 1,
                explanation:
                    'Tengo hambre (literally "I have hunger") - use TENER for this expression.',
              ),
              PracticeItem(
                question: 'What does "tener que" mean?',
                options: [
                  'To want to',
                  'To have to/must',
                  'To be able to',
                  'To try to'
                ],
                correctAnswer: 1,
                explanation:
                    'Tener que + infinitive means "to have to" or "must": Tengo que trabajar.',
              ),
            ],
          ),
          ContentSection(
            id: 'ir_verb',
            title: 'IR (To Go)',
            content:
                'IR conjugation: voy (I go), vas (you go - informal), va (he/she/you go - formal), vamos (we go), vais (you all go - Spain), van (they/you all go). IR is used for movement and future plans. IR + A + infinitive expresses future plans (going to...): Voy a viajar (I\'m going to travel). IR + A + place indicates destination: Voy al hotel (I\'m going to the hotel). Note: a + el = al (contraction).',
            vocabulary: [
              'ir (to go)',
              'ir a + infinitive (going to...)',
              'ir a + place (to go to...)',
              'vamos (let\'s go)',
              'irse (to leave/go away)',
              'el destino (destination)',
              'la dirección (direction)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Voy al aeropuerto.',
                  pronunciation: 'voy ahl ah-eh-roh-PWEHR-toh',
                  english: 'I\'m going to the airport.'),
              ExampleItem(
                  spanish: 'Vamos a comer.',
                  pronunciation: 'VAH-mohs ah koh-MEHR',
                  english: 'We\'re going to eat / Let\'s eat.'),
              ExampleItem(
                  spanish: '¿Van ustedes al museo?',
                  pronunciation: 'vahn oo-STEH-dehs ahl moo-SEH-oh',
                  english: 'Are you all going to the museum?'),
              ExampleItem(
                  spanish: 'Voy a hacer una reservación.',
                  pronunciation: 'voy ah ah-SEHR OO-nah reh-sehr-vah-SYOHN',
                  english: 'I\'m going to make a reservation.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "a + el" contracted to?',
                options: ['ae', 'al', 'del', 'a el (no contraction)'],
                correctAnswer: 1,
                explanation:
                    'A + el = al (contraction). Example: Voy al hotel (not "a el hotel").',
              ),
              PracticeItem(
                question: 'How do you express future plans with IR?',
                options: [
                  'ir + infinitive',
                  'ir a + infinitive',
                  'ir de + infinitive',
                  'ir por + infinitive'
                ],
                correctAnswer: 1,
                explanation:
                    'Use ir a + infinitive for future plans: Voy a viajar (I\'m going to travel).',
              ),
            ],
          ),
          ContentSection(
            id: 'hacer_verb',
            title: 'HACER (To Do/Make)',
            content:
                'HACER conjugation: hago (I do/make), haces (you do), hace (he/she/you do - formal), hacemos (we do), hacéis (you all do - Spain), hacen (they/you all do). HACER means "to do" or "to make." Weather expressions use HACER: Hace calor (It\'s hot), Hace frío (It\'s cold), Hace sol (It\'s sunny), Hace viento (It\'s windy). Time expressions: Hace + time = ago (Hace dos días = Two days ago). Common phrase: ¿Qué haces? (What are you doing?).',
            vocabulary: [
              'hacer (to do/make)',
              'hacer la cama (to make the bed)',
              'hacer una reservación (to make a reservation)',
              'hacer ejercicio (to exercise)',
              'hacer calor (to be hot - weather)',
              'hacer frío (to be cold - weather)',
              'hacer sol (to be sunny)',
              'hacer viento (to be windy)',
              '¿Qué haces? (What are you doing?)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Hago una reservación.',
                  pronunciation: 'AH-goh OO-nah reh-sehr-vah-SYOHN',
                  english: 'I make/am making a reservation.'),
              ExampleItem(
                  spanish: 'Hace mucho calor hoy.',
                  pronunciation: 'AH-seh MOO-choh kah-LOHR oy',
                  english: 'It\'s very hot today.'),
              ExampleItem(
                  spanish: '¿Qué hace usted?',
                  pronunciation: 'keh AH-seh oo-STED',
                  english: 'What do you do? / What are you doing?'),
              ExampleItem(
                  spanish: 'Llegué hace una semana.',
                  pronunciation: 'yeh-GEH AH-seh OO-nah seh-MAH-nah',
                  english: 'I arrived a week ago.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "It\'s cold" (weather)?',
                options: [
                  'Es frío',
                  'Hace frío',
                  'Está frío',
                  'Tiene frío'
                ],
                correctAnswer: 1,
                explanation:
                    'Hace frío (weather). Tengo frío = I am cold (person). Está frío = It (object) is cold.',
              ),
              PracticeItem(
                question: 'What does "hace dos días" mean?',
                options: [
                  'In two days',
                  'Two days ago',
                  'For two days',
                  'Two days long'
                ],
                correctAnswer: 1,
                explanation:
                    'Hace + time = ago. Hace dos días = two days ago.',
              ),
            ],
          ),
          ContentSection(
            id: 'poder_querer',
            title: 'PODER (Can) and QUERER (To Want)',
            content:
                'PODER (can/to be able to): puedo, puedes, puede, podemos, podéis, pueden. Use PODER + infinitive to express ability or permission: Puedo ayudar (I can help). QUERER (to want/to love): quiero, quieres, quiere, queremos, queréis, quieren. Use QUERER + infinitive for desires: Quiero viajar (I want to travel). QUISIERA (I would like) is the polite conditional form used in requests: Quisiera una habitación (I would like a room).',
            vocabulary: [
              'poder (can/to be able)',
              'querer (to want/to love)',
              'quisiera (I would like)',
              '¿Puedo...? (May I...? / Can I...?)',
              '¿Puede...? (Can you...?)',
              'Quiero... (I want...)',
              'Quisiera... (I would like...)',
              'la habilidad (ability)',
              'el deseo (desire/wish)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Puedo ver el menú?',
                  pronunciation: 'PWEH-doh vehr el meh-NOO',
                  english: 'Can I see the menu?'),
              ExampleItem(
                  spanish: 'Quiero hacer una reservación.',
                  pronunciation: 'KYEH-roh ah-SEHR OO-nah reh-sehr-vah-SYOHN',
                  english: 'I want to make a reservation.'),
              ExampleItem(
                  spanish: 'Quisiera una habitación doble.',
                  pronunciation: 'kee-SYEH-rah OO-nah ah-bee-tah-SYOHN DOH-bleh',
                  english: 'I would like a double room.'),
              ExampleItem(
                  spanish: '¿Puede ayudarme?',
                  pronunciation: 'PWEH-deh ah-yoo-DAHR-meh',
                  english: 'Can you help me?'),
            ],
            practice: [
              PracticeItem(
                question: 'What is the polite form of "quiero"?',
                options: ['querría', 'quisiera', 'quererá', 'quiera'],
                correctAnswer: 1,
                explanation:
                    'Quisiera is the polite conditional form: Quisiera una habitación (more polite than "Quiero").',
              ),
              PracticeItem(
                question: 'How do you ask "Can I...?" formally?',
                options: ['¿Puedes...?', '¿Puedo...?', '¿Podemos...?', '¿Pueden...?'],
                correctAnswer: 1,
                explanation:
                    '¿Puedo...? means "Can I...?" or "May I...?" - asking permission.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'practical_grammar',
        title: 'Practical Grammar for Tourism',
        description: 'Grammar in real tourism situations',
        color: Colors.blueGrey,
        icon: Icons.work,
        sections: [
          ContentSection(
            id: 'possessives',
            title: 'Possessive Adjectives',
            content:
                'Possessive adjectives show ownership. They agree with the noun possessed (not the owner). MI/MIS (my), TU/TUS (your - informal), SU/SUS (his/her/your formal/their), NUESTRO/A/OS/AS (our), VUESTRO/A/OS/AS (your plural - Spain). Singular: mi hotel (my hotel), tu maleta (your suitcase). Plural: mis hoteles, tus maletas. Note: SU/SUS can mean his, her, your (formal), or their - context clarifies meaning.',
            vocabulary: [
              'mi/mis (my)',
              'tu/tus (your - informal)',
              'su/sus (his/her/your/their)',
              'nuestro/a/os/as (our)',
              'vuestro/a/os/as (your - plural Spain)',
              'la posesión (possession)',
              'el dueño (owner)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Mi reservación está confirmada.',
                  pronunciation: 'mee reh-sehr-vah-SYOHN es-TAH kohn-feer-MAH-dah',
                  english: 'My reservation is confirmed.'),
              ExampleItem(
                  spanish: '¿Dónde está tu equipaje?',
                  pronunciation: 'DOHN-deh es-TAH too eh-kee-PAH-heh',
                  english: 'Where is your luggage?'),
              ExampleItem(
                  spanish: 'Su habitación está en el tercer piso.',
                  pronunciation: 'soo ah-bee-tah-SYOHN es-TAH en el tehr-SEHR PEE-soh',
                  english: 'Your/his/her room is on the third floor.'),
              ExampleItem(
                  spanish: 'Nuestras maletas están aquí.',
                  pronunciation: 'NWES-trahs mah-LEH-tahs es-TAHN ah-KEE',
                  english: 'Our suitcases are here.'),
            ],
            practice: [
              PracticeItem(
                question: 'Do possessive adjectives agree with the owner or the thing owned?',
                options: [
                  'The owner',
                  'The thing owned',
                  'Both',
                  'Neither'
                ],
                correctAnswer: 1,
                explanation:
                    'Possessive adjectives agree with the noun possessed: mi habitación (f), mis habitaciones (f pl).',
              ),
              PracticeItem(
                question: 'What does "su" mean?',
                options: [
                  'Only "his"',
                  'His, her, your (formal), or their',
                  'Only "your"',
                  'Only "their"'
                ],
                correctAnswer: 1,
                explanation:
                    'Su/sus can mean his, her, your (formal), or their - context clarifies.',
              ),
            ],
          ),
          ContentSection(
            id: 'prepositions',
            title: 'Common Prepositions',
            content:
                'Essential prepositions: A (to, at), DE (of, from), EN (in, on, at), CON (with), SIN (without), PARA (for, in order to), POR (for, by, through), ENTRE (between), SOBRE (on, about), CERCA DE (near), LEJOS DE (far from), DELANTE DE (in front of), DETRÁS DE (behind), AL LADO DE (next to), ENCIMA DE (on top of), DEBAJO DE (under). Contractions: a + el = al, de + el = del.',
            vocabulary: [
              'a (to/at)',
              'de (of/from)',
              'en (in/on/at)',
              'con (with)',
              'sin (without)',
              'para (for)',
              'por (for/by)',
              'cerca de (near)',
              'lejos de (far from)',
              'entre (between)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Voy al hotel.',
                  pronunciation: 'voy ahl oh-TEL',
                  english: 'I\'m going to the hotel. (a + el = al)'),
              ExampleItem(
                  spanish: 'El restaurante está cerca del aeropuerto.',
                  pronunciation: 'el reh-stow-RAHN-teh es-TAH SEHR-kah del ah-eh-roh-PWEHR-toh',
                  english: 'The restaurant is near the airport. (de + el = del)'),
              ExampleItem(
                  spanish: 'La habitación con vista al mar.',
                  pronunciation: 'lah ah-bee-tah-SYOHN kohn VEES-tah ahl mahr',
                  english: 'The room with ocean view.'),
              ExampleItem(
                  spanish: 'El hotel está entre la plaza y el museo.',
                  pronunciation: 'el oh-TEL es-TAH EN-treh lah PLAH-sah ee el moo-SEH-oh',
                  english: 'The hotel is between the plaza and the museum.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is the contraction of "a + el"?',
                options: ['a el', 'al', 'del', 'ae'],
                correctAnswer: 1,
                explanation:
                    'A + el contracts to AL: Voy al hotel (not "a el hotel").',
              ),
              PracticeItem(
                question: 'How do you say "near the hotel"?',
                options: [
                  'cerca del hotel',
                  'cerca al hotel',
                  'cerca el hotel',
                  'cerca hotel'
                ],
                correctAnswer: 0,
                explanation:
                    'Cerca de + el = cerca del hotel. Use DE after cerca.',
              ),
            ],
          ),
          ContentSection(
            id: 'demonstratives',
            title: 'Demonstrative Adjectives and Pronouns',
            content:
                'Demonstratives point out specific items. Three levels of distance: ESTE/ESTA/ESTOS/ESTAS (this/these - near), ESE/ESA/ESOS/ESAS (that/those - medium distance), AQUEL/AQUELLA/AQUELLOS/AQUELLAS (that/those over there - far). As adjectives, they come before nouns: este hotel (this hotel). As pronouns, they stand alone: éste, ése, aquél (traditionally with accents, though accents now optional). Neuter forms: esto, eso, aquello (for unknown/abstract things).',
            vocabulary: [
              'este/esta (this)',
              'estos/estas (these)',
              'ese/esa (that)',
              'esos/esas (those)',
              'aquel/aquella (that over there)',
              'esto (this - neuter)',
              'eso (that - neuter)',
              'aquello (that over there - neuter)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Este hotel es muy bueno.',
                  pronunciation: 'ES-teh oh-TEL ehs mooy BWEH-noh',
                  english: 'This hotel is very good.'),
              ExampleItem(
                  spanish: 'Prefiero esa habitación.',
                  pronunciation: 'preh-FYEH-roh EH-sah ah-bee-tah-SYOHN',
                  english: 'I prefer that room.'),
              ExampleItem(
                  spanish: 'Aquel restaurante está lejos.',
                  pronunciation: 'ah-KEL reh-stow-RAHN-teh es-TAH LEH-hohs',
                  english: 'That restaurant (over there) is far.'),
              ExampleItem(
                  spanish: '¿Qué es esto?',
                  pronunciation: 'keh ehs ES-toh',
                  english: 'What is this?'),
            ],
            practice: [
              PracticeItem(
                question: 'Which demonstrative indicates something far away?',
                options: ['este', 'ese', 'aquel', 'esto'],
                correctAnswer: 2,
                explanation:
                    'Aquel/aquella indicates something far away "over there".',
              ),
              PracticeItem(
                question: 'What is the neuter form for "this"?',
                options: ['este', 'esta', 'esto', 'estes'],
                correctAnswer: 2,
                explanation:
                    'Esto is the neuter form for "this" - used for unknown or abstract things.',
              ),
            ],
          ),
        ],
      ),
    ];
  }

  // Lesson 5: Basic Phrases and Sentence Construction
  static List<TopicContent> getLesson5Topics() {
    return [
      TopicContent(
        id: 'professional_communication',
        title: 'Professional Tourism Communication',
        description: 'Advanced phrases for hospitality',
        color: Colors.teal,
        icon: Icons.work_outline,
        sections: [
          ContentSection(
            id: 'guest_service_excellence',
            title: 'Guest Service Excellence',
            content:
                'Professional service phrases: ¿En qué puedo servirle? (How may I serve you?), Será un placer ayudarle (It will be a pleasure to help you), Permítame verificar (Allow me to verify), En seguida lo atiendo (I\'ll attend to you right away), ¿Hay algo más en lo que pueda ayudarle? (Is there anything else I can help you with?), Que disfrute su estadía (Enjoy your stay).',
            vocabulary: [
              'servir (to serve)',
              'ayudar (to help)',
              'atender (to attend to)',
              'verificar (to verify)',
              'disfrutar (to enjoy)',
              'la estadía (stay)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿En qué puedo servirle?',
                  pronunciation: 'en keh PWEH-doh sehr-VEER-leh',
                  english: 'How may I serve you?'),
              ExampleItem(
                  spanish: 'Será un placer ayudarle.',
                  pronunciation: 'seh-RAH oon plah-SEHR ah-yoo-DAR-leh',
                  english: 'It will be a pleasure to help you.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "atender" mean?',
                options: ['To help', 'To attend to', 'To verify', 'To enjoy'],
                correctAnswer: 1,
                explanation: 'Atender means "to attend to" or "to serve/assist someone".',
              ),
            ],
          ),
          ContentSection(
            id: 'check_in_procedures',
            title: 'Check-In and Check-Out Procedures',
            content:
                'Essential check-in phrases: Bienvenido a nuestro hotel (Welcome to our hotel), ¿Cuál es su nombre completo? (What is your full name?), ¿Cuántas noches se quedará? (How many nights will you stay?), Necesitamos ver su pasaporte (We need to see your passport), Su habitación es la 305 (Your room is 305), El desayuno está incluido (Breakfast is included), La hora de salida es a las 11 de la mañana (Checkout is at 11 in the morning), ¿Es su primera vez aquí? (Is this your first time here?).',
            vocabulary: [
              'bienvenido (welcome)',
              'el nombre completo (full name)',
              'quedarse (to stay)',
              'la noche (night)',
              'el pasaporte (passport)',
              'la habitación (room)',
              'incluido (included)',
              'la hora de salida (checkout time)',
              'el desayuno (breakfast)',
              'la mañana (morning)',
              'primera (first)',
              'la vez (time)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Bienvenido a nuestro hotel.',
                  pronunciation: 'bee-en-veh-NEE-doh ah NWES-troh oh-TEL',
                  english: 'Welcome to our hotel.'),
              ExampleItem(
                  spanish: '¿Cuántas noches se quedará?',
                  pronunciation: 'KWAN-tahs NOH-ches seh keh-dah-RAH',
                  english: 'How many nights will you stay?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "Breakfast is included" in Spanish?',
                options: [
                  'El almuerzo está incluido',
                  'El desayuno está incluido',
                  'La cena está incluida',
                  'El desayuno está listo'
                ],
                correctAnswer: 1,
                explanation: 'El desayuno está incluido means "Breakfast is included".',
              ),
              PracticeItem(
                question: 'What is "la hora de salida"?',
                options: ['Arrival time', 'Checkout time', 'Breakfast time', 'Opening time'],
                correctAnswer: 1,
                explanation: 'La hora de salida means "checkout time" - when guests must leave.',
              ),
            ],
          ),
          ContentSection(
            id: 'room_amenities_services',
            title: 'Room Amenities and Hotel Services',
            content:
                'Describing hotel features: El aire acondicionado (The air conditioning), La televisión por cable (Cable television), El minibar (The minibar), La conexión a Internet de alta velocidad (High-speed Internet connection), El servicio de habitaciones (Room service), El concierge (The concierge), La piscina está abierta de 7 am a 9 pm (The pool is open from 7 am to 9 pm), El gimnasio tiene equipamiento moderno (The gym has modern equipment), El spa ofrece masajes relajantes (The spa offers relaxing massages), ¿Necesita algo de su habitación? (Do you need anything from your room?).',
            vocabulary: [
              'el aire acondicionado (air conditioning)',
              'la televisión (television)',
              'por cable (cable)',
              'el minibar (minibar)',
              'la conexión (connection)',
              'Internet (Internet)',
              'la velocidad (speed)',
              'el servicio de habitaciones (room service)',
              'el concierge (concierge)',
              'la piscina (pool)',
              'abierto (open)',
              'el gimnasio (gym)',
              'el equipo (equipment)',
              'el spa (spa)',
              'el masaje (massage)',
              'relajante (relaxing)',
              'necesitar (to need)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El aire acondicionado está en la pared.',
                  pronunciation: 'el AH-ee-reh ah-kohn-dee-see-oh-NAH-doh es-TAH en lah pah-RED',
                  english: 'The air conditioning is on the wall.'),
              ExampleItem(
                  spanish: 'La piscina está abierta de 7 am a 9 pm.',
                  pronunciation: 'lah PEES-see-nah es-TAH ah-bee-EHR-tah deh see-eh teh ah nweh-veh',
                  english: 'The pool is open from 7 am to 9 pm.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "el servicio de habitaciones"?',
                options: ['Room cleaning', 'Room service', 'Room key', 'Room number'],
                correctAnswer: 1,
                explanation: 'El servicio de habitaciones means "room service" - food delivered to your room.',
              ),
            ],
          ),
          ContentSection(
            id: 'dining_restaurant_phrases',
            title: 'Dining and Restaurant Phrases',
            content:
                'Restaurant communication: ¿Tiene reservación? (Do you have a reservation?), Un momento, le preparo su mesa (One moment, I\'ll prepare your table), ¿Qué le gustaría beber? (What would you like to drink?), Recomendamos el especial del día (We recommend the special of the day), ¿Cuál es su plato preferido? (What is your favorite dish?), Sin cebolla, por favor (Without onion, please), ¿Cómo desea su carne? (How would you like your meat?), La cuenta, por favor (The bill, please), ¿Fue de su agrado? (Did you enjoy it?), Aceptamos todas las tarjetas de crédito (We accept all credit cards).',
            vocabulary: [
              'la reservación (reservation)',
              'la mesa (table)',
              'beber (to drink)',
              'recomendar (to recommend)',
              'el especial (special)',
              'el plato (dish)',
              'preferido (favorite)',
              'sin (without)',
              'la cebolla (onion)',
              'la carne (meat)',
              'la cuenta (bill)',
              'de su agrado (to your liking)',
              'la tarjeta de crédito (credit card)',
              'aceptar (to accept)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Tiene reservación?',
                  pronunciation: 'tee-EH-neh reh-sehr-vah-see-OHN',
                  english: 'Do you have a reservation?'),
              ExampleItem(
                  spanish: 'Recomendamos el especial del día.',
                  pronunciation: 'reh-koh-mehn-DAH-mohs el es-peh-see-AHL del DEE-ah',
                  english: 'We recommend the special of the day.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "la cuenta" mean?',
                options: ['The menu', 'The bill', 'The table', 'The reservation'],
                correctAnswer: 1,
                explanation: 'La cuenta means "the bill" - what you ask for when you want to pay.',
              ),
            ],
          ),
          ContentSection(
            id: 'problem_solving_complaints',
            title: 'Problem Solving and Handling Complaints',
            content:
                'Addressing issues professionally: Lo siento mucho (I\'m very sorry), Entiendo su preocupación (I understand your concern), Vamos a resolver esto inmediatamente (We\'ll resolve this immediately), ¿Qué podemos hacer para mejorar? (What can we do to improve?), Permítame ofrecer una compensación (Allow me to offer compensation), Esto no debería haber sucedido (This shouldn\'t have happened), Tomaremos las medidas necesarias (We will take the necessary measures), Por favor, contáctenos si hay otro problema (Please contact us if there\'s another problem), Valoramos su retroalimentación (We value your feedback), Queremos que su experiencia sea memorable (We want your experience to be memorable).',
            vocabulary: [
              'lo siento (I\'m sorry)',
              'mucho (very)',
              'entender (to understand)',
              'la preocupación (concern)',
              'resolver (to resolve)',
              'inmediatamente (immediately)',
              'mejorar (to improve)',
              'ofrecer (to offer)',
              'la compensación (compensation)',
              'suceder (to happen)',
              'las medidas (measures)',
              'la retroalimentación (feedback)',
              'valorar (to value)',
              'memorable (memorable)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Lo siento mucho.',
                  pronunciation: 'loh see-EHN-toh MOO-choh',
                  english: 'I\'m very sorry.'),
              ExampleItem(
                  spanish: 'Vamos a resolver esto inmediatamente.',
                  pronunciation: 'VAH-mohs ah reh-sohl-VER ES-toh een-meh-dee-ah-TAH-mehn-teh',
                  english: 'We\'ll resolve this immediately.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "la retroalimentación"?',
                options: ['The compensation', 'The feedback', 'The problem', 'The solution'],
                correctAnswer: 1,
                explanation: 'La retroalimentación means "feedback" - customer comments and suggestions.',
              ),
            ],
          ),
          ContentSection(
            id: 'cultural_sensitivity_etiquette',
            title: 'Cultural Sensitivity and Professional Etiquette',
            content:
                'Important cultural considerations: Tratamos a todos nuestros huéspedes con respeto (We treat all our guests with respect), ¿De dónde es usted? (Where are you from?), Nos encanta aprender sobre su cultura (We love learning about your culture), Por favor, háganos saber si tiene necesidades especiales (Please let us know if you have special needs), Respetamos todas las religiones y tradiciones (We respect all religions and traditions), ¿Habla otro idioma? (Do you speak another language?), Nuestro objetivo es su satisfacción (Our goal is your satisfaction), Aquí encontrará una atmósfera de bienvenida (Here you\'ll find a welcoming atmosphere).',
            vocabulary: [
              'tratar (to treat)',
              'el huésped (guest)',
              'el respeto (respect)',
              'de dónde (where from)',
              'encantar (to love/delight)',
              'aprender (to learn)',
              'la cultura (culture)',
              'la necesidad (need)',
              'especial (special)',
              'respetar (to respect)',
              'la religión (religion)',
              'la tradición (tradition)',
              'el idioma (language)',
              'el objetivo (goal)',
              'la satisfacción (satisfaction)',
              'la atmósfera (atmosphere)',
              'bienvenida (welcoming)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Tratamos a todos nuestros huéspedes con respeto.',
                  pronunciation: 'trah-TAH-mohs ah TOH-dohs NWES-trohs wes-PEH-dehs kohn res-PEH-toh',
                  english: 'We treat all our guests with respect.'),
              ExampleItem(
                  spanish: 'Nos encanta aprender sobre su cultura.',
                  pronunciation: 'nohs en-KAHN-tah ah-prehn-DEHR SOH-breh soo KOOL-too-rah',
                  english: 'We love learning about your culture.'),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'basic_sentence_structure',
        title: 'Basic Sentence Construction',
        description: 'Foundation of Spanish sentence building',
        color: Colors.blue,
        icon: Icons.edit_note,
        sections: [
          ContentSection(
            id: 'simple_sentences',
            title: 'Simple Sentence Patterns',
            content:
                'Basic sentence structure in Spanish follows Subject-Verb-Object (SVO) pattern. Essential patterns: Yo trabajo en el hotel (I work in the hotel), Nosotros atendemos a los huéspedes (We serve the guests), Ellas hablan español (They speak Spanish), El cliente está satisfecho (The client is satisfied), La recepción abre a las 6 am (The reception opens at 6 am), Yo preparo las habitaciones cada mañana (I prepare the rooms every morning), Los empleados son profesionales (The employees are professionals).',
            vocabulary: [
              'el sujeto (subject)',
              'el verbo (verb)',
              'el objeto (object)',
              'la oración (sentence)',
              'simple (simple)',
              'trabajar (to work)',
              'atender (to serve)',
              'hablar (to speak)',
              'estar (to be - location/condition)',
              'ser (to be - identity)',
              'abrir (to open)',
              'preparar (to prepare)',
              'profesional (professional)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Yo trabajo en el hotel.',
                  pronunciation: 'yoh trah-BAH-hoh en el oh-TEL',
                  english: 'I work in the hotel.'),
              ExampleItem(
                  spanish: 'Nosotros atendemos a los huéspedes.',
                  pronunciation: 'noh-SOH-trohs ah-tehn-DEH-mohs ah lohs wes-PEH-dehs',
                  english: 'We serve the guests.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is the basic Spanish sentence pattern?',
                options: ['Subject-Object-Verb', 'Subject-Verb-Object', 'Verb-Subject-Object', 'Object-Verb-Subject'],
                correctAnswer: 1,
                explanation: 'Spanish follows Subject-Verb-Object (SVO) pattern, similar to English.',
              ),
            ],
          ),
          ContentSection(
            id: 'compound_sentences',
            title: 'Compound Sentences and Connectors',
            content:
                'Connecting ideas using conjunctions: El hotel es hermoso y limpio (The hotel is beautiful and clean), Tenemos piscina pero el gimnasio está en mantenimiento (We have a pool but the gym is under maintenance), Puedes desayunar en tu habitación o en el comedor (You can eat breakfast in your room or in the dining room), Trabajamos todo el día porque queremos ofrecer el mejor servicio (We work all day because we want to offer the best service), El gerente llegó temprano entonces todo está listo (The manager arrived early so everything is ready), Aunque llueva, los tours funcionan normalmente (Although it rains, tours run normally).',
            vocabulary: [
              'y (and)',
              'pero (but)',
              'o (or)',
              'porque (because)',
              'entonces (so/therefore)',
              'aunque (although)',
              'hermoso (beautiful)',
              'limpio (clean)',
              'el mantenimiento (maintenance)',
              'desayunar (to have breakfast)',
              'el comedor (dining room)',
              'el gerente (manager)',
              'llover (to rain)',
              'funcionar (to work/function)',
              'normalmente (normally)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El hotel es hermoso y limpio.',
                  pronunciation: 'el oh-TEL es ehr-MOH-soh ee LEEN-pee-oh',
                  english: 'The hotel is beautiful and clean.'),
              ExampleItem(
                  spanish: 'Trabajamos todo el día porque queremos ofrecer el mejor servicio.',
                  pronunciation: 'trah-bah-HAH-mohs TOH-doh el DEE-ah POHR-keh keh-REH-mohs oh-freh-SEHR el meh-HOR sehr-VEE-see-oh',
                  english: 'We work all day because we want to offer the best service.'),
            ],
            practice: [
              PracticeItem(
                question: 'Which word means "but" in Spanish?',
                options: ['y', 'pero', 'o', 'porque'],
                correctAnswer: 1,
                explanation: 'Pero means "but" - used to contrast two ideas.',
              ),
            ],
          ),
          ContentSection(
            id: 'question_formation',
            title: 'Forming Questions and Inquiries',
            content:
                'Question patterns are essential for customer service. Intonation questions: ¿Necesita ayuda? (Do you need help?), ¿Habla inglés? (Do you speak English?). Question words: ¿Qué? (What?), ¿Cuál? (Which?), ¿Quién? (Who?), ¿Dónde? (Where?), ¿Cuándo? (When?), ¿Cuánto? (How much?), ¿Por qué? (Why?), ¿Cómo? (How?). Examples: ¿Cuál es su nombre? (What is your name?), ¿Dónde desea cenar? (Where do you want to dine?), ¿Cuándo planea visitar la playa? (When are you planning to visit the beach?), ¿Por qué prefiere esta habitación? (Why do you prefer this room?), ¿Cómo puedo ayudarle? (How can I help you?).',
            vocabulary: [
              '¿Qué? (What?)',
              '¿Cuál? (Which?)',
              '¿Quién? (Who?)',
              '¿Dónde? (Where?)',
              '¿Cuándo? (When?)',
              '¿Cuánto? (How much?)',
              '¿Por qué? (Why?)',
              '¿Cómo? (How?)',
              'la pregunta (question)',
              'responder (to answer)',
              'aclarar (to clarify)',
              'confirmar (to confirm)',
              'la información (information)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Cuál es su nombre?',
                  pronunciation: 'kwal es soo NOHM-breh',
                  english: 'What is your name?'),
              ExampleItem(
                  spanish: '¿Dónde desea cenar?',
                  pronunciation: 'DOHN-deh deh-SEH-ah seh-NAR',
                  english: 'Where do you want to dine?'),
            ],
            practice: [
              PracticeItem(
                question: 'What question word means "When?" in Spanish?',
                options: ['¿Dónde?', '¿Cuándo?', '¿Cómo?', '¿Cuánto?'],
                correctAnswer: 1,
                explanation: '¿Cuándo? means "When?" - used to ask about time.',
              ),
              PracticeItem(
                question: 'How do you ask "How much?" in Spanish?',
                options: ['¿Cuál?', '¿Cómo?', '¿Cuánto?', '¿Qué?'],
                correctAnswer: 2,
                explanation: '¿Cuánto? means "How much?" - used for quantities and prices.',
              ),
            ],
          ),
          ContentSection(
            id: 'verb_tenses',
            title: 'Essential Verb Tenses for Tourism',
            content:
                'Present tense for current situations: Trabajo en recepción (I work at reception), Los huéspedes llegan por la tarde (The guests arrive in the afternoon). Past tense for completed actions: Ayer recibimos 50 huéspedes (Yesterday we received 50 guests), El cliente ya pagó la cuenta (The client already paid the bill). Future tense for upcoming events: Mañana tendremos un evento especial (Tomorrow we\'ll have a special event), Su habitación estará lista en una hora (Your room will be ready in an hour). Conditional for possibilities: Si llueve, cancelaremos el tour (If it rains, we\'ll cancel the tour), Podría acompañarle al restaurante (I could accompany you to the restaurant).',
            vocabulary: [
              'el presente (present)',
              'el pasado (past)',
              'el futuro (future)',
              'el condicional (conditional)',
              'ayer (yesterday)',
              'hoy (today)',
              'mañana (tomorrow)',
              'recibir (to receive)',
              'pagar (to pay)',
              'tener (to have)',
              'estar listo (to be ready)',
              'cancelar (to cancel)',
              'acompañar (to accompany)',
              'llover (to rain)',
              'la hora (hour)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Trabajo en recepción.',
                  pronunciation: 'trah-BAH-hoh en reh-sehp-see-OHN',
                  english: 'I work at reception.'),
              ExampleItem(
                  spanish: 'Ayer recibimos 50 huéspedes.',
                  pronunciation: 'ah-YER reh-see-BEE-mohs sehn-tah wes-PEH-dehs',
                  english: 'Yesterday we received 50 guests.'),
            ],
            practice: [
              PracticeItem(
                question: 'Which time word means "yesterday"?',
                options: ['hoy', 'ayer', 'mañana', 'ahora'],
                correctAnswer: 1,
                explanation: 'Ayer means "yesterday" - used with past tense verbs.',
              ),
            ],
          ),
          ContentSection(
            id: 'negation_and_emphasis',
            title: 'Negation and Emphasis Patterns',
            content:
                'Expressing negation: No tenemos esa habitación disponible (We don\'t have that room available), No es posible cambiar la reservación (It\'s not possible to change the reservation), Nunca hemos tenido problemas con ese proveedor (We\'ve never had problems with that provider), Tampoco podemos reembolsar después de 24 horas (We can\'t also refund after 24 hours), Ni siquiera hemos comenzado (We haven\'t even started). Expressing emphasis: Realmente apreciamos su negocio (We really appreciate your business), Definitivamente es la mejor opción (It\'s definitely the best option), Absolutamente, lo haremos ahora mismo (Absolutely, we\'ll do it right now), Bastante importante es reservar con anticipación (It\'s quite important to book in advance).',
            vocabulary: [
              'no (not)',
              'nunca (never)',
              'tampoco (neither/not either)',
              'ni siquiera (not even)',
              'disponible (available)',
              'posible (possible)',
              'el problema (problem)',
              'el proveedor (provider)',
              'reembolsar (to refund)',
              'comenzar (to begin)',
              'realmente (really)',
              'apreciar (to appreciate)',
              'definitivamente (definitely)',
              'absolutamente (absolutely)',
              'bastante (quite)',
              'importante (important)',
              'reservar (to reserve)',
              'anticipación (advance)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'No tenemos esa habitación disponible.',
                  pronunciation: 'noh teh-NEH-mohs EH-sah ah-bee-tah-see-OHN dees-poh-NEE-bleh',
                  english: 'We don\'t have that room available.'),
              ExampleItem(
                  spanish: 'Realmente apreciamos su negocio.',
                  pronunciation: 'reh-ahl-MEHN-teh ah-preh-see-AH-mohs soo neh-GOH-see-oh',
                  english: 'We really appreciate your business.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "nunca" mean?',
                options: ['Always', 'Never', 'Sometimes', 'Often'],
                correctAnswer: 1,
                explanation: 'Nunca means "never" - used for strong negation.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'tourism_destinations_attractions',
        title: 'Tourism Destinations and Attractions',
        description: 'Describing local attractions and travel information',
        color: Colors.orange,
        icon: Icons.location_on,
        sections: [
          ContentSection(
            id: 'describing_attractions',
            title: 'Describing Popular Attractions',
            content:
                'Key phrases for promoting destinations: Este es uno de nuestros sitios más populares (This is one of our most popular sites), La playa tiene arena blanca y agua cristalina (The beach has white sand and crystal-clear water), El centro histórico está lleno de arquitectura colonial (The historic center is full of colonial architecture), El templo antiguo fue construido hace 500 años (The ancient temple was built 500 years ago), La cascada es espectacular, especialmente en la estación lluviosa (The waterfall is spectacular, especially during the rainy season), El mercado local ofrece artesanías tradicionales (The local market offers traditional crafts), Las montañas ofrecen vistas panorámicas increíbles (The mountains offer incredible panoramic views).',
            vocabulary: [
              'el sitio (site)',
              'popular (popular)',
              'la playa (beach)',
              'la arena (sand)',
              'blanca (white)',
              'el agua (water)',
              'cristalina (crystal-clear)',
              'el centro (center)',
              'histórico (historic)',
              'lleno (full)',
              'la arquitectura (architecture)',
              'colonial (colonial)',
              'el templo (temple)',
              'antiguo (ancient)',
              'construido (built)',
              'la cascada (waterfall)',
              'espectacular (spectacular)',
              'especialmente (especially)',
              'la estación (season)',
              'lluviosa (rainy)',
              'el mercado (market)',
              'local (local)',
              'la artesanía (craft)',
              'tradicional (traditional)',
              'la montaña (mountain)',
              'panorámico (panoramic)',
              'increíble (incredible)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Este es uno de nuestros sitios más populares.',
                  pronunciation: 'ES-teh es OO-noh deh NWES-trohs SEE-tee-ohs mahs poh-POO-lah-rehs',
                  english: 'This is one of our most popular sites.'),
              ExampleItem(
                  spanish: 'La playa tiene arena blanca y agua cristalina.',
                  pronunciation: 'lah PLAH-yah tee-EH-neh ah-REH-nah BLAHN-kah ee AH-gwah krees-tah-LEE-nah',
                  english: 'The beach has white sand and crystal-clear water.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "la cascada"?',
                options: ['The beach', 'The mountain', 'The waterfall', 'The market'],
                correctAnswer: 2,
                explanation: 'La cascada means "the waterfall" - a natural water attraction.',
              ),
            ],
          ),
          ContentSection(
            id: 'tour_and_activity_recommendations',
            title: 'Tour and Activity Recommendations',
            content:
                'Suggesting experiences: Recomendamos el tour de la ciudad que dura 4 horas (We recommend the city tour which lasts 4 hours), El tour de la naturaleza es ideal para familias con niños (The nature tour is ideal for families with children), Ofrecemos buceo para principiantes y expertos (We offer diving for beginners and experts), El kayaking es una actividad emocionante (Kayaking is an exciting activity), Tenemos visitas guiadas al museo arqueológico (We have guided tours to the archaeological museum), El tour nocturno muestra la vida nocturna de la ciudad (The night tour shows the city\'s nightlife), ¿Cuál es su nivel de experiencia? (What is your experience level?), ¿Prefiere actividades relajantes o de aventura? (Do you prefer relaxing or adventure activities?).',
            vocabulary: [
              'recomendar (to recommend)',
              'el tour (tour)',
              'la ciudad (city)',
              'durar (to last)',
              'la hora (hour)',
              'la naturaleza (nature)',
              'ideal (ideal)',
              'la familia (family)',
              'el niño (child)',
              'ofrecer (to offer)',
              'el buceo (diving)',
              'el principiante (beginner)',
              'experto (expert)',
              'el kayaking (kayaking)',
              'emocionante (exciting)',
              'la visita (visit)',
              'guiado (guided)',
              'el museo (museum)',
              'arqueológico (archaeological)',
              'nocturno (night)',
              'la vida nocturna (nightlife)',
              'el nivel (level)',
              'la experiencia (experience)',
              'preferir (to prefer)',
              'relajante (relaxing)',
              'la aventura (adventure)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Recomendamos el tour de la ciudad que dura 4 horas.',
                  pronunciation: 'reh-koh-mehn-DAH-mohs el toor deh lah see-oo-DAHD keh DOO-rah kwah-troh OH-rahs',
                  english: 'We recommend the city tour which lasts 4 hours.'),
              ExampleItem(
                  spanish: '¿Prefiere actividades relajantes o de aventura?',
                  pronunciation: 'preh-fee-EH-reh ahk-tee-vee-DAH-dehs reh-lah-HAHN-tehs oh deh ah-vehn-TOO-rah',
                  english: 'Do you prefer relaxing or adventure activities?'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "el buceo"?',
                options: ['Kayaking', 'Diving', 'Hiking', 'Swimming'],
                correctAnswer: 1,
                explanation: 'El buceo means "diving" - underwater activity with equipment.',
              ),
            ],
          ),
          ContentSection(
            id: 'travel_logistics_information',
            title: 'Travel Logistics and Transportation',
            content:
                'Important travel information: El aeropuerto está a 20 kilómetros de aquí (The airport is 20 kilometers from here), Ofrecemos servicio de traslado desde el aeropuerto (We offer airport transfer service), Los autobuses locales son económicos y confiables (Local buses are economical and reliable), Puede alquilar un auto en nuestro mostrador (You can rent a car at our counter), El transporte público opera desde las 6 am hasta las 11 pm (Public transportation operates from 6 am to 11 pm), Necesitará un pasaporte válido para entrar al país (You\'ll need a valid passport to enter the country), La moneda local es el dólar/peso (The local currency is the dollar/peso), Los cajeros automáticos están disponibles 24/7 (ATMs are available 24/7).',
            vocabulary: [
              'el aeropuerto (airport)',
              'kilómetro (kilometer)',
              'ofrecer (to offer)',
              'el traslado (transfer)',
              'el autobús (bus)',
              'local (local)',
              'económico (economical)',
              'confiable (reliable)',
              'alquilar (to rent)',
              'el auto (car)',
              'el mostrador (counter)',
              'el transporte (transportation)',
              'público (public)',
              'operar (to operate)',
              'el pasaporte (passport)',
              'válido (valid)',
              'entrar (to enter)',
              'el país (country)',
              'la moneda (currency)',
              'el cajero automático (ATM)',
              'disponible (available)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El aeropuerto está a 20 kilómetros de aquí.',
                  pronunciation: 'el ah-ehr-oh-PWEHR-toh es-TAH ah VEHN-teh kee-LOH-meh-trohs deh ah-KEE',
                  english: 'The airport is 20 kilometers from here.'),
              ExampleItem(
                  spanish: 'Ofrecemos servicio de traslado desde el aeropuerto.',
                  pronunciation: 'oh-freh-SEH-mohs sehr-VEE-see-oh deh trahs-LAH-doh DES-deh el ah-ehr-oh-PWEHR-toh',
                  english: 'We offer airport transfer service.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "el cajero automático"?',
                options: ['The cashier', 'The ATM', 'The counter', 'The bank'],
                correctAnswer: 1,
                explanation: 'El cajero automático means "the ATM" - machine for withdrawing cash.',
              ),
            ],
          ),
          ContentSection(
            id: 'weather_climate_seasons',
            title: 'Weather, Climate and Seasonal Information',
            content:
                'Climate-related communication: La estación de lluvias es de junio a octubre (The rainy season is from June to October), El clima es tropical y húmedo durante el verano (The climate is tropical and humid during summer), Hace mucho calor, así que recomendamos protector solar (It\'s very hot, so we recommend sunscreen), En invierno, las temperaturas son más moderadas (In winter, temperatures are more moderate), Hay probabilidad de huracanes en otoño (There\'s a hurricane probability in fall), El mejor clima es en primavera (The best climate is in spring), Prepárese para cambios de clima repentinos (Prepare yourself for sudden climate changes), Los pronósticos de lluvia para mañana son altos (Tomorrow\'s rain forecasts are high).',
            vocabulary: [
              'la estación (season)',
              'las lluvias (rains)',
              'el clima (climate)',
              'tropical (tropical)',
              'húmedo (humid)',
              'durante (during)',
              'el verano (summer)',
              'hacer calor (to be hot)',
              'el protector solar (sunscreen)',
              'el invierno (winter)',
              'la temperatura (temperature)',
              'moderado (moderate)',
              'la probabilidad (probability)',
              'el huracán (hurricane)',
              'el otoño (fall)',
              'primavera (spring)',
              'repentino (sudden)',
              'el cambio (change)',
              'el pronóstico (forecast)',
              'la lluvia (rain)',
              'alto (high)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'La estación de lluvias es de junio a octubre.',
                  pronunciation: 'lah es-tah-see-OHN deh YOO-vee-ahs es deh HOO-nee-oh ah ohk-TOO-breh',
                  english: 'The rainy season is from June to October.'),
              ExampleItem(
                  spanish: 'Hace mucho calor, así que recomendamos protector solar.',
                  pronunciation: 'AH-seh MOO-choh kah-LOR, ah-SEE keh reh-koh-mehn-DAH-mohs proh-tehk-TOR soh-LAR',
                  english: 'It\'s very hot, so we recommend sunscreen.'),
              ExampleItem(
                  spanish: 'El mejor clima es en primavera.',
                  pronunciation: 'el meh-HOR KLEE-mah es en pree-mah-VEH-rah',
                  english: 'The best climate is in spring.'),
            ],
            practice: [
              PracticeItem(
                question: 'Which season is "la primavera"?',
                options: ['Summer', 'Spring', 'Winter', 'Fall'],
                correctAnswer: 1,
                explanation: 'La primavera means "spring" - the season between winter and summer.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'emergency_situations',
        title: 'Emergency Situations and Safety',
        description: 'Critical phrases for emergency response',
        color: Colors.red,
        icon: Icons.warning,
        sections: [
          ContentSection(
            id: 'emergency_procedures',
            title: 'Emergency Procedures and Protocols',
            content:
                'Critical emergency communication: ¡Es una emergencia! (It\'s an emergency!), ¿Necesita ayuda médica? (Do you need medical help?), Llamaré a la ambulancia inmediatamente (I will call the ambulance immediately), ¿Tiene alguna alergia o condición médica? (Do you have any allergies or medical conditions?), El desfibrilador está en la pared (The defibrillator is on the wall), Evacuaremos el edificio siguiendo las señales de salida (We will evacuate the building following the exit signs), El personal de seguridad llegará en pocos minutos (Security personnel will arrive in a few minutes), Manténgase en un lugar seguro (Stay in a safe place), No se preocupe, estamos aquí para ayudar (Don\'t worry, we\'re here to help).',
            vocabulary: [
              'la emergencia (emergency)',
              'la ayuda (help)',
              'médica (medical)',
              'llamar (to call)',
              'la ambulancia (ambulance)',
              'inmediatamente (immediately)',
              'la alergia (allergy)',
              'la condición (condition)',
              'el desfibrilador (defibrillator)',
              'la pared (wall)',
              'evacuarse (to evacuate)',
              'el edificio (building)',
              'siguiendo (following)',
              'la señal (sign)',
              'la salida (exit)',
              'el personal (personnel)',
              'la seguridad (security)',
              'llegar (to arrive)',
              'el minuto (minute)',
              'mantenerse (to stay)',
              'seguro (safe)',
              'el lugar (place)',
              'preocuparse (to worry)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¡Es una emergencia!',
                  pronunciation: 'es OO-nah eh-mehr-HEHN-see-ah',
                  english: 'It\'s an emergency!'),
              ExampleItem(
                  spanish: 'Llamaré a la ambulancia inmediatamente.',
                  pronunciation: 'yah-mah-REH ah lah ahm-boo-LAHN-see-ah een-meh-dee-ah-TAH-mehn-teh',
                  english: 'I will call the ambulance immediately.'),
              ExampleItem(
                  spanish: '¿Tiene alguna alergia o condición médica?',
                  pronunciation: 'tee-EH-neh ahl-GOO-nah ah-LEHR-hee-ah oh kohn-dee-see-OHN MEH-dee-kah',
                  english: 'Do you have any allergies or medical conditions?'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "la salida"?',
                options: ['The entrance', 'The exit', 'The sign', 'The building'],
                correctAnswer: 1,
                explanation: 'La salida means "the exit" - important in emergencies for evacuation.',
              ),
            ],
          ),
          ContentSection(
            id: 'safety_warnings',
            title: 'Safety Warnings and Precautions',
            content:
                'Important safety messages: Tenga cuidado con las escaleras (Be careful with the stairs), No deje sus pertenencias sin supervisión (Don\'t leave your belongings unattended), Las puertas se cierran automáticamente (The doors close automatically), No toque los equipos sin autorización (Don\'t touch equipment without authorization), La piscina tiene una profundidad de 2 metros (The pool has a depth of 2 meters), Se requiere supervisión para menores de 18 años (Supervision is required for minors under 18), Advierte a nuestro personal si nota algo sospechoso (Alert our staff if you notice anything suspicious), Esta área está restringida al personal autorizado (This area is restricted to authorized personnel), Cuidado con los escalones mojados (Be careful with wet steps), Mantenga distancia del ascensor durante el cierre (Keep distance from the elevator during closing).',
            vocabulary: [
              'tener cuidado (to be careful)',
              'la escalera (stairs)',
              'dejar (to leave)',
              'la pertenencia (belonging)',
              'sin (without)',
              'supervisión (supervision)',
              'la puerta (door)',
              'cerrarse (to close)',
              'automáticamente (automatically)',
              'tocar (to touch)',
              'el equipo (equipment)',
              'autorización (authorization)',
              'la piscina (pool)',
              'la profundidad (depth)',
              'metro (meter)',
              'requerirse (to be required)',
              'el menor (minor)',
              'advertir (to alert)',
              'notar (to notice)',
              'sospechoso (suspicious)',
              'restringido (restricted)',
              'autorizado (authorized)',
              'el personal (staff)',
              'mojado (wet)',
              'el escalón (step)',
              'el ascensor (elevator)',
              'la distancia (distance)',
              'el cierre (closing)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Tenga cuidado con las escaleras.',
                  pronunciation: 'TEHN-gah koo-ee-DAH-doh kohn lahs es-kah-LEH-rahs',
                  english: 'Be careful with the stairs.'),
              ExampleItem(
                  spanish: 'La piscina tiene una profundidad de 2 metros.',
                  pronunciation: 'lah PEES-see-nah tee-EH-neh OO-nah proh-foon-dee-DAHD deh dohs MEH-trohs',
                  english: 'The pool has a depth of 2 meters.'),
              ExampleItem(
                  spanish: 'No deje sus pertenencias sin supervisión.',
                  pronunciation: 'noh DEH-heh soos per-teh-NEN-see-ahs seen soo-per-vee-see-OHN',
                  english: 'Don\'t leave your belongings unattended.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "mojado" mean?',
                options: ['Dry', 'Wet', 'Hot', 'Cold'],
                correctAnswer: 1,
                explanation: 'Mojado means "wet" - important safety word for slippery surfaces.',
              ),
            ],
          ),
          ContentSection(
            id: 'incident_reporting',
            title: 'Incident Reporting and Documentation',
            content:
                'Documenting incidents professionally: Necesitamos hacer un reporte del incidente (We need to file an incident report), ¿Puede describir lo que sucedió? (Can you describe what happened?), Tomaremos fotografías como evidencia (We will take photographs as evidence), Necesitaremos los datos de su seguro (We\'ll need your insurance information), ¿Hay testigos del accidente? (Were there any witnesses to the accident?), Aquí está el número de referencia del reporte (Here\'s the report reference number), Le enviaremos una copia del reporte (We\'ll send you a copy of the report), ¿Necesita atención médica después del incidente? (Do you need medical attention after the incident?).',
            vocabulary: [
              'el reporte (report)',
              'el incidente (incident)',
              'describir (to describe)',
              'suceder (to happen)',
              'la fotografía (photograph)',
              'la evidencia (evidence)',
              'los datos (data)',
              'el seguro (insurance)',
              'el testigo (witness)',
              'el accidente (accident)',
              'el número (number)',
              'referencia (reference)',
              'enviar (to send)',
              'la copia (copy)',
              'atención (attention)',
              'médica (medical)',
              'después (after)',
              'necesitar (to need)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Necesitamos hacer un reporte del incidente.',
                  pronunciation: 'neh-seh-see-TAH-mohs ah-SEHR oon reh-POR-teh del een-see-DEN-teh',
                  english: 'We need to file an incident report.'),
              ExampleItem(
                  spanish: '¿Puede describir lo que sucedió?',
                  pronunciation: 'PWEH-deh des-kree-BEER loh keh soo-seh-DEE-oh',
                  english: 'Can you describe what happened?'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "el testigo"?',
                options: ['The test', 'The witness', 'The victim', 'The report'],
                correctAnswer: 1,
                explanation: 'El testigo means "the witness" - someone who saw what happened.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'food_beverage_terminology',
        title: 'Food and Beverage Terminology',
        description: 'Culinary vocabulary and menu descriptions',
        color: Colors.amber,
        icon: Icons.restaurant,
        sections: [
          ContentSection(
            id: 'menu_items_descriptions',
            title: 'Common Menu Items and Descriptions',
            content:
                'Essential food vocabulary: Las ensaladas frescas se preparan diariamente (Fresh salads are prepared daily), El pescado a la parrilla está acompañado de verduras (Grilled fish comes with vegetables), El carne de res es de la mejor calidad (The beef is of the highest quality), Las pastas italianas son hechas a mano (Italian pastas are handmade), El postre del día es flan con caramelo (Today\'s dessert is flan with caramel), Las bebidas incluyen vino, cerveza y refrescos (Drinks include wine, beer, and soft drinks), Ofrecemos café espresso y capuchino (We offer espresso and cappuccino), ¿Desea agua con o sin gas? (Do you want water with or without carbonation?).',
            vocabulary: [
              'la ensalada (salad)',
              'fresco (fresh)',
              'preparar (to prepare)',
              'diariamente (daily)',
              'el pescado (fish)',
              'a la parrilla (grilled)',
              'acompañado (accompanied)',
              'la verdura (vegetable)',
              'la carne (meat)',
              'de res (beef)',
              'la calidad (quality)',
              'la pasta (pasta)',
              'italiana (Italian)',
              'hecho a mano (handmade)',
              'el postre (dessert)',
              'el flan (flan)',
              'el caramelo (caramel)',
              'la bebida (drink)',
              'el vino (wine)',
              'la cerveza (beer)',
              'el refresco (soft drink)',
              'el café (coffee)',
              'espresso (espresso)',
              'capuchino (cappuccino)',
              'el agua (water)',
              'con gas (carbonated)',
              'sin gas (non-carbonated)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El pescado a la parrilla está acompañado de verduras.',
                  pronunciation: 'el pes-KAH-doh ah lah pah-REE-yah es-TAH ah-kohm-pah-NYAH-doh deh ver-DOO-rahs',
                  english: 'Grilled fish comes with vegetables.'),
              ExampleItem(
                  spanish: 'Las pastas italianas son hechas a mano.',
                  pronunciation: 'lahs PAHS-tahs ee-tah-lee-AH-nahs sohn EH-chahs ah MAH-noh',
                  english: 'Italian pastas are handmade.'),
              ExampleItem(
                  spanish: '¿Desea agua con o sin gas?',
                  pronunciation: 'deh-SEH-ah AH-gwah kohn oh seen gahs',
                  english: 'Do you want water with or without carbonation?'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "a la parrilla" mean?',
                options: ['Fried', 'Grilled', 'Boiled', 'Baked'],
                correctAnswer: 1,
                explanation: 'A la parrilla means "grilled" - cooked on a grill or griddle.',
              ),
            ],
          ),
          ContentSection(
            id: 'dietary_restrictions',
            title: 'Dietary Restrictions and Special Requests',
            content:
                'Accommodating dietary needs: ¿Tiene alguna alergia alimentaria? (Do you have any food allergies?), Podemos preparar comidas vegetarianas (We can prepare vegetarian meals), Ofrecemos opciones veganas sin productos de origen animal (We offer vegan options with no animal products), Nuestros platos sin gluten son deliciosos (Our gluten-free dishes are delicious), Podemos modificar cualquier plato según sus preferencias (We can modify any dish according to your preferences), No utilizamos cacahuates en este plato (We don\'t use peanuts in this dish), El pollo está libre de conservantes (The chicken is free of preservatives), ¿Necesita una comida baja en sodio? (Do you need a low-sodium meal?), Podemos preparar comida sin lácteos (We can prepare meals without dairy), La comida sin azúcar es también disponible (Sugar-free food is also available).',
            vocabulary: [
              'la alergia (allergy)',
              'alimentaria (food)',
              'vegetariana (vegetarian)',
              'vegana (vegan)',
              'el producto (product)',
              'origen animal (animal origin)',
              'sin gluten (gluten-free)',
              'delicioso (delicious)',
              'modificar (to modify)',
              'cualquier (any)',
              'según (according to)',
              'la preferencia (preference)',
              'utilizar (to use)',
              'el cacahuate (peanut)',
              'libre (free)',
              'el conservante (preservative)',
              'el pollo (chicken)',
              'bajo (low)',
              'sodio (sodium)',
              'la comida (meal)',
              'la necesidad (need)',
              'los lácteos (dairy)',
              'el azúcar (sugar)',
              'disponible (available)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Tiene alguna alergia alimentaria?',
                  pronunciation: 'tee-EH-neh ahl-GOO-nah ah-LEHR-hee-ah ah-lee-mehn-tah-ree-ah',
                  english: 'Do you have any food allergies?'),
              ExampleItem(
                  spanish: 'Podemos preparar comidas vegetarianas.',
                  pronunciation: 'poh-DEH-mohs preh-pah-RAR koh-MEE-dahs veh-heh-tah-ree-AH-nahs',
                  english: 'We can prepare vegetarian meals.'),
              ExampleItem(
                  spanish: 'Podemos modificar cualquier plato según sus preferencias.',
                  pronunciation: 'poh-DEH-mohs moh-dee-fee-KAR kwal-kee-EHR PLAH-toh seh-GOON soos preh-feh-REN-see-ahs',
                  english: 'We can modify any dish according to your preferences.'),
            ],
            practice: [
              PracticeItem(
                question: 'What is "sin gluten"?',
                options: ['Without sugar', 'Gluten-free', 'Without salt', 'Dairy-free'],
                correctAnswer: 1,
                explanation: 'Sin gluten means "gluten-free" - important for people with celiac disease.',
              ),
              PracticeItem(
                question: 'What are "los lácteos"?',
                options: ['Vegetables', 'Fruits', 'Dairy products', 'Meats'],
                correctAnswer: 2,
                explanation: 'Los lácteos means "dairy products" - milk, cheese, yogurt, etc.',
              ),
            ],
          ),
          ContentSection(
            id: 'cooking_methods_presentations',
            title: 'Cooking Methods and Food Presentation',
            content:
                'Describing food preparation: El pollo está al horno (The chicken is baked), El arroz está al vapor (The rice is steamed), La carne está frita en aceite de oliva (The meat is fried in olive oil), Los vegetales están salteados (The vegetables are sautéed), El plato está decorado con hierbas aromáticas (The dish is decorated with aromatic herbs), Las presentaciones son hechas por nuestro chef experto (Presentations are made by our expert chef), La comida se sirve en platos tibios (The food is served on warm plates), Ofrecemos platos pequeños, medianos y grandes (We offer small, medium, and large plates).',
            vocabulary: [
              'al horno (baked)',
              'al vapor (steamed)',
              'frito (fried)',
              'el aceite (oil)',
              'de oliva (olive)',
              'salteado (sautéed)',
              'decorado (decorated)',
              'la hierba (herb)',
              'aromática (aromatic)',
              'la presentación (presentation)',
              'hecho (made)',
              'el chef (chef)',
              'experto (expert)',
              'la comida (food)',
              'servir (to serve)',
              'el plato (plate)',
              'tibio (warm)',
              'ofrecer (to offer)',
              'pequeño (small)',
              'mediano (medium)',
              'grande (large)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El pollo está al horno.',
                  pronunciation: 'el POH-yoh es-TAH ahl OR-noh',
                  english: 'The chicken is baked.'),
              ExampleItem(
                  spanish: 'La carne está frita en aceite de oliva.',
                  pronunciation: 'lah KAR-neh es-TAH FREE-tah en ah-SAY-teh deh oh-LEE-vah',
                  english: 'The meat is fried in olive oil.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "al vapor" mean?',
                options: ['Grilled', 'Baked', 'Steamed', 'Fried'],
                correctAnswer: 2,
                explanation: 'Al vapor means "steamed" - cooked with steam, a healthy cooking method.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'communication_techniques',
        title: 'Professional Communication Techniques',
        description: 'Advanced customer interaction skills',
        color: Colors.purple,
        icon: Icons.chat,
        sections: [
          ContentSection(
            id: 'active_listening',
            title: 'Active Listening and Empathy',
            content:
                'Building strong communication: Entiendo perfectamente lo que dice (I perfectly understand what you\'re saying), Ese es un punto muy válido (That\'s a very valid point), Déjeme resumir para asegurar que entiendo bien (Let me summarize to make sure I understand well), Veo por qué eso es importante para usted (I see why that\'s important to you), Sus comentarios son muy valiosos (Your comments are very valuable), Apreciamos su perspectiva (We appreciate your perspective), Eso tiene sentido (That makes sense), ¿Puedo hacer algo más para clarificar? (Can I do anything else to clarify?).',
            vocabulary: [
              'entender (to understand)',
              'perfectamente (perfectly)',
              'el punto (point)',
              'válido (valid)',
              'resumir (to summarize)',
              'asegurar (to ensure)',
              'importante (important)',
              'ver (to see)',
              'por qué (why)',
              'el comentario (comment)',
              'valioso (valuable)',
              'apreciar (to appreciate)',
              'perspectiva (perspective)',
              'tener sentido (to make sense)',
              'clarificar (to clarify)',
              'algo (something)',
              'más (more)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Entiendo perfectamente lo que dice.',
                  pronunciation: 'en-tee-EHN-doh per-fehk-tah-MEHN-teh loh keh DEE-seh',
                  english: 'I perfectly understand what you\'re saying.'),
              ExampleItem(
                  spanish: 'Déjeme resumir para asegurar que entiendo bien.',
                  pronunciation: 'DEH-heh-meh reh-soo-MEER PAH-rah ah-seh-goo-RAR keh en-tee-EHN-doh bee-EHN',
                  english: 'Let me summarize to make sure I understand well.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "valioso" mean?',
                options: ['Valid', 'Valuable', 'Important', 'Clear'],
                correctAnswer: 1,
                explanation: 'Valioso means "valuable" - something of great worth or importance.',
              ),
            ],
          ),
          ContentSection(
            id: 'conflict_resolution',
            title: 'Conflict Resolution Strategies',
            content:
                'Managing difficult situations: Entiendo su frustración (I understand your frustration), Lamento que haya tenido esta experiencia negativa (I\'m sorry you had this negative experience), Vamos a trabajar juntos para resolver esto (Let\'s work together to resolve this), No es culpa suya, es un error nuestro (It\'s not your fault, it\'s our mistake), Tenemos soluciones para este problema (We have solutions for this problem), ¿Qué sería la mejor manera de compensar? (What would be the best way to compensate?), Estoy comprometido a arreglarlo (I\'m committed to fixing it), Sus sugerencias nos ayudan a mejorar (Your suggestions help us improve).',
            vocabulary: [
              'la frustración (frustration)',
              'lamentar (to be sorry)',
              'la experiencia (experience)',
              'negativo (negative)',
              'trabajar (to work)',
              'juntos (together)',
              'resolver (to resolve)',
              'la culpa (fault)',
              'el error (mistake)',
              'la solución (solution)',
              'el problema (problem)',
              'compensar (to compensate)',
              'la manera (way)',
              'mejor (best)',
              'comprometido (committed)',
              'arreglar (to fix)',
              'la sugerencia (suggestion)',
              'mejorar (to improve)',
              'ayudar (to help)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Entiendo su frustración.',
                  pronunciation: 'en-tee-EHN-doh soo fros-trah-see-OHN',
                  english: 'I understand your frustration.'),
              ExampleItem(
                  spanish: 'Vamos a trabajar juntos para resolver esto.',
                  pronunciation: 'VAH-mohs ah trah-bah-HAR HOON-tohs PAH-rah reh-sohl-VER ES-toh',
                  english: 'Let\'s work together to resolve this.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "I\'m sorry" in this context?',
                options: ['Lo siento', 'Lamento', 'Perdón', 'Disculpe'],
                correctAnswer: 1,
                explanation: 'Lamento means "I\'m sorry/I regret" - more formal and empathetic for serious situations.',
              ),
            ],
          ),
          ContentSection(
            id: 'upselling_recommendations',
            title: 'Upselling and Recommendations',
            content:
                'Suggesting upgrades and services: ¿Le gustaría actualizar su habitación? (Would you like to upgrade your room?), Tenemos suites con vistas al océano por un pequeño costo adicional (We have suites with ocean views for a small additional cost), Nuestro restaurante premium ofrece experiencias culinarias excepcionales (Our premium restaurant offers exceptional culinary experiences), El paquete de spa incluye masaje y sauna (The spa package includes massage and sauna), Recomendamos el tour de la ciudad incluido en nuestro paquete especial (We recommend the city tour included in our special package), Estos servicios mejorarán significativamente su estancia (These services will significantly improve your stay), ¿Le interesaría conocer nuestras opciones premium? (Would you be interested in learning about our premium options?).',
            vocabulary: [
              'gustar (to like)',
              'actualizar (to upgrade)',
              'la habitación (room)',
              'la suite (suite)',
              'la vista (view)',
              'el océano (ocean)',
              'el costo (cost)',
              'adicional (additional)',
              'el restaurante (restaurant)',
              'premium (premium)',
              'la experiencia (experience)',
              'culinaria (culinary)',
              'excepcional (exceptional)',
              'el paquete (package)',
              'el spa (spa)',
              'incluir (to include)',
              'el masaje (massage)',
              'la sauna (sauna)',
              'mejorar (to improve)',
              'significativamente (significantly)',
              'la estancia (stay)',
              'interesar (to interest)',
              'conocer (to learn about)',
              'la opción (option)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Le gustaría actualizar su habitación?',
                  pronunciation: 'leh goos-tah-REE-ah ahk-too-ah-lee-ZAR soo ah-bee-tah-see-OHN',
                  english: 'Would you like to upgrade your room?'),
              ExampleItem(
                  spanish: 'Tenemos suites con vistas al océano por un pequeño costo adicional.',
                  pronunciation: 'teh-NEH-mohs SWEE-tehs kohn VEES-tahs ahl oh-SEH-ah-noh pohr oon peh-KEH-nyoh KOS-toh ah-dee-see-oh-NAHL',
                  english: 'We have suites with ocean views for a small additional cost.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "actualizar" mean in hotel context?',
                options: ['To update', 'To upgrade', 'To change', 'To cancel'],
                correctAnswer: 1,
                explanation: 'Actualizar means "to upgrade" - moving to a better room or service level.',
              ),
            ],
          ),
        ],
      ),
    ];
  } 

  // Lesson 6: Review and Practice
  static List<TopicContent> getLesson6Topics() {
    return [
      TopicContent(
        id: 'comprehensive_review',
        title: 'Comprehensive Spanish Review',
        description: 'Consolidating all learned material',
        color: Colors.blueGrey,
        icon: Icons.quiz,
        sections: [
          ContentSection(
            id: 'grammar_vocabulary_review',
            title: 'Grammar and Vocabulary Review',
            content:
                'Review all key concepts: (1) Alphabet and pronunciation, (2) Numbers 0-1000+, (3) Days, months, seasons, (4) Telling time, (5) Gender and articles, (6) Subject pronouns, (7) Ser vs. Estar, (8) Basic verbs, (9) Sentence structure, (10) Negation, (11) Questions, (12) Tourism vocabulary. Practice forming complete sentences using all learned structures.',
            vocabulary: [
              'repasar (to review)',
              'practicar (to practice)',
              'estudiar (to study)',
              'memorizar (to memorize)',
              'aprender (to learn)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Buenos días, tengo una reservación.',
                  pronunciation:
                      'BWEH-nohs DEE-ahs, TEN-goh OO-nah reh-sehr-vah-SYOHN',
                  english: 'Good morning, I have a reservation.'),
              ExampleItem(
                  spanish: '¿A qué hora es el desayuno?',
                  pronunciation: 'ah keh OH-rah ehs el deh-sah-YOO-noh',
                  english: 'At what time is breakfast?'),
            ],
            practice: [
              PracticeItem(
                question: 'Which verb is used for temporary conditions?',
                options: ['Ser', 'Estar', 'Tener', 'Hacer'],
                correctAnswer: 1,
                explanation: 'Estar is used for temporary states, locations, and conditions.',
              ),
              PracticeItem(
                question: 'How do you say "I have" in Spanish?',
                options: ['Yo soy', 'Yo tengo', 'Yo estoy', 'Yo hago'],
                correctAnswer: 1,
                explanation: 'Tengo means "I have" - from the verb tener.',
              ),
            ],
          ),
          ContentSection(
            id: 'pronunciation_practice',
            title: 'Pronunciation Mastery',
            content:
                'Focus on challenging Spanish sounds: The rolled R (perro, carro, ferrocarril), the soft R (pero, caro, para), LL sound (llamar, llegar, llorar), Ñ sound (mañana, español, señor), J/G sounds (trabajo, jardín, general), V/B sounds (vino, beber, vivir), vowel clarity (a, e, i, o, u always sound the same). Practice tongue twisters: "Tres tristes tigres tragaban trigo en un trigal" (Three sad tigers swallowed wheat in a wheat field), "El perro de San Roque no tiene rabo porque Ramón Ramírez se lo ha robado" (San Roque\'s dog has no tail because Ramón Ramírez has stolen it).',
            vocabulary: [
              'la pronunciación (pronunciation)',
              'el sonido (sound)',
              'la letra (letter)',
              'el acento (accent)',
              'la vocal (vowel)',
              'la consonante (consonant)',
              'practicar (to practice)',
              'repetir (to repeat)',
              'el trabalenguas (tongue twister)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'El perro corre rápido.',
                  pronunciation: 'el PEH-rroh KOH-rreh RAH-pee-doh',
                  english: 'The dog runs fast.'),
              ExampleItem(
                  spanish: 'Mañana llega mi señor.',
                  pronunciation: 'mah-NYAH-nah YEH-gah mee seh-NYOR',
                  english: 'Tomorrow my sir arrives.'),
            ],
            practice: [
              PracticeItem(
                question: 'Which letter represents the "ny" sound in English?',
                options: ['N', 'Ñ', 'LL', 'Y'],
                correctAnswer: 1,
                explanation: 'Ñ makes the "ny" sound like in "canyon" - español, mañana.',
              ),
            ],
          ),
          ContentSection(
            id: 'common_mistakes_corrections',
            title: 'Common Mistakes and Corrections',
            content:
                'Avoid these frequent errors: (1) Using "yo soy" for temporary states - WRONG: "Yo soy cansado", CORRECT: "Yo estoy cansado" (I am tired). (2) Forgetting gender agreement - WRONG: "el casa", CORRECT: "la casa". (3) Incorrect question word order - WRONG: "Qué es tu nombre?", CORRECT: "¿Cuál es tu nombre?" (4) Wrong article with professions - WRONG: "Soy un profesor", CORRECT: "Soy profesor". (5) Mixing up "mucho" and "muy" - WRONG: "Muy gracias", CORRECT: "Muchas gracias". (6) Using "tener" instead of "ser" for age - WRONG: "Soy 25 años", CORRECT: "Tengo 25 años". (7) Double negatives confusion - CORRECT: "No tengo nada" (I have nothing).',
            vocabulary: [
              'el error (mistake)',
              'la corrección (correction)',
              'equivocado (wrong)',
              'correcto (correct)',
              'el problema (problem)',
              'la solución (solution)',
              'mejorar (to improve)',
              'evitar (to avoid)',
              'común (common)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Correcto: Estoy cansado.',
                  pronunciation: 'koh-RREHK-toh: es-TOY kahn-SAH-doh',
                  english: 'Correct: I am tired.'),
              ExampleItem(
                  spanish: 'Correcto: Tengo 30 años.',
                  pronunciation: 'koh-RREHK-toh: TEN-goh TRAYN-tah AH-nyohs',
                  english: 'Correct: I am 30 years old.'),
            ],
            practice: [
              PracticeItem(
                question: 'Which is correct for "I am 25 years old"?',
                options: ['Soy 25 años', 'Tengo 25 años', 'Estoy 25 años', 'Hago 25 años'],
                correctAnswer: 1,
                explanation: 'In Spanish, you "have" years, not "are" years - Tengo 25 años.',
              ),
              PracticeItem(
                question: 'Which is correct for "Thank you very much"?',
                options: ['Muy gracias', 'Mucho gracias', 'Muchas gracias', 'Muy muchas gracias'],
                correctAnswer: 2,
                explanation: 'Muchas gracias is correct - "muchas" agrees with "gracias" (feminine plural).',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'real_world_scenarios',
        title: 'Real-World Tourism Scenarios',
        description: 'Practical dialogues and situations',
        color: Colors.green,
        icon: Icons.people,
        sections: [
          ContentSection(
            id: 'airport_arrival',
            title: 'Airport and Arrival Scenarios',
            content:
                'Complete dialogue at airport: Empleado: "Buenos días, bienvenido a nuestro país. ¿Cuál es el propósito de su visita?" (Good morning, welcome to our country. What is the purpose of your visit?) Turista: "Turismo, vengo por dos semanas." (Tourism, I\'m coming for two weeks.) Empleado: "¿Tiene algo que declarar?" (Do you have anything to declare?) Turista: "No, nada que declarar." (No, nothing to declare.) Empleado: "Muy bien, disfrute su estadía." (Very good, enjoy your stay.) At taxi: "¿Cuánto cuesta al centro de la ciudad?" (How much to the city center?) "¿Acepta tarjeta de crédito?" (Do you accept credit cards?)',
            vocabulary: [
              'el aeropuerto (airport)',
              'la llegada (arrival)',
              'el propósito (purpose)',
              'la visita (visit)',
              'declarar (to declare)',
              'nada (nothing)',
              'el equipaje (luggage)',
              'la maleta (suitcase)',
              'el pasaporte (passport)',
              'el taxi (taxi)',
              'el centro (downtown)',
              'costar (to cost)',
              'aceptar (to accept)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Dónde está el reclamo de equipaje?',
                  pronunciation: 'DOHN-deh es-TAH el reh-KLAH-moh deh eh-kee-PAH-heh',
                  english: 'Where is baggage claim?'),
              ExampleItem(
                  spanish: 'Necesito un taxi al hotel.',
                  pronunciation: 'neh-seh-SEE-toh oon TAHK-see ahl oh-TEL',
                  english: 'I need a taxi to the hotel.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "nothing to declare"?',
                options: ['Todo que declarar', 'Nada que declarar', 'Algo que declarar', 'Mucho que declarar'],
                correctAnswer: 1,
                explanation: 'Nada que declarar means "nothing to declare" at customs.',
              ),
            ],
          ),
          ContentSection(
            id: 'hotel_check_in_complete',
            title: 'Complete Hotel Check-In Experience',
            content:
                'Full check-in conversation: Recepcionista: "Buenas tardes, bienvenido al Hotel Paradise. ¿En qué puedo ayudarle?" (Good afternoon, welcome to Hotel Paradise. How can I help you?) Huésped: "Buenas tardes, tengo una reservación a nombre de Smith." (Good afternoon, I have a reservation under Smith.) Recepcionista: "Perfecto, aquí está. Una habitación doble con vista al mar por tres noches, ¿correcto?" (Perfect, here it is. A double room with ocean view for three nights, correct?) Huésped: "Sí, correcto. ¿A qué hora es el desayuno?" (Yes, correct. What time is breakfast?) Recepcionista: "El desayuno es de 6 a 10 de la mañana en el restaurante del segundo piso. Aquí tiene su tarjeta llave, habitación 405." (Breakfast is from 6 to 10 in the morning at the second floor restaurant. Here is your key card, room 405.)',
            vocabulary: [
              'la recepción (reception)',
              'el recepcionista (receptionist)',
              'el huésped (guest)',
              'la reservación (reservation)',
              'a nombre de (under the name of)',
              'la habitación doble (double room)',
              'la vista (view)',
              'el mar (sea/ocean)',
              'la noche (night)',
              'correcto (correct)',
              'la tarjeta llave (key card)',
              'el piso (floor)',
              'el restaurante (restaurant)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Tengo una reservación a nombre de García.',
                  pronunciation: 'TEN-goh OO-nah reh-sehr-vah-SYOHN ah NOHM-breh deh gar-SEE-ah',
                  english: 'I have a reservation under García.'),
              ExampleItem(
                  spanish: '¿Dónde está el ascensor?',
                  pronunciation: 'DOHN-deh es-TAH el ah-sen-SOR',
                  english: 'Where is the elevator?'),
            ],
          ),
          ContentSection(
            id: 'restaurant_ordering',
            title: 'Restaurant Ordering Complete Dialogue',
            content:
                'Full restaurant experience: Mesero: "Buenas noches, ¿tienen reservación?" (Good evening, do you have a reservation?) Cliente: "No, somos dos personas." (No, we are two people.) Mesero: "Perfecto, síganme por favor. Aquí está el menú. ¿Desean algo de beber primero?" (Perfect, follow me please. Here is the menu. Would you like something to drink first?) Cliente: "Sí, dos aguas con gas, por favor." (Yes, two sparkling waters, please.) Mesero: "¿Ya están listos para ordenar?" (Are you ready to order?) Cliente: "Sí, quiero el pescado a la parrilla y mi esposa quiere la pasta." (Yes, I want the grilled fish and my wife wants the pasta.) Mesero: "Excelente elección. ¿Alguna alergia que deba saber?" (Excellent choice. Any allergies I should know about?)',
            vocabulary: [
              'el mesero/camarero (waiter)',
              'el cliente (customer)',
              'la reservación (reservation)',
              'la persona (person)',
              'seguir (to follow)',
              'el menú (menu)',
              'beber (to drink)',
              'primero (first)',
              'ordenar (to order)',
              'la elección (choice)',
              'la alergia (allergy)',
              'deber (should)',
              'saber (to know)',
              'el esposo/la esposa (husband/wife)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Cuál es el plato del día?',
                  pronunciation: 'KWAL es el PLAH-toh del DEE-ah',
                  english: 'What is the dish of the day?'),
              ExampleItem(
                  spanish: 'La cuenta, por favor.',
                  pronunciation: 'lah KWEN-tah, pohr fah-VOR',
                  english: 'The bill, please.'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "I want" when ordering food?',
                options: ['Yo soy', 'Yo quiero', 'Yo tengo', 'Yo estoy'],
                correctAnswer: 1,
                explanation: 'Quiero means "I want" - used for ordering: "Quiero el pescado".',
              ),
            ],
          ),
          ContentSection(
            id: 'asking_directions',
            title: 'Asking for and Giving Directions',
            content:
                'Navigation phrases: "¿Dónde está el banco más cercano?" (Where is the nearest bank?) "¿Cómo llego al museo?" (How do I get to the museum?) "Está a tres cuadras de aquí." (It\'s three blocks from here.) "Siga derecho y doble a la izquierda." (Go straight and turn left.) "Está al lado del hotel." (It\'s next to the hotel.) "Cruce la calle." (Cross the street.) "Está en la esquina." (It\'s on the corner.) "Está lejos/cerca de aquí." (It\'s far/near from here.) "Puede tomar el autobús número 5." (You can take bus number 5.) "Está a 10 minutos a pie." (It\'s 10 minutes on foot.)',
            vocabulary: [
              'la dirección (direction)',
              'cerca (near)',
              'lejos (far)',
              'derecho (straight)',
              'a la izquierda (to the left)',
              'a la derecha (to the right)',
              'doblar (to turn)',
              'cruzar (to cross)',
              'la calle (street)',
              'la cuadra (block)',
              'la esquina (corner)',
              'al lado de (next to)',
              'enfrente de (in front of)',
              'detrás de (behind)',
              'a pie (on foot)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Doble a la derecha en la esquina.',
                  pronunciation: 'DOH-bleh ah lah deh-REH-chah en lah es-KEE-nah',
                  english: 'Turn right at the corner.'),
              ExampleItem(
                  spanish: 'Está a cinco minutos a pie.',
                  pronunciation: 'es-TAH ah SEEN-koh mee-NOO-tohs ah pee-EH',
                  english: 'It\'s five minutes on foot.'),
            ],
            practice: [
              PracticeItem(
                question: 'What does "a la izquierda" mean?',
                options: ['Straight ahead', 'To the left', 'To the right', 'Behind'],
                correctAnswer: 1,
                explanation: 'A la izquierda means "to the left" - used for giving directions.',
              ),
            ],
          ),
          ContentSection(
            id: 'shopping_transactions',
            title: 'Shopping and Transaction Scenarios',
            content:
                'Shopping dialogues: Vendedor: "¿En qué puedo ayudarle?" (How can I help you?) Cliente: "Busco un regalo para mi esposa." (I\'m looking for a gift for my wife.) Vendedor: "¿Qué le parece este collar?" (What do you think of this necklace?) Cliente: "Es bonito. ¿Cuánto cuesta?" (It\'s pretty. How much does it cost?) Vendedor: "Cuesta 50 dólares." (It costs 50 dollars.) Cliente: "¿Puedo pagar con tarjeta?" (Can I pay with card?) Vendedor: "Sí, aceptamos todas las tarjetas." (Yes, we accept all cards.) Negotiating: "¿Puede hacer un descuento?" (Can you give a discount?) "Es muy caro." (It\'s very expensive.) "¿Tiene algo más barato?" (Do you have something cheaper?)',
            vocabulary: [
              'el vendedor (salesperson)',
              'buscar (to look for)',
              'el regalo (gift)',
              'el collar (necklace)',
              'bonito (pretty)',
              'costar (to cost)',
              'pagar (to pay)',
              'la tarjeta (card)',
              'aceptar (to accept)',
              'el descuento (discount)',
              'caro (expensive)',
              'barato (cheap)',
              'el precio (price)',
              'la tienda (store)',
              'comprar (to buy)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Acepta dólares?',
                  pronunciation: 'ah-SEP-tah DOH-lah-res',
                  english: 'Do you accept dollars?'),
              ExampleItem(
                  spanish: '¿Tiene esto en otro color?',
                  pronunciation: 'tee-EH-neh ES-toh en OH-troh koh-LOR',
                  english: 'Do you have this in another color?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you ask "How much does it cost?"?',
                options: ['¿Cómo es?', '¿Cuánto cuesta?', '¿Qué es?', '¿Dónde está?'],
                correctAnswer: 1,
                explanation: '¿Cuánto cuesta? means "How much does it cost?" - essential shopping phrase.',
              ),
            ],
          ),
          ContentSection(
            id: 'emergency_medical',
            title: 'Medical Emergency Situations',
            content:
                'Medical emergency phrases: "Necesito un médico." (I need a doctor.) "Me duele aquí." (It hurts here.) "Tengo dolor de cabeza/estómago." (I have a headache/stomachache.) "Estoy mareado/a." (I feel dizzy.) "Tengo fiebre." (I have a fever.) "Soy alérgico/a a la penicilina." (I\'m allergic to penicillin.) "¿Dónde está el hospital más cercano?" (Where is the nearest hospital?) "Necesito una ambulancia." (I need an ambulance.) "¿Cuánto cuesta la consulta?" (How much does the consultation cost?) "Necesito un recibo para el seguro." (I need a receipt for insurance.) At pharmacy: "¿Tiene algo para el dolor?" (Do you have something for pain?) "Necesito esta medicina." (I need this medicine.)',
            vocabulary: [
              'el médico (doctor)',
              'doler (to hurt)',
              'el dolor (pain)',
              'la cabeza (head)',
              'el estómago (stomach)',
              'mareado (dizzy)',
              'la fiebre (fever)',
              'alérgico (allergic)',
              'el hospital (hospital)',
              'la ambulancia (ambulance)',
              'la consulta (consultation)',
              'el recibo (receipt)',
              'el seguro (insurance)',
              'la farmacia (pharmacy)',
              'la medicina (medicine)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Me duele la garganta.',
                  pronunciation: 'meh DWEH-leh lah gar-GAHN-tah',
                  english: 'My throat hurts.'),
              ExampleItem(
                  spanish: '¿Dónde está la farmacia?',
                  pronunciation: 'DOHN-deh es-TAH lah far-MAH-see-ah',
                  english: 'Where is the pharmacy?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you say "I need a doctor"?',
                options: ['Tengo un médico', 'Necesito un médico', 'Soy un médico', 'Quiero un médico'],
                correctAnswer: 1,
                explanation: 'Necesito un médico means "I need a doctor" - critical emergency phrase.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'cultural_etiquette',
        title: 'Cultural Awareness and Etiquette',
        description: 'Understanding Spanish-speaking culture',
        color: Colors.deepOrange,
        icon: Icons.language,
        sections: [
          ContentSection(
            id: 'greetings_social_customs',
            title: 'Greetings and Social Customs',
            content:
                'Cultural greeting norms: In Spanish-speaking countries, greetings are warmer and more personal than in many English-speaking cultures. Physical contact is common: light cheek kiss (usually one kiss, sometimes two depending on country), handshakes are firm, hugs among friends are normal. Use formal "usted" with: elderly people, authority figures, professionals, strangers initially. Use informal "tú" with: friends, family, peers, young people. Titles matter: Don/Doña (Mr./Mrs. with first name), Señor/Señora (Mr./Mrs. with last name), Licenciado/a (for professionals), Doctor/a (for doctors). Always greet when entering shops or restaurants. Common greetings vary by time: Buenos días (until noon), Buenas tardes (noon to evening), Buenas noches (evening/night).',
            vocabulary: [
              'saludar (to greet)',
              'el beso (kiss)',
              'el abrazo (hug)',
              'formal (formal)',
              'informal (informal)',
              'el respeto (respect)',
              'la cortesía (courtesy)',
              'la cultura (culture)',
              'la costumbre (custom)',
              'educado (polite)',
              'respetuoso (respectful)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Mucho gusto en conocerle, Señor López.',
                  pronunciation: 'MOO-choh GOOS-toh en koh-noh-SEHR-leh, seh-NYOR LOH-pez',
                  english: 'Nice to meet you, Mr. López.'),
              ExampleItem(
                  spanish: '¿Cómo está usted? (formal)',
                  pronunciation: 'KOH-moh es-TAH oos-TED',
                  english: 'How are you? (formal)'),
            ],
            practice: [
              PracticeItem(
                question: 'When should you use "usted" instead of "tú"?',
                options: ['With friends', 'With elderly people or professionals', 'With children', 'With family'],
                correctAnswer: 1,
                explanation: 'Usted is the formal "you" - use it to show respect to elderly, professionals, and strangers.',
              ),
            ],
          ),
          ContentSection(
            id: 'dining_etiquette',
            title: 'Dining Customs and Table Manners',
            content:
                'Restaurant and dining culture: Meal times differ: breakfast (7-9am) is lighter, lunch (2-4pm) is the main meal, dinner (9-11pm) is later than many countries. Tipping customs: 10-15% is standard in restaurants, sometimes service is included (look for "servicio incluido"), small tips for taxi drivers and hotel staff. Table manners: keep hands visible on table (not in lap), wait for host to start eating, say "Buen provecho" (enjoy your meal) to others, it\'s polite to finish your plate, asking for the check: waiter won\'t bring it automatically, make eye contact and ask "La cuenta, por favor". Café culture: coffee after meals is common, cafés are social spaces for long conversations, espresso is standard (not drip coffee).',
            vocabulary: [
              'la comida (meal)',
              'el almuerzo (lunch)',
              'la cena (dinner)',
              'la propina (tip)',
              'los modales (manners)',
              'educado (polite)',
              'la cuenta (bill)',
              'el café (coffee/café)',
              'buen provecho (enjoy your meal)',
              'incluido (included)',
              'el servicio (service)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Buen provecho a todos.',
                  pronunciation: 'bwen proh-VEH-choh ah TOH-dohs',
                  english: 'Enjoy your meal, everyone.'),
              ExampleItem(
                  spanish: '¿El servicio está incluido?',
                  pronunciation: 'el sehr-VEE-see-oh es-TAH een-kloo-EE-doh',
                  english: 'Is service included?'),
            ],
          ),
          ContentSection(
            id: 'business_professional_etiquette',
            title: 'Business and Professional Conduct',
            content:
                'Professional culture: Punctuality expectations vary by country (more relaxed in some regions), but foreigners should still arrive on time. Meetings often start with small talk - build relationships first. Business cards: present and receive with both hands, take time to read them. Dress code is generally formal - conservative business attire. Personal space is smaller than in North America. Direct eye contact shows confidence and honesty. Build trust before business - relationships matter. Lunch meetings are common and can be lengthy. Decision-making may take longer - patience is valued. Use professional titles until invited to use first names.',
            vocabulary: [
              'el negocio (business)',
              'la reunión (meeting)',
              'la puntualidad (punctuality)',
              'profesional (professional)',
              'la tarjeta de presentación (business card)',
              'formal (formal)',
              'la confianza (trust)',
              'el respeto (respect)',
              'el cliente (client)',
              'el colega (colleague)',
              'la decisión (decision)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Un placer hacer negocios con usted.',
                  pronunciation: 'oon plah-SEHR ah-SEHR neh-GOH-see-ohs kohn oos-TED',
                  english: 'A pleasure doing business with you.'),
              ExampleItem(
                  spanish: 'Aquí está mi tarjeta de presentación.',
                  pronunciation: 'ah-KEE es-TAH mee tar-HEH-tah deh preh-sen-tah-see-OHN',
                  english: 'Here is my business card.'),
            ],
          ),
          ContentSection(
            id: 'cultural_sensitivity_awareness',
            title: 'Cultural Sensitivity and Awareness',
            content:
                'Important cultural considerations: Religious observance: Catholicism is predominant in many Spanish-speaking countries, be respectful of religious holidays and customs. Family values: family is central to life and culture, family events take priority, extended family is important. Communication style: more expressive and animated than some cultures, interrupting can be normal (shows engagement), volume may be louder than you\'re used to. Personal questions: asking about family, work, and personal life shows interest (not intrusive). Gift giving: if invited to home, bring wine, chocolates, or flowers, open gifts when received. Siesta culture: in some countries, shops close 2-4pm, respect this tradition. Machismo awareness: gender roles can be traditional in some areas. Time concept: "mañana" doesn\'t always mean tomorrow - can mean "later". Avoid: criticizing the country, comparing negatively to your home, discussing sensitive political topics.',
            vocabulary: [
              'la religión (religion)',
              'la familia (family)',
              'la tradición (tradition)',
              'el respeto (respect)',
              'la costumbre (custom)',
              'sensible (sensitive)',
              'consciente (aware)',
              'el regalo (gift)',
              'la siesta (siesta/nap)',
              'apropiado (appropriate)',
              'inapropiado (inappropriate)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Respeto mucho su cultura y tradiciones.',
                  pronunciation: 'res-PEH-toh MOO-choh soo kool-TOO-rah ee trah-dee-see-OH-nes',
                  english: 'I respect your culture and traditions very much.'),
              ExampleItem(
                  spanish: '¿Qué me recomienda sobre la cultura local?',
                  pronunciation: 'keh meh reh-koh-mee-EHN-dah SOH-breh lah kool-TOO-rah loh-KAHL',
                  english: 'What do you recommend about the local culture?'),
            ],
            practice: [
              PracticeItem(
                question: 'What should you bring if invited to someone\'s home?',
                options: ['Nothing', 'Wine, chocolates, or flowers', 'Money', 'Your own food'],
                correctAnswer: 1,
                explanation: 'Bringing a small gift like wine, chocolates, or flowers shows respect and appreciation.',
              ),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'final_assessment_practice',
        title: 'Final Assessment and Practice',
        description: 'Test your comprehensive Spanish skills',
        color: Colors.indigo,
        icon: Icons.assignment,
        sections: [
          ContentSection(
            id: 'listening_comprehension',
            title: 'Listening Comprehension Practice',
            content:
                'Developing listening skills: Practice with different accents (Spanish from Spain, Mexican, Colombian, Argentine, etc. have distinct pronunciations). Key listening strategies: (1) Listen for cognates (hotel, restaurant, taxi), (2) Pay attention to context clues, (3) Focus on key words rather than every word, (4) Listen for question words (qué, dónde, cuándo, cómo), (5) Watch for non-verbal cues. Common listening challenges: Fast speech - don\'t panic, ask "¿Puede hablar más despacio?" (Can you speak slower?), unfamiliar vocabulary - ask "¿Qué significa...?" (What does... mean?), understanding directions - ask for repetition "¿Puede repetir?" (Can you repeat?). Practice phrases: "No entiendo" (I don\'t understand), "¿Puede hablar más lento?" (Can you speak slower?), "¿Cómo se dice en español?" (How do you say in Spanish?).',
            vocabulary: [
              'escuchar (to listen)',
              'entender (to understand)',
              'comprender (to comprehend)',
              'el acento (accent)',
              'despacio (slowly)',
              'lento (slow)',
              'rápido (fast)',
              'repetir (to repeat)',
              'significar (to mean)',
              'la pronunciación (pronunciation)',
              'claro (clear)'
            ],
            examples: [
              ExampleItem(
                  spanish: '¿Puede hablar más despacio, por favor?',
                  pronunciation: 'PWEH-deh ah-BLAR mahs des-PAH-see-oh, pohr fah-VOR',
                  english: 'Can you speak slower, please?'),
              ExampleItem(
                  spanish: 'No entiendo. ¿Puede repetir?',
                  pronunciation: 'noh en-tee-EHN-doh. PWEH-deh reh-peh-TEER',
                  english: 'I don\'t understand. Can you repeat?'),
            ],
            practice: [
              PracticeItem(
                question: 'How do you politely ask someone to speak slower?',
                options: [
                  '¿Habla español?',
                  '¿Puede hablar más despacio?',
                  '¿Qué significa?',
                  '¿Dónde está?'
                ],
                correctAnswer: 1,
                explanation: '¿Puede hablar más despacio? means "Can you speak slower?" - useful when you need more time to understand.',
              ),
            ],
          ),
          ContentSection(
            id: 'reading_comprehension',
            title: 'Reading Comprehension Skills',
            content:
                'Reading practice techniques: Start with familiar contexts (menus, hotel signs, schedules), look for cognates (información = information, teléfono = telephone), understand common abbreviations (Sr. = Señor, Sra. = Señora, Dr. = Doctor, No. = número). Reading hotel information: "Horario de atención: 24 horas" (Hours of operation: 24 hours), "Incluye desayuno buffet" (Includes buffet breakfast), "Wi-Fi gratuito" (Free Wi-Fi), "Se aceptan mascotas" (Pets accepted). Reading menus: "Entrada" (appetizer), "Plato principal" (main course), "Postre" (dessert), "Bebidas" (drinks). Reading signs: "Salida de emergencia" (Emergency exit), "Prohibido fumar" (No smoking), "Baños" or "Servicios" (Restrooms), "Empujar/Jalar" (Push/Pull), "Cerrado por vacaciones" (Closed for vacation).',
            vocabulary: [
              'leer (to read)',
              'el texto (text)',
              'el letrero (sign)',
              'el menú (menu)',
              'la información (information)',
              'el horario (schedule)',
              'incluir (to include)',
              'gratuito (free)',
              'prohibido (prohibited)',
              'cerrado (closed)',
              'abierto (open)',
              'las vacaciones (vacation)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Horario: Lunes a viernes 9am-6pm',
                  pronunciation: 'oh-RAH-ree-oh: LOO-nes ah vee-EHR-nes nweh-veh ah seis',
                  english: 'Schedule: Monday to Friday 9am-6pm'),
              ExampleItem(
                  spanish: 'Prohibido el paso',
                  pronunciation: 'proh-ee-BEE-doh el PAH-soh',
                  english: 'No entry'),
            ],
          ),
          ContentSection(
            id: 'speaking_practice_tips',
            title: 'Speaking Practice and Confidence Building',
            content:
                'Building speaking confidence: Don\'t fear mistakes - they\'re part of learning. Start simple: use short sentences, expand gradually, practice daily (even to yourself). Key strategies: (1) Think in Spanish (don\'t translate), (2) Use what you know (don\'t wait for perfect vocabulary), (3) Use gestures to supplement, (4) Practice common phrases until automatic, (5) Record yourself speaking. Useful filler words: "Bueno..." (Well...), "Entonces..." (So...), "Pues..." (Well/So...), "A ver..." (Let\'s see...), "O sea..." (I mean...). When stuck: "¿Cómo se dice...?" (How do you say...?), "Quiero decir..." (I mean...), "Un momento, por favor" (One moment, please). Building fluency: Practice role-plays, talk about your day in Spanish, describe what you see, narrate your actions.',
            vocabulary: [
              'hablar (to speak)',
              'practicar (to practice)',
              'la confianza (confidence)',
              'el error (mistake)',
              'fluido (fluent)',
              'la fluidez (fluency)',
              'expresar (to express)',
              'comunicar (to communicate)',
              'la conversación (conversation)',
              'el diálogo (dialogue)',
              'nervioso (nervous)',
              'seguro (confident)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Perdón, ¿cómo se dice "schedule" en español?',
                  pronunciation: 'pehr-DOHN, KOH-moh seh DEE-seh "schedule" en es-pah-NYOL',
                  english: 'Sorry, how do you say "schedule" in Spanish?'),
              ExampleItem(
                  spanish: 'Un momento, estoy pensando...',
                  pronunciation: 'oon moh-MEN-toh, es-TOY pen-SAHN-doh',
                  english: 'One moment, I\'m thinking...'),
            ],
            practice: [
              PracticeItem(
                question: 'What\'s the best approach when you make a mistake speaking Spanish?',
                options: [
                  'Stop speaking immediately',
                  'Apologize extensively',
                  'Continue - mistakes are part of learning',
                  'Switch to English'
                ],
                correctAnswer: 2,
                explanation: 'Mistakes are natural and important for learning. Keep practicing with confidence!',
              ),
            ],
          ),
          ContentSection(
            id: 'writing_practice',
            title: 'Writing Skills Development',
            content:
                'Writing practice exercises: Start with simple sentences, focus on proper accents (á, é, í, ó, ú, ñ), practice common formats (emails, text messages, notes). Writing formal emails: "Estimado/a Sr./Sra." (Dear Mr./Mrs.), "Le escribo para..." (I am writing to...), "Quedo a la espera de su respuesta" (I await your response), "Atentamente" or "Cordialmente" (Sincerely/Cordially). Writing informal messages: "Hola" (Hi), "¿Qué tal?" (How\'s it going?), "Hasta luego" (See you later), "Un abrazo" (Hugs). Common writing tasks: filling out forms (nombre = name, apellido = last name, dirección = address, teléfono = phone), writing notes ("Volveré en 10 minutos" = I\'ll be back in 10 minutes), messaging ("¿Dónde nos encontramos?" = Where shall we meet?).',
            vocabulary: [
              'escribir (to write)',
              'el correo (email)',
              'el mensaje (message)',
              'formal (formal)',
              'informal (informal)',
              'el nombre (name)',
              'el apellido (last name)',
              'la dirección (address)',
              'el teléfono (phone)',
              'la firma (signature)',
              'el acento (accent mark)',
              'la ortografía (spelling)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Estimado Sr. García, Le escribo para confirmar mi reservación.',
                  pronunciation: 'es-tee-MAH-doh seh-NYOR gar-SEE-ah, leh es-KREE-boh PAH-rah kohn-feer-MAR mee reh-sehr-vah-SYOHN',
                  english: 'Dear Mr. García, I am writing to confirm my reservation.'),
              ExampleItem(
                  spanish: 'Nos vemos a las 7. ¡Hasta luego!',
                  pronunciation: 'nohs VEH-mohs ah lahs see-EH-teh. AHS-tah LWEH-goh',
                  english: 'See you at 7. See you later!'),
            ],
          ),
          ContentSection(
            id: 'comprehensive_practice_scenarios',
            title: 'Comprehensive Practice Scenarios',
            content:
                'Complete situation practice: SCENARIO 1 - Lost item at hotel: "Disculpe, creo que dejé mi pasaporte en la habitación y ya hice el check-out. ¿Pueden revisar la habitación 302?" (Excuse me, I think I left my passport in the room and I already checked out. Can you check room 302?). SCENARIO 2 - Changing reservation: "Necesito cambiar mi reservación del 15 al 20 de marzo. ¿Es posible?" (I need to change my reservation from the 15th to the 20th of March. Is it possible?). SCENARIO 3 - Complaint handling: "Hay un problema con el aire acondicionado. No funciona y hace mucho calor." (There\'s a problem with the air conditioning. It doesn\'t work and it\'s very hot.). SCENARIO 4 - Tour booking: "¿Cuánto cuesta el tour a las ruinas? ¿Incluye almuerzo y transporte?" (How much does the tour to the ruins cost? Does it include lunch and transportation?).',
            vocabulary: [
              'el escenario (scenario)',
              'la situación (situation)',
              'el problema (problem)',
              'la solución (solution)',
              'cambiar (to change)',
              'revisar (to check)',
              'funcionar (to work/function)',
              'incluir (to include)',
              'el transporte (transportation)',
              'la queja (complaint)',
              'perder (to lose)',
              'encontrar (to find)',
              'reservar (to book/reserve)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Perdí mi billetera. ¿Alguien la encontró?',
                  pronunciation: 'pehr-DEE mee bee-yeh-TEH-rah. AHL-gee-en lah en-kohn-TROH',
                  english: 'I lost my wallet. Did anyone find it?'),
              ExampleItem(
                  spanish: '¿Puede ayudarme a resolver este problema?',
                  pronunciation: 'PWEH-deh ah-yoo-DAR-meh ah reh-sohl-VER ES-teh proh-BLEH-mah',
                  english: 'Can you help me solve this problem?'),
            ],
            practice: [
              PracticeItem(
                question: 'If something doesn\'t work, what verb do you use?',
                options: ['trabajar', 'funcionar', 'hacer', 'estar'],
                correctAnswer: 1,
                explanation: 'Funcionar means "to work/function" - "El wifi no funciona" (The wifi doesn\'t work).',
              ),
              PracticeItem(
                question: 'How do you say "I lost my..."?',
                options: ['Encontré mi...', 'Perdí mi...', 'Tengo mi...', 'Busco mi...'],
                correctAnswer: 1,
                explanation: 'Perdí means "I lost" - "Perdí mi pasaporte" (I lost my passport).',
              ),
            ],
          ),
          ContentSection(
            id: 'moving_forward_resources',
            title: 'Continuing Your Spanish Journey',
            content:
                'Next steps for learning: (1) Daily practice: 15-30 minutes daily is better than long weekly sessions. (2) Immersion techniques: change phone/computer language to Spanish, watch Spanish TV shows with Spanish subtitles, listen to Spanish music and podcasts, follow Spanish social media accounts. (3) Conversation practice: find language exchange partners, join Spanish conversation groups, practice with native speakers online (italki, Tandem apps), talk to yourself in Spanish. (4) Reading practice: read Spanish news websites (BBC Mundo, El País), start with children\'s books then progress, read bilingual books. (5) Advanced study: take formal classes, study grammar systematically, learn regional variations, study specific vocabulary for your field. (6) Travel: visit Spanish-speaking countries, stay with host families, take local classes abroad. Remember: Consistency beats intensity - regular practice is key to fluency!',
            vocabulary: [
              'continuar (to continue)',
              'mejorar (to improve)',
              'avanzar (to advance)',
              'el progreso (progress)',
              'la práctica (practice)',
              'diario (daily)',
              'constante (consistent)',
              'la inmersión (immersion)',
              'el recurso (resource)',
              'fluido (fluent)',
              'el objetivo (goal)',
              'lograr (to achieve)'
            ],
            examples: [
              ExampleItem(
                  spanish: 'Mi objetivo es hablar español con fluidez.',
                  pronunciation: 'mee ohb-heh-TEE-voh es ah-BLAR es-pah-NYOL kohn floo-ee-DES',
                  english: 'My goal is to speak Spanish fluently.'),
              ExampleItem(
                  spanish: 'Practico español todos los días.',
                  pronunciation: 'PRAHK-tee-koh es-pah-NYOL TOH-dohs lohs DEE-ahs',
                  english: 'I practice Spanish every day.'),
            ],
            practice: [
              PracticeItem(
                question: 'What\'s the most effective way to maintain language skills?',
                options: [
                  'Study intensely once a week',
                  'Practice daily for 15-30 minutes',
                  'Only study grammar',
                  'Wait until you travel'
                ],
                correctAnswer: 1,
                explanation: 'Daily practice for short periods is more effective than irregular long study sessions.',
              ),
              PracticeItem(
                question: 'What does "fluidez" mean?',
                options: ['Fluency', 'Practice', 'Grammar', 'Vocabulary'],
                correctAnswer: 0,
                explanation: 'Fluidez means "fluency" - the ability to speak smoothly and naturally.',
              ),
            ],
          ),
        ],
      ),
    ];
  }

  // Lesson 7: Final Project Preparation
  static List<TopicContent> getLesson7Topics() {
    return [
      TopicContent(
        id: 'final_project_prep',
        title: 'Final Project Preparation',
        description: 'Preparing for culminating activity',
        color: Colors.deepPurple,
        icon: Icons.assignment,
        sections: [
          ContentSection(
            id: 'project_planning',
            title: 'Project Planning & Organization',
            content:
                'Organize your final project effectively: Choose your tourism scenario carefully, assign roles to team members, create a timeline for preparation, write a script outline, gather necessary props and materials, rehearse multiple times, prepare for questions from audience. Planning phrases: Vamos a planear (Let\'s plan), Necesitamos organizar (We need to organize), Mi papel es... (My role is...), Tenemos que preparar (We have to prepare).',
            vocabulary: [
              'el plan (plan)',
              'organizar (to organize)',
              'preparar (to prepare)',
              'el equipo (team)',
              'el papel (role)',
              'el guion (script)',
              'el ensayo (rehearsal)',
              'la preparación (preparation)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Necesitamos planear nuestra presentación para el viernes.',
                  pronunciation:
                      'neh-seh-see-TAH-mohs plah-neh-AHR NWEHS-trah preh-sehn-tah-SYOHN PAH-rah el VYEHR-nehs',
                  english:
                      'We need to plan our presentation for Friday.'),
              ExampleItem(
                  spanish:
                      'Mi papel es el recepcionista del hotel. ¿Cuál es tu papel?',
                  pronunciation:
                      'mee pah-PEHL es el reh-sehp-syoh-NEES-tah del oh-TEL. kwahl es too pah-PEHL',
                  english:
                      'My role is the hotel receptionist. What is your role?'),
              ExampleItem(
                  spanish:
                      'Vamos a ensayar el diálogo tres veces antes de presentar.',
                  pronunciation:
                      'VAH-mohs ah en-sah-YAHR el dyah-LOH-goh trehs VEH-sehs AHN-tehs deh preh-sehn-TAHR',
                  english:
                      'We are going to rehearse the dialogue three times before presenting.'),
            ],
          ),
          ContentSection(
            id: 'roleplay_scenarios',
            title: 'Tourism Role-Play Scenarios',
            content:
                'Practice scenarios: (1) Hotel check-in/check-out, (2) Restaurant ordering and service, (3) Giving directions to tourist attractions, (4) Handling guest complaints, (5) Providing tourism information, (6) Airport/transportation assistance, (7) Emergency situations, (8) Cultural exchange conversations. Prepare dialogues using all learned vocabulary and grammar structures.',
            vocabulary: [
              'la escena (scene)',
              'el diálogo (dialogue)',
              'actuar (to act)',
              'practicar (to practice)',
              'presentar (to present)',
              'el turista (tourist)',
              'el empleado (employee)',
              'la situación (situation)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Cliente: Buenos días, tengo una reservación.\nRecepcionista: Buenos días, ¿a nombre de quién?',
                  pronunciation:
                      'BWEH-nohs DEE-ahs, TEN-goh OO-nah reh-sehr-vah-SYOHN / BWEH-nohs DEE-ahs, ah NOHM-breh deh kyehn',
                  english:
                      'Guest: Good morning, I have a reservation.\nReceptionist: Good morning, under what name?'),
              ExampleItem(
                  spanish:
                      'Turista: ¿Podría recomendarme un buen restaurante?\nGuía: Por supuesto, le recomiendo el restaurante "Mar y Tierra".',
                  pronunciation:
                      'poh-DREE-ah reh-koh-mehn-DAHR-meh oon bwehn rehs-tow-RAHN-teh / pohr soo-PWES-toh, leh reh-koh-MYEHN-doh el rehs-tow-RAHN-teh mahr ee TYEH-rah',
                  english:
                      'Tourist: Could you recommend a good restaurant?\nGuide: Of course, I recommend the restaurant "Sea and Land".'),
              ExampleItem(
                  spanish:
                      'Cliente: ¿A qué hora es el desayuno?\nRecepcionista: El desayuno se sirve de 6:00 a 10:00 de la mañana.',
                  pronunciation:
                      'ah keh OH-rah es el deh-sah-YOO-noh / el deh-sah-YOO-noh seh SEER-veh deh seys ah dyehs deh lah mah-NYAH-nah',
                  english:
                      'Guest: What time is breakfast?\nReceptionist: Breakfast is served from 6:00 to 10:00 in the morning.'),
            ],
          ),
          ContentSection(
            id: 'presentation_skills',
            title: 'Spanish Presentation Skills',
            content:
                'Presentation phrases: Buenas tardes a todos (Good afternoon everyone), Hoy voy a presentar... (Today I will present...), Primero (First), Segundo (Second), Finalmente (Finally), En conclusión (In conclusion), Gracias por su atención (Thank you for your attention). Practice clear pronunciation, confident delivery, and proper use of all grammatical structures learned.',
            vocabulary: [
              'la presentación (presentation)',
              'presentar (to present)',
              'hablar (to speak)',
              'explicar (to explain)',
              'demostrar (to demonstrate)',
              'la introducción (introduction)',
              'el desarrollo (development)',
              'la conclusión (conclusion)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Buenos días a todos, hoy voy a presentar un diálogo sobre servicios hoteleros.',
                  pronunciation:
                      'BWEH-nohs DEE-ahs ah TOH-dohs, oy voy ah preh-sehn-TAHR oon dyah-LOH-goh SOH-breh sehr-VEE-syohs oh-teh-LEH-rohs',
                  english:
                      'Good morning everyone, today I will present a dialogue about hotel services.'),
              ExampleItem(
                  spanish:
                      'Primero, vamos a ver la situación en la recepción. Segundo, mostraremos el servicio en el restaurante.',
                  pronunciation:
                      'pree-MEH-roh, VAH-mohs ah vehr lah see-twah-SYOHN en lah reh-sehp-SYOHN. seh-GOON-doh, mohs-trah-REH-mohs el sehr-VEE-syoh en el rehs-tow-RAHN-teh',
                  english:
                      'First, we will see the situation at reception. Second, we will show the service in the restaurant.'),
              ExampleItem(
                  spanish:
                      'En conclusión, la comunicación efectiva es esencial en el turismo. Gracias por su atención.',
                  pronunciation:
                      'en kohn-kloo-SYOHN, lah koh-moo-nee-kah-SYOHN eh-fehk-TEE-vah es eh-sehn-SYAHL en el too-REES-moh. GRAH-syahs pohr soo ah-tehn-SYOHN',
                  english:
                      'In conclusion, effective communication is essential in tourism. Thank you for your attention.'),
            ],
          ),
          ContentSection(
            id: 'project_guidelines',
            title: 'Final Project Requirements',
            content:
                'Your final project should demonstrate mastery of all topics covered: Create a 5-7 minute role-play dialogue in a tourism setting. Include proper greetings and professional language. Use past, present, and future tenses correctly. Incorporate vocabulary from all lessons. Show cultural awareness and hospitality skills. Include problem-solving scenarios. Use correct pronunciation and intonation. Work in pairs or small groups. Prepare visual aids or props if needed.',
            vocabulary: [
              'el requisito (requirement)',
              'el proyecto (project)',
              'incluir (to include)',
              'demostrar (to demonstrate)',
              'el compañero (partner/classmate)',
              'el apoyo visual (visual aid)',
              'la evaluación (evaluation)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Nuestro proyecto incluye una escena en el hotel y otra en el aeropuerto.',
                  pronunciation:
                      'NWEHS-troh proh-YEK-toh een-KLOO-yeh OO-nah EH-seh-nah en el oh-TEL ee OH-trah en el ah-eh-roh-PWEHR-toh',
                  english:
                      'Our project includes one scene in the hotel and another at the airport.'),
              ExampleItem(
                  spanish:
                      'Vamos a demostrar cómo resolver un problema con una reservación.',
                  pronunciation:
                      'VAH-mohs ah deh-mohs-TRAHR KOH-moh reh-sohl-VEHR oon proh-BLEH-mah kohn OO-nah reh-sehr-vah-SYOHN',
                  english:
                      'We are going to demonstrate how to solve a problem with a reservation.'),
            ],
          ),
          ContentSection(
            id: 'review_integration',
            title: 'Comprehensive Review & Integration',
            content:
                'Review all key concepts: Greetings and professional introductions, hospitality vocabulary, describing places and services, giving directions and recommendations, handling reservations and complaints, expressing past experiences and future plans, cultural customs and etiquette, emergency phrases and problem-solving. Practice integrating all these elements naturally in your conversations.',
            vocabulary: [
              'repasar (to review)',
              'integrar (to integrate)',
              'combinar (to combine)',
              'aplicar (to apply)',
              'recordar (to remember)',
              'mejorar (to improve)',
              'perfeccionar (to perfect)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Necesitamos repasar las direcciones y las recomendaciones antes de la presentación.',
                  pronunciation:
                      'neh-seh-see-TAH-mohs reh-pah-SAHR lahs dee-rehk-SYOH-nehs ee lahs reh-koh-mehn-dah-SYOH-nehs AHN-tehs deh lah preh-sehn-tah-SYOHN',
                  english:
                      'We need to review the directions and recommendations before the presentation.'),
              ExampleItem(
                  spanish:
                      'Voy a aplicar todo lo que he aprendido en mi diálogo final.',
                  pronunciation:
                      'voy ah ah-plee-KAHR TOH-doh loh keh eh ah-prehn-DEE-doh en mee dyah-LOH-goh fee-NAHL',
                  english:
                      'I am going to apply everything I have learned in my final dialogue.'),
            ],
          ),
          ContentSection(
            id: 'peer_practice',
            title: 'Peer Practice & Feedback',
            content:
                'Practice with classmates and give constructive feedback. Focus on: pronunciation clarity, grammar accuracy, vocabulary usage, natural flow of conversation, body language and professionalism, problem-solving abilities, cultural sensitivity. Helpful feedback phrases: "Muy bien, pero podrías..." (Very good, but you could...), "Sería mejor si..." (It would be better if...), "Excelente uso de..." (Excellent use of...), "Puedes mejorar..." (You can improve...).',
            vocabulary: [
              'la práctica (practice)',
              'el comentario (comment/feedback)',
              'evaluar (to evaluate)',
              'sugerir (to suggest)',
              'corregir (to correct)',
              'apoyar (to support)',
              'colaborar (to collaborate)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Tu pronunciación es muy buena, pero podrías hablar un poco más despacio.',
                  pronunciation:
                      'too proh-noon-syah-SYOHN es mwee BWEH-nah, PEH-roh poh-DREE-ahs ah-BLAHR oon POH-koh mahs dehs-PAH-syoh',
                  english:
                      'Your pronunciation is very good, but you could speak a little slower.'),
              ExampleItem(
                  spanish:
                      '¿Podemos practicar juntos nuestra presentación mañana?',
                  pronunciation:
                      'poh-DEH-mohs prahk-tee-KAHR HOON-tohs NWEHS-trah preh-sehn-tah-SYOHN mah-NYAH-nah',
                  english:
                      'Can we practice our presentation together tomorrow?'),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'advanced_dialogues',
        title: 'Advanced Tourism Dialogues',
        description: 'Complex conversation scenarios',
        color: Colors.indigo,
        icon: Icons.forum,
        sections: [
          ContentSection(
            id: 'complaint_handling',
            title: 'Handling Complaints Professionally',
            content:
                'Learn to handle difficult situations with grace: Listen actively to complaints, apologize sincerely, offer solutions, follow up on problems. Key phrases: Lo siento mucho (I\'m very sorry), Entiendo su problema (I understand your problem), Voy a solucionar esto (I will solve this), ¿Qué puedo hacer? (What can I do?), Permítame ayudarle (Allow me to help you), Vamos a resolver esto inmediatamente (We will resolve this immediately).',
            vocabulary: [
              'la queja (complaint)',
              'el problema (problem)',
              'disculparse (to apologize)',
              'resolver (to resolve)',
              'la solución (solution)',
              'el inconveniente (inconvenience)',
              'compensar (to compensate)',
              'mejorar (to improve)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Lo siento mucho por el inconveniente. Voy a cambiar su habitación inmediatamente.',
                  pronunciation:
                      'loh SYEHN-toh MOO-choh pohr el een-kohn-veh-NYEHN-teh. voy ah kahm-BYAHR soo ah-bee-tah-SYOHN een-meh-dyah-tah-MEHN-teh',
                  english:
                      'I\'m very sorry for the inconvenience. I will change your room immediately.'),
              ExampleItem(
                  spanish:
                      'Entiendo perfectamente su situación. ¿Qué puedo hacer para ayudarle?',
                  pronunciation:
                      'en-TYEHN-doh pehr-fehk-tah-MEHN-teh soo see-twah-SYOHN. keh PWEH-doh ah-SEHR PAH-rah ah-yoo-DAHR-leh',
                  english:
                      'I understand your situation perfectly. What can I do to help you?'),
              ExampleItem(
                  spanish:
                      'Le ofrecemos una compensación por las molestias causadas.',
                  pronunciation:
                      'leh oh-freh-SEH-mohs OO-nah kohm-pehn-sah-SYOHN pohr lahs moh-LEHS-tyahs kow-SAH-dahs',
                  english:
                      'We offer you compensation for the inconveniences caused.'),
            ],
          ),
          ContentSection(
            id: 'special_requests',
            title: 'Managing Special Requests',
            content:
                'Handle various guest requests professionally: Dietary restrictions, accessibility needs, special occasions, room preferences, tour modifications. Phrases: ¿Tiene alguna petición especial? (Do you have any special requests?), Podemos acomodar eso (We can accommodate that), Voy a verificar la disponibilidad (I will check availability), Con mucho gusto (With pleasure), Haré todo lo posible (I will do everything possible).',
            vocabulary: [
              'la petición (request)',
              'especial (special)',
              'acomodar (to accommodate)',
              'la necesidad (need)',
              'la preferencia (preference)',
              'la disponibilidad (availability)',
              'personalizar (to personalize)',
              'adaptar (to adapt)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      '¿Tiene alguna alergia alimentaria que debamos saber?',
                  pronunciation:
                      'TYEH-neh AHL-goo-nah ah-LEHR-hyah ah-lee-mehn-TAH-ryah keh deh-BAH-mohs sah-BEHR',
                  english:
                      'Do you have any food allergies we should know about?'),
              ExampleItem(
                  spanish:
                      'Con mucho gusto podemos organizar una cena romántica en la playa.',
                  pronunciation:
                      'kohn MOO-choh GOOS-toh poh-DEH-mohs ohr-gah-nee-SAHR OO-nah SEH-nah roh-MAHN-tee-kah en lah PLAH-yah',
                  english:
                      'We would be pleased to arrange a romantic dinner on the beach.'),
              ExampleItem(
                  spanish:
                      'Necesitamos una habitación accesible para silla de ruedas.',
                  pronunciation:
                      'neh-seh-see-TAH-mohs OO-nah ah-bee-tah-SYOHN ahk-seh-SEE-bleh PAH-rah SEE-yah deh RWEH-dahs',
                  english:
                      'We need a wheelchair accessible room.'),
            ],
          ),
          ContentSection(
            id: 'cross_cultural',
            title: 'Cross-Cultural Communication',
            content:
                'Navigate cultural differences with sensitivity: Understand greeting customs, respect personal space, recognize communication styles, be aware of body language differences, show cultural appreciation. Important concepts: courtesy in Hispanic culture, formal vs informal address, gift-giving etiquette, punctuality expectations, dining customs, religious considerations.',
            vocabulary: [
              'la cultura (culture)',
              'la costumbre (custom)',
              'respetar (to respect)',
              'la diferencia (difference)',
              'la sensibilidad (sensitivity)',
              'la tradición (tradition)',
              'multicultural (multicultural)',
              'diverso (diverse)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'En nuestra cultura, es importante saludar con un apretón de manos.',
                  pronunciation:
                      'en NWEHS-trah kool-TOO-rah, es eem-pohr-TAHN-teh sah-loo-DAHR kohn oon ah-preh-TOHN deh MAH-nohs',
                  english:
                      'In our culture, it is important to greet with a handshake.'),
              ExampleItem(
                  spanish:
                      'Respetamos todas las tradiciones y costumbres de nuestros huéspedes.',
                  pronunciation:
                      'rehs-peh-TAH-mohs TOH-dahs lahs trah-dee-SYOH-nehs ee kohs-TOOM-brehs deh NWEHS-trohs WEHS-peh-dehs',
                  english:
                      'We respect all the traditions and customs of our guests.'),
              ExampleItem(
                  spanish:
                      '¿Hay algo en nuestro servicio que podamos adaptar a sus necesidades culturales?',
                  pronunciation:
                      'ay AHL-goh en NWEHS-troh sehr-VEE-syoh keh poh-DAH-mohs ah-dahp-TAHR ah soos neh-seh-see-DAH-dehs kool-too-RAH-lehs',
                  english:
                      'Is there anything in our service we can adapt to your cultural needs?'),
            ],
          ),
          ContentSection(
            id: 'technology_tourism',
            title: 'Technology in Tourism',
            content:
                'Modern tourism technology vocabulary: Online reservations, mobile check-in, digital keys, QR codes, Wi-Fi access, social media, review platforms, virtual tours, contactless payment. Phrases: El código WiFi es... (The WiFi code is...), Puede hacer check-in por la aplicación (You can check in through the app), Escanee este código QR (Scan this QR code), Aceptamos pagos contactless (We accept contactless payments).',
            vocabulary: [
              'la tecnología (technology)',
              'la aplicación (app)',
              'el código QR (QR code)',
              'el WiFi (WiFi)',
              'digital (digital)',
              'la contraseña (password)',
              'escanear (to scan)',
              'la conexión (connection)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'La contraseña del WiFi está en su habitación. Es gratis para todos los huéspedes.',
                  pronunciation:
                      'lah kohn-trah-SEH-nyah del wee-fee ehs-TAH en soo ah-bee-tah-SYOHN. es GRAH-tees PAH-rah TOH-dohs lohs WEHS-peh-dehs',
                  english:
                      'The WiFi password is in your room. It is free for all guests.'),
              ExampleItem(
                  spanish:
                      'Puede descargar nuestra aplicación para hacer el check-in más rápido.',
                  pronunciation:
                      'PWEH-deh dehs-kahr-GAHR NWEHS-trah ah-plee-kah-SYOHN PAH-rah ah-SEHR el chehk-een mahs RRAH-pee-doh',
                  english:
                      'You can download our app to make check-in faster.'),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'emergency_situations',
        title: 'Emergency & Safety Procedures',
        description: 'Handling urgent situations',
        color: Colors.red,
        icon: Icons.emergency,
        sections: [
          ContentSection(
            id: 'medical_emergencies',
            title: 'Medical Emergencies',
            content:
                'Essential phrases for medical situations: Necesito un médico (I need a doctor), Llame una ambulancia (Call an ambulance), ¿Dónde está el hospital más cercano? (Where is the nearest hospital?), Tengo dolor (I have pain), Es una emergencia (It\'s an emergency), ¿Tiene seguro médico? (Do you have medical insurance?). Stay calm, speak clearly, get help quickly.',
            vocabulary: [
              'la emergencia (emergency)',
              'el médico (doctor)',
              'la ambulancia (ambulance)',
              'el hospital (hospital)',
              'el dolor (pain)',
              'urgente (urgent)',
              'el seguro (insurance)',
              'la clínica (clinic)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      '¡Necesito ayuda! Un huésped se cayó y no puede levantarse.',
                  pronunciation:
                      'neh-seh-SEE-toh ah-YOO-dah! oon WEHS-pehd seh kah-YOH ee noh PWEH-deh leh-vahn-TAHR-seh',
                  english:
                      'I need help! A guest fell and cannot get up.'),
              ExampleItem(
                  spanish:
                      'Voy a llamar a la ambulancia inmediatamente. Quédese tranquilo.',
                  pronunciation:
                      'voy ah yah-MAHR ah lah ahm-boo-LAHN-syah een-meh-dyah-tah-MEHN-teh. KEH-deh-seh trahn-KEE-loh',
                  english:
                      'I will call the ambulance immediately. Stay calm.'),
              ExampleItem(
                  spanish:
                      'La clínica está a cinco minutos del hotel. Puedo llevarlo ahora.',
                  pronunciation:
                      'lah KLEE-nee-kah ehs-TAH ah SEEN-koh mee-NOO-tohs del oh-TEL. PWEH-doh yeh-VAHR-loh ah-OH-rah',
                  english:
                      'The clinic is five minutes from the hotel. I can take you now.'),
            ],
          ),
          ContentSection(
            id: 'security_issues',
            title: 'Security & Safety Issues',
            content:
                'Handle security concerns professionally: Lost items, theft reports, suspicious activity, evacuation procedures, fire safety. Phrases: He perdido mi pasaporte (I lost my passport), Quiero reportar un robo (I want to report a theft), ¿Dónde está la salida de emergencia? (Where is the emergency exit?), Llame a la policía (Call the police), Por favor, mantenga la calma (Please, stay calm).',
            vocabulary: [
              'la seguridad (security)',
              'perder (to lose)',
              'el robo (theft)',
              'la policía (police)',
              'la salida (exit)',
              'el incendio (fire)',
              'evacuar (to evacuate)',
              'reportar (to report)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Si escucha la alarma de incendio, por favor use las escaleras, no el ascensor.',
                  pronunciation:
                      'see ehs-KOO-chah lah ah-LAHR-mah deh een-SEHN-dyoh, pohr fah-VOHR OO-seh lahs ehs-kah-LEH-rahs, noh el ah-sehn-SOHR',
                  english:
                      'If you hear the fire alarm, please use the stairs, not the elevator.'),
              ExampleItem(
                  spanish:
                      'Voy a ayudarle a llenar el reporte de policía por sus objetos perdidos.',
                  pronunciation:
                      'voy ah ah-yoo-DAHR-leh ah yeh-NAHR el reh-POHR-teh deh poh-lee-SEE-ah pohr soos ohb-HEH-tohs pehr-DEE-dohs',
                  english:
                      'I will help you fill out the police report for your lost items.'),
              ExampleItem(
                  spanish:
                      'Tenemos cámaras de seguridad en todo el hotel para su protección.',
                  pronunciation:
                      'teh-NEH-mohs KAH-mah-rahs deh seh-goo-ree-DAHD en TOH-doh el oh-TEL PAH-rah soo proh-tehk-SYOHN',
                  english:
                      'We have security cameras throughout the hotel for your protection.'),
            ],
          ),
          ContentSection(
            id: 'natural_disasters',
            title: 'Natural Disaster Procedures',
            content:
                'Prepare for natural emergencies: Earthquakes (terremotos), hurricanes (huracanes), floods (inundaciones), typhoons (tifones). Know evacuation routes, emergency supplies, assembly points. Phrases: Hay una alerta de tormenta (There is a storm warning), Vamos al refugio (Let\'s go to the shelter), Siga las instrucciones (Follow the instructions), No salga del edificio (Don\'t leave the building).',
            vocabulary: [
              'el desastre natural (natural disaster)',
              'el terremoto (earthquake)',
              'el huracán (hurricane)',
              'la inundación (flood)',
              'el refugio (shelter)',
              'la alerta (alert/warning)',
              'evacuar (to evacuate)',
              'protegerse (to protect oneself)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Hay una alerta de tifón. Todos los huéspedes deben quedarse en sus habitaciones.',
                  pronunciation:
                      'ay OO-nah ah-LEHR-tah deh tee-FOHN. TOH-dohs lohs WEHS-peh-dehs DEH-behn keh-DAHR-seh en soos ah-bee-tah-SYOH-nehs',
                  english:
                      'There is a typhoon warning. All guests must stay in their rooms.'),
              ExampleItem(
                  spanish:
                      'En caso de terremoto, protéjase debajo de una mesa fuerte.',
                  pronunciation:
                      'en KAH-soh deh teh-rreh-MOH-toh, proh-TEH-hah-seh deh-BAH-hoh deh OO-nah MEH-sah FWEHR-teh',
                  english:
                      'In case of earthquake, protect yourself under a strong table.'),
            ],
          ),
        ],
      ),
      TopicContent(
        id: 'professional_excellence',
        title: 'Professional Excellence in Tourism',
        description: 'Career development and standards',
        color: Colors.teal,
        icon: Icons.workspace_premium,
        sections: [
          ContentSection(
            id: 'customer_service_excellence',
            title: 'Exceptional Customer Service',
            content:
                'Qualities of excellent service: Attentiveness (atención), professionalism (profesionalismo), patience (paciencia), problem-solving (resolución de problemas), positive attitude (actitud positiva), going the extra mile. Remember: Every interaction matters, anticipate needs, exceed expectations, create memorable experiences, handle pressure with grace.',
            vocabulary: [
              'la excelencia (excellence)',
              'el servicio al cliente (customer service)',
              'profesional (professional)',
              'atento (attentive)',
              'la cortesía (courtesy)',
              'la eficiencia (efficiency)',
              'superar (to exceed)',
              'la calidad (quality)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Nuestro objetivo es superar las expectativas de cada huésped.',
                  pronunciation:
                      'NWEHS-troh ohb-heh-TEE-voh es soo-peh-RAHR lahs eks-pehk-tah-TEE-vahs deh KAH-dah WEHS-pehd',
                  english:
                      'Our goal is to exceed every guest\'s expectations.'),
              ExampleItem(
                  spanish:
                      'Un servicio de calidad requiere atención a cada detalle.',
                  pronunciation:
                      'oon sehr-VEE-syoh deh kah-lee-DAHD reh-KYEH-reh ah-tehn-SYOHN ah KAH-dah deh-TAH-yeh',
                  english:
                      'Quality service requires attention to every detail.'),
              ExampleItem(
                  spanish:
                      'Siempre mantenga una actitud positiva, incluso en situaciones difíciles.',
                  pronunciation:
                      'SYEHM-preh mahn-TEHN-gah OO-nah ahk-tee-TOOD poh-see-TEE-vah, een-KLOO-soh en see-twah-SYOH-nehs dee-FEE-see-lehs',
                  english:
                      'Always maintain a positive attitude, even in difficult situations.'),
            ],
          ),
          ContentSection(
            id: 'career_vocabulary',
            title: 'Tourism Career Paths',
            content:
                'Career opportunities in tourism: Recepcionista (receptionist), Gerente de hotel (hotel manager), Guía turístico (tour guide), Coordinador de eventos (event coordinator), Chef, Camarero/Mesero (waiter/waitress), Conserje (concierge), Director de ventas (sales director), Agente de viajes (travel agent). Each role requires specific skills and offers unique opportunities for growth.',
            vocabulary: [
              'la carrera (career)',
              'el puesto (position/job)',
              'el gerente (manager)',
              'el empleado (employee)',
              'el salario (salary)',
              'la promoción (promotion)',
              'la experiencia (experience)',
              'las habilidades (skills)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Mi meta es trabajar como gerente de hotel en el futuro.',
                  pronunciation:
                      'mee MEH-tah es trah-bah-HAHR KOH-moh heh-REHN-teh deh oh-TEL en el foo-TOO-roh',
                  english:
                      'My goal is to work as a hotel manager in the future.'),
              ExampleItem(
                  spanish:
                      'La industria del turismo ofrece muchas oportunidades de crecimiento profesional.',
                  pronunciation:
                      'lah een-DOOS-tryah del too-REES-moh oh-FREH-seh MOO-chahs oh-pohr-too-nee-DAH-dehs deh kreh-see-MYEHN-toh proh-feh-syoh-NAHL',
                  english:
                      'The tourism industry offers many opportunities for professional growth.'),
            ],
          ),
          ContentSection(
            id: 'workplace_communication',
            title: 'Professional Workplace Communication',
            content:
                'Communicate effectively with colleagues: Team meetings, shift handovers, internal memos, professional emails, phone etiquette. Phrases: Tenemos una reunión (We have a meeting), Necesito hablar contigo (I need to talk with you), ¿Puedes cubrir mi turno? (Can you cover my shift?), Trabajo en equipo (Teamwork), Vamos a coordinarnos (Let\'s coordinate).',
            vocabulary: [
              'el equipo (team)',
              'el turno (shift)',
              'la reunión (meeting)',
              'el mensaje (message)',
              'comunicarse (to communicate)',
              'colaborar (to collaborate)',
              'el compañero (coworker)',
              'coordinar (to coordinate)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Necesito que me ayudes con la reservación del grupo que llega mañana.',
                  pronunciation:
                      'neh-seh-SEE-toh keh meh ah-YOO-dehs kohn lah reh-sehr-vah-SYOHN del GROO-poh keh YEH-gah mah-NYAH-nah',
                  english:
                      'I need you to help me with the reservation for the group arriving tomorrow.'),
              ExampleItem(
                  spanish:
                      'Vamos a hacer una reunión de equipo cada lunes a las 9 de la mañana.',
                  pronunciation:
                      'VAH-mohs ah ah-SEHR OO-nah reh-oo-NYOHN deh eh-KEE-poh KAH-dah LOO-nehs ah lahs NWEH-veh deh lah mah-NYAH-nah',
                  english:
                      'We are going to have a team meeting every Monday at 9 in the morning.'),
            ],
          ),
          ContentSection(
            id: 'continuous_improvement',
            title: 'Continuous Learning & Improvement',
            content:
                'Never stop learning in tourism: Attend training sessions, learn new languages, stay updated on industry trends, seek feedback, practice new skills, read professional materials, network with professionals. Growth mindset: Cada día es una oportunidad para aprender (Every day is an opportunity to learn), Siempre hay algo nuevo que descubrir (There is always something new to discover).',
            vocabulary: [
              'aprender (to learn)',
              'mejorar (to improve)',
              'el entrenamiento (training)',
              'desarrollar (to develop)',
              'el progreso (progress)',
              'el conocimiento (knowledge)',
              'actualizarse (to update oneself)',
              'crecer (to grow)'
            ],
            examples: [
              ExampleItem(
                  spanish:
                      'Asisto a cursos de capacitación para mejorar mis habilidades en servicio al cliente.',
                  pronunciation:
                      'ah-SEES-toh ah KOOR-sohs deh kah-pah-see-tah-SYOHN PAH-rah meh-hoh-RAHR mees ah-bee-lee-DAH-dehs en sehr-VEE-syoh ahl KLYEHN-teh',
                  english:
                      'I attend training courses to improve my customer service skills.'),
              ExampleItem(
                  spanish:
                      'Quiero aprender más idiomas para comunicarme mejor con los turistas internacionales.',
                  pronunciation:
                      'KYEH-roh ah-prehn-DEHR mahs ee-DYOH-mahs PAH-rah koh-moo-nee-KAHR-meh meh-HOHR kohn lohs too-REES-tahs een-tehr-nah-syoh-NAH-lehs',
                  english:
                      'I want to learn more languages to communicate better with international tourists.'),
            ],
          ),
        ],
      ),
    ];
  }
}
