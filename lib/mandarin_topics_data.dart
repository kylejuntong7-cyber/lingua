import 'package:flutter/material.dart';
import 'mandarin_topics_system.dart';

class MandarinTopicsData {
  static List<MandarinTopicContent> getAllTopics() {
    return [
      _getPinYinBasicsTopic(),
      _getChineseNumbersTopic(),
      _getTellingTimeTopic(),
      _getChineseCalendarTopic(),
      _getBasicVocabularyTopic(),
      _getToneMarksTopic(),
      _getGreetingsTopic(),
      _getHospitalityPhrasesToptic(),
    ];
  }
  // Topic 1: Pin Yin Basics (Enhanced & Comprehensive)
  static MandarinTopicContent _getPinYinBasicsTopic() {
    return MandarinTopicContent(
      id: 'pinyin_basics',
      title: 'Pin Yin Basics',
      description: 'Master the Chinese romanization system',
      color: Colors.blue,
      icon: Icons.text_fields,
      sections: [
        MandarinContentSection(
          id: 'pinyin_intro',
          title: 'Introduction to Pin Yin',
          content:
              'Pin Yin (拼音) is the official romanization system for Standard Mandarin Chinese, developed in the 1950s and officially adopted by the People\'s Republic of China in 1958. It uses the Latin alphabet to represent the sounds of Mandarin Chinese, making it easier for learners to pronounce Chinese characters.\n\n'
              'Pin Yin serves multiple crucial purposes: it helps beginners learn pronunciation before mastering characters, it\'s used for typing Chinese on computers and phones, and it\'s the standard for teaching Mandarin in schools worldwide. The system consists of three main components:\n\n'
              '1. **Initials (声母 shēng mǔ)**: The consonant sounds that begin a syllable (21 total)\n'
              '2. **Finals (韵母 yùn mǔ)**: The vowel sounds that complete a syllable (35 total)\n'
              '3. **Tones (声调 shēng diào)**: The pitch patterns that give meaning to syllables (4 main tones + 1 neutral)\n\n'
              'Understanding that Chinese is a tonal language is essential. The same syllable pronounced with different tones creates completely different words with different meanings. This makes accurate tone pronunciation absolutely critical for effective communication.',
          vocabulary: [
            '拼音 (pīn yīn) - Pin Yin, meaning "spell sound"',
            '声母 (shēng mǔ) - initials/consonants',
            '韵母 (yùn mǔ) - finals/vowels',
            '声调 (shēng diào) - tones',
            '音节 (yīn jié) - syllable'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '妈', pinyin: 'mā', english: 'mother (1st tone)'),
            MandarinExampleItem(
                mandarin: '麻', pinyin: 'má', english: 'hemp (2nd tone)'),
            MandarinExampleItem(
                mandarin: '马', pinyin: 'mǎ', english: 'horse (3rd tone)'),
            MandarinExampleItem(
                mandarin: '骂', pinyin: 'mà', english: 'scold (4th tone)'),
            MandarinExampleItem(
                mandarin: '吗', pinyin: 'ma', english: 'question particle (neutral tone)'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What does Pin Yin help with in learning Mandarin?',
              options: [
                'Writing characters',
                'Pronunciation',
                'Grammar',
                'Vocabulary only'
              ],
              correctAnswer: 1,
              explanation:
                  'Pin Yin is a romanization system that helps learners pronounce Mandarin Chinese correctly.',
            ),
            MandarinPracticeItem(
              question: 'How many main components make up the Pin Yin system?',
              options: ['2 components', '3 components', '4 components', '5 components'],
              correctAnswer: 1,
              explanation:
                  'Pin Yin consists of three main components: initials (consonants), finals (vowels), and tones.',
            ),
            MandarinPracticeItem(
              question: 'Why are tones important in Mandarin Chinese?',
              options: [
                'They make speaking easier',
                'They change the meaning of words',
                'They are optional',
                'They only affect grammar'
              ],
              correctAnswer: 1,
              explanation:
                  'Tones are crucial because the same syllable with different tones creates completely different words with different meanings.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'the_four_tones',
          title: 'The Four Tones of Mandarin',
          content:
              'Mandarin Chinese uses four main tones plus one neutral tone. Each tone is represented by a specific mark above the vowel in Pin Yin:\n\n'
              '**First Tone (一声 yī shēng) - High Level Tone (ā)**\n'
              'Symbolized by a flat line (¯). This tone is high and steady, like singing a sustained high note. Your pitch stays constant throughout. Think of it as saying "ahhh" when the doctor examines your throat.\n\n'
              '**Second Tone (二声 èr shēng) - Rising Tone (á)**\n'
              'Symbolized by a rising line (´). This tone rises from middle to high pitch, like asking "What?" in English when you\'re surprised. Your voice goes up sharply.\n\n'
              '**Third Tone (三声 sān shēng) - Falling-Rising Tone (ǎ)**\n'
              'Symbolized by a dipping line (ˇ). This tone starts mid, dips low, then rises slightly. It\'s like saying "Really?" with skepticism. Note: When followed by another 3rd tone, it becomes a 2nd tone.\n\n'
              '**Fourth Tone (四声 sì shēng) - Falling Tone (à)**\n'
              'Symbolized by a falling line (`). This tone falls sharply from high to low, like giving a firm command "Stop!" It\'s short and decisive.\n\n'
              '**Neutral Tone (轻声 qīng shēng)**\n'
              'No tone mark is used. This tone is light and quick, with no specific pitch contour. It often appears in particles and unstressed syllables.',
          vocabulary: [
            '一声 (yī shēng) - first tone',
            '二声 (èr shēng) - second tone',
            '三声 (sān shēng) - third tone',
            '四声 (sì shēng) - fourth tone',
            '轻声 (qīng shēng) - neutral tone'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '高', pinyin: 'gāo', english: 'tall (1st tone)'),
            MandarinExampleItem(
                mandarin: '国', pinyin: 'guó', english: 'country (2nd tone)'),
            MandarinExampleItem(
                mandarin: '狗', pinyin: 'gǒu', english: 'dog (3rd tone)'),
            MandarinExampleItem(
                mandarin: '够', pinyin: 'gòu', english: 'enough (4th tone)'),
            MandarinExampleItem(
                mandarin: '爸爸', pinyin: 'bà ba', english: 'father (4th + neutral)'),
            MandarinExampleItem(
                mandarin: '哥哥', pinyin: 'gē ge', english: 'older brother (1st + neutral)'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which tone is described as "high and flat"?',
              options: ['Second tone', 'First tone', 'Third tone', 'Fourth tone'],
              correctAnswer: 1,
              explanation: 'The first tone is high and stays level throughout.',
            ),
            MandarinPracticeItem(
              question: 'What happens when two third tones appear together?',
              options: [
                'Both stay third tone',
                'The first becomes second tone',
                'The second becomes first tone',
                'They become neutral'
              ],
              correctAnswer: 1,
              explanation:
                  'When two third tones are together, the first one changes to a second tone.',
            ),
            MandarinPracticeItem(
              question: 'How is the neutral tone marked in Pin Yin?',
              options: [
                'With a dot',
                'With no mark',
                'With a circle',
                'With a dash'
              ],
              correctAnswer: 1,
              explanation: 'The neutral tone has no tone mark above the vowel.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'initials_consonants',
          title: 'Chinese Initials (Consonants) - Complete Guide',
          content:
              'Chinese has 21 initials (consonants) that begin syllables. Understanding these sounds is fundamental to proper pronunciation. Many sounds don\'t exist in English, requiring careful practice.\n\n'
              '**Labial Sounds (唇音 chún yīn) - Lip sounds:**\n'
              '• b, p, m, f - These use the lips. "b" and "p" differ by aspiration (breath release).\n\n'
              '**Alveolar Sounds (舌尖音 shé jiān yīn) - Tongue-tip sounds:**\n'
              '• d, t, n, l - The tongue touches behind the upper teeth.\n\n'
              '**Velar Sounds (舌根音 shé gēn yīn) - Back-of-tongue sounds:**\n'
              '• g, k, h - The back of tongue touches the soft palate.\n\n'
              '**Palatal Sounds (舌面音 shé miàn yīn) - Tongue-surface sounds:**\n'
              '• j, q, x - These are like "j" in "jeep," but with tongue flat. Critical: NEVER pronounce like English "j," "ch," "sh."\n\n'
              '**Retroflex Sounds (翘舌音 qiào shé yīn) - Curled-tongue sounds:**\n'
              '• zh, ch, sh, r - Curl tongue back toward roof of mouth. Very distinct from English.\n\n'
              '**Dental Sibilants (平舌音 píng shé yīn) - Flat-tongue sounds:**\n'
              '• z, c, s - Tongue stays flat against teeth.\n\n'
              '**Key Pronunciation Tips:**\n'
              '- Aspirated vs Unaspirated: p/b, t/d, k/g, q/j, ch/zh, c/z differ by air release\n'
              '- x is like "sh" said with a smile, tongue forward\n'
              '- r is like English "r" but with tongue rolled back\n'
              '- zh, ch, sh require strong tongue curl (retroflex position)',
          vocabulary: [
            'b (不 bù) - like "b" in "bee" but unaspirated',
            'p (泼 pō) - like "p" in "pay" with strong breath',
            'm (摸 mō) - like "m" in "me"',
            'f (佛 fó) - like "f" in "fun"',
            'd (的 de) - like "d" in "do" but unaspirated',
            't (他 tā) - like "t" in "top" with strong breath',
            'n (呢 ne) - like "n" in "no"',
            'l (了 le) - like "l" in "la"',
            'g (哥 gē) - like "g" in "go" but softer',
            'k (可 kě) - like "k" in "kite" with breath',
            'h (喝 hē) - like "h" in "hot" but stronger',
            'j (几 jǐ) - like "j" in "jeep" but tongue flat',
            'q (七 qī) - like "ch" in "cheese" but tongue flat, aspirated',
            'x (西 xī) - between "s" and "sh," tongue forward'
          ],
          examples: [
            MandarinExampleItem(mandarin: '爸', pinyin: 'bà', english: 'dad'),
            MandarinExampleItem(mandarin: '怕', pinyin: 'pà', english: 'afraid'),
            MandarinExampleItem(mandarin: '妈', pinyin: 'mā', english: 'mom'),
            MandarinExampleItem(mandarin: '他', pinyin: 'tā', english: 'he'),
            MandarinExampleItem(mandarin: '大', pinyin: 'dà', english: 'big'),
            MandarinExampleItem(mandarin: '那', pinyin: 'nà', english: 'that'),
            MandarinExampleItem(mandarin: '好', pinyin: 'hǎo', english: 'good'),
            MandarinExampleItem(mandarin: '去', pinyin: 'qù', english: 'go'),
            MandarinExampleItem(mandarin: '小', pinyin: 'xiǎo', english: 'small'),
            MandarinExampleItem(mandarin: '知道', pinyin: 'zhī dào', english: 'know'),
            MandarinExampleItem(mandarin: '吃', pinyin: 'chī', english: 'eat'),
            MandarinExampleItem(mandarin: '是', pinyin: 'shì', english: 'be/is'),
            MandarinExampleItem(mandarin: '字', pinyin: 'zì', english: 'character'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How many initials (consonants) are there in Mandarin?',
              options: ['15', '21', '25', '30'],
              correctAnswer: 1,
              explanation: 'Mandarin Chinese has 21 initials (consonants).',
            ),
            MandarinPracticeItem(
              question: 'What is the main difference between "p" and "b" sounds?',
              options: [
                'Tongue position',
                'Aspiration (breath release)',
                'Lip shape',
                'Volume'
              ],
              correctAnswer: 1,
              explanation:
                  '"p" is aspirated (with breath) while "b" is unaspirated (without strong breath release).',
            ),
            MandarinPracticeItem(
              question: 'Which sounds require curling the tongue back (retroflex)?',
              options: ['j, q, x', 'zh, ch, sh, r', 'z, c, s', 'b, p, m'],
              correctAnswer: 1,
              explanation:
                  'zh, ch, sh, and r are retroflex sounds requiring the tongue to curl back.',
            ),
            MandarinPracticeItem(
              question: 'The sound "x" in Pin Yin is most similar to:',
              options: [
                'English "x" in "box"',
                'Between "s" and "sh"',
                'English "h"',
                'English "k"'
              ],
              correctAnswer: 1,
              explanation:
                  'The Pin Yin "x" is pronounced between English "s" and "sh," made with the tongue forward.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'finals_vowels',
          title: 'Chinese Finals (Vowels) - Comprehensive System',
          content:
              'Finals are the vowel sounds that complete a syllable. There are 35 finals in Mandarin, divided into categories. Finals can stand alone or follow initials. Mastering finals is essential because they carry the tone and complete the syllable structure.\n\n'
              '**Simple Finals (单韵母 dān yùn mǔ) - 6 basic vowels:**\n'
              '• a (阿 ā) - Open mouth wide, like "ah" at the doctor\n'
              '• o (哦 ō) - Round lips, like "or" but shorter\n'
              '• e (鹅 é) - Like "uh" in "duh," tongue mid-back\n'
              '• i (衣 yī) - Like "ee" in "see," tongue high front\n'
              '• u (乌 wū) - Like "oo" in "moon," lips rounded\n'
              '• ü (迂 yū) - Like German "ü" or French "u," lips rounded, tongue forward\n\n'
              '**Compound Finals (复韵母 fù yùn mǔ) - 13 vowel combinations:**\n'
              '• ai, ei, ui, ao, ou, iu, ie, üe, er\n'
              '• These glide between two vowel positions smoothly\n\n'
              '**Nasal Finals (鼻韵母 bí yùn mǔ) - 16 with nasal endings:**\n'
              '• Front nasal (-n): an, en, in, un, ün\n'
              '• Back nasal (-ng): ang, eng, ing, ong, etc.\n'
              '• The distinction between -n and -ng is crucial for meaning\n\n'
              '**Special Finals:**\n'
              '• er (儿 ér) - Retroflex "r" sound, unique to Mandarin\n'
              '• When ü follows j, q, x, or y, the umlaut (¨) is often omitted in writing\n\n'
              '**Pronunciation Keys:**\n'
              '- "e" is NOT like English "e" in "bed" - it\'s more like "uh"\n'
              '- "i" after zh, ch, sh, z, c, s is NOT like "ee" - it\'s a buzzing sound\n'
              '- "u" after j, q, x is actually "ü" but written without dots\n'
              '- Pay attention to tongue and lip positions for accuracy',
          vocabulary: [
            'a - 啊 (ā) - like "a" in "father"',
            'o - 哦 (ō) - like "o" in "or" but shorter',
            'e - 鹅 (é) - like "e" in "her" or "uh"',
            'i - 衣 (yī) - like "ee" in "see"',
            'u - 乌 (wū) - like "oo" in "food"',
            'ü - 鱼 (yú) - like German "ü", lips forward',
            'ai - 爱 (ài) - like "eye"',
            'ei - 诶 (ēi) - like "ay" in "day"',
            'ao - 熬 (áo) - like "ow" in "cow"',
            'ou - 欧 (ōu) - like "o" in "go"',
            'an - 安 (ān) - like "an" in "can"',
            'ang - 昂 (áng) - like "ong" in "song"',
            'er - 儿 (ér) - retroflex "r" sound'
          ],
          examples: [
            MandarinExampleItem(mandarin: '啊', pinyin: 'ā', english: 'ah'),
            MandarinExampleItem(mandarin: '鹅', pinyin: 'é', english: 'goose'),
            MandarinExampleItem(
                mandarin: '衣', pinyin: 'yī', english: 'clothes'),
            MandarinExampleItem(mandarin: '我', pinyin: 'wǒ', english: 'I/me'),
            MandarinExampleItem(mandarin: '爱', pinyin: 'ài', english: 'love'),
            MandarinExampleItem(mandarin: '飞', pinyin: 'fēi', english: 'fly'),
            MandarinExampleItem(mandarin: '高', pinyin: 'gāo', english: 'tall'),
            MandarinExampleItem(mandarin: '走', pinyin: 'zǒu', english: 'walk'),
            MandarinExampleItem(mandarin: '安', pinyin: 'ān', english: 'peace'),
            MandarinExampleItem(mandarin: '冷', pinyin: 'lěng', english: 'cold'),
            MandarinExampleItem(mandarin: '英', pinyin: 'yīng', english: 'English'),
            MandarinExampleItem(mandarin: '东', pinyin: 'dōng', english: 'east'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How many total finals are there in Mandarin Pin Yin?',
              options: ['20', '25', '30', '35'],
              correctAnswer: 3,
              explanation: 'There are 35 finals in Mandarin Chinese.',
            ),
            MandarinPracticeItem(
              question: 'What is the main difference between -n and -ng endings?',
              options: [
                'They are the same',
                '-n is front nasal, -ng is back nasal',
                'Only tone differs',
                'No difference in pronunciation'
              ],
              correctAnswer: 1,
              explanation:
                  '-n is a front nasal sound (tongue touches front) while -ng is a back nasal sound (back of tongue touches soft palate).',
            ),
            MandarinPracticeItem(
              question: 'When ü appears after j, q, or x, how is it written?',
              options: [
                'Always with dots (ü)',
                'As "u" without dots',
                'As "v"',
                'As "iu"'
              ],
              correctAnswer: 1,
              explanation:
                  'When ü follows j, q, or x, the umlaut dots are omitted and it\'s written as "u".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'tone_change_rules',
          title: 'Tone Change Rules (变调规则)',
          content:
              'In natural speech, tones don\'t always stay as marked. Several tone change rules occur automatically in Mandarin. Understanding these rules is crucial for natural-sounding speech.\n\n'
              '**Third Tone Changes (三声变调):**\n'
              '• Two 3rd tones together: First becomes 2nd tone\n'
              '  Example: 你好 (nǐ hǎo) sounds like "ní hǎo"\n'
              '• 3rd tone before 1st, 2nd, 4th tones: Becomes half-third (only dips, doesn\'t rise)\n'
              '  Example: 我说 (wǒ shuō) - the "wǒ" only dips slightly\n\n'
              '**"一" (yī) Tone Changes:**\n'
              '• Before 4th tone: becomes 2nd tone (yī → yí)\n'
              '  Example: 一个 (yí gè) not "yī gè"\n'
              '• Before 1st, 2nd, 3rd tones: becomes 4th tone (yī → yì)\n'
              '  Example: 一天 (yì tiān) not "yī tiān"\n\n'
              '**"不" (bù) Tone Changes:**\n'
              '• Before 4th tone: becomes 2nd tone (bù → bú)\n'
              '  Example: 不是 (bú shì) not "bù shì"\n'
              '• Before other tones: stays 4th tone\n\n'
              '**"Retroflex -r" (儿化 érhuà):**\n'
              '• Some words add "r" sound to the end, changing pronunciation\n'
              '  Example: 这儿 (zhèr) "here" instead of "zhè er"\n\n'
              '**Neutral Tone Rules:**\n'
              '• Second character in reduplication often becomes neutral\n'
              '  Example: 妈妈 (mā ma), 看看 (kàn kan)\n'
              '• Many particles are neutral tone: 吗 (ma), 的 (de), 了 (le)',
          vocabulary: [
            '变调 (biàn diào) - tone change',
            '三声变调 (sān shēng biàn diào) - third tone change',
            '儿化 (érhuà) - r-coloring/retroflex ending',
            '轻声 (qīng shēng) - neutral tone',
            '连读变调 (lián dú biàn diào) - continuous reading tone change'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '你好',
                pinyin: 'nǐ hǎo (→ ní hǎo)',
                english: 'hello'),
            MandarinExampleItem(
                mandarin: '很好', pinyin: 'hěn hǎo', english: 'very good'),
            MandarinExampleItem(
                mandarin: '一个', pinyin: 'yí gè', english: 'one (measure word)'),
            MandarinExampleItem(
                mandarin: '一天', pinyin: 'yì tiān', english: 'one day'),
            MandarinExampleItem(
                mandarin: '不是', pinyin: 'bú shì', english: 'not is'),
            MandarinExampleItem(
                mandarin: '不好', pinyin: 'bù hǎo', english: 'not good'),
            MandarinExampleItem(
                mandarin: '这儿', pinyin: 'zhèr', english: 'here'),
            MandarinExampleItem(
                mandarin: '妈妈', pinyin: 'mā ma', english: 'mom'),
          ],
          practice: [
            MandarinPracticeItem(
              question:
                  'What happens when two third tones appear next to each other?',
              options: [
                'Both stay third tone',
                'First becomes second tone',
                'Second becomes fourth tone',
                'Both become neutral'
              ],
              correctAnswer: 1,
              explanation:
                  'When two third tones are adjacent, the first one changes to second tone.',
            ),
            MandarinPracticeItem(
              question: 'How is "不是" (not is) actually pronounced?',
              options: ['bù shì', 'bú shì', 'bǔ shì', 'bu shì'],
              correctAnswer: 1,
              explanation:
                  '"不" changes from 4th tone to 2nd tone before another 4th tone, so it\'s pronounced "bú shì".',
            ),
            MandarinPracticeItem(
              question: 'In "一个" (one), how is "一" pronounced?',
              options: ['yī', 'yí', 'yì', 'yi'],
              correctAnswer: 1,
              explanation:
                  '"一" becomes 2nd tone (yí) before 4th tone syllables.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'pinyin_spelling_rules',
          title: 'Pin Yin Spelling Rules & Conventions',
          content:
              'Pin Yin follows specific spelling conventions that learners must understand. These rules affect how syllables are written and combined.\n\n'
              '**Spelling Rules for i, u, ü:**\n'
              '• When "i" stands alone as a syllable, write as "yi"\n'
              '  Example: 衣服 is "yī fu" not "ī fu"\n'
              '• When "u" stands alone, write as "wu"\n'
              '  Example: 乌鸦 is "wū yā" not "ū yā"\n'
              '• When "ü" stands alone, write as "yu"\n'
              '  Example: 鱼 is "yú" not "ǘ"\n\n'
              '**J, Q, X Special Rules:**\n'
              '• These can only combine with "i," "u" (actually ü), and their compounds\n'
              '• When writing "ju," "qu," "xu," the "u" is actually "ü" but dots are omitted\n'
              '  Example: 去 is written "qù" but pronounced like "qǜ"\n\n'
              '**Syllable Separation:**\n'
              '• Use apostrophe (\') to separate syllables when vowels meet\n'
              '  Example: 西安 is "Xī\'ān" (not "Xiān" which would be different)\n'
              '• This prevents ambiguity in reading\n\n'
              '**Capitalization:**\n'
              '• Capitalize first letter of sentences and proper nouns\n'
              '  Example: "Běijīng" (Beijing), "Zhōngguó" (China)\n'
              '• Names: capitalize each syllable or write as one word with first letter capitalized\n\n'
              '**Tone Mark Placement:**\n'
              '• Always place on the main vowel: a, o, e take priority\n'
              '• If "i" and "u" together, mark the second one\n'
              '  Example: liú (not líu), guī (not guí)\n'
              '• When marking "i," the dot disappears: "nǐ" not "nǐ"\n\n'
              '**ü Dot Rules:**\n'
              '• Keep dots (ü) after: l, n\n'
              '  Example: lǜ (绿 green), nǚ (女 female)\n'
              '• Omit dots after: j, q, x, y\n'
              '  Example: ju (居), qu (去), xu (需)',
          vocabulary: [
            '拼写规则 (pīn xiě guī zé) - spelling rules',
            '隔音符号 (gé yīn fú hào) - syllable separator (apostrophe)',
            '声调标注 (shēng diào biāo zhù) - tone marking',
            '大写 (dà xiě) - capital letter',
            '小写 (xiǎo xiě) - lowercase letter'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '西安', pinyin: 'Xī\'ān', english: 'Xi\'an (city)'),
            MandarinExampleItem(
                mandarin: '绿色', pinyin: 'lǜ sè', english: 'green color'),
            MandarinExampleItem(
                mandarin: '女人', pinyin: 'nǚ rén', english: 'woman'),
            MandarinExampleItem(
                mandarin: '去', pinyin: 'qù', english: 'go (ü without dots)'),
            MandarinExampleItem(
                mandarin: '鱼', pinyin: 'yú', english: 'fish (ü as yu)'),
            MandarinExampleItem(
                mandarin: '一起', pinyin: 'yì qǐ', english: 'together'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How should "衣" (clothes) be written in Pin Yin?',
              options: ['ī', 'yi', 'ii', 'y'],
              correctAnswer: 1,
              explanation:
                  'When "i" stands alone, it should be written as "yi".',
            ),
            MandarinPracticeItem(
              question:
                  'In the syllable "liu," where should the tone mark be placed?',
              options: [
                'On the l',
                'On the i',
                'On the u',
                'Between i and u'
              ],
              correctAnswer: 2,
              explanation:
                  'When "i" and "u" appear together, the tone mark goes on the second vowel (u).',
            ),
            MandarinPracticeItem(
              question:
                  'Why is 西安 written as "Xī\'ān" with an apostrophe?',
              options: [
                'For decoration',
                'To separate syllables and prevent confusion',
                'To indicate a pause',
                'It\'s optional'
              ],
              correctAnswer: 1,
              explanation:
                  'The apostrophe separates syllables when vowels meet to prevent ambiguity.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'common_mistakes',
          title: 'Common Pin Yin Mistakes & How to Avoid Them',
          content:
              'Even advanced learners make Pin Yin mistakes. Being aware of these common errors helps you develop accurate pronunciation from the start.\n\n'
              '**Mistake 1: Confusing Similar Sounds**\n'
              '• zh/z, ch/c, sh/s - Retroflex vs dental position\n'
              '  ❌ Wrong: Pronouncing 知道 (zhī dào) like "zī dào"\n'
              '  ✅ Right: Curl tongue back for "zh"\n\n'
              '• j/zh, q/ch, x/sh - Palatal vs retroflex\n'
              '  ❌ Wrong: Pronouncing 鸡 (jī) like English "gee"\n'
              '  ✅ Right: Keep tongue flat and forward for "j"\n\n'
              '**Mistake 2: Tone Errors**\n'
              '• Ignoring tones completely\n'
              '  ❌ Wrong: Saying all syllables with same pitch\n'
              '  ✅ Right: Practice each tone distinctly\n\n'
              '• 3rd tone too exaggerated\n'
              '  ❌ Wrong: Full dip-and-rise in continuous speech\n'
              '  ✅ Right: Often just a low tone in natural speech\n\n'
              '**Mistake 3: Incorrect "e" Pronunciation**\n'
              '• Pronouncing "e" like English "e" in "bed"\n'
              '  ❌ Wrong: "de" sounds like "deh"\n'
              '  ✅ Right: "de" sounds like "duh"\n\n'
              '**Mistake 4: Missing Aspiration**\n'
              '• Not distinguishing p/b, t/d, k/g, q/j, ch/zh, c/z\n'
              '  ❌ Wrong: 朋友 (péng yǒu) sounds like "béng yǒu"\n'
              '  ✅ Right: Strong breath with "p" sound\n\n'
              '**Mistake 5: Nasal Confusion**\n'
              '• Mixing up -n and -ng endings\n'
              '  ❌ Wrong: 天安门 (Tiān\'ān mén) said with -ng endings\n'
              '  ✅ Right: Clear distinction between -n (front) and -ng (back)\n\n'
              '**Mistake 6: Neutral Tone Issues**\n'
              '• Giving full tone to neutral tone syllables\n'
              '  ❌ Wrong: 妈妈 as "mā mā" (both 1st tone)\n'
              '  ✅ Right: "mā ma" (second syllable light and quick)\n\n'
              '**Practice Tips:**\n'
              '• Record yourself and compare with native speakers\n'
              '• Practice minimal pairs (e.g., sī vs shī, jī vs zhī)\n'
              '• Use tongue twisters to build muscle memory\n'
              '• Get feedback from teachers or native speakers\n'
              '• Don\'t be afraid to over-exaggerate initially',
          vocabulary: [
            '错误 (cuò wù) - mistake/error',
            '发音 (fā yīn) - pronunciation',
            '区别 (qū bié) - distinction/difference',
            '练习 (liàn xí) - practice',
            '改正 (gǎi zhèng) - to correct',
            '注意 (zhù yì) - pay attention to'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '是 vs 市',
                pinyin: 'shì vs shì',
                english: 'is (4th) vs market (4th) - tone is crucial!'),
            MandarinExampleItem(
                mandarin: '吃 vs 七',
                pinyin: 'chī vs qī',
                english: 'eat vs seven - ch vs q distinction'),
            MandarinExampleItem(
                mandarin: '资 vs 知',
                pinyin: 'zī vs zhī',
                english: 'capital vs know - z vs zh distinction'),
            MandarinExampleItem(
                mandarin: '西 vs 诗',
                pinyin: 'xī vs shī',
                english: 'west vs poetry - x vs sh distinction'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is the most common mistake with the "e" sound?',
              options: [
                'Making it too long',
                'Pronouncing like English "eh" instead of "uh"',
                'Making it too soft',
                'Adding an "r" sound'
              ],
              correctAnswer: 1,
              explanation:
                  'The Pin Yin "e" should sound like "uh" in "duh," not "eh" as in English "bed".',
            ),
            MandarinPracticeItem(
              question:
                  'What distinguishes "p" from "b" in Chinese pronunciation?',
              options: [
                'Tongue position',
                'Aspiration (breath release)',
                'Lip rounding',
                'Voice pitch'
              ],
              correctAnswer: 1,
              explanation:
                  '"p" is aspirated with strong breath release, while "b" is unaspirated.',
            ),
            MandarinPracticeItem(
              question:
                  'How should the second syllable in 妈妈 (mā ma) be pronounced?',
              options: [
                'Same as first (mā)',
                'Light and quick (neutral tone)',
                'With 3rd tone',
                'With 4th tone'
              ],
              correctAnswer: 1,
              explanation:
                  'The second syllable is neutral tone - light, quick, and unstressed.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'practice_exercises',
          title: 'Comprehensive Practice Exercises',
          content:
              'Practice is essential for mastering Pin Yin. These exercises cover all aspects of the romanization system.\n\n'
              '**Exercise 1: Tone Recognition**\n'
              'Listen and identify which tone you hear. Practice distinguishing between similar tones, especially 2nd and 3rd tones.\n\n'
              '**Exercise 2: Initial Practice**\n'
              'Practice minimal pairs to distinguish similar sounds:\n'
              '• b-p: 八(bā) vs 怕(pà)\n'
              '• d-t: 打(dǎ) vs 他(tā)\n'
              '• g-k: 哥(gē) vs 课(kè)\n'
              '• j-q: 鸡(jī) vs 七(qī)\n'
              '• zh-z: 知(zhī) vs 资(zī)\n'
              '• ch-c: 吃(chī) vs 刺(cì)\n'
              '• sh-s: 是(shì) vs 四(sì)\n\n'
              '**Exercise 3: Finals Mastery**\n'
              'Practice compound finals and nasal endings:\n'
              '• ai vs ei: 爱(ài) vs 诶(éi)\n'
              '• an vs ang: 安(ān) vs 昂(áng)\n'
              '• en vs eng: 恩(ēn) vs 亨(hēng)\n'
              '• in vs ing: 因(yīn) vs 英(yīng)\n\n'
              '**Exercise 4: Tone Combinations**\n'
              'Practice two-syllable words with different tone combinations:\n'
              '• 1+1: 妈妈 (mā mā)\n'
              '• 1+2: 开门 (kāi mén)\n'
              '• 1+3: 天好 (tiān hǎo)\n'
              '• 1+4: 今天 (jīn tiān)\n'
              '• 3+3: 你好 (nǐ hǎo → ní hǎo)\n\n'
              '**Exercise 5: Tongue Twisters (绕口令)**\n'
              'These challenge your articulation:\n'
              '• 四是四，十是十 (Sì shì sì, shí shì shí)\n'
              '• 吃葡萄不吐葡萄皮 (Chī pú táo bù tǔ pú táo pí)\n\n'
              '**Daily Practice Routine:**\n'
              '1. Start with 5 minutes of tone practice\n'
              '2. Focus on one difficult initial pair per day\n'
              '3. Practice 10 new syllables with all tone combinations\n'
              '4. Read Pin Yin passages aloud\n'
              '5. Record yourself and self-correct',
          vocabulary: [
            '练习 (liàn xí) - practice/exercise',
            '绕口令 (rào kǒu lìng) - tongue twister',
            '发音练习 (fā yīn liàn xí) - pronunciation practice',
            '听力 (tīng lì) - listening',
            '口语 (kǒu yǔ) - speaking'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '四是四',
                pinyin: 'sì shì sì',
                english: 'four is four (tongue twister)'),
            MandarinExampleItem(
                mandarin: '十是十',
                pinyin: 'shí shì shí',
                english: 'ten is ten'),
            MandarinExampleItem(
                mandarin: '今天天气很好',
                pinyin: 'jīn tiān tiān qì hěn hǎo',
                english: 'today\'s weather is very good'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which tone combination appears in "你好"?',
              options: ['1st + 3rd', '3rd + 3rd', '2nd + 3rd', '3rd + 2nd'],
              correctAnswer: 1,
              explanation:
                  '"你好" is 3rd tone + 3rd tone, but the first changes to 2nd in speech.',
            ),
            MandarinPracticeItem(
              question:
                  'What is the purpose of practicing tongue twisters (绕口令)?',
              options: [
                'To memorize vocabulary',
                'To improve articulation and pronunciation',
                'To learn grammar',
                'To practice writing'
              ],
              correctAnswer: 1,
              explanation:
                  'Tongue twisters help develop clear articulation and train muscle memory for difficult sound combinations.',
            ),
            MandarinPracticeItem(
              question:
                  'Which pair of sounds is most commonly confused by beginners?',
              options: ['b and m', 'zh and z', 'l and n', 'f and h'],
              correctAnswer: 1,
              explanation:
                  'zh (retroflex) and z (dental) are commonly confused because both sound somewhat similar but require different tongue positions.',
            ),
          ],
        ),
      ],
    );
  }
  
  // Topic 2: Chinese Numbers (Enhanced)
  static MandarinTopicContent _getChineseNumbersTopic() {
    return MandarinTopicContent(
      id: 'chinese_numbers',
      title: 'Chinese Numbers',
      description: 'Learn to count and use numbers in Mandarin',
      color: Colors.orange,
      icon: Icons.calculate,
      sections: [
        MandarinContentSection(
          id: 'numbers_1_10',
          title: 'Numbers 1-10',
          content:
              'Chinese numbers are remarkably logical and form the building blocks for all numerical expressions in Mandarin. The numbers 1-10 are: 一 (yī), 二 (èr), 三 (sān), 四 (sì), 五 (wǔ), 六 (liù), 七 (qī), 八 (bā), 九 (jiǔ), 十 (shí). Each character represents both the concept and the spoken word. Interestingly, the characters for 1, 2, and 3 (一, 二, 三) visually represent counting strokes, making them easy to remember. The number 4 (四) is sometimes considered unlucky in Chinese culture because it sounds similar to 死 (sǐ - death).',
          vocabulary: [
            '数字 (shù zì - number)',
            '数 (shǔ - to count)',
            '一 (yī - one)',
            '零 (líng - zero)',
            '个 (gè - measure word for counting)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '零', pinyin: 'líng', english: '0'),
            MandarinExampleItem(mandarin: '一', pinyin: 'yī', english: '1'),
            MandarinExampleItem(mandarin: '二', pinyin: 'èr', english: '2'),
            MandarinExampleItem(mandarin: '三', pinyin: 'sān', english: '3'),
            MandarinExampleItem(mandarin: '四', pinyin: 'sì', english: '4'),
            MandarinExampleItem(mandarin: '五', pinyin: 'wǔ', english: '5'),
            MandarinExampleItem(mandarin: '六', pinyin: 'liù', english: '6'),
            MandarinExampleItem(mandarin: '七', pinyin: 'qī', english: '7'),
            MandarinExampleItem(mandarin: '八', pinyin: 'bā', english: '8'),
            MandarinExampleItem(mandarin: '九', pinyin: 'jiǔ', english: '9'),
            MandarinExampleItem(mandarin: '十', pinyin: 'shí', english: '10'),
            MandarinExampleItem(mandarin: '一个苹果', pinyin: 'yī gè píng guǒ', english: 'one apple'),
            MandarinExampleItem(mandarin: '三本书', pinyin: 'sān běn shū', english: 'three books'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "5" in Mandarin?',
              options: ['sì', 'wǔ', 'liù', 'qī'],
              correctAnswer: 1,
              explanation: '五 (wǔ) is the Mandarin word for "5".',
            ),
            MandarinPracticeItem(
              question: 'Which number is considered unlucky in Chinese culture?',
              options: ['三 (sān)', '四 (sì)', '六 (liù)', '八 (bā)'],
              correctAnswer: 1,
              explanation: '四 (sì) sounds like 死 (sǐ - death), making it unlucky.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'numbers_11_100',
          title: 'Numbers 11-100',
          content:
              'Chinese numbers follow an incredibly logical pattern that makes counting intuitive once you understand the system. Numbers 11-19 are formed by combining 十 (shí - ten) with the single digit: 十一 (shí yī) = "ten-one" = 11, 十二 (shí èr) = "ten-two" = 12. For multiples of ten (20, 30, 40, etc.), place the digit before 十: 二十 (èr shí) = "two-ten" = 20, 三十 (sān shí) = "three-ten" = 30. For numbers in between, combine both patterns: 二十一 (èr shí yī) = "two-ten-one" = 21. This systematic approach continues all the way to 九十九 (jiǔ shí jiǔ) = 99.',
          vocabulary: [
            '十 (shí - ten)',
            '百 (bǎi - hundred)',
            '十一 (shí yī - eleven)',
            '多少 (duō shao - how many)',
            '几 (jǐ - how many, for numbers under 10)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '十一', pinyin: 'shí yī', english: '11'),
            MandarinExampleItem(mandarin: '十五', pinyin: 'shí wǔ', english: '15'),
            MandarinExampleItem(mandarin: '十九', pinyin: 'shí jiǔ', english: '19'),
            MandarinExampleItem(mandarin: '二十', pinyin: 'èr shí', english: '20'),
            MandarinExampleItem(mandarin: '三十五', pinyin: 'sān shí wǔ', english: '35'),
            MandarinExampleItem(mandarin: '四十八', pinyin: 'sì shí bā', english: '48'),
            MandarinExampleItem(mandarin: '六十六', pinyin: 'liù shí liù', english: '66'),
            MandarinExampleItem(mandarin: '九十九', pinyin: 'jiǔ shí jiǔ', english: '99'),
            MandarinExampleItem(mandarin: '一百', pinyin: 'yī bǎi', english: '100'),
            MandarinExampleItem(mandarin: '你多大？', pinyin: 'nǐ duō dà?', english: 'How old are you?'),
            MandarinExampleItem(mandarin: '我二十五岁', pinyin: 'wǒ èr shí wǔ suì', english: 'I am 25 years old'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "25" in Mandarin?',
              options: ['二十五', '五二十', '三十五', '二十十'],
              correctAnswer: 0,
              explanation: '二十五 (èr shí wǔ) = 2×10 + 5 = 25.',
            ),
            MandarinPracticeItem(
              question: 'What is 47 in Mandarin?',
              options: ['三十七', '四十七', '五十七', '四十四'],
              correctAnswer: 1,
              explanation: '四十七 (sì shí qī) = 4×10 + 7 = 47.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'larger_numbers',
          title: 'Larger Numbers (100-10,000)',
          content:
              'As numbers get larger, Chinese maintains its logical structure. For hundreds, use: digit + 百 (bǎi). Example: 三百 (sān bǎi) = 300. For thousands, use: digit + 千 (qiān). Example: 八千 (bā qiān) = 8,000. An important rule: Use 两 (liǎng) instead of 二 (èr) before 百, 千, and 万 when meaning "two hundred," "two thousand," etc. So it\'s 两百 (liǎng bǎi) not 二百 for 200. When combining units, say them in descending order: 三千五百 (sān qiān wǔ bǎi) = 3,500. For zero placeholders within numbers, use 零 (líng): 三千零五 (sān qiān líng wǔ) = 3,005.',
          vocabulary: [
            '百 (bǎi - hundred)',
            '千 (qiān - thousand)',
            '万 (wàn - ten thousand)',
            '两 (liǎng - two, used before measure words)',
            '零 (líng - zero, as a placeholder)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一百', pinyin: 'yī bǎi', english: '100'),
            MandarinExampleItem(mandarin: '两百', pinyin: 'liǎng bǎi', english: '200'),
            MandarinExampleItem(mandarin: '五百', pinyin: 'wǔ bǎi', english: '500'),
            MandarinExampleItem(mandarin: '一千', pinyin: 'yī qiān', english: '1,000'),
            MandarinExampleItem(mandarin: '两千', pinyin: 'liǎng qiān', english: '2,000'),
            MandarinExampleItem(mandarin: '三千五百', pinyin: 'sān qiān wǔ bǎi', english: '3,500'),
            MandarinExampleItem(mandarin: '六千七百八十九', pinyin: 'liù qiān qī bǎi bā shí jiǔ', english: '6,789'),
            MandarinExampleItem(mandarin: '一万', pinyin: 'yī wàn', english: '10,000'),
            MandarinExampleItem(mandarin: '两万', pinyin: 'liǎng wàn', english: '20,000'),
            MandarinExampleItem(mandarin: '十万', pinyin: 'shí wàn', english: '100,000'),
            MandarinExampleItem(mandarin: '三千零五', pinyin: 'sān qiān líng wǔ', english: '3,005'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "200" in Mandarin?',
              options: ['二百', '两百', '二千', '两千'],
              correctAnswer: 1,
              explanation: '两百 (liǎng bǎi) is correct. Use 两 (liǎng) before 百, 千, and 万.',
            ),
            MandarinPracticeItem(
              question: 'What is 5,600 in Mandarin?',
              options: ['五千六', '五千六十', '五千六百', '五百六十'],
              correctAnswer: 2,
              explanation: '五千六百 (wǔ qiān liù bǎi) = 5,000 + 600 = 5,600.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'very_large_numbers',
          title: 'Very Large Numbers',
          content:
              'Chinese has a unique system for very large numbers. The key unit is 万 (wàn), which equals 10,000. This differs from Western systems that group by thousands. After 万, the next major unit is 亿 (yì) = 100,000,000 (one hundred million). Examples: 五万 (wǔ wàn) = 50,000, 十万 (shí wàn) = 100,000, 一百万 (yī bǎi wàn) = 1,000,000. For numbers like 25,000, think "two wan five thousand": 两万五千 (liǎng wàn wǔ qiān). In casual speech, people often abbreviate: 两万五 (liǎng wàn wǔ) for 25,000.',
          vocabulary: [
            '万 (wàn - ten thousand)',
            '十万 (shí wàn - hundred thousand)',
            '百万 (bǎi wàn - million)',
            '千万 (qiān wàn - ten million)',
            '亿 (yì - hundred million)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一万', pinyin: 'yī wàn', english: '10,000'),
            MandarinExampleItem(mandarin: '五万', pinyin: 'wǔ wàn', english: '50,000'),
            MandarinExampleItem(mandarin: '十万', pinyin: 'shí wàn', english: '100,000'),
            MandarinExampleItem(mandarin: '一百万', pinyin: 'yī bǎi wàn', english: '1,000,000'),
            MandarinExampleItem(mandarin: '两万五千', pinyin: 'liǎng wàn wǔ qiān', english: '25,000'),
            MandarinExampleItem(mandarin: '三十五万', pinyin: 'sān shí wǔ wàn', english: '350,000'),
            MandarinExampleItem(mandarin: '一千万', pinyin: 'yī qiān wàn', english: '10,000,000'),
            MandarinExampleItem(mandarin: '一亿', pinyin: 'yī yì', english: '100,000,000'),
            MandarinExampleItem(mandarin: '这个房子五百万', pinyin: 'zhè gè fáng zi wǔ bǎi wàn', english: 'This house is 5 million'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How many zeros are in 一万 (yī wàn)?',
              options: ['3 zeros', '4 zeros', '5 zeros', '6 zeros'],
              correctAnswer: 1,
              explanation: '一万 (yī wàn) = 10,000, which has 4 zeros.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'ordinal_numbers',
          title: 'Ordinal Numbers',
          content:
              'Creating ordinal numbers (first, second, third) in Chinese is simple: add 第 (dì) before the cardinal number. For example: 第一 (dì yī) = first, 第二 (dì èr) = second, 第三 (dì sān) = third. This pattern continues indefinitely: 第十 (dì shí) = tenth, 第二十一 (dì èr shí yī) = twenty-first. Ordinal numbers are commonly used for floors in buildings, rankings, dates, and sequences.',
          vocabulary: [
            '第 (dì - ordinal prefix)',
            '第一 (dì yī - first)',
            '第二 (dì èr - second)',
            '名次 (míng cì - ranking)',
            '楼 (lóu - floor/building)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '第一', pinyin: 'dì yī', english: 'first'),
            MandarinExampleItem(mandarin: '第二', pinyin: 'dì èr', english: 'second'),
            MandarinExampleItem(mandarin: '第三', pinyin: 'dì sān', english: 'third'),
            MandarinExampleItem(mandarin: '第五', pinyin: 'dì wǔ', english: 'fifth'),
            MandarinExampleItem(mandarin: '第十', pinyin: 'dì shí', english: 'tenth'),
            MandarinExampleItem(mandarin: '第一百', pinyin: 'dì yī bǎi', english: 'hundredth'),
            MandarinExampleItem(mandarin: '我住在第三楼', pinyin: 'wǒ zhù zài dì sān lóu', english: 'I live on the third floor'),
            MandarinExampleItem(mandarin: '他是第一名', pinyin: 'tā shì dì yī míng', english: 'He is first place'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "fifth" in Mandarin?',
              options: ['五', '第五', '五第', '第五个'],
              correctAnswer: 1,
              explanation: '第五 (dì wǔ) means "fifth". Add 第 before the number.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'fractions_decimals',
          title: 'Fractions and Decimals',
          content:
              'For fractions, Chinese uses 分之 (fēn zhī). The denominator comes first, followed by 分之, then the numerator: 三分之一 (sān fēn zhī yī) = one-third (literally: "three parts of one"). For decimals, use 点 (diǎn) as the decimal point: 三点五 (sān diǎn wǔ) = 3.5. Each digit after the decimal point is read individually: 三点一四 (sān diǎn yī sì) = 3.14.',
          vocabulary: [
            '分之 (fēn zhī - fraction marker)',
            '点 (diǎn - decimal point)',
            '一半 (yī bàn - half)',
            '四分之一 (sì fēn zhī yī - one quarter)',
            '百分之 (bǎi fēn zhī - percent)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '二分之一', pinyin: 'èr fēn zhī yī', english: '1/2 (one half)'),
            MandarinExampleItem(mandarin: '三分之一', pinyin: 'sān fēn zhī yī', english: '1/3 (one third)'),
            MandarinExampleItem(mandarin: '四分之三', pinyin: 'sì fēn zhī sān', english: '3/4 (three quarters)'),
            MandarinExampleItem(mandarin: '五分之二', pinyin: 'wǔ fēn zhī èr', english: '2/5 (two fifths)'),
            MandarinExampleItem(mandarin: '一点五', pinyin: 'yī diǎn wǔ', english: '1.5'),
            MandarinExampleItem(mandarin: '三点一四', pinyin: 'sān diǎn yī sì', english: '3.14'),
            MandarinExampleItem(mandarin: '零点五', pinyin: 'líng diǎn wǔ', english: '0.5'),
            MandarinExampleItem(mandarin: '百分之五十', pinyin: 'bǎi fēn zhī wǔ shí', english: '50%'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "1/4" (one quarter) in Mandarin?',
              options: ['一分之四', '四分之一', '四点一', '一四分'],
              correctAnswer: 1,
              explanation: '四分之一 (sì fēn zhī yī) = 1/4. Denominator + 分之 + numerator.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'measure_words_numbers',
          title: 'Numbers with Measure Words',
          content:
              'In Chinese, you cannot directly combine a number with a noun. You must use a measure word (量词 liàng cí) between them. The general measure word is 个 (gè), but many nouns have specific measure words. Pattern: Number + Measure Word + Noun. Examples: 一个人 (yī gè rén) = one person, 三本书 (sān běn shū) = three books, 两杯茶 (liǎng bēi chá) = two cups of tea. Learning the correct measure word is essential for natural-sounding Chinese.',
          vocabulary: [
            '个 (gè - general measure word)',
            '本 (běn - for books)',
            '杯 (bēi - for cups)',
            '只 (zhī - for animals)',
            '张 (zhāng - for flat objects)',
            '辆 (liàng - for vehicles)',
            '件 (jiàn - for clothing/matters)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一个人', pinyin: 'yī gè rén', english: 'one person'),
            MandarinExampleItem(mandarin: '两个苹果', pinyin: 'liǎng gè píng guǒ', english: 'two apples'),
            MandarinExampleItem(mandarin: '三本书', pinyin: 'sān běn shū', english: 'three books'),
            MandarinExampleItem(mandarin: '五只猫', pinyin: 'wǔ zhī māo', english: 'five cats'),
            MandarinExampleItem(mandarin: '四张纸', pinyin: 'sì zhāng zhǐ', english: 'four sheets of paper'),
            MandarinExampleItem(mandarin: '六辆车', pinyin: 'liù liàng chē', english: 'six cars'),
            MandarinExampleItem(mandarin: '七件衣服', pinyin: 'qī jiàn yī fu', english: 'seven pieces of clothing'),
            MandarinExampleItem(mandarin: '十杯水', pinyin: 'shí bēi shuǐ', english: 'ten cups of water'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "three books" in Mandarin?',
              options: ['三书', '三个书', '三本书', '书三'],
              correctAnswer: 2,
              explanation: '三本书 (sān běn shū). Use 本 (běn) as the measure word for books.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'phone_numbers_dates',
          title: 'Phone Numbers and Dates',
          content:
              'Phone numbers are read digit by digit in Chinese. For example, 138-0000-1234 would be: 一三八，零零零零，一二三四 (yī sān bā, líng líng líng líng, yī èr sān sì). Note that each digit is pronounced individually. For dates, Chinese uses the format: Year + 年 (nián) + Month + 月 (yuè) + Day + 日/号 (rì/hào). Example: 2025年11月16日 (èr líng èr wǔ nián shí yī yuè shí liù rì) = November 16, 2025. Days of the week use 星期 (xīng qī) + number: 星期一 (xīng qī yī) = Monday.',
          vocabulary: [
            '电话号码 (diàn huà hào mǎ - phone number)',
            '年 (nián - year)',
            '月 (yuè - month)',
            '日/号 (rì/hào - day)',
            '星期 (xīng qī - week)',
            '今天 (jīn tiān - today)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我的电话是一三五，一二三四，五六七八', pinyin: 'wǒ de diàn huà shì yī sān wǔ, yī èr sān sì, wǔ liù qī bā', english: 'My phone number is 135-1234-5678'),
            MandarinExampleItem(mandarin: '二零二五年', pinyin: 'èr líng èr wǔ nián', english: 'year 2025'),
            MandarinExampleItem(mandarin: '三月', pinyin: 'sān yuè', english: 'March'),
            MandarinExampleItem(mandarin: '十五号', pinyin: 'shí wǔ hào', english: '15th day'),
            MandarinExampleItem(mandarin: '星期一', pinyin: 'xīng qī yī', english: 'Monday'),
            MandarinExampleItem(mandarin: '星期天', pinyin: 'xīng qī tiān', english: 'Sunday'),
            MandarinExampleItem(mandarin: '今天是十一月十六号', pinyin: 'jīn tiān shì shí yī yuè shí liù hào', english: 'Today is November 16th'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "Monday" in Mandarin?',
              options: ['星期一', '星期二', '一星期', '第一天'],
              correctAnswer: 0,
              explanation: '星期一 (xīng qī yī) means Monday. 星期 + number (1-6) for weekdays.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'money_prices',
          title: 'Money and Prices',
          content:
              'Chinese currency is the Renminbi (RMB), with the main unit being 元 (yuán), colloquially called 块 (kuài). Smaller units are 角 (jiǎo/máo) = 0.1 yuan and 分 (fēn) = 0.01 yuan. To express prices, say the number followed by the currency unit: 五块钱 (wǔ kuài qián) = 5 yuan. For prices with decimals: 三块五 (sān kuài wǔ) = 3.5 yuan, or more formally 三块五毛 (sān kuài wǔ máo). When asking prices, use 多少钱？(duō shao qián?) = "How much money?"',
          vocabulary: [
            '钱 (qián - money)',
            '元 (yuán - yuan, formal)',
            '块 (kuài - yuan, colloquial)',
            '角/毛 (jiǎo/máo - 0.1 yuan)',
            '分 (fēn - 0.01 yuan)',
            '多少钱 (duō shao qián - how much money)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '五块钱', pinyin: 'wǔ kuài qián', english: '5 yuan'),
            MandarinExampleItem(mandarin: '十五块', pinyin: 'shí wǔ kuài', english: '15 yuan'),
            MandarinExampleItem(mandarin: '三块五', pinyin: 'sān kuài wǔ', english: '3.5 yuan'),
            MandarinExampleItem(mandarin: '两块五毛', pinyin: 'liǎng kuài wǔ máo', english: '2.5 yuan'),
            MandarinExampleItem(mandarin: '一百块', pinyin: 'yī bǎi kuài', english: '100 yuan'),
            MandarinExampleItem(mandarin: '这个多少钱？', pinyin: 'zhè gè duō shao qián?', english: 'How much is this?'),
            MandarinExampleItem(mandarin: '太贵了！', pinyin: 'tài guì le!', english: 'Too expensive!'),
            MandarinExampleItem(mandarin: '便宜一点', pinyin: 'pián yi yī diǎn', english: 'A little cheaper'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you ask "How much is this?" in Mandarin?',
              options: ['这个多少？', '多少钱？', '这个多少钱？', '钱多少？'],
              correctAnswer: 2,
              explanation: '这个多少钱？(zhè gè duō shao qián?) = "How much is this?"',
            ),
          ],
        ),
      ],
    );
  }
 // Topic 3: Telling Time (Enhanced)
  static MandarinTopicContent _getTellingTimeTopic() {
    return MandarinTopicContent(
      id: 'telling_time',
      title: 'Telling Time',
      description: 'Master telling time in Mandarin Chinese',
      color: Colors.indigo,
      icon: Icons.access_time,
      sections: [
        MandarinContentSection(
          id: 'hours',
          title: 'Hours (点 System)',
          content:
              'Chinese uses a 12-hour clock system in everyday conversation, though 24-hour format appears in schedules and formal contexts. To tell hours, use the number + 点 (diǎn), which literally means "point" or "dot". Examples: 一点 (yī diǎn) = 1:00, 两点 (liǎng diǎn) = 2:00. Important: Always use 两 (liǎng) instead of 二 (èr) for "two o\'clock". The full form is 点钟 (diǎn zhōng), but 钟 is usually omitted in casual speech. For emphasis or clarity, you can say 整 (zhěng) after the hour to mean "exactly" or "sharp": 三点整 (sān diǎn zhěng) = exactly 3:00.',
          vocabulary: [
            '点 (diǎn - o\'clock)',
            '点钟 (diǎn zhōng - o\'clock/hour)',
            '时间 (shí jiān - time)',
            '整 (zhěng - exactly/sharp)',
            '几点 (jǐ diǎn - what time)',
            '现在 (xiàn zài - now)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一点', pinyin: 'yī diǎn', english: '1:00'),
            MandarinExampleItem(mandarin: '两点', pinyin: 'liǎng diǎn', english: '2:00'),
            MandarinExampleItem(mandarin: '三点', pinyin: 'sān diǎn', english: '3:00'),
            MandarinExampleItem(mandarin: '五点', pinyin: 'wǔ diǎn', english: '5:00'),
            MandarinExampleItem(mandarin: '八点', pinyin: 'bā diǎn', english: '8:00'),
            MandarinExampleItem(mandarin: '十点', pinyin: 'shí diǎn', english: '10:00'),
            MandarinExampleItem(mandarin: '十一点', pinyin: 'shí yī diǎn', english: '11:00'),
            MandarinExampleItem(mandarin: '十二点', pinyin: 'shí èr diǎn', english: '12:00'),
            MandarinExampleItem(mandarin: '九点整', pinyin: 'jiǔ diǎn zhěng', english: '9:00 sharp'),
            MandarinExampleItem(mandarin: '现在几点？', pinyin: 'xiàn zài jǐ diǎn?', english: 'What time is it now?'),
            MandarinExampleItem(mandarin: '现在三点', pinyin: 'xiàn zài sān diǎn', english: 'It\'s 3:00 now'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "5:00" in Mandarin?',
              options: ['五点', '十点', '五十点', '点五'],
              correctAnswer: 0,
              explanation: '五点 (wǔ diǎn) means 5 o\'clock.',
            ),
            MandarinPracticeItem(
              question: 'Which is correct for "2:00"?',
              options: ['二点', '两点', '点二', '二点钟'],
              correctAnswer: 1,
              explanation: '两点 (liǎng diǎn) is correct. Use 两 (liǎng), not 二 (èr), for "two" when telling time.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'minutes',
          title: 'Minutes (分 System)',
          content:
              'Minutes are expressed with 分 (fēn) after the number. The structure is: Hour + 点 + Minute + 分. Example: 三点十五分 (sān diǎn shí wǔ fēn) = 3:15. In casual conversation, 分 can be omitted: 三点十五 (sān diǎn shí wǔ). For special times: 半 (bàn) = half past/30 minutes (e.g., 四点半 = 4:30), 一刻 (yī kè) = quarter/15 minutes, 三刻 (sān kè) = three quarters/45 minutes. Zero minutes uses 零 (líng): 三点零五分 (sān diǎn líng wǔ fēn) = 3:05. When expressing "to" the hour, you can say 差 (chà) + minutes + 分 + hour + 点: 差十分三点 (chà shí fēn sān diǎn) = 2:50 (10 minutes to 3).',
          vocabulary: [
            '分 (fēn - minute)',
            '分钟 (fēn zhōng - minute)',
            '半 (bàn - half)',
            '刻 (kè - quarter)',
            '差 (chà - lacking/to the hour)',
            '零 (líng - zero)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '三点五分', pinyin: 'sān diǎn wǔ fēn', english: '3:05'),
            MandarinExampleItem(mandarin: '三点十分', pinyin: 'sān diǎn shí fēn', english: '3:10'),
            MandarinExampleItem(mandarin: '三点十五分', pinyin: 'sān diǎn shí wǔ fēn', english: '3:15'),
            MandarinExampleItem(mandarin: '三点一刻', pinyin: 'sān diǎn yī kè', english: '3:15 (quarter past 3)'),
            MandarinExampleItem(mandarin: '四点半', pinyin: 'sì diǎn bàn', english: '4:30'),
            MandarinExampleItem(mandarin: '五点三十分', pinyin: 'wǔ diǎn sān shí fēn', english: '5:30'),
            MandarinExampleItem(mandarin: '六点四十五分', pinyin: 'liù diǎn sì shí wǔ fēn', english: '6:45'),
            MandarinExampleItem(mandarin: '六点三刻', pinyin: 'liù diǎn sān kè', english: '6:45 (three quarters past 6)'),
            MandarinExampleItem(mandarin: '两点五十分', pinyin: 'liǎng diǎn wǔ shí fēn', english: '2:50'),
            MandarinExampleItem(mandarin: '差十分三点', pinyin: 'chà shí fēn sān diǎn', english: '2:50 (10 to 3)'),
            MandarinExampleItem(mandarin: '十二点零三分', pinyin: 'shí èr diǎn líng sān fēn', english: '12:03'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "3:30" in Mandarin?',
              options: ['三点半', '三点三十', '三十点', '半三点'],
              correctAnswer: 0,
              explanation: '三点半 (sān diǎn bàn) means 3:30 - 半 indicates "half past".',
            ),
            MandarinPracticeItem(
              question: 'What is "7:15" in Mandarin (using 刻)?',
              options: ['七点十五', '七点一刻', '七刻', '一刻七点'],
              correctAnswer: 1,
              explanation: '七点一刻 (qī diǎn yī kè) = 7:15. 一刻 means "one quarter" or 15 minutes.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'seconds',
          title: 'Seconds',
          content:
              'Seconds are expressed using 秒 (miǎo). This is less commonly used in everyday conversation but important for sports, cooking, and precise timing. The full structure is: Hour + 点 + Minute + 分 + Second + 秒. Example: 三点十五分三十秒 (sān diǎn shí wǔ fēn sān shí miǎo) = 3:15:30. When only mentioning seconds without hours: Number + 秒. Example: 三十秒 (sān shí miǎo) = 30 seconds.',
          vocabulary: [
            '秒 (miǎo - second)',
            '秒钟 (miǎo zhōng - second/moment)',
            '一秒钟 (yī miǎo zhōng - one second)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '五秒', pinyin: 'wǔ miǎo', english: '5 seconds'),
            MandarinExampleItem(mandarin: '三十秒', pinyin: 'sān shí miǎo', english: '30 seconds'),
            MandarinExampleItem(mandarin: '一分钟', pinyin: 'yī fēn zhōng', english: '1 minute'),
            MandarinExampleItem(mandarin: '两点十分二十秒', pinyin: 'liǎng diǎn shí fēn èr shí miǎo', english: '2:10:20'),
            MandarinExampleItem(mandarin: '等一秒钟', pinyin: 'děng yī miǎo zhōng', english: 'Wait one second'),
            MandarinExampleItem(mandarin: '三分钟', pinyin: 'sān fēn zhōng', english: '3 minutes'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "10 seconds" in Mandarin?',
              options: ['十秒', '十分', '十点', '秒十'],
              correctAnswer: 0,
              explanation: '十秒 (shí miǎo) means 10 seconds.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'time_periods',
          title: 'Time Periods of the Day',
          content:
              'Chinese divides the day into specific periods, more granular than English. The periods are: 凌晨 (líng chén) = early morning/midnight to dawn (12am-5am), 早上/早晨 (zǎo shàng/zǎo chén) = morning (5am-9am), 上午 (shàng wǔ) = late morning/forenoon (9am-12pm), 中午 (zhōng wǔ) = noon/midday (12pm-1pm), 下午 (xià wǔ) = afternoon (1pm-6pm), 傍晚 (bàng wǎn) = dusk/early evening (6pm-7pm), 晚上 (wǎn shàng) = evening/night (7pm-11pm), 深夜 (shēn yè) = late night (11pm-12am). The time period is placed BEFORE the hour. Structure: Time Period + Hour + 点 + Minutes.',
          vocabulary: [
            '凌晨 (líng chén - early morning)',
            '早上 (zǎo shàng - morning)',
            '上午 (shàng wǔ - late morning)',
            '中午 (zhōng wǔ - noon)',
            '下午 (xià wǔ - afternoon)',
            '傍晚 (bàng wǎn - dusk)',
            '晚上 (wǎn shàng - evening/night)',
            '深夜 (shēn yè - late night)',
            '半夜 (bàn yè - midnight)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '凌晨两点', pinyin: 'líng chén liǎng diǎn', english: '2:00 AM'),
            MandarinExampleItem(mandarin: '早上七点', pinyin: 'zǎo shàng qī diǎn', english: '7:00 in the morning'),
            MandarinExampleItem(mandarin: '上午十点', pinyin: 'shàng wǔ shí diǎn', english: '10:00 AM'),
            MandarinExampleItem(mandarin: '中午十二点', pinyin: 'zhōng wǔ shí èr diǎn', english: '12:00 noon'),
            MandarinExampleItem(mandarin: '下午三点', pinyin: 'xià wǔ sān diǎn', english: '3:00 PM'),
            MandarinExampleItem(mandarin: '下午五点半', pinyin: 'xià wǔ wǔ diǎn bàn', english: '5:30 PM'),
            MandarinExampleItem(mandarin: '晚上八点', pinyin: 'wǎn shàng bā diǎn', english: '8:00 PM'),
            MandarinExampleItem(mandarin: '晚上九点一刻', pinyin: 'wǎn shàng jiǔ diǎn yī kè', english: '9:15 PM'),
            MandarinExampleItem(mandarin: '深夜十一点', pinyin: 'shēn yè shí yī diǎn', english: '11:00 PM'),
            MandarinExampleItem(mandarin: '半夜', pinyin: 'bàn yè', english: 'midnight'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "8:00 PM" in Mandarin?',
              options: ['上午八点', '下午八点', '晚上八点', '早上八点'],
              correctAnswer: 2,
              explanation: '晚上八点 (wǎn shàng bā diǎn) = 8:00 PM. 晚上 is used for evening/night.',
            ),
            MandarinPracticeItem(
              question: 'Which time period is used for 10:00 AM?',
              options: ['早上', '上午', '下午', '晚上'],
              correctAnswer: 1,
              explanation: '上午 (shàng wǔ) is used for late morning (9am-12pm).',
            ),
          ],
        ),
        MandarinContentSection(
          id: '24_hour_format',
          title: '24-Hour Format',
          content:
              'The 24-hour clock system is commonly used in formal contexts, schedules, timetables, and official announcements in China. Instead of AM/PM markers, numbers simply continue from 13-24. Structure remains the same: Number + 点 + Minutes + 分. Examples: 十三点 (shí sān diǎn) = 13:00 (1:00 PM), 十八点三十分 (shí bā diǎn sān shí fēn) = 18:30 (6:30 PM), 二十三点四十五分 (èr shí sān diǎn sì shí wǔ fēn) = 23:45 (11:45 PM). When using 24-hour format, time period markers (早上, 下午, etc.) are typically omitted since the hour number itself indicates the time of day.',
          vocabulary: [
            '二十四小时制 (èr shí sì xiǎo shí zhì - 24-hour system)',
            '军用时间 (jūn yòng shí jiān - military time)',
            '时刻表 (shí kè biǎo - timetable/schedule)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '十三点', pinyin: 'shí sān diǎn', english: '13:00 (1:00 PM)'),
            MandarinExampleItem(mandarin: '十四点十五分', pinyin: 'shí sì diǎn shí wǔ fēn', english: '14:15 (2:15 PM)'),
            MandarinExampleItem(mandarin: '十六点三十分', pinyin: 'shí liù diǎn sān shí fēn', english: '16:30 (4:30 PM)'),
            MandarinExampleItem(mandarin: '十八点', pinyin: 'shí bā diǎn', english: '18:00 (6:00 PM)'),
            MandarinExampleItem(mandarin: '二十点四十五分', pinyin: 'èr shí diǎn sì shí wǔ fēn', english: '20:45 (8:45 PM)'),
            MandarinExampleItem(mandarin: '二十三点五十九分', pinyin: 'èr shí sān diǎn wǔ shí jiǔ fēn', english: '23:59 (11:59 PM)'),
            MandarinExampleItem(mandarin: '零点', pinyin: 'líng diǎn', english: '00:00 (midnight)'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is "3:00 PM" in 24-hour format?',
              options: ['三点', '十三点', '十五点', '二十三点'],
              correctAnswer: 1,
              explanation: '十三点 (shí sān diǎn) = 13:00 = 3:00 PM.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'asking_telling_time',
          title: 'Asking and Telling Time',
          content:
              'To ask "What time is it?": 几点了？(jǐ diǎn le?) or more formally 现在几点？(xiàn zài jǐ diǎn?). To ask "What time does something happen?": use 几点 + verb. Example: 你几点起床？(nǐ jǐ diǎn qǐ chuáng?) = What time do you wake up? To answer: 现在 + time or simply state the time. Example: 现在八点 (xiàn zài bā diǎn) = It\'s 8:00 now. Common time-related questions include asking about meal times, work schedules, and meeting times.',
          vocabulary: [
            '几点 (jǐ diǎn - what time)',
            '几点了 (jǐ diǎn le - what time is it)',
            '什么时候 (shén me shí hòu - when)',
            '现在 (xiàn zài - now)',
            '起床 (qǐ chuáng - to wake up)',
            '上班 (shàng bān - to go to work)',
            '下班 (xià bān - to get off work)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '几点了？', pinyin: 'jǐ diǎn le?', english: 'What time is it?'),
            MandarinExampleItem(mandarin: '现在几点？', pinyin: 'xiàn zài jǐ diǎn?', english: 'What time is it now?'),
            MandarinExampleItem(mandarin: '现在八点半', pinyin: 'xiàn zài bā diǎn bàn', english: 'It\'s 8:30 now'),
            MandarinExampleItem(mandarin: '你几点起床？', pinyin: 'nǐ jǐ diǎn qǐ chuáng?', english: 'What time do you wake up?'),
            MandarinExampleItem(mandarin: '我七点起床', pinyin: 'wǒ qī diǎn qǐ chuáng', english: 'I wake up at 7:00'),
            MandarinExampleItem(mandarin: '你几点上班？', pinyin: 'nǐ jǐ diǎn shàng bān?', english: 'What time do you go to work?'),
            MandarinExampleItem(mandarin: '我九点上班', pinyin: 'wǒ jiǔ diǎn shàng bān', english: 'I go to work at 9:00'),
            MandarinExampleItem(mandarin: '会议几点开始？', pinyin: 'huì yì jǐ diǎn kāi shǐ?', english: 'What time does the meeting start?'),
            MandarinExampleItem(mandarin: '下午两点开始', pinyin: 'xià wǔ liǎng diǎn kāi shǐ', english: 'It starts at 2:00 PM'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you ask "What time is it?" in Mandarin?',
              options: ['几点了？', '什么时间？', '多少点？', '时间是什么？'],
              correctAnswer: 0,
              explanation: '几点了？(jǐ diǎn le?) is the common way to ask "What time is it?"',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'duration',
          title: 'Duration of Time',
          content:
              'To express duration (how long something takes), Chinese uses different structures. For hours: Number + 个小时 (gè xiǎo shí) or 个钟头 (gè zhōng tóu). For minutes: Number + 分钟 (fēn zhōng). For seconds: Number + 秒 (miǎo). Examples: 两个小时 (liǎng gè xiǎo shí) = 2 hours, 三十分钟 (sān shí fēn zhōng) = 30 minutes. To say "for how long": 多久 (duō jiǔ) or 多长时间 (duō cháng shí jiān). Structure for duration: Verb + 了 + Duration. Example: 我学了两个小时 (wǒ xué le liǎng gè xiǎo shí) = I studied for 2 hours.',
          vocabulary: [
            '小时 (xiǎo shí - hour)',
            '个小时 (gè xiǎo shí - hours as duration)',
            '钟头 (zhōng tóu - hour/time)',
            '分钟 (fēn zhōng - minute)',
            '多久 (duō jiǔ - how long)',
            '多长时间 (duō cháng shí jiān - how much time)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一个小时', pinyin: 'yī gè xiǎo shí', english: '1 hour (duration)'),
            MandarinExampleItem(mandarin: '两个小时', pinyin: 'liǎng gè xiǎo shí', english: '2 hours'),
            MandarinExampleItem(mandarin: '三个半小时', pinyin: 'sān gè bàn xiǎo shí', english: '3.5 hours'),
            MandarinExampleItem(mandarin: '十五分钟', pinyin: 'shí wǔ fēn zhōng', english: '15 minutes'),
            MandarinExampleItem(mandarin: '半个小时', pinyin: 'bàn gè xiǎo shí', english: 'half an hour'),
            MandarinExampleItem(mandarin: '一刻钟', pinyin: 'yī kè zhōng', english: 'a quarter hour'),
            MandarinExampleItem(mandarin: '我等了三十分钟', pinyin: 'wǒ děng le sān shí fēn zhōng', english: 'I waited for 30 minutes'),
            MandarinExampleItem(mandarin: '要多久？', pinyin: 'yào duō jiǔ?', english: 'How long does it take?'),
            MandarinExampleItem(mandarin: '需要两个小时', pinyin: 'xū yào liǎng gè xiǎo shí', english: 'It takes 2 hours'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "2 hours" (duration) in Mandarin?',
              options: ['两点', '两个小时', '两分钟', '两时间'],
              correctAnswer: 1,
              explanation: '两个小时 (liǎng gè xiǎo shí) = 2 hours as a duration.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'relative_time',
          title: 'Relative Time Expressions',
          content:
              'Chinese has specific terms for relative time. 前 (qián) = ago/before, 后 (hòu) = later/after. Examples: 三天前 (sān tiān qián) = 3 days ago, 两个小时后 (liǎng gè xiǎo shí hòu) = 2 hours later. Common expressions: 刚才 (gāng cái) = just now, 马上 (mǎ shàng) = immediately/right away, 一会儿 (yī huǐ er) = in a moment, 等一下 (děng yī xià) = wait a moment, 立刻 (lì kè) = at once/immediately, 稍等 (shāo děng) = wait a bit.',
          vocabulary: [
            '前 (qián - ago/before)',
            '后 (hòu - later/after)',
            '刚才 (gāng cái - just now)',
            '马上 (mǎ shàng - right away)',
            '一会儿 (yī huǐ er - in a moment)',
            '等一下 (děng yī xià - wait a moment)',
            '立刻 (lì kè - immediately)',
            '稍等 (shāo děng - wait a bit)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '五分钟前', pinyin: 'wǔ fēn zhōng qián', english: '5 minutes ago'),
            MandarinExampleItem(mandarin: '一个小时后', pinyin: 'yī gè xiǎo shí hòu', english: '1 hour later'),
            MandarinExampleItem(mandarin: '三天前', pinyin: 'sān tiān qián', english: '3 days ago'),
            MandarinExampleItem(mandarin: '两年后', pinyin: 'liǎng nián hòu', english: '2 years later'),
            MandarinExampleItem(mandarin: '刚才', pinyin: 'gāng cái', english: 'just now'),
            MandarinExampleItem(mandarin: '马上来', pinyin: 'mǎ shàng lái', english: 'coming right away'),
            MandarinExampleItem(mandarin: '等一下', pinyin: 'děng yī xià', english: 'wait a moment'),
            MandarinExampleItem(mandarin: '一会儿见', pinyin: 'yī huǐ er jiàn', english: 'see you in a bit'),
            MandarinExampleItem(mandarin: '稍等一下', pinyin: 'shāo děng yī xià', english: 'wait a moment please'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "10 minutes ago" in Mandarin?',
              options: ['十分钟前', '前十分钟', '十分钟后', '后十分钟'],
              correctAnswer: 0,
              explanation: '十分钟前 (shí fēn zhōng qián) = 10 minutes ago. Duration + 前 = ago.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'time_appointments',
          title: 'Making Appointments and Schedules',
          content:
              'When making appointments or discussing schedules, use specific time expressions. To suggest a time: Time + 怎么样？(zěn me yàng?) = How about [time]? To confirm: 好的 (hǎo de) = Okay, 没问题 (méi wèn tí) = No problem. To decline or reschedule: 不好意思 (bù hǎo yì si) = Sorry, 我有事 (wǒ yǒu shì) = I have something (I\'m busy). Common schedule-related verbs: 约 (yuē) = to make an appointment, 安排 (ān pái) = to arrange, 改 (gǎi) = to change/reschedule, 取消 (qǔ xiāo) = to cancel.',
          vocabulary: [
            '约 (yuē - appointment/to meet)',
            '见面 (jiàn miàn - to meet)',
            '安排 (ān pái - to arrange)',
            '改时间 (gǎi shí jiān - to reschedule)',
            '取消 (qǔ xiāo - to cancel)',
            '准时 (zhǔn shí - on time)',
            '迟到 (chí dào - to be late)',
            '早到 (zǎo dào - to be early)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我们几点见面？', pinyin: 'wǒ men jǐ diǎn jiàn miàn?', english: 'What time shall we meet?'),
            MandarinExampleItem(mandarin: '下午三点怎么样？', pinyin: 'xià wǔ sān diǎn zěn me yàng?', english: 'How about 3:00 PM?'),
            MandarinExampleItem(mandarin: '好的，三点见', pinyin: 'hǎo de, sān diǎn jiàn', english: 'Okay, see you at 3:00'),
            MandarinExampleItem(mandarin: '我们约明天上午十点', pinyin: 'wǒ men yuē míng tiān shàng wǔ shí diǎn', english: 'Let\'s meet tomorrow at 10:00 AM'),
            MandarinExampleItem(mandarin: '不好意思，我要改时间', pinyin: 'bù hǎo yì si, wǒ yào gǎi shí jiān', english: 'Sorry, I need to reschedule'),
            MandarinExampleItem(mandarin: '请准时到', pinyin: 'qǐng zhǔn shí dào', english: 'Please arrive on time'),
            MandarinExampleItem(mandarin: '对不起，我迟到了', pinyin: 'duì bù qǐ, wǒ chí dào le', english: 'Sorry, I\'m late'),
            MandarinExampleItem(mandarin: '我会早到十分钟', pinyin: 'wǒ huì zǎo dào shí fēn zhōng', english: 'I\'ll arrive 10 minutes early'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you suggest meeting at 2:00 PM?',
              options: ['两点好吗？', '下午两点怎么样？', '我们两点', '两点见面'],
              correctAnswer: 1,
              explanation: '下午两点怎么样？(xià wǔ liǎng diǎn zěn me yàng?) = How about 2:00 PM?',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'daily_schedule',
          title: 'Daily Schedule and Routines',
          content:
              'Discussing daily routines requires combining time expressions with action verbs. Common daily activities and their typical times: 起床 (qǐ chuáng) = wake up (6-8am), 吃早饭 (chī zǎo fàn) = eat breakfast (7-9am), 上班/上学 (shàng bān/shàng xué) = go to work/school (8-9am), 吃午饭 (chī wǔ fàn) = eat lunch (12-1pm), 下班/放学 (xià bān/fàng xué) = get off work/school (5-6pm), 吃晚饭 (chī wǎn fàn) = eat dinner (6-8pm), 睡觉 (shuì jiào) = go to sleep (10pm-12am). Structure: Subject + Time + Verb + Object.',
          vocabulary: [
            '起床 (qǐ chuáng - to wake up)',
            '吃早饭 (chī zǎo fàn - to eat breakfast)',
            '上班 (shàng bān - to go to work)',
            '上学 (shàng xué - to go to school)',
            '午休 (wǔ xiū - lunch break/nap)',
            '下班 (xià bān - to get off work)',
            '放学 (fàng xué - to finish school)',
            '吃晚饭 (chī wǎn fàn - to eat dinner)',
            '睡觉 (shuì jiào - to sleep)',
            '日程 (rì chéng - schedule)',
            '作息时间 (zuò xī shí jiān - daily routine)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我早上六点起床', pinyin: 'wǒ zǎo shàng liù diǎn qǐ chuáng', english: 'I wake up at 6:00 AM'),
            MandarinExampleItem(mandarin: '我七点吃早饭', pinyin: 'wǒ qī diǎn chī zǎo fàn', english: 'I eat breakfast at 7:00'),
            MandarinExampleItem(mandarin: '我八点半上班', pinyin: 'wǒ bā diǎn bàn shàng bān', english: 'I go to work at 8:30'),
            MandarinExampleItem(mandarin: '中午十二点吃午饭', pinyin: 'zhōng wǔ shí èr diǎn chī wǔ fàn', english: 'I eat lunch at 12:00 noon'),
            MandarinExampleItem(mandarin: '下午一点到三点午休', pinyin: 'xià wǔ yī diǎn dào sān diǎn wǔ xiū', english: 'Lunch break from 1:00 to 3:00 PM'),
            MandarinExampleItem(mandarin: '我下午五点半下班', pinyin: 'wǒ xià wǔ wǔ diǎn bàn xià bān', english: 'I get off work at 5:30 PM'),
            MandarinExampleItem(mandarin: '晚上七点吃晚饭', pinyin: 'wǎn shàng qī diǎn chī wǎn fàn', english: 'I eat dinner at 7:00 PM'),
            MandarinExampleItem(mandarin: '我晚上十一点睡觉', pinyin: 'wǒ wǎn shàng shí yī diǎn shuì jiào', english: 'I go to sleep at 11:00 PM'),
            MandarinExampleItem(mandarin: '你的作息时间是什么？', pinyin: 'nǐ de zuò xī shí jiān shì shén me?', english: 'What\'s your daily routine?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "I go to work at 9:00 AM"?',
              options: ['我九点上班', '我上班九点', '九点我去工作', '上班在九点'],
              correctAnswer: 0,
              explanation: '我九点上班 (wǒ jiǔ diǎn shàng bān). Structure: Subject + Time + Verb.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'time_from_to',
          title: 'From... To... (Time Ranges)',
          content:
              'To express time ranges, Chinese uses 从...到... (cóng...dào...) = from...to... or simply Start Time + 到 + End Time. This is essential for business hours, schedules, and durations. Examples: 从早上九点到下午五点 (cóng zǎo shàng jiǔ diǎn dào xià wǔ wǔ diǎn) = from 9:00 AM to 5:00 PM. You can also use 到 alone when the starting point is clear from context: 工作到六点 (gōng zuò dào liù diǎn) = work until 6:00.',
          vocabulary: [
            '从 (cóng - from)',
            '到 (dào - to/until)',
            '从...到... (cóng...dào... - from...to...)',
            '营业时间 (yíng yè shí jiān - business hours)',
            '开门 (kāi mén - to open)',
            '关门 (guān mén - to close)',
            '开始 (kāi shǐ - to start)',
            '结束 (jié shù - to end)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '从九点到五点', pinyin: 'cóng jiǔ diǎn dào wǔ diǎn', english: 'from 9:00 to 5:00'),
            MandarinExampleItem(mandarin: '从早上八点到晚上六点', pinyin: 'cóng zǎo shàng bā diǎn dào wǎn shàng liù diǎn', english: 'from 8:00 AM to 6:00 PM'),
            MandarinExampleItem(mandarin: '营业时间：上午十点到晚上九点', pinyin: 'yíng yè shí jiān: shàng wǔ shí diǎn dào wǎn shàng jiǔ diǎn', english: 'Business hours: 10:00 AM to 9:00 PM'),
            MandarinExampleItem(mandarin: '我工作从九点到五点', pinyin: 'wǒ gōng zuò cóng jiǔ diǎn dào wǔ diǎn', english: 'I work from 9:00 to 5:00'),
            MandarinExampleItem(mandarin: '商店八点开门', pinyin: 'shāng diàn bā diǎn kāi mén', english: 'The store opens at 8:00'),
            MandarinExampleItem(mandarin: '餐厅十点关门', pinyin: 'cān tīng shí diǎn guān mén', english: 'The restaurant closes at 10:00'),
            MandarinExampleItem(mandarin: '会议两点开始，四点结束', pinyin: 'huì yì liǎng diǎn kāi shǐ, sì diǎn jié shù', english: 'The meeting starts at 2:00 and ends at 4:00'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "from 8:00 to 10:00"?',
              options: ['从八点到十点', '八点和十点', '八点或十点', '到八点从十点'],
              correctAnswer: 0,
              explanation: '从八点到十点 (cóng bā diǎn dào shí diǎn) = from 8:00 to 10:00.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'time_expressions_culture',
          title: 'Cultural Time Expressions',
          content:
              'Chinese culture has unique time-related expressions and concepts. 差不多 (chà bù duō) = approximately/about, used when being imprecise about time: 差不多三点 (chà bù duō sān diǎn) = around 3:00. 左右 (zuǒ yòu) = around/about, placed after the time: 三点左右 (sān diǎn zuǒ yòu) = around 3:00. Chinese culture traditionally values punctuality in professional settings but can be more flexible in social contexts. The phrase 中国时间 (zhōng guó shí jiān) humorously refers to being fashionably late. Meal times are culturally significant: lunch (午饭) is typically the biggest meal, eaten around 12:00-1:00 PM.',
          vocabulary: [
            '差不多 (chà bù duō - approximately)',
            '左右 (zuǒ yòu - around/about)',
            '大约 (dà yuē - approximately)',
            '准时 (zhǔn shí - punctual)',
            '守时 (shǒu shí - punctual)',
            '按时 (àn shí - on schedule)',
            '及时 (jí shí - in time/timely)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '差不多三点', pinyin: 'chà bù duō sān diǎn', english: 'around 3:00'),
            MandarinExampleItem(mandarin: '五点左右', pinyin: 'wǔ diǎn zuǒ yòu', english: 'around 5:00'),
            MandarinExampleItem(mandarin: '大约两个小时', pinyin: 'dà yuē liǎng gè xiǎo shí', english: 'approximately 2 hours'),
            MandarinExampleItem(mandarin: '他很守时', pinyin: 'tā hěn shǒu shí', english: 'He is very punctual'),
            MandarinExampleItem(mandarin: '请按时到达', pinyin: 'qǐng àn shí dào dá', english: 'Please arrive on time'),
            MandarinExampleItem(mandarin: '及时完成', pinyin: 'jí shí wán chéng', english: 'complete in time'),
            MandarinExampleItem(mandarin: '慢慢来，不着急', pinyin: 'màn man lái, bù zháo jí', english: 'Take your time, no rush'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "around 4:00" using 左右?',
              options: ['左右四点', '四点左右', '差不多四点左右', '四左右点'],
              correctAnswer: 1,
              explanation: '四点左右 (sì diǎn zuǒ yòu) = around 4:00. 左右 comes after the time.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'time_idioms',
          title: 'Time-Related Idioms and Phrases',
          content:
              'Chinese has many idioms and expressions related to time. Common ones include: 时间就是金钱 (shí jiān jiù shì jīn qián) = time is money, 一寸光阴一寸金 (yī cùn guāng yīn yī cùn jīn) = an inch of time is worth an inch of gold (time is precious), 光阴似箭 (guāng yīn sì jiàn) = time flies like an arrow, 分秒必争 (fēn miǎo bì zhēng) = every minute and second counts, 争分夺秒 (zhēng fēn duó miǎo) = race against time. These expressions reflect the cultural value placed on time and efficiency.',
          vocabulary: [
            '时间 (shí jiān - time)',
            '光阴 (guāng yīn - time/years)',
            '岁月 (suì yuè - years/time)',
            '时光 (shí guāng - time/days)',
            '年华 (nián huá - years/time of life)',
            '浪费时间 (làng fèi shí jiān - to waste time)',
            '珍惜时间 (zhēn xī shí jiān - to cherish time)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '时间就是金钱', pinyin: 'shí jiān jiù shì jīn qián', english: 'Time is money'),
            MandarinExampleItem(mandarin: '光阴似箭', pinyin: 'guāng yīn sì jiàn', english: 'Time flies'),
            MandarinExampleItem(mandarin: '分秒必争', pinyin: 'fēn miǎo bì zhēng', english: 'Every second counts'),
            MandarinExampleItem(mandarin: '不要浪费时间', pinyin: 'bù yào làng fèi shí jiān', english: 'Don\'t waste time'),
            MandarinExampleItem(mandarin: '珍惜时间', pinyin: 'zhēn xī shí jiān', english: 'Cherish time'),
            MandarinExampleItem(mandarin: '时间不等人', pinyin: 'shí jiān bù děng rén', english: 'Time waits for no one'),
            MandarinExampleItem(mandarin: '一去不复返', pinyin: 'yī qù bù fù fǎn', english: 'Once gone, never to return (about time)'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What does 时间就是金钱 mean?',
              options: ['Time is gold', 'Time is money', 'Time is precious', 'Time is flying'],
              correctAnswer: 1,
              explanation: '时间就是金钱 (shí jiān jiù shì jīn qián) literally means "Time is money".',
            ),
          ],
        ),
      ],
    );
  }
  // Topic 4: Chinese Calendar (Enhanced)
  static MandarinTopicContent _getChineseCalendarTopic() {
    return MandarinTopicContent(
      id: 'chinese_calendar',
      title: 'Chinese Calendar',
      description: 'Learn days, months, and dates in Mandarin',
      color: Colors.green,
      icon: Icons.calendar_month,
      sections: [
        MandarinContentSection(
          id: 'days_of_week',
          title: 'Days of the Week',
          content:
              'Days of the week in Chinese are wonderfully logical. The system uses 星期 (xīng qī) meaning "star period" or 周 (zhōu) meaning "cycle/week" + numbers 1-6 for Monday through Saturday. Monday is 星期一 (xīng qī yī) = "week one", Tuesday is 星期二 (xīng qī èr) = "week two", etc. Sunday breaks the pattern: it can be 星期天 (xīng qī tiān) = "week heaven/sky" or 星期日 (xīng qī rì) = "week sun". In informal contexts, people often use 周一, 周二, etc., which sounds more casual. Interestingly, the week traditionally starts on Monday in Chinese culture, not Sunday as in Western calendars.',
          vocabulary: [
            '星期 (xīng qī - week)',
            '周 (zhōu - week/cycle)',
            '天 (tiān - day/sky/heaven)',
            '日 (rì - day/sun)',
            '礼拜 (lǐ bài - week, religious context)',
            '今天 (jīn tiān - today)',
            '明天 (míng tiān - tomorrow)',
            '昨天 (zuó tiān - yesterday)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '星期一', pinyin: 'xīng qī yī', english: 'Monday'),
            MandarinExampleItem(mandarin: '星期二', pinyin: 'xīng qī èr', english: 'Tuesday'),
            MandarinExampleItem(mandarin: '星期三', pinyin: 'xīng qī sān', english: 'Wednesday'),
            MandarinExampleItem(mandarin: '星期四', pinyin: 'xīng qī sì', english: 'Thursday'),
            MandarinExampleItem(mandarin: '星期五', pinyin: 'xīng qī wǔ', english: 'Friday'),
            MandarinExampleItem(mandarin: '星期六', pinyin: 'xīng qī liù', english: 'Saturday'),
            MandarinExampleItem(mandarin: '星期天', pinyin: 'xīng qī tiān', english: 'Sunday'),
            MandarinExampleItem(mandarin: '星期日', pinyin: 'xīng qī rì', english: 'Sunday (formal)'),
            MandarinExampleItem(mandarin: '周一', pinyin: 'zhōu yī', english: 'Monday (informal)'),
            MandarinExampleItem(mandarin: '周末', pinyin: 'zhōu mò', english: 'weekend'),
            MandarinExampleItem(mandarin: '今天星期几？', pinyin: 'jīn tiān xīng qī jǐ?', english: 'What day is today?'),
            MandarinExampleItem(mandarin: '今天星期三', pinyin: 'jīn tiān xīng qī sān', english: 'Today is Wednesday'),
            MandarinExampleItem(mandarin: '明天星期四', pinyin: 'míng tiān xīng qī sì', english: 'Tomorrow is Thursday'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "Wednesday" in Mandarin?',
              options: ['星期二', '星期三', '星期四', '星期五'],
              correctAnswer: 1,
              explanation: '星期三 (xīng qī sān) is Wednesday - literally "week three".',
            ),
            MandarinPracticeItem(
              question: 'How do you ask "What day is today?"',
              options: ['今天几号？', '今天星期几？', '今天什么？', '星期几今天？'],
              correctAnswer: 1,
              explanation: '今天星期几？(jīn tiān xīng qī jǐ?) means "What day is today?"',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'relative_days',
          title: 'Relative Days',
          content:
              'Chinese has specific words for days relative to today. 今天 (jīn tiān) = today, 明天 (míng tiān) = tomorrow, 昨天 (zuó tiān) = yesterday. For days further away: 前天 (qián tiān) = day before yesterday, 后天 (hòu tiān) = day after tomorrow, 大前天 (dà qián tiān) = three days ago, 大后天 (dà hòu tiān) = three days from now. You can also use 上个星期 (shàng gè xīng qī) = last week, 这个星期 (zhè gè xīng qī) = this week, 下个星期 (xià gè xīng qī) = next week. For specific days: 上星期一 (shàng xīng qī yī) = last Monday, 下星期五 (xià xīng qī wǔ) = next Friday.',
          vocabulary: [
            '今天 (jīn tiān - today)',
            '明天 (míng tiān - tomorrow)',
            '昨天 (zuó tiān - yesterday)',
            '前天 (qián tiān - day before yesterday)',
            '后天 (hòu tiān - day after tomorrow)',
            '大前天 (dà qián tiān - three days ago)',
            '大后天 (dà hòu tiān - three days from now)',
            '上个星期 (shàng gè xīng qī - last week)',
            '下个星期 (xià gè xīng qī - next week)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '今天', pinyin: 'jīn tiān', english: 'today'),
            MandarinExampleItem(mandarin: '明天', pinyin: 'míng tiān', english: 'tomorrow'),
            MandarinExampleItem(mandarin: '昨天', pinyin: 'zuó tiān', english: 'yesterday'),
            MandarinExampleItem(mandarin: '前天', pinyin: 'qián tiān', english: 'day before yesterday'),
            MandarinExampleItem(mandarin: '后天', pinyin: 'hòu tiān', english: 'day after tomorrow'),
            MandarinExampleItem(mandarin: '大前天', pinyin: 'dà qián tiān', english: 'three days ago'),
            MandarinExampleItem(mandarin: '大后天', pinyin: 'dà hòu tiān', english: 'three days from now'),
            MandarinExampleItem(mandarin: '上个星期', pinyin: 'shàng gè xīng qī', english: 'last week'),
            MandarinExampleItem(mandarin: '这个星期', pinyin: 'zhè gè xīng qī', english: 'this week'),
            MandarinExampleItem(mandarin: '下个星期', pinyin: 'xià gè xīng qī', english: 'next week'),
            MandarinExampleItem(mandarin: '上星期一', pinyin: 'shàng xīng qī yī', english: 'last Monday'),
            MandarinExampleItem(mandarin: '下星期五', pinyin: 'xià xīng qī wǔ', english: 'next Friday'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "day after tomorrow"?',
              options: ['明天', '后天', '大后天', '前天'],
              correctAnswer: 1,
              explanation: '后天 (hòu tiān) means day after tomorrow.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'months',
          title: 'Months of the Year',
          content:
              'The Chinese month system is beautifully simple and logical: number + 月 (yuè), where 月 means "month" or "moon". January is 一月 (yī yuè) = "month one", February is 二月 (èr yuè) = "month two", continuing through December as 十二月 (shí èr yuè) = "month twelve". Unlike English months named after Roman emperors and gods, Chinese months are purely numerical, making them easy to learn and remember. The character 月 also means "moon", reflecting the historical connection to lunar calendars. When asking "which month", use 几月 (jǐ yuè).',
          vocabulary: [
            '月 (yuè - month/moon)',
            '一月 (yī yuè - January)',
            '十二月 (shí èr yuè - December)',
            '几月 (jǐ yuè - which month)',
            '这个月 (zhè gè yuè - this month)',
            '上个月 (shàng gè yuè - last month)',
            '下个月 (xià gè yuè - next month)',
            '每个月 (měi gè yuè - every month)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一月', pinyin: 'yī yuè', english: 'January'),
            MandarinExampleItem(mandarin: '二月', pinyin: 'èr yuè', english: 'February'),
            MandarinExampleItem(mandarin: '三月', pinyin: 'sān yuè', english: 'March'),
            MandarinExampleItem(mandarin: '四月', pinyin: 'sì yuè', english: 'April'),
            MandarinExampleItem(mandarin: '五月', pinyin: 'wǔ yuè', english: 'May'),
            MandarinExampleItem(mandarin: '六月', pinyin: 'liù yuè', english: 'June'),
            MandarinExampleItem(mandarin: '七月', pinyin: 'qī yuè', english: 'July'),
            MandarinExampleItem(mandarin: '八月', pinyin: 'bā yuè', english: 'August'),
            MandarinExampleItem(mandarin: '九月', pinyin: 'jiǔ yuè', english: 'September'),
            MandarinExampleItem(mandarin: '十月', pinyin: 'shí yuè', english: 'October'),
            MandarinExampleItem(mandarin: '十一月', pinyin: 'shí yī yuè', english: 'November'),
            MandarinExampleItem(mandarin: '十二月', pinyin: 'shí èr yuè', english: 'December'),
            MandarinExampleItem(mandarin: '现在几月？', pinyin: 'xiàn zài jǐ yuè?', english: 'What month is it now?'),
            MandarinExampleItem(mandarin: '这个月', pinyin: 'zhè gè yuè', english: 'this month'),
            MandarinExampleItem(mandarin: '上个月', pinyin: 'shàng gè yuè', english: 'last month'),
            MandarinExampleItem(mandarin: '下个月', pinyin: 'xià gè yuè', english: 'next month'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "July" in Mandarin?',
              options: ['六月', '七月', '八月', '九月'],
              correctAnswer: 1,
              explanation: '七月 (qī yuè) is July - literally "month seven".',
            ),
            MandarinPracticeItem(
              question: 'How do you say "last month"?',
              options: ['上个月', '下个月', '这个月', '那个月'],
              correctAnswer: 0,
              explanation: '上个月 (shàng gè yuè) means "last month".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'dates',
          title: 'Dates and Days of the Month',
          content:
              'Dates in Chinese use either 号 (hào) or 日 (rì) after the number. 号 is more colloquial while 日 is more formal and common in writing. Examples: 一号 (yī hào) = 1st, 十五号 (shí wǔ hào) = 15th, 二十八号 (èr shí bā hào) = 28th. To ask "what date", use 几号 (jǐ hào). Full dates follow the pattern: Year + 年 (nián) + Month + 月 (yuè) + Day + 号/日. This goes from largest to smallest unit, opposite to Western format. Example: 2025年11月16号 (èr líng èr wǔ nián shí yī yuè shí liù hào) = November 16, 2025. Years are read digit by digit: 2025 = 二零二五年.',
          vocabulary: [
            '号 (hào - date, colloquial)',
            '日 (rì - day, formal)',
            '年 (nián - year)',
            '几号 (jǐ hào - what date)',
            '今天几号 (jīn tiān jǐ hào - what\'s today\'s date)',
            '生日 (shēng rì - birthday)',
            '日期 (rì qī - date)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一号', pinyin: 'yī hào', english: '1st'),
            MandarinExampleItem(mandarin: '五号', pinyin: 'wǔ hào', english: '5th'),
            MandarinExampleItem(mandarin: '十号', pinyin: 'shí hào', english: '10th'),
            MandarinExampleItem(mandarin: '十五号', pinyin: 'shí wǔ hào', english: '15th'),
            MandarinExampleItem(mandarin: '二十号', pinyin: 'èr shí hào', english: '20th'),
            MandarinExampleItem(mandarin: '二十五号', pinyin: 'èr shí wǔ hào', english: '25th'),
            MandarinExampleItem(mandarin: '三十一号', pinyin: 'sān shí yī hào', english: '31st'),
            MandarinExampleItem(mandarin: '三月八号', pinyin: 'sān yuè bā hào', english: 'March 8th'),
            MandarinExampleItem(mandarin: '十二月二十五日', pinyin: 'shí èr yuè èr shí wǔ rì', english: 'December 25th'),
            MandarinExampleItem(mandarin: '2025年11月16号', pinyin: 'èr líng èr wǔ nián shí yī yuè shí liù hào', english: 'November 16, 2025'),
            MandarinExampleItem(mandarin: '今天几号？', pinyin: 'jīn tiān jǐ hào?', english: 'What\'s the date today?'),
            MandarinExampleItem(mandarin: '今天十六号', pinyin: 'jīn tiān shí liù hào', english: 'Today is the 16th'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "the 25th" in Mandarin?',
              options: ['二十号', '五二号', '二十五号', '十二五号'],
              correctAnswer: 2,
              explanation: '二十五号 (èr shí wǔ hào) is the 25th day.',
            ),
            MandarinPracticeItem(
              question: 'How do you ask "What\'s the date today?"',
              options: ['今天星期几？', '今天几号？', '几月今天？', '今天什么？'],
              correctAnswer: 1,
              explanation: '今天几号？(jīn tiān jǐ hào?) means "What\'s the date today?"',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'years',
          title: 'Years',
          content:
              'Years in Chinese are expressed digit by digit followed by 年 (nián). Unlike English where we say "two thousand twenty-five", Chinese says each digit: 2025 = 二零二五年 (èr líng èr wǔ nián) = "two zero two five year". For years in the 1900s and 2000s, pronounce 零 (líng) for the zero. Example: 2008 = 二零零八年 (èr líng líng bā nián). When asking about years, use 哪一年 (nǎ yī nián) = which year. You can also ask: 哪年 (nǎ nián) or 什么年 (shén me nián). Years before 2000 follow the same pattern: 1999 = 一九九九年 (yī jiǔ jiǔ jiǔ nián).',
          vocabulary: [
            '年 (nián - year)',
            '哪一年 (nǎ yī nián - which year)',
            '去年 (qù nián - last year)',
            '今年 (jīn nián - this year)',
            '明年 (míng nián - next year)',
            '前年 (qián nián - year before last)',
            '后年 (hòu nián - year after next)',
            '每年 (měi nián - every year)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '2025年', pinyin: 'èr líng èr wǔ nián', english: '2025'),
            MandarinExampleItem(mandarin: '2000年', pinyin: 'èr líng líng líng nián', english: '2000'),
            MandarinExampleItem(mandarin: '1999年', pinyin: 'yī jiǔ jiǔ jiǔ nián', english: '1999'),
            MandarinExampleItem(mandarin: '1980年', pinyin: 'yī jiǔ bā líng nián', english: '1980'),
            MandarinExampleItem(mandarin: '去年', pinyin: 'qù nián', english: 'last year'),
            MandarinExampleItem(mandarin: '今年', pinyin: 'jīn nián', english: 'this year'),
            MandarinExampleItem(mandarin: '明年', pinyin: 'míng nián', english: 'next year'),
            MandarinExampleItem(mandarin: '前年', pinyin: 'qián nián', english: 'year before last'),
            MandarinExampleItem(mandarin: '后年', pinyin: 'hòu nián', english: 'year after next'),
            MandarinExampleItem(mandarin: '你哪年出生？', pinyin: 'nǐ nǎ nián chū shēng?', english: 'What year were you born?'),
            MandarinExampleItem(mandarin: '我1990年出生', pinyin: 'wǒ yī jiǔ jiǔ líng nián chū shēng', english: 'I was born in 1990'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "2024" in Mandarin?',
              options: ['二千二十四年', '二零二四年', '二十二四年', '两千二十四年'],
              correctAnswer: 1,
              explanation: '二零二四年 (èr líng èr sì nián). Read each digit individually.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'seasons',
          title: 'Seasons',
          content:
              'The four seasons in Chinese are: 春天 (chūn tiān) = spring, 夏天 (xià tiān) = summer, 秋天 (qiū tiān) = autumn/fall, 冬天 (dōng tiān) = winter. Each season word contains 天 (tiān) meaning "day" or "sky". More formal alternatives use 季 (jì) meaning "season": 春季 (chūn jì), 夏季 (xià jì), 秋季 (qiū jì), 冬季 (dōng jì). Seasons are deeply connected to Chinese culture and traditional festivals. To ask "which season", use 什么季节 (shén me jì jié). You can also say 这个季节 (zhè gè jì jié) = this season.',
          vocabulary: [
            '春天 (chūn tiān - spring)',
            '夏天 (xià tiān - summer)',
            '秋天 (qiū tiān - autumn/fall)',
            '冬天 (dōng tiān - winter)',
            '季节 (jì jié - season)',
            '四季 (sì jì - four seasons)',
            '这个季节 (zhè gè jì jié - this season)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '春天', pinyin: 'chūn tiān', english: 'spring'),
            MandarinExampleItem(mandarin: '夏天', pinyin: 'xià tiān', english: 'summer'),
            MandarinExampleItem(mandarin: '秋天', pinyin: 'qiū tiān', english: 'autumn/fall'),
            MandarinExampleItem(mandarin: '冬天', pinyin: 'dōng tiān', english: 'winter'),
            MandarinExampleItem(mandarin: '四季', pinyin: 'sì jì', english: 'four seasons'),
            MandarinExampleItem(mandarin: '春季', pinyin: 'chūn jì', english: 'spring season'),
            MandarinExampleItem(mandarin: '我喜欢春天', pinyin: 'wǒ xǐ huan chūn tiān', english: 'I like spring'),
            MandarinExampleItem(mandarin: '夏天很热', pinyin: 'xià tiān hěn rè', english: 'Summer is very hot'),
            MandarinExampleItem(mandarin: '秋天很美', pinyin: 'qiū tiān hěn měi', english: 'Autumn is beautiful'),
            MandarinExampleItem(mandarin: '冬天很冷', pinyin: 'dōng tiān hěn lěng', english: 'Winter is very cold'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "summer" in Mandarin?',
              options: ['春天', '夏天', '秋天', '冬天'],
              correctAnswer: 1,
              explanation: '夏天 (xià tiān) means summer.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'chinese_zodiac',
          title: 'Chinese Zodiac (生肖)',
          content:
              'The Chinese zodiac (生肖 shēng xiào) is a 12-year cycle, with each year represented by an animal. The animals in order are: 鼠 (shǔ) Rat, 牛 (niú) Ox, 虎 (hǔ) Tiger, 兔 (tù) Rabbit, 龙 (lóng) Dragon, 蛇 (shé) Snake, 马 (mǎ) Horse, 羊 (yáng) Goat, 猴 (hóu) Monkey, 鸡 (jī) Rooster, 狗 (gǒu) Dog, 猪 (zhū) Pig. Your zodiac sign is determined by your birth year. To ask someone\'s zodiac sign: 你属什么？(nǐ shǔ shén me?) = What\'s your zodiac animal? To answer: 我属[animal] (wǒ shǔ...) = I am [animal]. For example, 2024 was the Year of the Dragon (龙年 lóng nián), 2025 is the Year of the Snake (蛇年 shé nián).',
          vocabulary: [
            '生肖 (shēng xiào - zodiac)',
            '属 (shǔ - to belong to)',
            '鼠 (shǔ - rat)',
            '牛 (niú - ox)',
            '虎 (hǔ - tiger)',
            '兔 (tù - rabbit)',
            '龙 (lóng - dragon)',
            '蛇 (shé - snake)',
            '马 (mǎ - horse)',
            '羊 (yáng - goat)',
            '猴 (hóu - monkey)',
            '鸡 (jī - rooster)',
            '狗 (gǒu - dog)',
            '猪 (zhū - pig)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '你属什么？', pinyin: 'nǐ shǔ shén me?', english: 'What\'s your zodiac sign?'),
            MandarinExampleItem(mandarin: '我属龙', pinyin: 'wǒ shǔ lóng', english: 'I\'m a Dragon'),
            MandarinExampleItem(mandarin: '我属虎', pinyin: 'wǒ shǔ hǔ', english: 'I\'m a Tiger'),
            MandarinExampleItem(mandarin: '今年是蛇年', pinyin: 'jīn nián shì shé nián', english: 'This year is the Year of the Snake'),
            MandarinExampleItem(mandarin: '去年是龙年', pinyin: 'qù nián shì lóng nián', english: 'Last year was the Year of the Dragon'),
            MandarinExampleItem(mandarin: '鼠年', pinyin: 'shǔ nián', english: 'Year of the Rat'),
            MandarinExampleItem(mandarin: '兔年', pinyin: 'tù nián', english: 'Year of the Rabbit'),
            MandarinExampleItem(mandarin: '猴年', pinyin: 'hóu nián', english: 'Year of the Monkey'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you ask someone\'s zodiac sign?',
              options: ['你是什么？', '你属什么？', '什么生肖？', '你的动物？'],
              correctAnswer: 1,
              explanation: '你属什么？(nǐ shǔ shén me?) means "What\'s your zodiac sign?"',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'lunar_calendar',
          title: 'Lunar Calendar (农历)',
          content:
              'China uses two calendar systems: the Gregorian calendar (阳历 yáng lì or 公历 gōng lì) for official purposes and the traditional lunar calendar (农历 nóng lì or 阴历 yīn lì) for festivals and cultural events. The lunar calendar is based on moon phases, with months beginning on the new moon. Important festivals like Spring Festival (Chinese New Year), Mid-Autumn Festival, and Dragon Boat Festival follow the lunar calendar. When referring to lunar calendar dates, specify: 农历几月几号 (nóng lì jǐ yuè jǐ hào). Example: 农历正月初一 (nóng lì zhēng yuè chū yī) = Lunar New Year\'s Day (1st day of 1st lunar month).',
          vocabulary: [
            '农历 (nóng lì - lunar calendar)',
            '阴历 (yīn lì - lunar calendar)',
            '阳历 (yáng lì - solar/Gregorian calendar)',
            '公历 (gōng lì - Gregorian calendar)',
            '正月 (zhēng yuè - first lunar month)',
            '初一 (chū yī - 1st day of lunar month)',
            '十五 (shí wǔ - 15th day/full moon)',
            '春节 (chūn jié - Spring Festival/Chinese New Year)',
            '中秋节 (zhōng qiū jié - Mid-Autumn Festival)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '农历', pinyin: 'nóng lì', english: 'lunar calendar'),
            MandarinExampleItem(mandarin: '阳历', pinyin: 'yáng lì', english: 'solar calendar'),
            MandarinExampleItem(mandarin: '春节', pinyin: 'chūn jié', english: 'Spring Festival/Chinese New Year'),
            MandarinExampleItem(mandarin: '正月初一', pinyin: 'zhēng yuè chū yī', english: 'Lunar New Year\'s Day'),
            MandarinExampleItem(mandarin: '八月十五', pinyin: 'bā yuè shí wǔ', english: '15th day of 8th lunar month (Mid-Autumn Festival)'),
            MandarinExampleItem(mandarin: '今天是农历几月几号？', pinyin: 'jīn tiān shì nóng lì jǐ yuè jǐ hào?', english: 'What\'s today\'s lunar date?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which calendar is used for Chinese New Year?',
              options: ['阳历', '农历', '公历', '西历'],
              correctAnswer: 1,
              explanation: '农历 (nóng lì) - the lunar calendar is used for Chinese New Year.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'important_dates',
          title: 'Important Dates and Festivals',
          content:
              'Chinese culture celebrates many important dates. Major holidays include: 春节 (chūn jié) Spring Festival/Chinese New Year (Lunar 1/1), 元宵节 (yuán xiāo jié) Lantern Festival (Lunar 1/15), 清明节 (qīng míng jié) Tomb-Sweeping Day (April 4-6), 端午节 (duān wǔ jié) Dragon Boat Festival (Lunar 5/5), 中秋节 (zhōng qiū jié) Mid-Autumn Festival (Lunar 8/15), 国庆节 (guó qìng jié) National Day (October 1). Modern holidays include: 元旦 (yuán dàn) New Year\'s Day (January 1), 情人节 (qíng rén jié) Valentine\'s Day (February 14), 妇女节 (fù nǚ jié) Women\'s Day (March 8), 劳动节 (láo dòng jié) Labor Day (May 1), 儿童节 (ér tóng jié) Children\'s Day (June 1), 圣诞节 (shèng dàn jié) Christmas (December 25).',
          vocabulary: [
            '春节 (chūn jié - Spring Festival)',
            '元宵节 (yuán xiāo jié - Lantern Festival)',
            '清明节 (qīng míng jié - Tomb-Sweeping Day)',
            '端午节 (duān wǔ jié - Dragon Boat Festival)',
            '中秋节 (zhōng qiū jié - Mid-Autumn Festival)',
            '国庆节 (guó qìng jié - National Day)',
            '元旦 (yuán dàn - New Year\'s Day)',
            '节日 (jié rì - festival/holiday)',
            '假期 (jià qī - holiday/vacation)',
            '放假 (fàng jià - to have a holiday)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '春节', pinyin: 'chūn jié', english: 'Spring Festival/Chinese New Year'),
            MandarinExampleItem(mandarin: '中秋节', pinyin: 'zhōng qiū jié', english: 'Mid-Autumn Festival'),
            MandarinExampleItem(mandarin: '国庆节', pinyin: 'guó qìng jié', english: 'National Day'),
            MandarinExampleItem(mandarin: '元旦', pinyin: 'yuán dàn', english: 'New Year\'s Day'),
            MandarinExampleItem(mandarin: '情人节', pinyin: 'qíng rén jié', english: 'Valentine\'s Day'),
            MandarinExampleItem(mandarin: '劳动节', pinyin: 'láo dòng jié', english: 'Labor Day'),
            MandarinExampleItem(mandarin: '圣诞节', pinyin: 'shèng dàn jié', english: 'Christmas'),
            MandarinExampleItem(mandarin: '今天是什么节日？', pinyin: 'jīn tiān shì shén me jié rì?', english: 'What holiday is today?'),
            MandarinExampleItem(mandarin: '春节放假七天', pinyin: 'chūn jié fàng jià qī tiān', english: 'Spring Festival holiday is 7 days'),
            MandarinExampleItem(mandarin: '节日快乐！', pinyin: 'jié rì kuài lè!', english: 'Happy holidays!'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is Chinese New Year called in Mandarin?',
              options: ['新年', '春节', '元旦', '过年'],
              correctAnswer: 1,
              explanation: '春节 (chūn jié) is the formal name for Chinese New Year/Spring Festival.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'birthday',
          title: 'Birthdays (生日)',
          content:
              'Birthday in Chinese is 生日 (shēng rì), literally "birth day". To ask someone\'s birthday: 你的生日是几月几号？(nǐ de shēng rì shì jǐ yuè jǐ hào?) = When is your birthday? To answer: 我的生日是[month][date] (wǒ de shēng rì shì...). Birthday greetings: 生日快乐！(shēng rì kuài lè!) = Happy birthday! Age is important in Chinese culture. To ask age politely: 你多大了？(nǐ duō dà le?) for adults, 你几岁？(nǐ jǐ suì?) for children. To answer: 我[number]岁 (wǒ... suì) = I am [number] years old. Traditionally, many Chinese celebrate both their solar and lunar birthday dates.',
          vocabulary: [
            '生日 (shēng rì - birthday)',
            '生日快乐 (shēng rì kuài lè - happy birthday)',
            '出生 (chū shēng - to be born)',
            '岁 (suì - years old)',
            '年龄 (nián líng - age)',
            '多大 (duō dà - how old)',
            '几岁 (jǐ suì - how old, for children)',
            '过生日 (guò shēng rì - to celebrate birthday)',
            '生日蛋糕 (shēng rì dàn gāo - birthday cake)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '你的生日是几月几号？', pinyin: 'nǐ de shēng rì shì jǐ yuè jǐ hào?', english: 'When is your birthday?'),
            MandarinExampleItem(mandarin: '我的生日是三月十五号', pinyin: 'wǒ de shēng rì shì sān yuè shí wǔ hào', english: 'My birthday is March 15th'),
            MandarinExampleItem(mandarin: '生日快乐！', pinyin: 'shēng rì kuài lè!', english: 'Happy birthday!'),
            MandarinExampleItem(mandarin: '你多大了？', pinyin: 'nǐ duō dà le?', english: 'How old are you?'),
            MandarinExampleItem(mandarin: '我二十五岁', pinyin: 'wǒ èr shí wǔ suì', english: 'I am 25 years old'),
            MandarinExampleItem(mandarin: '今天过生日', pinyin: 'jīn tiān guò shēng rì', english: 'celebrate birthday today'),
            MandarinExampleItem(mandarin: '你哪年出生？', pinyin: 'nǐ nǎ nián chū shēng?', english: 'What year were you born?'),
            MandarinExampleItem(mandarin: '我1995年出生', pinyin: 'wǒ yī jiǔ jiǔ wǔ nián chū shēng', english: 'I was born in 1995'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "Happy birthday!" in Mandarin?',
              options: ['生日快乐！', '新年快乐！', '节日快乐！', '祝贺生日！'],
              correctAnswer: 0,
              explanation: '生日快乐！(shēng rì kuài lè!) means "Happy birthday!"',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'time_duration_calendar',
          title: 'Duration and Time Periods',
          content:
              'To express duration using calendar units, Chinese uses specific patterns. For days: Number + 天 (tiān). Example: 三天 (sān tiān) = 3 days. For weeks: Number + 个星期 (gè xīng qī) or 周 (zhōu). Example: 两个星期 (liǎng gè xīng qī) = 2 weeks. For months: Number + 个月 (gè yuè). Example: 五个月 (wǔ gè yuè) = 5 months. For years: Number + 年 (nián). Example: 十年 (shí nián) = 10 years. Common time periods: 一天 (yī tiān) = one day, 一周 (yī zhōu) = one week, 一个月 (yī gè yuè) = one month, 一年 (yī nián) = one year, 半年 (bàn nián) = half a year, 一辈子 (yī bèi zi) = a lifetime.',
          vocabulary: [
            '天 (tiān - day)',
            '个星期 (gè xīng qī - week)',
            '周 (zhōu - week)',
            '个月 (gè yuè - month)',
            '年 (nián - year)',
            '半年 (bàn nián - half a year)',
            '一辈子 (yī bèi zi - a lifetime)',
            '多久 (duō jiǔ - how long)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一天', pinyin: 'yī tiān', english: 'one day'),
            MandarinExampleItem(mandarin: '三天', pinyin: 'sān tiān', english: '3 days'),
            MandarinExampleItem(mandarin: '一个星期', pinyin: 'yī gè xīng qī', english: 'one week'),
            MandarinExampleItem(mandarin: '两周', pinyin: 'liǎng zhōu', english: '2 weeks'),
            MandarinExampleItem(mandarin: '一个月', pinyin: 'yī gè yuè', english: 'one month'),
            MandarinExampleItem(mandarin: '六个月', pinyin: 'liù gè yuè', english: '6 months'),
            MandarinExampleItem(mandarin: '一年', pinyin: 'yī nián', english: 'one year'),
            MandarinExampleItem(mandarin: '五年', pinyin: 'wǔ nián', english: '5 years'),
            MandarinExampleItem(mandarin: '半年', pinyin: 'bàn nián', english: 'half a year'),
            MandarinExampleItem(mandarin: '我学了三个月中文', pinyin: 'wǒ xué le sān gè yuè zhōng wén', english: 'I studied Chinese for 3 months'),
            MandarinExampleItem(mandarin: '你要待多久？', pinyin: 'nǐ yào dāi duō jiǔ?', english: 'How long will you stay?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "2 weeks" in Mandarin?',
              options: ['两天', '两个星期', '两月', '两年'],
              correctAnswer: 1,
              explanation: '两个星期 (liǎng gè xīng qī) or 两周 (liǎng zhōu) = 2 weeks.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'calendar_expressions',
          title: 'Common Calendar Expressions',
          content:
              'Useful calendar-related expressions include asking and describing time periods. To ask "when": 什么时候 (shén me shí hòu). Common responses use time indicators: 以前 (yǐ qián) = before/ago, 以后 (yǐ hòu) = after/later, 之前 (zhī qián) = before, 之后 (zhī hòu) = after. Examples: 三天以前 (sān tiān yǐ qián) = 3 days ago, 两年以后 (liǎng nián yǐ hòu) = 2 years later. Other useful phrases: 每天 (měi tiān) = every day, 每周 (měi zhōu) = every week, 每月 (měi yuè) = every month, 每年 (měi nián) = every year, 整天 (zhěng tiān) = all day, 整年 (zhěng nián) = all year.',
          vocabulary: [
            '什么时候 (shén me shí hòu - when)',
            '以前 (yǐ qián - before/ago)',
            '以后 (yǐ hòu - after/later)',
            '之前 (zhī qián - before)',
            '之后 (zhī hòu - after)',
            '每天 (měi tiān - every day)',
            '每周 (měi zhōu - every week)',
            '每月 (měi yuè - every month)',
            '每年 (měi nián - every year)',
            '整天 (zhěng tiān - all day)',
            '全年 (quán nián - whole year)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '你什么时候来？', pinyin: 'nǐ shén me shí hòu lái?', english: 'When are you coming?'),
            MandarinExampleItem(mandarin: '三天以前', pinyin: 'sān tiān yǐ qián', english: '3 days ago'),
            MandarinExampleItem(mandarin: '两年以后', pinyin: 'liǎng nián yǐ hòu', english: '2 years later'),
            MandarinExampleItem(mandarin: '一个月之前', pinyin: 'yī gè yuè zhī qián', english: 'one month before'),
            MandarinExampleItem(mandarin: '每天', pinyin: 'měi tiān', english: 'every day'),
            MandarinExampleItem(mandarin: '每个星期', pinyin: 'měi gè xīng qī', english: 'every week'),
            MandarinExampleItem(mandarin: '每年', pinyin: 'měi nián', english: 'every year'),
            MandarinExampleItem(mandarin: '我每天学习中文', pinyin: 'wǒ měi tiān xué xí zhōng wén', english: 'I study Chinese every day'),
            MandarinExampleItem(mandarin: '整天工作', pinyin: 'zhěng tiān gōng zuò', english: 'work all day'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you ask "when" in Mandarin?',
              options: ['什么时候', '哪里', '为什么', '怎么样'],
              correctAnswer: 0,
              explanation: '什么时候 (shén me shí hòu) means "when".',
            ),
          ],
        ),
      ],
    );
  }
  // Topic 5: Basic Vocabulary (Enhanced)
  static MandarinTopicContent _getBasicVocabularyTopic() {
    return MandarinTopicContent(
      id: 'basic_vocabulary',
      title: 'Basic Vocabulary',
      description: 'Essential Chinese words for daily conversation',
      color: Colors.purple,
      icon: Icons.menu_book,
      sections: [
        MandarinContentSection(
          id: 'personal_pronouns',
          title: 'Personal Pronouns',
          content:
              'Chinese personal pronouns are remarkably simple and logical. Singular pronouns: 我 (wǒ) = I/me, 你 (nǐ) = you, 他 (tā) = he/him, 她 (tā) = she/her, 它 (tā) = it. To make plurals, simply add 们 (men): 我们 (wǒ men) = we/us, 你们 (nǐ men) = you all, 他们/她们 (tā men) = they/them. Interestingly, all three "tā" pronouns sound identical but use different characters - this distinction only exists in writing, not in speech. For formal or polite situations, use 您 (nín) instead of 你 for "you". There\'s also 咱们 (zán men), an inclusive "we" that specifically includes the listener, whereas 我们 can exclude the listener.',
          vocabulary: [
            '我 (wǒ - I/me)',
            '你 (nǐ - you)',
            '他 (tā - he/him)',
            '她 (tā - she/her)',
            '它 (tā - it)',
            '您 (nín - you, polite)',
            '我们 (wǒ men - we/us)',
            '你们 (nǐ men - you all)',
            '他们 (tā men - they/them)',
            '咱们 (zán men - we, inclusive)',
            '大家 (dà jiā - everyone)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我', pinyin: 'wǒ', english: 'I/me'),
            MandarinExampleItem(mandarin: '你', pinyin: 'nǐ', english: 'you'),
            MandarinExampleItem(mandarin: '他', pinyin: 'tā', english: 'he/him'),
            MandarinExampleItem(mandarin: '她', pinyin: 'tā', english: 'she/her'),
            MandarinExampleItem(mandarin: '它', pinyin: 'tā', english: 'it'),
            MandarinExampleItem(mandarin: '您', pinyin: 'nín', english: 'you (polite)'),
            MandarinExampleItem(mandarin: '我们', pinyin: 'wǒ men', english: 'we/us'),
            MandarinExampleItem(mandarin: '你们', pinyin: 'nǐ men', english: 'you all'),
            MandarinExampleItem(mandarin: '他们', pinyin: 'tā men', english: 'they/them (male/mixed)'),
            MandarinExampleItem(mandarin: '她们', pinyin: 'tā men', english: 'they/them (female)'),
            MandarinExampleItem(mandarin: '咱们一起去', pinyin: 'zán men yī qǐ qù', english: 'Let\'s go together'),
            MandarinExampleItem(mandarin: '大家好', pinyin: 'dà jiā hǎo', english: 'Hello everyone'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which pronoun is the polite form of "you"?',
              options: ['你', '您', '你们', '咱们'],
              correctAnswer: 1,
              explanation: '您 (nín) is the polite/formal form of "you", used to show respect.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'possessive_pronouns',
          title: 'Possessive Pronouns',
          content:
              'To form possessive pronouns in Chinese, simply add 的 (de) after the personal pronoun: 我的 (wǒ de) = my/mine, 你的 (nǐ de) = your/yours, 他的 (tā de) = his, 她的 (tā de) = her/hers, 我们的 (wǒ men de) = our/ours, 你们的 (nǐ men de) = your/yours (plural), 他们的 (tā men de) = their/theirs. Important note: When referring to close relationships (family members) or body parts, 的 is often omitted: 我妈妈 (wǒ mā ma) = my mom, 你哥哥 (nǐ gē ge) = your older brother.',
          vocabulary: [
            '的 (de - possessive particle)',
            '我的 (wǒ de - my/mine)',
            '你的 (nǐ de - your/yours)',
            '他的 (tā de - his)',
            '她的 (tā de - her/hers)',
            '我们的 (wǒ men de - our/ours)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我的书', pinyin: 'wǒ de shū', english: 'my book'),
            MandarinExampleItem(mandarin: '你的朋友', pinyin: 'nǐ de péng yǒu', english: 'your friend'),
            MandarinExampleItem(mandarin: '他的家', pinyin: 'tā de jiā', english: 'his home'),
            MandarinExampleItem(mandarin: '她的电话', pinyin: 'tā de diàn huà', english: 'her phone'),
            MandarinExampleItem(mandarin: '我们的老师', pinyin: 'wǒ men de lǎo shī', english: 'our teacher'),
            MandarinExampleItem(mandarin: '我妈妈', pinyin: 'wǒ mā ma', english: 'my mom (的 omitted)'),
            MandarinExampleItem(mandarin: '你哥哥', pinyin: 'nǐ gē ge', english: 'your older brother (的 omitted)'),
            MandarinExampleItem(mandarin: '这是我的', pinyin: 'zhè shì wǒ de', english: 'This is mine'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "my book" in Mandarin?',
              options: ['我书', '我的书', '书我', '书的我'],
              correctAnswer: 1,
              explanation: '我的书 (wǒ de shū) = my book. Use 的 (de) for possession.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'common_verbs',
          title: 'Common Verbs',
          content:
              'Essential verbs form the backbone of Chinese communication. Key verbs include: 是 (shì) = to be (for identity/definition), 有 (yǒu) = to have/there is, 在 (zài) = to be at/in (location), 做 (zuò) = to do/make, 去 (qù) = to go, 来 (lái) = to come, 吃 (chī) = to eat, 喝 (hē) = to drink, 看 (kàn) = to see/look/watch/read, 说 (shuō) = to speak/say, 听 (tīng) = to listen, 写 (xiě) = to write, 读 (dú) = to read aloud, 学 (xué) = to learn/study, 教 (jiāo) = to teach, 买 (mǎi) = to buy, 卖 (mài) = to sell, 给 (gěi) = to give, 要 (yào) = to want/need, 想 (xiǎng) = to think/want to, 能 (néng) = can/able to, 会 (huì) = can/know how to. Chinese verbs don\'t conjugate for tense - context and time words indicate when actions occur.',
          vocabulary: [
            '是 (shì - to be)',
            '有 (yǒu - to have)',
            '在 (zài - to be at/in)',
            '做 (zuò - to do/make)',
            '去 (qù - to go)',
            '来 (lái - to come)',
            '吃 (chī - to eat)',
            '喝 (hē - to drink)',
            '看 (kàn - to see/watch)',
            '说 (shuō - to speak)',
            '听 (tīng - to listen)',
            '写 (xiě - to write)',
            '学 (xué - to learn)',
            '买 (mǎi - to buy)',
            '想 (xiǎng - to want/think)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我是学生', pinyin: 'wǒ shì xué shēng', english: 'I am a student'),
            MandarinExampleItem(mandarin: '我有一本书', pinyin: 'wǒ yǒu yī běn shū', english: 'I have a book'),
            MandarinExampleItem(mandarin: '我在家', pinyin: 'wǒ zài jiā', english: 'I am at home'),
            MandarinExampleItem(mandarin: '我去学校', pinyin: 'wǒ qù xué xiào', english: 'I go to school'),
            MandarinExampleItem(mandarin: '我吃饭', pinyin: 'wǒ chī fàn', english: 'I eat (a meal)'),
            MandarinExampleItem(mandarin: '我喝水', pinyin: 'wǒ hē shuǐ', english: 'I drink water'),
            MandarinExampleItem(mandarin: '我看书', pinyin: 'wǒ kàn shū', english: 'I read a book'),
            MandarinExampleItem(mandarin: '我说中文', pinyin: 'wǒ shuō zhōng wén', english: 'I speak Chinese'),
            MandarinExampleItem(mandarin: '我学中文', pinyin: 'wǒ xué zhōng wén', english: 'I study Chinese'),
            MandarinExampleItem(mandarin: '我买东西', pinyin: 'wǒ mǎi dōng xi', english: 'I buy things'),
            MandarinExampleItem(mandarin: '我想去', pinyin: 'wǒ xiǎng qù', english: 'I want to go'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which verb means "to have"?',
              options: ['是', '有', '在', '做'],
              correctAnswer: 1,
              explanation: '有 (yǒu) means "to have" or "there is/are".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'common_adjectives',
          title: 'Common Adjectives',
          content:
              'Chinese adjectives can function as verbs, meaning they don\'t need "to be" before them. Important adjectives: 好 (hǎo) = good, 坏 (huài) = bad, 大 (dà) = big, 小 (xiǎo) = small, 多 (duō) = many/much, 少 (shǎo) = few/little, 高 (gāo) = tall/high, 矮 (ǎi) = short (height), 长 (cháng) = long, 短 (duǎn) = short (length), 新 (xīn) = new, 旧 (jiù) = old (things), 老 (lǎo) = old (age), 年轻 (nián qīng) = young, 快 (kuài) = fast, 慢 (màn) = slow, 贵 (guì) = expensive, 便宜 (pián yi) = cheap, 漂亮 (piào liang) = beautiful/pretty, 难 (nán) = difficult, 容易 (róng yì) = easy, 热 (rè) = hot, 冷 (lěng) = cold, 累 (lèi) = tired. When using adjectives before nouns, often add 的 (de): 好的书 (hǎo de shū) = good book.',
          vocabulary: [
            '好 (hǎo - good)',
            '大 (dà - big)',
            '小 (xiǎo - small)',
            '多 (duō - many)',
            '少 (shǎo - few)',
            '高 (gāo - tall)',
            '新 (xīn - new)',
            '旧 (jiù - old)',
            '快 (kuài - fast)',
            '慢 (màn - slow)',
            '贵 (guì - expensive)',
            '便宜 (pián yi - cheap)',
            '漂亮 (piào liang - beautiful)',
            '难 (nán - difficult)',
            '容易 (róng yì - easy)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '很好', pinyin: 'hěn hǎo', english: 'very good'),
            MandarinExampleItem(mandarin: '很大', pinyin: 'hěn dà', english: 'very big'),
            MandarinExampleItem(mandarin: '很小', pinyin: 'hěn xiǎo', english: 'very small'),
            MandarinExampleItem(mandarin: '很高', pinyin: 'hěn gāo', english: 'very tall'),
            MandarinExampleItem(mandarin: '很快', pinyin: 'hěn kuài', english: 'very fast'),
            MandarinExampleItem(mandarin: '很贵', pinyin: 'hěn guì', english: 'very expensive'),
            MandarinExampleItem(mandarin: '很漂亮', pinyin: 'hěn piào liang', english: 'very beautiful'),
            MandarinExampleItem(mandarin: '好的书', pinyin: 'hǎo de shū', english: 'good book'),
            MandarinExampleItem(mandarin: '这个很难', pinyin: 'zhè gè hěn nán', english: 'This is very difficult'),
            MandarinExampleItem(mandarin: '中文很容易', pinyin: 'zhōng wén hěn róng yì', english: 'Chinese is very easy'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "very good" in Mandarin?',
              options: ['好很', '很好', '好的', '太好'],
              correctAnswer: 1,
              explanation: '很好 (hěn hǎo) means "very good". 很 comes before the adjective.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'family_terms',
          title: 'Family Terms',
          content:
              'Chinese family terms are more specific than English, distinguishing between maternal and paternal relatives. Immediate family: 爸爸 (bà ba) = dad, 妈妈 (mā ma) = mom, 哥哥 (gē ge) = older brother, 姐姐 (jiě jie) = older sister, 弟弟 (dì di) = younger brother, 妹妹 (mèi mei) = younger sister. Notice that Chinese distinguishes older vs. younger siblings. Grandparents: 爷爷 (yé ye) = paternal grandfather, 奶奶 (nǎi nai) = paternal grandmother, 外公 (wài gōng) = maternal grandfather, 外婆 (wài pó) = maternal grandmother. Extended family: 叔叔 (shū shu) = father\'s younger brother/uncle, 伯伯 (bó bo) = father\'s older brother, 阿姨 (ā yí) = aunt/mother\'s sister, 舅舅 (jiù jiu) = mother\'s brother. The character 家 (jiā) means "family" or "home": 我家 (wǒ jiā) = my family/home.',
          vocabulary: [
            '爸爸 (bà ba - dad/father)',
            '妈妈 (mā ma - mom/mother)',
            '哥哥 (gē ge - older brother)',
            '姐姐 (jiě jie - older sister)',
            '弟弟 (dì di - younger brother)',
            '妹妹 (mèi mei - younger sister)',
            '爷爷 (yé ye - paternal grandfather)',
            '奶奶 (nǎi nai - paternal grandmother)',
            '外公 (wài gōng - maternal grandfather)',
            '外婆 (wài pó - maternal grandmother)',
            '叔叔 (shū shu - uncle)',
            '阿姨 (ā yí - aunt)',
            '家 (jiā - family/home)',
            '家人 (jiā rén - family members)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我爸爸', pinyin: 'wǒ bà ba', english: 'my dad'),
            MandarinExampleItem(mandarin: '我妈妈', pinyin: 'wǒ mā ma', english: 'my mom'),
            MandarinExampleItem(mandarin: '我哥哥', pinyin: 'wǒ gē ge', english: 'my older brother'),
            MandarinExampleItem(mandarin: '我姐姐', pinyin: 'wǒ jiě jie', english: 'my older sister'),
            MandarinExampleItem(mandarin: '我弟弟', pinyin: 'wǒ dì di', english: 'my younger brother'),
            MandarinExampleItem(mandarin: '我妹妹', pinyin: 'wǒ mèi mei', english: 'my younger sister'),
            MandarinExampleItem(mandarin: '我爷爷', pinyin: 'wǒ yé ye', english: 'my paternal grandfather'),
            MandarinExampleItem(mandarin: '我外婆', pinyin: 'wǒ wài pó', english: 'my maternal grandmother'),
            MandarinExampleItem(mandarin: '我家', pinyin: 'wǒ jiā', english: 'my family/home'),
            MandarinExampleItem(mandarin: '我有三个家人', pinyin: 'wǒ yǒu sān gè jiā rén', english: 'I have three family members'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "older brother" in Mandarin?',
              options: ['弟弟', '哥哥', '姐姐', '妹妹'],
              correctAnswer: 1,
              explanation: '哥哥 (gē ge) means "older brother". Chinese distinguishes older vs. younger siblings.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'colors',
          title: 'Colors',
          content:
              'Color words in Chinese typically end with 色 (sè) meaning "color", though this is often omitted in everyday speech. Basic colors: 红色 (hóng sè) = red, 黄色 (huáng sè) = yellow, 蓝色 (lán sè) = blue, 绿色 (lǜ sè) = green, 黑色 (hēi sè) = black, 白色 (bái sè) = white, 灰色 (huī sè) = gray, 橙色 (chéng sè) = orange, 紫色 (zǐ sè) = purple, 粉色 (fěn sè) = pink, 棕色 (zōng sè) = brown. In casual conversation, 色 is often dropped: 红 (hóng), 黄 (huáng), etc. To describe something\'s color: Subject + 是 + Color + 的. Example: 这是红色的 (zhè shì hóng sè de) = This is red.',
          vocabulary: [
            '颜色 (yán sè - color)',
            '红色 (hóng sè - red)',
            '黄色 (huáng sè - yellow)',
            '蓝色 (lán sè - blue)',
            '绿色 (lǜ sè - green)',
            '黑色 (hēi sè - black)',
            '白色 (bái sè - white)',
            '灰色 (huī sè - gray)',
            '橙色 (chéng sè - orange)',
            '紫色 (zǐ sè - purple)',
            '粉色 (fěn sè - pink)',
            '棕色 (zōng sè - brown)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '红色', pinyin: 'hóng sè', english: 'red'),
            MandarinExampleItem(mandarin: '黄色', pinyin: 'huáng sè', english: 'yellow'),
            MandarinExampleItem(mandarin: '蓝色', pinyin: 'lán sè', english: 'blue'),
            MandarinExampleItem(mandarin: '绿色', pinyin: 'lǜ sè', english: 'green'),
            MandarinExampleItem(mandarin: '黑色', pinyin: 'hēi sè', english: 'black'),
            MandarinExampleItem(mandarin: '白色', pinyin: 'bái sè', english: 'white'),
            MandarinExampleItem(mandarin: '这是红色的', pinyin: 'zhè shì hóng sè de', english: 'This is red'),
            MandarinExampleItem(mandarin: '什么颜色？', pinyin: 'shén me yán sè?', english: 'What color?'),
            MandarinExampleItem(mandarin: '我喜欢蓝色', pinyin: 'wǒ xǐ huan lán sè', english: 'I like blue'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "blue" in Mandarin?',
              options: ['红色', '黄色', '蓝色', '绿色'],
              correctAnswer: 2,
              explanation: '蓝色 (lán sè) means "blue".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'body_parts',
          title: 'Body Parts',
          content:
              'Basic body parts vocabulary is essential for health, daily activities, and descriptions. Head and face: 头 (tóu) = head, 脸 (liǎn) = face, 眼睛 (yǎn jing) = eyes, 耳朵 (ěr duo) = ears, 鼻子 (bí zi) = nose, 嘴 (zuǐ) = mouth, 牙齿 (yá chǐ) = teeth, 头发 (tóu fa) = hair. Body: 身体 (shēn tǐ) = body, 脖子 (bó zi) = neck, 肩膀 (jiān bǎng) = shoulder, 手 (shǒu) = hand, 手指 (shǒu zhǐ) = finger, 腿 (tuǐ) = leg, 脚 (jiǎo) = foot, 胳膊 (gē bo) = arm, 肚子 (dù zi) = stomach/belly, 背 (bèi) = back, 心 (xīn) = heart. When talking about body parts with pronouns, 的 is typically omitted: 我的手 → 我手.',
          vocabulary: [
            '身体 (shēn tǐ - body)',
            '头 (tóu - head)',
            '脸 (liǎn - face)',
            '眼睛 (yǎn jing - eyes)',
            '耳朵 (ěr duo - ears)',
            '鼻子 (bí zi - nose)',
            '嘴 (zuǐ - mouth)',
            '手 (shǒu - hand)',
            '脚 (jiǎo - foot)',
            '腿 (tuǐ - leg)',
            '胳膊 (gē bo - arm)',
            '肚子 (dù zi - stomach)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我的头', pinyin: 'wǒ de tóu', english: 'my head'),
            MandarinExampleItem(mandarin: '他的眼睛很大', pinyin: 'tā de yǎn jing hěn dà', english: 'His eyes are very big'),
            MandarinExampleItem(mandarin: '我的手', pinyin: 'wǒ de shǒu', english: 'my hand'),
            MandarinExampleItem(mandarin: '她的头发很长', pinyin: 'tā de tóu fa hěn cháng', english: 'Her hair is very long'),
            MandarinExampleItem(mandarin: '我肚子疼', pinyin: 'wǒ dù zi téng', english: 'My stomach hurts'),
            MandarinExampleItem(mandarin: '洗手', pinyin: 'xǐ shǒu', english: 'wash hands'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "eyes" in Mandarin?',
              options: ['耳朵', '眼睛', '鼻子', '嘴'],
              correctAnswer: 1,
              explanation: '眼睛 (yǎn jing) means "eyes".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'food_drinks',
          title: 'Food and Drinks',
          content:
              'Food vocabulary is essential for daily life in China. Staples: 饭 (fàn) = rice/meal, 面 (miàn) = noodles, 面包 (miàn bāo) = bread, 米饭 (mǐ fàn) = cooked rice. Proteins: 肉 (ròu) = meat, 鸡肉 (jī ròu) = chicken, 猪肉 (zhū ròu) = pork, 牛肉 (niú ròu) = beef, 鱼 (yú) = fish, 虾 (xiā) = shrimp, 鸡蛋 (jī dàn) = egg. Vegetables: 菜 (cài) = vegetable/dish, 蔬菜 (shū cài) = vegetables. Fruits: 水果 (shuǐ guǒ) = fruit, 苹果 (píng guǒ) = apple, 香蕉 (xiāng jiāo) = banana, 橙子 (chéng zi) = orange. Drinks: 水 (shuǐ) = water, 茶 (chá) = tea, 咖啡 (kā fēi) = coffee, 牛奶 (niú nǎi) = milk, 果汁 (guǒ zhī) = juice, 啤酒 (pí jiǔ) = beer.',
          vocabulary: [
            '饭 (fàn - rice/meal)',
            '面 (miàn - noodles)',
            '肉 (ròu - meat)',
            '菜 (cài - vegetable/dish)',
            '水果 (shuǐ guǒ - fruit)',
            '苹果 (píng guǒ - apple)',
            '水 (shuǐ - water)',
            '茶 (chá - tea)',
            '咖啡 (kā fēi - coffee)',
            '牛奶 (niú nǎi - milk)',
            '鸡蛋 (jī dàn - egg)',
            '面包 (miàn bāo - bread)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '吃饭', pinyin: 'chī fàn', english: 'eat (a meal)'),
            MandarinExampleItem(mandarin: '喝水', pinyin: 'hē shuǐ', english: 'drink water'),
            MandarinExampleItem(mandarin: '喝茶', pinyin: 'hē chá', english: 'drink tea'),
            MandarinExampleItem(mandarin: '我喜欢吃面', pinyin: 'wǒ xǐ huan chī miàn', english: 'I like to eat noodles'),
            MandarinExampleItem(mandarin: '我要咖啡', pinyin: 'wǒ yào kā fēi', english: 'I want coffee'),
            MandarinExampleItem(mandarin: '一个苹果', pinyin: 'yī gè píng guǒ', english: 'one apple'),
            MandarinExampleItem(mandarin: '吃早饭', pinyin: 'chī zǎo fàn', english: 'eat breakfast'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "drink water" in Mandarin?',
              options: ['吃水', '喝水', '水喝', '饮水'],
              correctAnswer: 1,
              explanation: '喝水 (hē shuǐ) means "drink water". 喝 is the verb for drinking.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'places',
          title: 'Places and Locations',
          content:
              'Common location vocabulary helps you navigate and describe where things are. Essential places: 家 (jiā) = home, 学校 (xué xiào) = school, 公司 (gōng sī) = company/office, 医院 (yī yuàn) = hospital, 商店 (shāng diàn) = store/shop, 超市 (chāo shì) = supermarket, 饭店 (fàn diàn) = restaurant, 银行 (yín háng) = bank, 邮局 (yóu jú) = post office, 图书馆 (tú shū guǎn) = library, 电影院 (diàn yǐng yuàn) = movie theater, 公园 (gōng yuán) = park, 机场 (jī chǎng) = airport, 火车站 (huǒ chē zhàn) = train station, 地铁站 (dì tiě zhàn) = subway station, 酒店 (jiǔ diàn) = hotel. Directional words: 这里 (zhè lǐ) = here, 那里 (nà lǐ) = there, 哪里 (nǎ lǐ) = where, 上 (shàng) = up/on, 下 (xià) = down/under, 里 (lǐ) = inside, 外 (wài) = outside, 前 (qián) = front, 后 (hòu) = back, 左 (zuǒ) = left, 右 (yòu) = right.',
          vocabulary: [
            '家 (jiā - home)',
            '学校 (xué xiào - school)',
            '医院 (yī yuàn - hospital)',
            '商店 (shāng diàn - store)',
            '超市 (chāo shì - supermarket)',
            '饭店 (fàn diàn - restaurant)',
            '银行 (yín háng - bank)',
            '图书馆 (tú shū guǎn - library)',
            '公园 (gōng yuán - park)',
            '这里 (zhè lǐ - here)',
            '那里 (nà lǐ - there)',
            '哪里 (nǎ lǐ - where)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我在家', pinyin: 'wǒ zài jiā', english: 'I am at home'),
            MandarinExampleItem(mandarin: '我去学校', pinyin: 'wǒ qù xué xiào', english: 'I go to school'),
            MandarinExampleItem(mandarin: '你在哪里？', pinyin: 'nǐ zài nǎ lǐ?', english: 'Where are you?'),
            MandarinExampleItem(mandarin: '我在这里', pinyin: 'wǒ zài zhè lǐ', english: 'I am here'),
            MandarinExampleItem(mandarin: '银行在那里', pinyin: 'yín háng zài nà lǐ', english: 'The bank is there'),
            MandarinExampleItem(mandarin: '去超市', pinyin: 'qù chāo shì', english: 'go to the supermarket'),
            MandarinExampleItem(mandarin: '在图书馆学习', pinyin: 'zài tú shū guǎn xué xí', english: 'study at the library'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you ask "Where are you?" in Mandarin?',
              options: ['你在这里？', '你在哪里？', '你去哪里？', '在哪里你？'],
              correctAnswer: 1,
              explanation: '你在哪里？(nǐ zài nǎ lǐ?) means "Where are you?" 在 = to be at, 哪里 = where.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'weather',
          title: 'Weather',
          content:
              'Weather vocabulary is useful for daily conversation and small talk. Basic weather terms: 天气 (tiān qì) = weather, 晴天 (qíng tiān) = sunny day, 阴天 (yīn tiān) = cloudy day, 雨天 (yǔ tiān) = rainy day, 下雨 (xià yǔ) = to rain, 下雪 (xià xuě) = to snow, 刮风 (guā fēng) = windy/to blow wind, 热 (rè) = hot, 冷 (lěng) = cold, 暖和 (nuǎn huo) = warm, 凉快 (liáng kuai) = cool. To ask about weather: 今天天气怎么样？(jīn tiān tiān qì zěn me yàng?) = How\'s the weather today? Common responses use 很 + adjective: 很热 (hěn rè) = very hot, 很冷 (hěn lěng) = very cold.',
          vocabulary: [
            '天气 (tiān qì - weather)',
            '晴天 (qíng tiān - sunny)',
            '阴天 (yīn tiān - cloudy)',
            '下雨 (xià yǔ - to rain)',
            '下雪 (xià xuě - to snow)',
            '刮风 (guā fēng - windy)',
            '热 (rè - hot)',
            '冷 (lěng - cold)',
            '暖和 (nuǎn huo - warm)',
            '凉快 (liáng kuai - cool)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '今天天气怎么样？', pinyin: 'jīn tiān tiān qì zěn me yàng?', english: 'How\'s the weather today?'),
            MandarinExampleItem(mandarin: '今天很热', pinyin: 'jīn tiān hěn rè', english: 'Today is very hot'),
            MandarinExampleItem(mandarin: '今天很冷', pinyin: 'jīn tiān hěn lěng', english: 'Today is very cold'),
            MandarinExampleItem(mandarin: '今天是晴天', pinyin: 'jīn tiān shì qíng tiān', english: 'Today is sunny'),
            MandarinExampleItem(mandarin: '明天下雨', pinyin: 'míng tiān xià yǔ', english: 'It will rain tomorrow'),
            MandarinExampleItem(mandarin: '外面下雪了', pinyin: 'wài miàn xià xuě le', english: 'It\'s snowing outside'),
            MandarinExampleItem(mandarin: '今天刮风', pinyin: 'jīn tiān guā fēng', english: 'It\'s windy today'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "it\'s raining" in Mandarin?',
              options: ['下雨', '下雪', '刮风', '天气'],
              correctAnswer: 0,
              explanation: '下雨 (xià yǔ) means "to rain" or "it\'s raining".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'question_words',
          title: 'Question Words',
          content:
              'Question words are essential for communication. Chinese question words typically remain in the same position as the answer would be (unlike English which moves them to the front). Key question words: 什么 (shén me) = what, 谁 (shéi/shuí) = who, 哪 (nǎ) = which, 哪里/哪儿 (nǎ lǐ/nǎr) = where, 什么时候 (shén me shí hòu) = when, 为什么 (wèi shén me) = why, 怎么 (zěn me) = how, 怎么样 (zěn me yàng) = how about/how is, 多少 (duō shao) = how many/much (large numbers), 几 (jǐ) = how many (small numbers, usually under 10), 多 (duō) = how (for adjectives). Examples: 这是什么？(zhè shì shén me?) = What is this? 你去哪里？(nǐ qù nǎ lǐ?) = Where are you going?',
          vocabulary: [
            '什么 (shén me - what)',
            '谁 (shéi - who)',
            '哪 (nǎ - which)',
            '哪里 (nǎ lǐ - where)',
            '什么时候 (shén me shí hòu - when)',
            '为什么 (wèi shén me - why)',
            '怎么 (zěn me - how)',
            '怎么样 (zěn me yàng - how about)',
            '多少 (duō shao - how many/much)',
            '几 (jǐ - how many)',
            '多 (duō - how + adj)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '这是什么？', pinyin: 'zhè shì shén me?', english: 'What is this?'),
            MandarinExampleItem(mandarin: '你是谁？', pinyin: 'nǐ shì shéi?', english: 'Who are you?'),
            MandarinExampleItem(mandarin: '你去哪里？', pinyin: 'nǐ qù nǎ lǐ?', english: 'Where are you going?'),
            MandarinExampleItem(mandarin: '你什么时候来？', pinyin: 'nǐ shén me shí hòu lái?', english: 'When are you coming?'),
            MandarinExampleItem(mandarin: '为什么？', pinyin: 'wèi shén me?', english: 'Why?'),
            MandarinExampleItem(mandarin: '怎么去？', pinyin: 'zěn me qù?', english: 'How to go?'),
            MandarinExampleItem(mandarin: '你有几个？', pinyin: 'nǐ yǒu jǐ gè?', english: 'How many do you have?'),
            MandarinExampleItem(mandarin: '多少钱？', pinyin: 'duō shao qián?', english: 'How much money?'),
            MandarinExampleItem(mandarin: '你多大？', pinyin: 'nǐ duō dà?', english: 'How old are you?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which question word means "where"?',
              options: ['什么', '谁', '哪里', '为什么'],
              correctAnswer: 2,
              explanation: '哪里 (nǎ lǐ) means "where".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'common_nouns',
          title: 'Common Nouns',
          content:
              'Essential everyday nouns for communication. People: 人 (rén) = person, 朋友 (péng you) = friend, 老师 (lǎo shī) = teacher, 学生 (xué shēng) = student, 医生 (yī shēng) = doctor. Objects: 东西 (dōng xi) = thing, 书 (shū) = book, 笔 (bǐ) = pen, 纸 (zhǐ) = paper, 桌子 (zhuō zi) = table, 椅子 (yǐ zi) = chair, 电脑 (diàn nǎo) = computer, 手机 (shǒu jī) = mobile phone, 车 (chē) = car, 钱 (qián) = money, 衣服 (yī fu) = clothes, 鞋 (xié) = shoes. Abstract: 时间 (shí jiān) = time, 工作 (gōng zuò) = work/job, 问题 (wèn tí) = problem/question, 名字 (míng zi) = name, 中文 (zhōng wén) = Chinese language.',
          vocabulary: [
            '人 (rén - person)',
            '朋友 (péng you - friend)',
            '老师 (lǎo shī - teacher)',
            '学生 (xué shēng - student)',
            '东西 (dōng xi - thing)',
            '书 (shū - book)',
            '手机 (shǒu jī - phone)',
            '车 (chē - car)',
            '钱 (qián - money)',
            '时间 (shí jiān - time)',
            '名字 (míng zi - name)',
            '中文 (zhōng wén - Chinese)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '我的朋友', pinyin: 'wǒ de péng you', english: 'my friend'),
            MandarinExampleItem(mandarin: '这个人', pinyin: 'zhè gè rén', english: 'this person'),
            MandarinExampleItem(mandarin: '我的老师', pinyin: 'wǒ de lǎo shī', english: 'my teacher'),
            MandarinExampleItem(mandarin: '买东西', pinyin: 'mǎi dōng xi', english: 'buy things/go shopping'),
            MandarinExampleItem(mandarin: '看书', pinyin: 'kàn shū', english: 'read a book'),
            MandarinExampleItem(mandarin: '没有时间', pinyin: 'méi yǒu shí jiān', english: 'don\'t have time'),
            MandarinExampleItem(mandarin: '你叫什么名字？', pinyin: 'nǐ jiào shén me míng zi?', english: 'What\'s your name?'),
            MandarinExampleItem(mandarin: '我学中文', pinyin: 'wǒ xué zhōng wén', english: 'I study Chinese'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "friend" in Mandarin?',
              options: ['人', '朋友', '老师', '学生'],
              correctAnswer: 1,
              explanation: '朋友 (péng you) means "friend".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'numbers_basic',
          title: 'Basic Numbers Review',
          content:
              'Quick review of essential numbers for daily use. 1-10: 一 (yī), 二 (èr), 三 (sān), 四 (sì), 五 (wǔ), 六 (liù), 七 (qī), 八 (bā), 九 (jiǔ), 十 (shí). Important compound numbers: 十一 (shí yī) = 11, 二十 (èr shí) = 20, 一百 (yī bǎi) = 100, 一千 (yī qiān) = 1,000. Remember: Use 两 (liǎng) instead of 二 when counting objects or with measure words: 两个 (liǎng gè) = two (items), 两点 (liǎng diǎn) = 2 o\'clock. Zero is 零 (líng).',
          vocabulary: [
            '一 (yī - one)',
            '二 (èr - two)',
            '三 (sān - three)',
            '四 (sì - four)',
            '五 (wǔ - five)',
            '六 (liù - six)',
            '七 (qī - seven)',
            '八 (bā - eight)',
            '九 (jiǔ - nine)',
            '十 (shí - ten)',
            '零 (líng - zero)',
            '两 (liǎng - two, for counting)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '一个人', pinyin: 'yī gè rén', english: 'one person'),
            MandarinExampleItem(mandarin: '两个人', pinyin: 'liǎng gè rén', english: 'two people'),
            MandarinExampleItem(mandarin: '三本书', pinyin: 'sān běn shū', english: 'three books'),
            MandarinExampleItem(mandarin: '十块钱', pinyin: 'shí kuài qián', english: '10 yuan'),
            MandarinExampleItem(mandarin: '二十个', pinyin: 'èr shí gè', english: 'twenty (items)'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "two people"?',
              options: ['二个人', '两个人', '两人个', '二人'],
              correctAnswer: 1,
              explanation: '两个人 (liǎng gè rén) = two people. Use 两 (liǎng) with measure words.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'polite_expressions',
          title: 'Polite Expressions',
          content:
              'Polite expressions are crucial for good communication and showing respect. Common courtesies: 请 (qǐng) = please, 谢谢 (xiè xie) = thank you, 不客气 (bú kè qi) = you\'re welcome, 对不起 (duì bu qǐ) = sorry/excuse me, 没关系 (méi guān xi) = it\'s okay/no problem, 不好意思 (bù hǎo yì si) = excuse me/sorry (less formal). Greetings: 你好 (nǐ hǎo) = hello, 再见 (zài jiàn) = goodbye, 早上好 (zǎo shang hǎo) = good morning, 晚安 (wǎn ān) = good night. Other useful phrases: 没事 (méi shì) = it\'s nothing/it\'s okay, 加油 (jiā yóu) = keep going/good luck, 慢走 (màn zǒu) = take care (when someone leaves).',
          vocabulary: [
            '请 (qǐng - please)',
            '谢谢 (xiè xie - thank you)',
            '不客气 (bú kè qi - you\'re welcome)',
            '对不起 (duì bu qǐ - sorry)',
            '没关系 (méi guān xi - no problem)',
            '不好意思 (bù hǎo yì si - excuse me)',
            '你好 (nǐ hǎo - hello)',
            '再见 (zài jiàn - goodbye)',
            '早上好 (zǎo shang hǎo - good morning)',
            '晚安 (wǎn ān - good night)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '你好', pinyin: 'nǐ hǎo', english: 'Hello'),
            MandarinExampleItem(mandarin: '谢谢你', pinyin: 'xiè xie nǐ', english: 'Thank you'),
            MandarinExampleItem(mandarin: '不客气', pinyin: 'bú kè qi', english: 'You\'re welcome'),
            MandarinExampleItem(mandarin: '对不起', pinyin: 'duì bu qǐ', english: 'Sorry'),
            MandarinExampleItem(mandarin: '没关系', pinyin: 'méi guān xi', english: 'It\'s okay'),
            MandarinExampleItem(mandarin: '请坐', pinyin: 'qǐng zuò', english: 'Please sit'),
            MandarinExampleItem(mandarin: '再见', pinyin: 'zài jiàn', english: 'Goodbye'),
            MandarinExampleItem(mandarin: '晚安', pinyin: 'wǎn ān', english: 'Good night'),
            MandarinExampleItem(mandarin: '加油！', pinyin: 'jiā yóu!', english: 'Keep going!/Good luck!'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "thank you" in Mandarin?',
              options: ['请', '谢谢', '对不起', '不客气'],
              correctAnswer: 1,
              explanation: '谢谢 (xiè xie) means "thank you".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'yes_no_negation',
          title: 'Yes, No, and Negation',
          content:
              'Chinese doesn\'t have direct equivalents to "yes" and "no". Instead, you repeat the verb to agree or add 不 (bù) or 没 (méi) to disagree. For "to be" (是): 是 (shì) = yes (it is), 不是 (bú shì) = no (it isn\'t). For other verbs: Use 不 (bù) for general negation, 没 (méi) for negating 有 (to have) or past actions. Examples: 去不去？(qù bú qù?) = Are you going? Response: 去 (qù) = yes/going, 不去 (bú qù) = no/not going. For "have": 有 (yǒu) = have/yes, 没有 (méi yǒu) = don\'t have/no. Common responses: 对 (duì) = correct/right, 好 (hǎo) = okay/good, 可以 (kě yǐ) = okay/can, 行 (xíng) = okay/works, 不行 (bù xíng) = not okay.',
          vocabulary: [
            '是 (shì - yes, it is)',
            '不是 (bú shì - no, it isn\'t)',
            '不 (bù - not)',
            '没 (méi - not/didn\'t)',
            '没有 (méi yǒu - don\'t have)',
            '对 (duì - correct)',
            '好 (hǎo - okay/good)',
            '可以 (kě yǐ - can/okay)',
            '行 (xíng - okay)',
            '不行 (bù xíng - not okay)'
          ],
          examples: [
            MandarinExampleItem(mandarin: '是不是？', pinyin: 'shì bú shì?', english: 'Is it or not?'),
            MandarinExampleItem(mandarin: '是', pinyin: 'shì', english: 'Yes (it is)'),
            MandarinExampleItem(mandarin: '不是', pinyin: 'bú shì', english: 'No (it isn\'t)'),
            MandarinExampleItem(mandarin: '我不去', pinyin: 'wǒ bú qù', english: 'I\'m not going'),
            MandarinExampleItem(mandarin: '我没有钱', pinyin: 'wǒ méi yǒu qián', english: 'I don\'t have money'),
            MandarinExampleItem(mandarin: '我不知道', pinyin: 'wǒ bù zhī dào', english: 'I don\'t know'),
            MandarinExampleItem(mandarin: '好的', pinyin: 'hǎo de', english: 'Okay'),
            MandarinExampleItem(mandarin: '可以', pinyin: 'kě yǐ', english: 'Can/Okay'),
            MandarinExampleItem(mandarin: '不行', pinyin: 'bù xíng', english: 'Not okay/Won\'t work'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "I don\'t have" in Mandarin?',
              options: ['我不有', '我没有', '我不是', '有不我'],
              correctAnswer: 1,
              explanation: '我没有 (wǒ méi yǒu) means "I don\'t have". Use 没 to negate 有.',
            ),
          ],
        ),
      ],
    );
  }
 // Topic 6: Tone Marks - Expanded and In-Depth
static MandarinTopicContent _getToneMarksTopic() {
  return MandarinTopicContent(
    id: 'tone_marks',
    title: 'Tone Marks',
    description: 'Master the four tones of Mandarin Chinese with comprehensive guidance',
    color: Colors.red,
    icon: Icons.graphic_eq,
    sections: [
      MandarinContentSection(
        id: 'introduction_to_tones',
        title: 'Why Tones Matter',
        content:
            'Mandarin Chinese is a tonal language, meaning the pitch contour of a syllable determines its meaning. Unlike English where pitch mainly conveys emotion or emphasis, in Mandarin it changes the fundamental meaning of words. The syllable "ma" can mean mother, hemp, horse, scold, or be a question particle depending solely on tone. This makes tone mastery absolutely essential - mispronouncing a tone is like saying a completely different word. Native speakers rely heavily on tones to distinguish between homophones, and incorrect tones can cause serious misunderstandings in daily conversation.',
        vocabulary: [
          '汉语 (hàn yǔ - Chinese language)',
          '声调语言 (shēng diào yǔ yán - tonal language)',
          '音高 (yīn gāo - pitch)',
          '意思 (yì si - meaning)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '汉语是声调语言',
              pinyin: 'hàn yǔ shì shēng diào yǔ yán',
              english: 'Chinese is a tonal language'),
          MandarinExampleItem(
              mandarin: '声调很重要',
              pinyin: 'shēng diào hěn zhòng yào',
              english: 'Tones are very important'),
        ],
      ),
      MandarinContentSection(
        id: 'four_tones_detailed',
        title: 'The Four Tones in Detail',
        content:
            'Mandarin has four main tones plus a neutral tone. **First tone (ˉ)**: High and flat - maintain a high, steady pitch throughout (mā). Think of holding a musical note at the top of your range. Pitch level: 5-5. **Second tone (ˊ)**: Rising - start middle and rise sharply to high (má). Similar to asking "what?" in English. Pitch level: 3-5. **Third tone (ˇ)**: Falling-rising - start middle-low, dip to lowest, then rise (mǎ). Often shortened to just a low tone before another tone. Pitch level: 2-1-4. **Fourth tone (ˋ)**: Falling - start high and drop sharply to low (mà). Like a sharp command. Pitch level: 5-1. **Neutral tone**: Light, quick, and unstressed (ma). The pitch depends on the preceding tone. It\'s shorter in duration than other tones.',
        vocabulary: [
          '声调 (shēng diào - tone)',
          '第一声 (dì yī shēng - first tone)',
          '第二声 (dì èr shēng - second tone)',
          '第三声 (dì sān shēng - third tone)',
          '第四声 (dì sì shēng - fourth tone)',
          '轻声 (qīng shēng - neutral tone)',
          '高 (gāo - high)',
          '低 (dī - low)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '妈 (mā)', pinyin: 'mā', english: 'mother (1st tone)'),
          MandarinExampleItem(
              mandarin: '麻 (má)', pinyin: 'má', english: 'hemp (2nd tone)'),
          MandarinExampleItem(
              mandarin: '马 (mǎ)', pinyin: 'mǎ', english: 'horse (3rd tone)'),
          MandarinExampleItem(
              mandarin: '骂 (mà)',
              pinyin: 'mà',
              english: 'to scold (4th tone)'),
          MandarinExampleItem(
              mandarin: '吗 (ma)',
              pinyin: 'ma',
              english: 'question particle (neutral)'),
          MandarinExampleItem(
              mandarin: '天 (tiān)', pinyin: 'tiān', english: 'sky/day (1st)'),
          MandarinExampleItem(
              mandarin: '田 (tián)', pinyin: 'tián', english: 'field (2nd)'),
          MandarinExampleItem(
              mandarin: '舔 (tiǎn)', pinyin: 'tiǎn', english: 'to lick (3rd)'),
          MandarinExampleItem(
              mandarin: '店 (diàn)', pinyin: 'diàn', english: 'shop (4th)'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'Which tone is high and flat?',
            options: [
              'First tone',
              'Second tone',
              'Third tone',
              'Fourth tone'
            ],
            correctAnswer: 0,
            explanation:
                'The first tone is high and flat, marked with ˉ (macron).',
          ),
          MandarinPracticeItem(
            question: 'Which tone rises from middle to high pitch?',
            options: [
              'First tone',
              'Second tone',
              'Third tone',
              'Fourth tone'
            ],
            correctAnswer: 1,
            explanation:
                'The second tone rises sharply, similar to asking "what?" in English.',
          ),
          MandarinPracticeItem(
            question: 'What does 马 (mǎ) mean?',
            options: ['Mother', 'Horse', 'To scold', 'Hemp'],
            correctAnswer: 1,
            explanation:
                'With the third tone, 马 (mǎ) means horse. Context and tone are crucial!',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'tone_mark_placement',
        title: 'Tone Mark Placement Rules',
        content:
            'Tone marks must be placed correctly over vowels in pinyin. The placement follows specific rules: If "a" or "e" is present, the tone mark goes over it (lái, měi). If "ou" appears, the mark goes over "o" (dōu). Otherwise, it goes over the last vowel (jiǔ, guī). For "i" and "u" together, the mark goes over the second vowel (jiù, liú). The rule of thumb: a > e > i > o > u. Special case: when "i" and "u" are together, whichever comes second gets the mark. For ü, the tone mark replaces the umlaut dots (nǚ, lǜ).',
        vocabulary: [
          '拼音 (pīn yīn - pinyin)',
          '元音 (yuán yīn - vowel)',
          '标记 (biāo jì - mark)',
          '规则 (guī zé - rule)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '来', pinyin: 'lái', english: 'to come (a gets mark)'),
          MandarinExampleItem(
              mandarin: '美', pinyin: 'měi', english: 'beautiful (e gets mark)'),
          MandarinExampleItem(
              mandarin: '都', pinyin: 'dōu', english: 'all (o in ou gets mark)'),
          MandarinExampleItem(
              mandarin: '就', pinyin: 'jiù', english: 'then (u after i gets mark)'),
          MandarinExampleItem(
              mandarin: '女', pinyin: 'nǚ', english: 'female (ü gets mark)'),
        ],
      ),
      MandarinContentSection(
        id: 'tone_change_rules',
        title: 'Tone Change Rules (Tone Sandhi)',
        content:
            'Tones change in specific contexts - a phenomenon called tone sandhi. **Third tone changes**: When two third tones appear together, the first becomes second tone. 你好 (nǐ hǎo) becomes "ní hǎo". Before first, second, or fourth tones, third tone is often half-third (just the dip, no rise). **一 (yī) changes**: Before fourth tone → second tone: 一个 (yí gè), 一样 (yí yàng). Before first/second/third tone → fourth tone: 一天 (yì tiān), 一年 (yì nián), 一起 (yì qǐ). When counting or at end → first tone: 一、二、三 (yī, èr, sān). **不 (bù) changes**: Before fourth tone → second tone: 不是 (bú shì), 不去 (bú qù). Otherwise → fourth tone: 不好 (bù hǎo). **Neutral tone**: Particles like 的 (de), 了 (le), 吗 (ma) and second syllables in some compound words become neutral.',
        vocabulary: [
          '变调 (biàn diào - tone change/sandhi)',
          '轻声 (qīng shēng - neutral tone)',
          '连读 (lián dú - continuous reading)',
          '半三声 (bàn sān shēng - half third tone)',
          '助词 (zhù cí - particle)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '你好',
              pinyin: 'nǐ hǎo → ní hǎo',
              english: 'hello (3rd+3rd → 2nd+3rd)'),
          MandarinExampleItem(
              mandarin: '很好',
              pinyin: 'hěn hǎo',
              english: 'very good (3rd becomes half-3rd)'),
          MandarinExampleItem(
              mandarin: '一个',
              pinyin: 'yī gè → yí gè',
              english: 'one (1st → 2nd before 4th)'),
          MandarinExampleItem(
              mandarin: '一天',
              pinyin: 'yī tiān → yì tiān',
              english: 'one day (1st → 4th before 1st)'),
          MandarinExampleItem(
              mandarin: '不是',
              pinyin: 'bù shì → bú shì',
              english: 'is not (4th → 2nd before 4th)'),
          MandarinExampleItem(
              mandarin: '不好',
              pinyin: 'bù hǎo',
              english: 'not good (stays 4th before 3rd)'),
          MandarinExampleItem(
              mandarin: '妈妈',
              pinyin: 'mā ma',
              english: 'mom (2nd syllable neutral)'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'How is 你好 (nǐ hǎo) actually pronounced?',
            options: ['nǐ hǎo', 'ní hǎo', 'nì hǎo', 'ni hǎo'],
            correctAnswer: 1,
            explanation:
                'When two third tones meet, the first changes to second tone: ní hǎo.',
          ),
          MandarinPracticeItem(
            question: 'How is 一个 (yī gè) pronounced?',
            options: ['yī gè', 'yí gè', 'yì gè', 'yi gè'],
            correctAnswer: 1,
            explanation:
                'Before a fourth tone, 一 changes to second tone: yí gè.',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'tone_practice_minimal_pairs',
        title: 'Tone Practice with Minimal Pairs',
        content:
            'Minimal pairs are words that differ only in tone - essential for training your ear and mouth. Practice these systematically. **Classic pairs**: 买 (mǎi - buy) vs 卖 (mài - sell), 狗 (gǒu - dog) vs 够 (gòu - enough), 书 (shū - book) vs 熟 (shú - ripe). **Four-tone sets**: 汤 (tāng - soup), 糖 (táng - sugar), 躺 (tǎng - to lie down), 烫 (tàng - hot/scalding). 猪 (zhū - pig), 竹 (zhú - bamboo), 主 (zhǔ - master), 住 (zhù - to live). **Common confusions**: 请 (qǐng - please) vs 亲 (qīn - parent/kiss), 想 (xiǎng - to think) vs 向 (xiàng - towards), 早 (zǎo - early) vs 找 (zhǎo - to find). Regular practice with minimal pairs dramatically improves tone accuracy.',
        vocabulary: [
          '练习 (liàn xí - practice)',
          '听 (tīng - to listen)',
          '说 (shuō - to speak)',
          '对比 (duì bǐ - to compare)',
          '区别 (qū bié - difference)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '买 vs 卖',
              pinyin: 'mǎi vs mài',
              english: 'buy vs sell'),
          MandarinExampleItem(
              mandarin: '狗 vs 够',
              pinyin: 'gǒu vs gòu',
              english: 'dog vs enough'),
          MandarinExampleItem(
              mandarin: '书 vs 熟',
              pinyin: 'shū vs shú',
              english: 'book vs ripe'),
          MandarinExampleItem(
              mandarin: '汤糖躺烫',
              pinyin: 'tāng táng tǎng tàng',
              english: 'soup, sugar, lie down, hot'),
          MandarinExampleItem(
              mandarin: '猪竹主住',
              pinyin: 'zhū zhú zhǔ zhù',
              english: 'pig, bamboo, master, live'),
          MandarinExampleItem(
              mandarin: '湿十是事',
              pinyin: 'shī shí shì shì',
              english: 'wet, ten, is, matter'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'Which word means "to buy"?',
            options: ['mǎi (3rd)', 'mài (4th)', 'māi (1st)', 'mái (2nd)'],
            correctAnswer: 0,
            explanation: '买 (mǎi) with third tone means "to buy".',
          ),
          MandarinPracticeItem(
            question: 'What does 狗 (gǒu) mean?',
            options: ['Enough', 'Dog', 'Hook', 'Old'],
            correctAnswer: 1,
            explanation: '狗 (gǒu) with third tone means "dog".',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'common_mistakes',
        title: 'Common Tone Mistakes',
        content:
            'Learners typically struggle with specific aspects of tones. **Third tone issues**: Often not low enough or missing the dip. Many learners make it sound like first tone. Practice by exaggerating the low point. Remember, before another tone it\'s usually half-third (no rise). **Second vs fourth confusion**: Second rises, fourth falls. Practice with hand gestures: hand up for 2nd, hand down for 4th. **Neutral tone**: Often overlooked or given full tone. Neutral syllables should be quick and light, almost swallowed. **Tone sandhi forgetting**: Especially 不 and 一 changes. Create flashcards with the actual pronunciation. **First tone too low**: Should be at the top of your range, not middle. **Over-exaggeration**: While learning, exaggerate. But natural speech uses narrower pitch range. **Multi-syllable words**: Maintaining accuracy across longer words. Practice two-syllable words first, then build up.',
        vocabulary: [
          '错误 (cuò wù - mistake)',
          '问题 (wèn tí - problem)',
          '改正 (gǎi zhèng - to correct)',
          '注意 (zhù yì - to pay attention)',
          '发音 (fā yīn - pronunciation)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '这个发音不对',
              pinyin: 'zhè ge fā yīn bú duì',
              english: 'This pronunciation is incorrect'),
          MandarinExampleItem(
              mandarin: '请注意声调',
              pinyin: 'qǐng zhù yì shēng diào',
              english: 'Please pay attention to tones'),
          MandarinExampleItem(
              mandarin: '我想改正错误',
              pinyin: 'wǒ xiǎng gǎi zhèng cuò wù',
              english: 'I want to correct mistakes'),
        ],
      ),
      MandarinContentSection(
        id: 'learning_strategies',
        title: 'Effective Learning Strategies',
        content:
            '**Listen actively**: Use audio resources daily. Apps, podcasts, videos. Focus on tone before vocabulary. **Shadow speaking**: Repeat immediately after native speakers, matching their pitch contours. **Record yourself**: Compare with native audio. Your perception vs reality often differs. **Hand gestures**: Physical gestures while speaking help muscle memory. First: flat hand, Second: hand rising, Third: hand dipping then rising, Fourth: hand dropping sharply. **Tone drills**: Practice 10-15 minutes daily with minimal pairs. Consistency beats long irregular sessions. **Context learning**: Learn words in sentences, not isolation. Tones are easier in natural speech flow. **Use technology**: Apps with tone recognition give immediate feedback. **Native speaker practice**: Even 5 minutes of conversation weekly helps tremendously. **Be patient**: Tone mastery takes months to years. Progress isn\'t always linear. **Stay motivated**: Remember, children take years to master tones. You can too!',
        vocabulary: [
          '方法 (fāng fǎ - method)',
          '策略 (cè lüè - strategy)',
          '进步 (jìn bù - progress)',
          '坚持 (jiān chí - to persist)',
          '每天 (měi tiān - every day)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '学习汉语需要好方法',
              pinyin: 'xué xí hàn yǔ xū yào hǎo fāng fǎ',
              english: 'Learning Chinese requires good methods'),
          MandarinExampleItem(
              mandarin: '每天练习很重要',
              pinyin: 'měi tiān liàn xí hěn zhòng yào',
              english: 'Daily practice is very important'),
          MandarinExampleItem(
              mandarin: '坚持就会进步',
              pinyin: 'jiān chí jiù huì jìn bù',
              english: 'Persistence leads to progress'),
        ],
      ),
      MandarinContentSection(
        id: 'tones_in_sentences',
        title: 'Tones in Natural Speech',
        content:
            'In connected speech, tones interact dynamically. **Intonation overlay**: Questions rise at the end, regardless of final tone. 你好吗 (nǐ hǎo ma) rises on "ma". **Stress and focus**: Emphasized syllables have fuller tones; others may be reduced. **Speed effects**: Fast speech reduces tone distinctions, especially neutral and third tones. **Rhythm patterns**: Chinese has a natural rhythm that affects tone realization. **Emotional coloring**: Excitement, anger, or sadness can modify pitch contours while maintaining relative distinctions. **Regional variation**: Different regions have varying pitch ranges and tone qualities. Standard Mandarin is the reference. **Natural reduction**: Function words often reduce to neutral tone in natural speech. 的, 了, 着, 过 typically become neutral.',
        vocabulary: [
          '句子 (jù zi - sentence)',
          '语调 (yǔ diào - intonation)',
          '自然 (zì rán - natural)',
          '说话 (shuō huà - to speak)',
          '流利 (liú lì - fluent)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '你在做什么？',
              pinyin: 'nǐ zài zuò shén me?',
              english: 'What are you doing?'),
          MandarinExampleItem(
              mandarin: '我在学习中文',
              pinyin: 'wǒ zài xué xí zhōng wén',
              english: 'I am studying Chinese'),
          MandarinExampleItem(
              mandarin: '你说得很流利',
              pinyin: 'nǐ shuō de hěn liú lì',
              english: 'You speak very fluently'),
          MandarinExampleItem(
              mandarin: '中文有点儿难',
              pinyin: 'zhōng wén yǒu diǎnr nán',
              english: 'Chinese is a bit difficult'),
        ],
      ),
      MandarinContentSection(
        id: 'advanced_tone_concepts',
        title: 'Advanced Tone Concepts',
        content:
            '**Pitch range normalization**: Different speakers (male, female, children) have different absolute pitch ranges, but relative tone relationships remain constant. Learn to recognize relative patterns, not absolute frequencies. **Tone perception**: Context helps native speakers recognize tones even when unclear. Your brain learns to fill in ambiguous tones based on likely words. **Historical tone development**: Middle Chinese had more tones. Understanding historical changes explains irregularities. **Tone and meaning**: Some grammatical distinctions rely on tone. 长 cháng (long) vs 长 zhǎng (to grow). **Compound tone patterns**: In compounds, tones may follow specific patterns. Reduplication often uses neutral tone on second syllable: 看看 (kàn kan - to take a look). **Prosodic units**: Phrases have tone groups where internal tones may reduce while boundary tones are preserved.',
        vocabulary: [
          '高级 (gāo jí - advanced)',
          '概念 (gài niàn - concept)',
          '理解 (lǐ jiě - to understand)',
          '复杂 (fù zá - complex)',
          '语音学 (yǔ yīn xué - phonetics)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '长 (cháng)',
              pinyin: 'cháng',
              english: 'long (adjective)'),
          MandarinExampleItem(
              mandarin: '长 (zhǎng)',
              pinyin: 'zhǎng',
              english: 'to grow, chief'),
          MandarinExampleItem(
              mandarin: '看看',
              pinyin: 'kàn kan',
              english: 'to take a look (reduplicated)'),
          MandarinExampleItem(
              mandarin: '试试',
              pinyin: 'shì shi',
              english: 'to try (reduplicated)'),
        ],
      ),
    ],
  );
}
  // Topic 7: Greetings (Comprehensive In-Depth Edition)
  static MandarinTopicContent _getGreetingsTopic() {
    return MandarinTopicContent(
      id: 'greetings',
      title: 'Greetings & Social Interactions',
      description: 'Complete guide to Chinese greetings, social etiquette, and cultural communication patterns',
      color: Colors.teal,
      icon: Icons.waving_hand,
      sections: [
        MandarinContentSection(
          id: 'basic_greetings',
          title: 'Basic Greetings - Foundation & Usage',
          content:
              '【Core Greeting: 你好】\n'
              'The most fundamental greeting 你好 (nǐ hǎo) literally translates to "you good/well" and serves as a neutral, universal greeting. However, context matters significantly:\n\n'
              '• Among friends: 你好 can sound distant or overly formal. Chinese speakers often skip formal greetings with close friends.\n'
              '• With strangers: 你好 is perfect for initial encounters, establishing polite distance.\n'
              '• In business: 你好 followed by a title shows respect while maintaining professionalism.\n'
              '• With children: Adults often use 你好 to teach politeness, though casual greetings are more natural.\n\n'
              '【The Respect Marker: 您好】\n'
              '您好 (nín hǎo) uses 您, the respectful second-person pronoun. This single character transforms a greeting:\n'
              '• Age hierarchy: Always use 您 with anyone significantly older (15+ years)\n'
              '• Professional contexts: Teachers (老师), doctors (医生), managers (经理), government officials\n'
              '• Service industry: When being served, use 您; when serving, expect 您\n'
              '• First meetings: 您好 shows respect until you establish rapport\n'
              '• Never downgrade: Once you start with 您, switching to 你 can seem disrespectful\n\n'
              '【Time-Specific Greetings - The Daily Cycle】\n'
              'Chinese culture emphasizes awareness of time and context:\n\n'
              '早上好 (zǎo shang hǎo) - Good morning [6:00-9:00 AM]\n'
              '• Usage: More common in formal settings (schools, offices)\n'
              '• Alternative: 早 (zǎo) - casual "morning" among colleagues\n'
              '• Cultural note: Shows you\'re aware of starting the day together\n\n'
              '上午好 (shàng wǔ hǎo) - Late morning [9:00 AM-12:00 PM]\n'
              '• Usage: Less common, mostly formal settings\n'
              '• Context: Business meetings that start mid-morning\n\n'
              '下午好 (xià wǔ hǎo) - Good afternoon [12:00 PM-6:00 PM]\n'
              '• Usage: Common in schools, offices when encountering someone\n'
              '• Note: More frequently used than 上午好\n\n'
              '晚上好 (wǎn shang hǎo) - Good evening [6:00 PM onward]\n'
              '• Usage: Formal gatherings, evening classes, professional events\n'
              '• Alternative: In casual settings, skip time-specific greetings\n\n'
              '【Cultural Greetings - Beyond 你好】\n'
              'Traditional Chinese greetings emphasize care and daily life:\n\n'
              '吃了吗？(chī le ma?) - "Have you eaten?"\n'
              '• Historical context: Originated from times of food scarcity\n'
              '• Modern meaning: Shows concern, equivalent to "how are you?"\n'
              '• Proper response: 吃了 (chī le - yes/I have) or 还没呢 (hái méi ne - not yet)\n'
              '• Important: NOT an invitation to eat unless context suggests it\n'
              '• Regional: More common in Northern China, especially Beijing\n\n'
              '去哪儿？(qù nǎr?) - "Where are you going?"\n'
              '• Usage: When encountering someone who appears to be going somewhere\n'
              '• Response: Brief answer, 出去走走 (chū qu zǒu zou - going out for a walk) or specific destination\n'
              '• Cultural note: Not intrusive; shows friendly interest\n'
              '• Don\'t: Feel obligated to give detailed explanations\n\n'
              '忙吗？(máng ma?) - "Are you busy?"\n'
              '• Context: Greeting + checking if someone has time\n'
              '• Response: 不忙 (bù máng - not busy) invites conversation; 有点儿忙 (yǒu diǎn r máng - a bit busy) suggests limited time\n\n'
              '【Asking About Well-being】\n'
              '你好吗？(nǐ hǎo ma?) - Standard "How are you?"\n'
              '• Reality: Grammatically correct but sounds textbook-ish\n'
              '• Usage: More common with foreigners learning Chinese\n'
              '• Better in: Written communication, formal situations\n\n'
              '你怎么样？(nǐ zěn me yàng?) - "How are you doing?"\n'
              '• Tone: More natural, shows genuine interest\n'
              '• Usage: Friends, acquaintances, follow-up questions\n'
              '• Implies: Asking about general state, recent changes\n\n'
              '最近怎么样？(zuì jìn zěn me yàng?) - "How have you been recently?"\n'
              '• Context: Haven\'t seen someone in a while (weeks/months)\n'
              '• Expected response: Brief life update, not just "fine"\n'
              '• Shows: Genuine interest in what\'s happened since you last met\n\n'
              '还好吗？(hái hǎo ma?) - "Are you okay?/Still good?"\n'
              '• Usage: When you know someone faced challenges\n'
              '• Tone: Empathetic, checking on their current state\n'
              '• Context: After illness, difficult time, or stressful period\n\n'
              '【Response Patterns】\n'
              'Standard responses to greetings:\n\n'
              'Positive:\n'
              '• 很好 (hěn hǎo) - very good/fine\n'
              '• 不错 (bú cuò) - not bad/pretty good\n'
              '• 还可以 (hái kě yǐ) - okay/alright\n'
              '• 挺好的 (tǐng hǎo de) - quite good\n\n'
              'Neutral/Honest:\n'
              '• 还行 (hái xíng) - so-so/getting by\n'
              '• 马马虎虎 (mǎ ma hǔ hǔ) - so-so (literally "horse horse tiger tiger")\n'
              '• 老样子 (lǎo yàng zi) - same as always\n\n'
              'Reciprocating:\n'
              '• Add 你呢？(nǐ ne?) - "And you?"\n'
              '• Example: 我很好，你呢？(wǒ hěn hǎo, nǐ ne?) - "I\'m fine, and you?"\n\n'
              '【Regional & Dialectal Variations】\n'
              'China\'s linguistic diversity creates greeting variations:\n\n'
              'Shanghai/Wu dialect influence:\n'
              '• 侬好 (nóng hǎo) - dialectal "hello"\n'
              '• Mandarin speakers in Shanghai use standard 你好\n\n'
              'Cantonese-influenced areas:\n'
              '• Some phrases borrowed from Cantonese in casual Mandarin\n'
              '• 食咗飯未？becomes 吃饭了没？in Mandarin context\n\n'
              'Taiwan:\n'
              '• More usage of 您 even in casual contexts\n'
              '• 你好 remains standard\n'
              '• Softer, more polite communication style overall',
          vocabulary: [
            '你好 (nǐ hǎo - hello)',
            '您好 (nín hǎo - hello, formal)',
            '早 (zǎo - morning, casual)',
            '早上好 (zǎo shang hǎo - good morning)',
            '上午好 (shàng wǔ hǎo - late morning)',
            '下午好 (xià wǔ hǎo - good afternoon)',
            '晚上好 (wǎn shang hǎo - good evening)',
            '吃了吗 (chī le ma - have you eaten)',
            '去哪儿 (qù nǎr - where are you going)',
            '忙吗 (máng ma - are you busy)',
            '怎么样 (zěn me yàng - how is it)',
            '最近 (zuì jìn - recently)',
            '还好 (hái hǎo - still good/okay)',
            '很好 (hěn hǎo - very good)',
            '不错 (bú cuò - not bad)',
            '还可以 (hái kě yǐ - okay)',
            '马马虎虎 (mǎ ma hǔ hǔ - so-so)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '你好！很高兴见到你。',
                pinyin: 'Nǐ hǎo! Hěn gāo xìng jiàn dào nǐ.',
                english: 'Hello! Nice to see you.'),
            MandarinExampleItem(
                mandarin: '您好！王老师。',
                pinyin: 'Nín hǎo! Wáng lǎo shī.',
                english: 'Hello, Teacher Wang! (formal)'),
            MandarinExampleItem(
                mandarin: '早！今天天气不错。',
                pinyin: 'Zǎo! Jīn tiān tiān qì bú cuò.',
                english: 'Morning! The weather\'s nice today.'),
            MandarinExampleItem(
                mandarin: '下午好！大家辛苦了。',
                pinyin: 'Xià wǔ hǎo! Dà jiā xīn kǔ le.',
                english: 'Good afternoon! Everyone\'s worked hard.'),
            MandarinExampleItem(
                mandarin: '吃了吗？— 吃了，你呢？',
                pinyin: 'Chī le ma? — Chī le, nǐ ne?',
                english: 'Have you eaten? — Yes, and you?'),
            MandarinExampleItem(
                mandarin: '去哪儿？— 去超市买点儿东西。',
                pinyin: 'Qù nǎr? — Qù chāo shì mǎi diǎn r dōng xi.',
                english: 'Where are you going? — To the supermarket to buy some things.'),
            MandarinExampleItem(
                mandarin: '最近怎么样？— 挺好的，工作很忙。',
                pinyin: 'Zuì jìn zěn me yàng? — Tǐng hǎo de, gōng zuò hěn máng.',
                english: 'How have you been? — Pretty good, work is busy.'),
            MandarinExampleItem(
                mandarin: '还好吗？听说你生病了。',
                pinyin: 'Hái hǎo ma? Tīng shuō nǐ shēng bìng le.',
                english: 'Are you okay? I heard you were sick.'),
            MandarinExampleItem(
                mandarin: '你怎么样？— 还行，你呢？',
                pinyin: 'Nǐ zěn me yàng? — Hái xíng, nǐ ne?',
                english: 'How are you? — Getting by, and you?'),
            MandarinExampleItem(
                mandarin: '忙吗？— 不太忙，有事吗？',
                pinyin: 'Máng ma? — Bù tài máng, yǒu shì ma?',
                english: 'Are you busy? — Not too busy, what\'s up?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is the formal way to say "hello" in Mandarin?',
              options: ['你好', '您好', '早上好', '再见'],
              correctAnswer: 1,
              explanation:
                  '您好 (nín hǎo) is the formal/respectful way to say hello, using 您 instead of 你. Use it with elders, superiors, teachers, or anyone you want to show respect to.',
            ),
            MandarinPracticeItem(
              question: 'Which greeting would you use at 2pm?',
              options: ['早上好', '上午好', '下午好', '晚上好'],
              correctAnswer: 2,
              explanation:
                  '下午好 (xià wǔ hǎo) is appropriate for afternoon, typically from noon to 6pm. It shows awareness of the time of day.',
            ),
            MandarinPracticeItem(
              question: 'When someone asks "吃了吗？", what are they really doing?',
              options: ['Inviting you to eat', 'Asking about your meal', 'Greeting you casually', 'Checking if you\'re hungry'],
              correctAnswer: 2,
              explanation:
                  'While literally meaning "have you eaten?", this is actually a casual greeting showing concern, equivalent to "how are you?" It\'s not usually an invitation unless context suggests otherwise.',
            ),
            MandarinPracticeItem(
              question: 'What\'s the most natural way to ask "How are you?" to a friend?',
              options: ['你好吗？', '你怎么样？', '您好吗？', '早上好'],
              correctAnswer: 1,
              explanation:
                  '你怎么样？(nǐ zěn me yàng?) sounds more natural and conversational than 你好吗？which can sound textbook-ish. With friends, this shows genuine interest.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'introductions',
          title: 'Introductions - Self & Others',
          content:
              '【Introducing Yourself - The Basics】\n'
              'Chinese introductions follow specific patterns based on formality:\n\n'
              '我叫... (wǒ jiào...) - "I am called..."\n'
              '• Tone: Personal, friendly, informal\n'
              '• Usage: Social settings, meeting peers, casual environments\n'
              '• Structure: 我叫 + full name or given name (among friends)\n'
              '• Example: 我叫李明 (wǒ jiào Lǐ Míng)\n'
              '• When to use: Introductions at parties, student settings, casual gatherings\n\n'
              '我是... (wǒ shì...) - "I am..."\n'
              '• Tone: Professional, formal, authoritative\n'
              '• Usage: Business contexts, professional introductions, when stating role/position\n'
              '• Structure: 我是 + name, title, or profession\n'
              '• Example: 我是王经理 (wǒ shì Wáng jīng lǐ - I am Manager Wang)\n'
              '• When to use: Job interviews, business meetings, formal presentations\n\n'
              '我姓... (wǒ xìng...) - "My surname is..."\n'
              '• Tone: Modest, traditional, respectful\n'
              '• Usage: Response to 您贵姓？or when surname is sufficient\n'
              '• Structure: 我姓 + surname only\n'
              '• Example: 我姓张 (wǒ xìng Zhāng)\n'
              '• Cultural note: Acknowledges the importance of family name\n\n'
              '【Asking Names - Formality Spectrum】\n'
              'The way you ask someone\'s name reveals your social awareness:\n\n'
              'Ultra-formal: 您贵姓？(nín guì xìng?)\n'
              '• Literal meaning: "What is your honorable surname?"\n'
              '• Usage: First meetings with respected individuals, elders, authority figures\n'
              '• 贵 (guì) = "honorable/expensive" shows maximum respect\n'
              '• Response: 我姓王，叫王明 (wǒ xìng Wáng, jiào Wáng Míng) or simply 姓王 (xìng Wáng - surname Wang)\n'
              '• Never respond with: 我的贵姓是... (that would be self-praising)\n\n'
              'Formal: 请问您叫什么名字？(qǐng wèn nín jiào shén me míng zi?)\n'
              '• Translation: "May I ask what your name is?"\n'
              '• Usage: Professional settings, respectful inquiry\n'
              '• 请问 (qǐng wèn) = "may I ask" adds politeness\n\n'
              'Standard: 你叫什么名字？(nǐ jiào shén me míng zi?)\n'
              '• Translation: "What is your name?"\n'
              '• Usage: Meeting peers, neutral situations\n'
              '• Most common textbook form\n\n'
              'Casual: 你叫什么？(nǐ jiào shén me?)\n'
              '• Translation: "What are you called?"\n'
              '• Usage: Among young people, informal settings\n'
              '• Shortened form feels more natural\n\n'
              'Very casual: 怎么称呼你？(zěn me chēng hu nǐ?)\n'
              '• Translation: "How should I address you?"\n'
              '• Usage: When you want to know their preferred form of address\n'
              '• Acknowledges different ways to refer to someone\n\n'
              '【Chinese Name Structure & Etiquette】\n'
              'Understanding Chinese names is crucial for proper introductions:\n\n'
              'Name Order: SURNAME + GIVEN NAME\n'
              '• Example: 王明 (Wáng Míng) = Wang (surname) Ming (given name)\n'
              '• Contrast with Western: Given name + surname\n'
              '• Never reverse: Chinese names maintain this order in Chinese contexts\n\n'
              'Surname Characteristics:\n'
              '• Usually 1 character: 王 (Wáng), 李 (Lǐ), 张 (Zhāng)\n'
              '• Occasionally 2 characters: 欧阳 (Ōu yáng), 司徒 (Sī tú), 诸葛 (Zhū gě)\n'
              '• Limited variety: 100 common surnames cover 85% of population\n'
              '• Family identity: Surname represents family lineage and heritage\n\n'
              'Given Name Characteristics:\n'
              '• Usually 1-2 characters: 明 (Míng), 晓红 (Xiǎo hóng)\n'
              '• Meaningful: Often reflect parents\' wishes (wisdom, beauty, strength)\n'
              '• Gender indicators: Some characters commonly associated with gender\n'
              '• Uniqueness: Parents choose carefully for auspicious meaning\n\n'
              'Name Usage Rules:\n'
              '• Full name: Use in formal introductions, documents, first meetings\n'
              '• Surname + title: 王老师 (Wáng lǎo shī - Teacher Wang)\n'
              '• Given name: Only with close friends, family (shows intimacy)\n'
              '• Full name repeated: Shows respect or emphasis\n\n'
              '【Expressing Pleasure at Meeting】\n'
              'Multiple ways to express "Nice to meet you":\n\n'
              '认识你很高兴 (rèn shi nǐ hěn gāo xìng)\n'
              '• Pattern: "Know you very happy"\n'
              '• Formality: Neutral to informal\n'
              '• Usage: Standard response after introduction\n\n'
              '很高兴认识你 (hěn gāo xìng rèn shi nǐ)\n'
              '• Pattern: "Very happy know you"\n'
              '• Formality: Slightly more formal\n'
              '• Usage: Same meaning, different word order\n'
              '• More natural sounding in some contexts\n\n'
              '很高兴认识您 (hěn gāo xìng rèn shi nín)\n'
              '• Change: 你 → 您 (respectful you)\n'
              '• Usage: With elders, superiors, respected individuals\n'
              '• Shows appropriate social awareness\n\n'
              '久仰大名 (jiǔ yǎng dà míng)\n'
              '• Literal: "Long admired great name"\n'
              '• Usage: Meeting someone famous or highly respected\n'
              '• Tone: Reverential, acknowledging their reputation\n'
              '• Context: When you\'ve heard about them before meeting\n\n'
              '幸会幸会 (xìng huì xìng huì)\n'
              '• Literal: "Fortunate meeting"\n'
              '• Usage: Formal, business contexts\n'
              '• Tone: Professional courtesy\n'
              '• Note: Repeating shows emphasis and sincerity\n\n'
              'Response Patterns:\n'
              '• 我也是 (wǒ yě shì) - "Me too" (most common)\n'
              '• 我也很高兴认识你 (wǒ yě hěn gāo xìng rèn shi nǐ) - reciprocal statement\n'
              '• 彼此彼此 (bǐ cǐ bǐ cǐ) - "Same to you" (formal)\n\n'
              '【Introducing Others - Social Choreography】\n'
              'Proper third-party introductions show social competence:\n\n'
              'Basic Pattern: 这是... (zhè shì...)\n'
              '• Translation: "This is..."\n'
              '• Structure: 这是 + name + (relationship/title)\n'
              '• Example: 这是我的朋友小王 (zhè shì wǒ de péng you Xiǎo Wáng)\n\n'
              'Introducing Multiple People:\n'
              '• Order matters: Introduce junior to senior first\n'
              '• Pattern: "(Senior), 这是(Junior). (Junior), 这是(Senior)."\n'
              '• Example: "王经理，这是我们的新同事李明。李明，这是王经理。"\n\n'
              'Adding Context:\n'
              '• 这是我的同事 (zhè shì wǒ de tóng shì) - This is my colleague\n'
              '• 这是我的老朋友 (zhè shì wǒ de lǎo péng you) - This is my old friend\n'
              '• 这是我的家人 (zhè shì wǒ de jiā rén) - This is my family member\n\n'
              'Professional Introductions:\n'
              '• Include title: 这是我们公司的CEO (zhè shì wǒ men gōng sī de CEO)\n'
              '• Include department: 这是销售部的张经理 (zhè shì xiāo shòu bù de Zhāng jīng lǐ)\n\n'
              '【Extended Self-Introduction】\n'
              'Beyond just names, comprehensive introductions include:\n\n'
              'Background:\n'
              '• 我来自... (wǒ lái zì...) - I\'m from...\n'
              '• 我是...人 (wǒ shì... rén) - I\'m a... person (nationality/city)\n'
              '• Example: 我来自北京 (wǒ lái zì Běi jīng) - I\'m from Beijing\n\n'
              'Occupation:\n'
              '• 我是... (wǒ shì...) + profession\n'
              '• 我在...工作 (wǒ zài... gōng zuò) - I work at/in...\n'
              '• Example: 我在一家科技公司工作 (wǒ zài yī jiā kē jì gōng sī gōng zuò)\n\n'
              'Education:\n'
              '• 我是...的学生 (wǒ shì... de xué shēng) - I\'m a student of...\n'
              '• 我在...学习 (wǒ zài... xué xí) - I study at...\n'
              '• Example: 我在北京大学学习中文 (wǒ zài Běi jīng Dà xué xué xí Zhōng wén)\n\n'
              'Interests (casual settings):\n'
              '• 我喜欢... (wǒ xǐ huan...) - I like...\n'
              '• 我的爱好是... (wǒ de ài hào shì...) - My hobby is...',
          vocabulary: [
            '我叫 (wǒ jiào - I am called)',
            '我是 (wǒ shì - I am)',
            '我姓 (wǒ xìng - my surname is)',
            '名字 (míng zi - name)',
            '姓 (xìng - surname)',
            '名 (míng - given name)',
            '全名 (quán míng - full name)',
            '认识 (rèn shi - to know/meet)',
            '贵姓 (guì xìng - honorable surname)',
            '朋友 (péng you - friend)',
            '同事 (tóng shì - colleague)',
            '这是 (zhè shì - this is)',
            '介绍 (jiè shào - introduce)',
            '来自 (lái zì - come from)',
            '职业 (zhí yè - occupation)',
            '学生 (xué shēng - student)',
            '老师 (lǎo shī - teacher)',
            '经理 (jīng lǐ - manager)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我叫玛丽亚，来自菲律宾。',
                pinyin: 'Wǒ jiào Mǎ lì yà, lái zì Fēi lǜ bīn.',
                english: 'I\'m called Maria, I\'m from the Philippines.'),
            MandarinExampleItem(
                mandarin: '我是李医生，在这家医院工作。',
                pinyin: 'Wǒ shì Lǐ yī shēng, zài zhè jiā yī yuàn gōng zuò.',
                english: 'I\'m Dr. Li, I work at this hospital.'),
            MandarinExampleItem(
                mandarin: '你叫什么名字？',
                pinyin: 'Nǐ jiào shén me míng zi?',
                english: 'What is your name?'),
            MandarinExampleItem(
                mandarin: '请问您贵姓？',
                pinyin: 'Qǐng wèn nín guì xìng?',
                english: 'May I ask what your honorable surname is?'),
            MandarinExampleItem(
                mandarin: '我姓张，叫张伟。',
                pinyin: 'Wǒ xìng Zhāng, jiào Zhāng Wěi.',
                english: 'My surname is Zhang, I\'m Zhang Wei.'),
            MandarinExampleItem(
                mandarin: '很高兴认识你！',
                pinyin: 'Hěn gāo xìng rèn shi nǐ!',
                english: 'Very pleased to meet you!'),
            MandarinExampleItem(
                mandarin: '我也很高兴认识你。',
                pinyin: 'Wǒ yě hěn gāo xìng rèn shi nǐ.',
                english: 'I\'m also pleased to meet you.'),
            MandarinExampleItem(
                mandarin: '这是我的同事，小王。',
                pinyin: 'Zhè shì wǒ de tóng shì, Xiǎo Wáng.',
                english: 'This is my colleague, Xiao Wang.'),
            MandarinExampleItem(
                mandarin: '久仰大名！',
                pinyin: 'Jiǔ yǎng dà míng!',
                english: 'I\'ve long admired your name! (meeting someone famous)'),
            MandarinExampleItem(
                mandarin: '这位是我们公司的CEO，王总。',
                pinyin: 'Zhè wèi shì wǒ men gōng sī de CEO, Wáng zǒng.',
                english: 'This is our company\'s CEO, President Wang.'),
            MandarinExampleItem(
                mandarin: '我在北京大学学习中文。',
                pinyin: 'Wǒ zài Běi jīng Dà xué xué xí Zhōng wén.',
                english: 'I study Chinese at Peking University.'),
            MandarinExampleItem(
                mandarin: '怎么称呼你？',
                pinyin: 'Zěn me chēng hu nǐ?',
                english: 'How should I address you?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What\'s the most polite way to ask someone\'s surname?',
              options: ['你叫什么？', '您贵姓？', '你姓什么？', '你的名字是什么？'],
              correctAnswer: 1,
              explanation:
                  '您贵姓？(nín guì xìng?) is the most respectful way to ask, using 贵 (honorable) with the formal "you" 您. This shows maximum respect for the person\'s family name.',
            ),
            MandarinPracticeItem(
              question: 'How do you respond to "认识你很高兴"?',
              options: ['谢谢', '我也是', '不客气', '再见'],
              correctAnswer: 1,
              explanation:
                  '我也是 (wǒ yě shì - me too) is the natural response, or the fuller 我也很高兴认识你. This reciprocates the sentiment.',
            ),
            MandarinPracticeItem(
              question: 'When introducing yourself professionally, which is better?',
              options: ['我叫李明', '我是李经理', '我姓李', '你好'],
              correctAnswer: 1,
              explanation:
                  '我是李经理 (wǒ shì Lǐ jīng lǐ) is more professional as it includes your title. 我是 sounds more formal than 我叫.',
            ),
            MandarinPracticeItem(
              question: 'In Chinese names, which comes first?',
              options: ['Given name', 'Surname', 'Middle name', 'Either one'],
              correctAnswer: 1,
              explanation:
                  'Surname always comes first in Chinese names. For example, in 王明 (Wáng Míng), 王 is the surname and 明 is the given name.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'farewells',
          title: 'Farewells - Parting Expressions',
          content:
              '【Standard Farewell: 再见】\n'
              '再见 (zài jiàn) - "Goodbye"\n'
              '• Literal meaning: "See again" (再 = again, 见 = see/meet)\n'
              '• Tone: Neutral, formal, standard\n'
              '• Usage: Universal but can feel distant with close friends\n'
              '• Appropriate: First-time meetings, formal settings, polite departures\n'
              '• Not appropriate: Intimate settings (too formal), when parting is sad\n\n'
              '【Time-Specific Farewells】\n'
              'These specify when you\'ll meet again:\n\n'
              '明天见 (míng tiān jiàn) - "See you tomorrow"\n'
              '• Usage: When you know you\'ll meet tomorrow\n'
              '• Shows: Continuity of relationship\n'
              '• Variants: 明儿见 (míng r jiàn - casual Beijing dialect)\n\n'
              '一会儿见 (yī huì r jiàn) - "See you in a bit"\n'
              '• Usage: When reconvening shortly (minutes to hours)\n'
              '• Example: Stepping out for lunch, returning to meeting\n'
              '• Tone: Casual, implies brief separation\n\n'
              '回头见 (huí tóu jiàn) - "See you later"\n'
              '• Literal: "Turn head see"\n'
              '• Usage: Seeing someone later same day or near future\n'
              '• Tone: Casual, friendly\n'
              '• Common: Among colleagues, friends in same area\n\n'
              '下次见 (xià cì jiàn) - "See you next time"\n'
              '• Usage: When next meeting is unspecified\n'
              '• Implies: We\'ll meet again but no set time\n'
              '• Appropriate: Ending casual encounters\n\n'
              '改天见 (gǎi tiān jiàn) - "See you another day"\n'
              '• Usage: Similar to 下次见 but slightly more definite\n'
              '• Context: Often when postponing plans\n\n'
              '周末见 (zhōu mò jiàn) - "See you on the weekend"\n'
              '下周见 (xià zhōu jiàn) - "See you next week"\n'
              '• Pattern: [time] + 见 for any specific time\n\n'
              '【Casual & Colloquial Farewells】\n'
              '拜拜 (bái bái) - "Bye-bye"\n'
              '• Origin: Borrowed from English "bye-bye"\n'
              '• Tone: Very casual, friendly, youthful\n'
              '• Usage: Friends, peers, casual settings\n'
              '• Not appropriate: Professional settings, with elders\n'
              '• Variations: 拜 (bái - ultra casual)\n\n'
              '走了 (zǒu le) - "I\'m leaving/going now"\n'
              '• Literal: "Walking/going + [aspect marker]"\n'
              '• Tone: Informal, matter-of-fact\n'
              '• Usage: Announcing departure, among familiars\n'
              '• Extended: 我走了 (wǒ zǒu le - I\'m leaving), 我先走了 (wǒ xiān zǒu le - I\'m leaving first)\n\n'
              '溜了 (liū le) - "Slipping away"\n'
              '• Tone: Playful, sneaky departure\n'
              '• Usage: Among young friends\n'
              '• Implies: Leaving quietly or quickly\n\n'
              '88 (bā bā) - Text/online "bye-bye"\n'
              '• Reason: Sounds like "bye-bye" in Chinese\n'
              '• Usage: Text messages, online chat\n'
              '• Generation: Primarily young people\n\n'
              '【Evening & Nighttime Farewells】\n'
              '晚安 (wǎn ān) - "Good night"\n'
              '• Usage: When parting in evening or before sleep\n'
              '• Context: Can be in-person or text message\n'
              '• Tone: Warm, caring\n'
              '• Extended: 晚安，做个好梦 (wǎn ān, zuò ge hǎo mèng - Good night, sweet dreams)\n\n'
              '早点儿休息 (zǎo diǎn r xiū xi) - "Rest early/Get rest soon"\n'
              '• Usage: Showing care for someone\'s health\n'
              '• Context: When someone seems tired or it\'s late\n'
              '• Shows: Concern for their well-being\n\n'
              '睡个好觉 (shuì ge hǎo jiào) - "Sleep well"\n'
              '• Literal: "Sleep a good sleep"\n'
              '• Usage: Wishing someone restful sleep\n'
              '• Tone: Caring, friendly\n\n'
              '【Care & Well-Wishing Farewells】\n'
              '保重 (bǎo zhòng) - "Take care"\n'
              '• Literal: "Protect important [health]"\n'
              '• Usage: When parting for extended time\n'
              '• Tone: Sincere concern\n'
              '• Context: Someone going on trip, facing challenges, or ill\n'
              '• Extended: 保重身体 (bǎo zhòng shēn tǐ - take care of your health)\n\n'
              '慢走 (màn zǒu) - "Go slowly/Take care"\n'
              '• Literal: "Walk slowly"\n'
              '• Usage: Seeing someone off, especially from your home\n'
              '• Cultural: Host says to departing guest\n'
              '• Shows: Reluctance to see them go, care for their journey\n\n'
              '路上小心 (lù shang xiǎo xīn) - "Be careful on the road"\n'
              '• Usage: When someone is traveling\n'
              '• Shows: Concern for their safety\n'
              '• Context: Any mode of transportation\n'
              '• Extended: 一路小心 (yī lù xiǎo xīn - be careful all the way)\n\n'
              '一路平安 (yī lù píng ān) - "Safe travels"\n'
              '• Literal: "All the way peace/safety"\n'
              '• Usage: Someone going on significant journey\n'
              '• Tone: Formal blessing\n'
              '• Context: Trips, relocations, important travels\n\n'
              '一路顺风 (yī lù shùn fēng) - "Smooth journey"\n'
              '• Literal: "All the way favorable wind"\n'
              '• Usage: Similar to 一路平安, wishes for smooth trip\n'
              '• Origin: Nautical term (favorable winds for sailing)\n\n'
              '【Professional & Workplace Farewells】\n'
              '辛苦了 (xīn kǔ le) - "You\'ve worked hard"\n'
              '• Context: End of workday, after completing task\n'
              '• Shows: Acknowledgment of effort\n'
              '• Usage: Superior to subordinate, or peer-to-peer\n'
              '• Response: 不辛苦 (bù xīn kǔ - not hard work) or 应该的 (yīng gāi de - should do)\n\n'
              '慢慢来 (màn màn lái) - "Take your time"\n'
              '• Context: When someone continues working\n'
              '• Shows: Care not to overwork\n'
              '• Usage: Leaving while others stay\n\n'
              '先走了 (xiān zǒu le) - "Leaving first"\n'
              '• Usage: Departing before others\n'
              '• Tone: Polite announcement\n'
              '• Shows: Awareness you\'re leaving early\n'
              '• Full form: 我先走了，你们慢慢来 (wǒ xiān zǒu le, nǐ men màn màn lái)\n\n'
              '下班了 (xià bān le) - "Getting off work"\n'
              '• Usage: End of workday announcement\n'
              '• Context: Casual workplace farewell\n'
              '• Implies: Normal end of work time\n\n'
              '【Special Situation Farewells】\n'
              'Long-term separations:\n'
              '• 后会有期 (hòu huì yǒu qī) - "We\'ll meet again someday" (formal, literary)\n'
              '• 有缘再见 (yǒu yuán zài jiàn) - "If fate allows, we\'ll meet again"\n'
              '• 保持联系 (bǎo chí lián xì) - "Keep in touch"\n\n'
              'Temporary farewells:\n'
              '• 失陪了 (shī péi le) - "Excuse me for leaving" (formal)\n'
              '• 告辞了 (gào cí le) - "I take my leave" (very formal/literary)\n\n'
              'Abrupt departures:\n'
              '• 我得走了 (wǒ děi zǒu le) - "I have to go now"\n'
              '• 我有事先走了 (wǒ yǒu shì xiān zǒu le) - "I have something to do, leaving first"\n\n'
              '【Conversation Endings】\n'
              'Before actual farewell:\n\n'
              '就这样吧 (jiù zhè yàng ba) - "Let\'s leave it at that"\n'
              '• Usage: Ending conversation, summarizing\n'
              '• Context: Finishing discussion or plan\n\n'
              '不打扰你了 (bù dǎ rǎo nǐ le) - "I won\'t disturb you anymore"\n'
              '• Usage: Politely ending conversation\n'
              '• Shows: Awareness of their time\n'
              '• Response: 没事 (méi shì - it\'s okay) or 不打扰 (bù dǎ rǎo - not disturbing)\n\n'
              '改天再聊 (gǎi tiān zài liáo) - "Let\'s chat another day"\n'
              '• Usage: Postponing longer conversation\n'
              '• Shows: Interest in continuing but need to go now\n\n'
              '有空再聊 (yǒu kòng zài liáo) - "Let\'s chat when free"\n'
              '• Similar to above\n'
              '• Less specific about timing\n\n'
              '【Phone & Digital Farewells】\n'
              'Phone conversations:\n'
              '• 就这样，再见 (jiù zhè yàng, zài jiàn) - "That\'s it, goodbye"\n'
              '• 先这样 (xiān zhè yàng) - "Leave it at this for now"\n'
              '• 挂了啊 (guà le a) - "Hanging up now" (casual)\n\n'
              'Text/WeChat:\n'
              '• 88 or 886 - Numeric bye-bye\n'
              '• 拜拜 - Bye-bye\n'
              '• [waving hand emoji] - Non-verbal farewell\n'
              '• 溜了溜了 (liū le liū le) - "Sneaking away"\n\n'
              '【Regional & Register Variations】\n'
              'Northern China (Beijing area):\n'
              '• 回见 (huí jiàn) - Shortened "see you"\n'
              '• 明儿见 (míng r jiàn) - "See ya tomorrow"\n'
              '• More casual, contracted forms\n\n'
              'Southern China:\n'
              '• 拜拜 more common\n'
              '• 走先 (zǒu xiān) in Cantonese-influenced areas\n\n'
              'Taiwan:\n'
              '• 掰掰 (bāi bāi) - Alternative writing of bye-bye\n'
              '• Generally more formal politeness patterns',
          vocabulary: [
            '再见 (zài jiàn - goodbye)',
            '明天 (míng tiān - tomorrow)',
            '晚安 (wǎn ān - good night)',
            '保重 (bǎo zhòng - take care)',
            '慢走 (màn zǒu - go slowly)',
            '一路平安 (yī lù píng ān - safe travels)',
            '一路顺风 (yī lù shùn fēng - smooth journey)',
            '回头见 (huí tóu jiàn - see you later)',
            '下次 (xià cì - next time)',
            '拜拜 (bái bái - bye-bye)',
            '走了 (zǒu le - leaving now)',
            '辛苦了 (xīn kǔ le - worked hard)',
            '先走了 (xiān zǒu le - leaving first)',
            '路上 (lù shang - on the road)',
            '小心 (xiǎo xīn - be careful)',
            '休息 (xiū xi - rest)',
            '睡觉 (shuì jiào - sleep)',
            '改天 (gǎi tiān - another day)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '再见！很高兴见到你。',
                pinyin: 'Zài jiàn! Hěn gāo xìng jiàn dào nǐ.',
                english: 'Goodbye! Nice to have seen you.'),
            MandarinExampleItem(
                mandarin: '明天见！不要迟到。',
                pinyin: 'Míng tiān jiàn! Bù yào chí dào.',
                english: 'See you tomorrow! Don\'t be late.'),
            MandarinExampleItem(
                mandarin: '回头见！一会儿回来。',
                pinyin: 'Huí tóu jiàn! Yī huì r huí lái.',
                english: 'See you later! Coming back in a bit.'),
            MandarinExampleItem(
                mandarin: '晚安！睡个好觉。',
                pinyin: 'Wǎn ān! Shuì ge hǎo jiào.',
                english: 'Good night! Sleep well.'),
            MandarinExampleItem(
                mandarin: '拜拜！周末愉快！',
                pinyin: 'Bái bái! Zhōu mò yú kuài!',
                english: 'Bye-bye! Have a great weekend!'),
            MandarinExampleItem(
                mandarin: '保重身体！多休息。',
                pinyin: 'Bǎo zhòng shēn tǐ! Duō xiū xi.',
                english: 'Take care of your health! Rest more.'),
            MandarinExampleItem(
                mandarin: '慢走，路上小心。',
                pinyin: 'Màn zǒu, lù shang xiǎo xīn.',
                english: 'Take care, be careful on the road.'),
            MandarinExampleItem(
                mandarin: '一路平安！到了给我发信息。',
                pinyin: 'Yī lù píng ān! Dào le gěi wǒ fā xìn xī.',
                english: 'Safe travels! Message me when you arrive.'),
            MandarinExampleItem(
                mandarin: '辛苦了！今天工作很累吧。',
                pinyin: 'Xīn kǔ le! Jīn tiān gōng zuò hěn lèi ba.',
                english: 'You\'ve worked hard! Today\'s work was tiring, right?'),
            MandarinExampleItem(
                mandarin: '我先走了，你们慢慢来。',
                pinyin: 'Wǒ xiān zǒu le, nǐ men màn màn lái.',
                english: 'I\'m leaving first, you all take your time.'),
            MandarinExampleItem(
                mandarin: '改天再聊！我现在有点儿忙。',
                pinyin: 'Gǎi tiān zài liáo! Wǒ xiàn zài yǒu diǎn r máng.',
                english: 'Let\'s chat another day! I\'m a bit busy now.'),
            MandarinExampleItem(
                mandarin: '不打扰你了，再见！',
                pinyin: 'Bù dǎ rǎo nǐ le, zài jiàn!',
                english: 'I won\'t disturb you anymore, goodbye!'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "see you tomorrow" in Mandarin?',
              options: ['再见', '明天见', '晚安', '你好'],
              correctAnswer: 1,
              explanation:
                  '明天见 (míng tiān jiàn) literally means "tomorrow see" - see you tomorrow. It\'s more specific than just 再见.',
            ),
            MandarinPracticeItem(
              question: 'What would you say to someone leaving on a trip?',
              options: ['晚安', '再见', '一路平安', '回头见'],
              correctAnswer: 2,
              explanation:
                  '一路平安 (yī lù píng ān) means "safe travels" - wishing peace/safety all the way. Perfect for journeys.',
            ),
            MandarinPracticeItem(
              question: 'Which farewell is most casual among friends?',
              options: ['再见', '拜拜', '您慢走', '告辞了'],
              correctAnswer: 1,
              explanation:
                  '拜拜 (bái bái) is very casual and friendly, borrowed from English "bye-bye". Great for peers and friends.',
            ),
            MandarinPracticeItem(
              question: 'What do you say when leaving work before others?',
              options: ['再见', '我先走了', '晚安', '回头见'],
              correctAnswer: 1,
              explanation:
                  '我先走了 (wǒ xiān zǒu le) means "I\'m leaving first" - politely acknowledging you\'re leaving before others.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'polite_expressions',
          title: 'Polite Expressions - Courtesy & Etiquette',
          content:
              '【Expressing Gratitude - Thank You】\n'
              'Chinese has many ways to express thanks, each with subtle differences:\n\n'
              '谢谢 (xiè xie) - "Thank you"\n'
              '• Most common, neutral form\n'
              '• Usage: Universal, any situation\n'
              '• Pronunciation note: Both characters same but different tones (4th then neutral)\n'
              '• Can stand alone or with additions\n\n'
              '谢谢你 (xiè xie nǐ) - "Thank you" (personalized)\n'
              '• Adding 你 makes it more personal\n'
              '• Usage: Direct thanks to specific person\n'
              '• Variants: 谢谢您 (xiè xie nín) for respectful form\n\n'
              '多谢 (duō xiè) - "Many thanks"\n'
              '• Stronger than 谢谢\n'
              '• Usage: For significant help or favors\n'
              '• Tone: Sincere, appreciative\n'
              '• More formal than 谢谢\n\n'
              '非常感谢 (fēi cháng gǎn xiè) - "Thank you very much"\n'
              '• Literal: "Extremely grateful"\n'
              '• Usage: Formal situations, significant favors\n'
              '• Shows: Deep appreciation\n'
              '• Written and spoken\n\n'
              '太谢谢你了 (tài xiè xie nǐ le) - "Thank you so much"\n'
              '• Emphasis through 太 (too/so) and 了 (particle)\n'
              '• Usage: When very grateful\n'
              '• Tone: Enthusiastic, heartfelt\n'
              '• Casual to neutral formality\n\n'
              '真是太感谢了 (zhēn shì tài gǎn xiè le) - "I really am so grateful"\n'
              '• Maximum emphasis\n'
              '• Usage: Exceptional help or kindness\n'
              '• Multiple intensifiers: 真是 (really) + 太 (so)\n\n'
              '麻烦你了 (má fan nǐ le) - "Sorry to trouble you"\n'
              '• Combines thanks with apology for inconvenience\n'
              '• Usage: When asking for help or after receiving it\n'
              '• Cultural: Acknowledges imposition\n\n'
              'Specific thanks:\n'
              '• 谢谢你的帮助 (xiè xie nǐ de bāng zhù) - Thanks for your help\n'
              '• 谢谢你的礼物 (xiè xie nǐ de lǐ wù) - Thanks for your gift\n'
              '• Pattern: 谢谢 + 你的 + [noun]\n\n'
              '【Responding to Thanks】\n'
              'Multiple ways to say "you\'re welcome":\n\n'
              '不客气 (bú kè qi) - "You\'re welcome"\n'
              '• Literal: "Don\'t be polite/courteous"\n'
              '• Usage: Most common, universal response\n'
              '• Tone: Neutral, friendly\n'
              '• Message: "No need for formality between us"\n\n'
              '不用谢 (bú yòng xiè) - "No need to thank"\n'
              '• Literal: "Don\'t need to thank"\n'
              '• Usage: Casual to neutral\n'
              '• Implies: It was nothing, my pleasure\n\n'
              '没事儿 (méi shì r) - "It\'s nothing"\n'
              '• Literal: "No matter/thing"\n'
              '• Usage: Very casual, among friends\n'
              '• Tone: Dismissive of thanks (in friendly way)\n'
              '• Beijing dialect influence with 儿化音 (r-sound)\n\n'
              '没关系 (méi guān xi) - "No problem"\n'
              '• Usually for apologies but can respond to thanks\n'
              '• Usage: Casual, reassuring\n'
              '• Implies: Really, it\'s fine\n\n'
              '不会 (bú huì) - "You\'re welcome" (Taiwan)\n'
              '• Literal: "Won\'t"\n'
              '• Usage: Primarily Taiwan Mandarin\n'
              '• Becoming more known in mainland\n\n'
              '应该的 (yīng gāi de) - "As it should be"\n'
              '• Implies: It\'s my duty/obligation\n'
              '• Usage: When helping was expected role\n'
              '• Context: Professional help, family duties\n\n'
              '别客气 (bié kè qi) - "Don\'t be polite"\n'
              '• Similar to 不客气\n'
              '• Can also be used proactively: "Please don\'t be polite"\n\n'
              '小事一桩 (xiǎo shì yī zhuāng) - "A small matter"\n'
              '• Usage: Downplaying the favor\n'
              '• Tone: Humble, making light of effort\n\n'
              '【Apologies - Saying Sorry】\n'
              'Chinese distinguishes between serious and minor apologies:\n\n'
              '对不起 (duì bu qǐ) - "Sorry/I\'m sorry"\n'
              '• Seriousness: Genuine apology for real mistakes\n'
              '• Usage: When you did something wrong, hurt someone, major error\n'
              '• Tone: Serious, takes responsibility\n'
              '• Not for: Minor bumps, small inconveniences\n'
              '• Examples: Being late to important meeting, breaking something, hurting feelings\n\n'
              '不好意思 (bù hǎo yì si) - "Excuse me/Sorry"\n'
              '• Literal: "Not good meaning/feeling embarrassed"\n'
              '• Usage: Minor inconveniences, awkward situations, polite apologies\n'
              '• Tone: Lighter, less serious than 对不起\n'
              '• Also means: Embarrassed, shy\n'
              '• Examples: Small bumps, asking for help, minor mistakes\n\n'
              '抱歉 (bào qiàn) - "Apologies"\n'
              '• Formality: More formal than 对不起\n'
              '• Usage: Professional apologies, written communication\n'
              '• Tone: Polished, professional\n'
              '• Context: Business emails, formal situations\n\n'
              '真对不起 (zhēn duì bu qǐ) - "I\'m really sorry"\n'
              '• Emphasis: Intensified apology\n'
              '• Usage: Sincere remorse for significant mistake\n\n'
              '实在抱歉 (shí zài bào qiàn) - "I\'m truly sorry"\n'
              '• Formal, emphatic\n'
              '• Usage: Professional contexts, serious situations\n\n'
              '【Accepting Apologies】\n'
              '没关系 (méi guān xi) - "It\'s okay/No problem"\n'
              '• Most common response\n'
              '• Reassures person not to worry\n'
              '• Tone: Forgiving, understanding\n\n'
              '没事 (méi shì) - "It\'s nothing/It\'s fine"\n'
              '• Casual, dismissive (in good way)\n'
              '• Usage: Among friends, minor issues\n\n'
              '不要紧 (bú yào jǐn) - "It doesn\'t matter"\n'
              '• Literal: "Not important/urgent"\n'
              '• Shows: The issue isn\'t serious\n\n'
              '算了 (suàn le) - "Forget it/Never mind"\n'
              '• Can be forgiving or dismissive depending on tone\n'
              '• Context matters significantly\n\n'
              '【Polite Requests - Please】\n'
              '请 (qǐng) - "Please"\n'
              '• Most versatile polite marker\n'
              '• Position: Before verb\n'
              '• Usage: Universal politeness\n\n'
              'Common 请 phrases:\n'
              '• 请进 (qǐng jìn) - Please come in\n'
              '• 请坐 (qǐng zuò) - Please sit\n'
              '• 请说 (qǐng shuō) - Please speak/go ahead\n'
              '• 请问 (qǐng wèn) - May I ask\n'
              '• 请等一下 (qǐng děng yī xià) - Please wait a moment\n'
              '• 请帮我 (qǐng bāng wǒ) - Please help me\n\n'
              '麻烦你 (má fan nǐ) - "May I trouble you"\n'
              '• Usage: Asking for favor or help\n'
              '• Acknowledges: This is an imposition\n'
              '• Tone: Polite, humble\n'
              '• Often followed by specific request\n'
              '• Example: 麻烦你帮我拿一下 (má fan nǐ bāng wǒ ná yī xià - Could you please help me get this)\n\n'
              '劳驾 (láo jià) - "Excuse me"\n'
              '• Usage: Getting attention, asking to pass by\n'
              '• Tone: Polite, slightly formal\n'
              '• Context: Public spaces, strangers\n'
              '• Similar to: "Pardon me" in English\n\n'
              '借过 (jiè guò) - "Excuse me" (passing through)\n'
              '• Literal: "Borrow passage"\n'
              '• Usage: When needing to pass by people\n'
              '• Context: Crowded spaces, narrow passages\n'
              '• More specific than 劳驾\n\n'
              '拜托 (bài tuō) - "Please (I beg you)"\n'
              '• Stronger than 请\n'
              '• Usage: When really need help, emphasizing importance\n'
              '• Tone: Earnest, imploring\n'
              '• Extended: 拜托你了 (bài tuō nǐ le)\n\n'
              '【Getting Attention Politely】\n'
              '打扰一下 (dǎ rǎo yī xià) - "Excuse me for disturbing"\n'
              '• Literal: "Disturb a moment"\n'
              '• Usage: Interrupting, getting attention\n'
              '• Shows: Awareness you\'re interrupting\n'
              '• Very polite, common in service situations\n\n'
              '不好意思，打扰一下 (bù hǎo yì si, dǎ rǎo yī xià)\n'
              '• Double politeness: Combines two polite expressions\n'
              '• Maximum politeness for interruption\n\n'
              '请问 (qǐng wèn) - "May I ask"\n'
              '• Usage: Before questions, especially to strangers\n'
              '• Shows: Respect for their time/knowledge\n'
              '• Pattern: 请问 + question\n'
              '• Example: 请问，洗手间在哪里？(qǐng wèn, xǐ shǒu jiān zài nǎ li? - Excuse me, where\'s the restroom?)\n\n'
              '【Expressing Politeness in Service】\n'
              '您好，请问需要什么？(nín hǎo, qǐng wèn xū yào shén me?)\n'
              '• Service opening: "Hello, may I ask what you need?"\n'
              '• Shows: Respectful service attitude\n\n'
              '欢迎光临 (huān yíng guāng lín) - "Welcome"\n'
              '• Literal: "Welcome honored presence"\n'
              '• Usage: Shops, restaurants greeting customers\n'
              '• Very common in retail\n\n'
              '慢用 (màn yòng) - "Enjoy your meal" (literally "use slowly")\n'
              '• Usage: Server to diners, host to guests\n'
              '• Context: When food is served\n\n'
              '慢走 (màn zǒu) - "Take care" (literally "walk slowly")\n'
              '• Usage: Seeing customers/guests off\n'
              '• Shows: Reluctance to see them go\n\n'
              '欢迎再来 (huān yíng zài lái) - "Welcome to come again"\n'
              '• Usage: End of service transaction\n'
              '• Business politeness\n\n'
              '【Acknowledgment & Recognition】\n'
              '辛苦了 (xīn kǔ le) - "You\'ve worked hard"\n'
              '• Usage: Acknowledging someone\'s effort\n'
              '• Context: After work, completing task\n'
              '• Tone: Appreciative, empathetic\n'
              '• Response: 不辛苦 (bù xīn kǔ - not hard) or 应该的 (yīng gāi de - as it should be)\n\n'
              '久仰 (jiǔ yǎng) - "I\'ve admired you for long"\n'
              '• Usage: Meeting someone famous/respected\n'
              '• Tone: Reverential\n'
              '• Shows: You know their reputation\n\n'
              '久闻大名 (jiǔ wén dà míng) - "Long heard your great name"\n'
              '• Similar to 久仰\n'
              '• More elaborate expression\n\n'
              '【Showing Consideration】\n'
              '别客气 (bié kè qi) - "Don\'t be polite"\n'
              '• Usage: Encouraging someone to be comfortable\n'
              '• Context: Hosting, offering food/help\n'
              '• Message: "Make yourself at home"\n\n'
              '随意 (suí yì) - "As you like/Make yourself comfortable"\n'
              '• Usage: Giving freedom of choice\n'
              '• Tone: Casual, accommodating\n\n'
              '别麻烦了 (bié má fan le) - "Don\'t trouble yourself"\n'
              '• Usage: Declining help politely\n'
              '• Shows: Don\'t want to impose\n\n'
              '【Softening Language】\n'
              '可能 (kě néng) - "Maybe/Perhaps"\n'
              '• Softens statements\n'
              '• Shows: Leaving room for alternatives\n\n'
              '可以的话 (kě yǐ de huà) - "If possible"\n'
              '• Usage: Making requests less demanding\n'
              '• Example: 如果可以的话，请帮我 (rú guǒ kě yǐ de huà, qǐng bāng wǒ - If possible, please help me)\n\n'
              '不知道 (bù zhī dào) + question - "I wonder if..."\n'
              '• Indirect questioning\n'
              '• More polite than direct questions\n\n'
              '【Chinese Politeness Principles】\n'
              'Face (面子 miàn zi):\n'
              '• Concept: Social standing, dignity, reputation\n'
              '• Importance: Protecting others\' face is crucial\n'
              '• Practice: Avoid direct criticism, especially public\n'
              '• Politeness: Often about preserving face\n\n'
              'Indirectness:\n'
              '• Chinese communication often indirect\n'
              '• Softening: Using 可能, 也许 (maybe), 有点儿 (a little)\n'
              '• Purpose: Avoid being too direct/harsh\n\n'
              'Modesty:\n'
              '• Cultural value: Being humble\n'
              '• Practice: Downplay compliments, achievements\n'
              '• Example: When praised, respond 哪里哪里 (nǎ li nǎ li - where where/not at all) or 过奖了 (guò jiǎng le - you over-praise)\n\n'
              'Reciprocity:\n'
              '• Expectation: Politeness should be mutual\n'
              '• Gift-giving: Expect to reciprocate\n'
              '• Favors: Keep track mentally for balance\n\n'
              '【Situational Politeness】\n'
              'At someone\'s home:\n'
              '• Entering: 打扰了 (dǎ rǎo le - sorry to disturb)\n'
              '• Offered food/drink: 别客气，随便吃 (bié kè qi, suí biàn chī - don\'t be polite, eat freely)\n'
              '• Leaving: 谢谢招待 (xiè xie zhāo dài - thanks for hosting)\n\n'
              'In restaurant:\n'
              '• Getting attention: 服务员 (fú wù yuán - waiter/waitress)\n'
              '• Ordering: 麻烦你 or 请给我 (qǐng gěi wǒ - please give me)\n'
              '• After meal: 买单 (mǎi dān - check please) or 结账 (jié zhàng - settle bill)\n\n'
              'On phone:\n'
              '• Starting: 您好 or 喂 (wèi - hello)\n'
              '• Asking wait: 请稍等 (qǐng shāo děng - please wait)\n'
              '• Ending: 再见 or 先这样 (xiān zhè yàng - leave it at this)\n\n'
              'In business:\n'
              '• Meetings: 多多关照 (duō duō guān zhào - please look after me)\n'
              '• Declining: 不好意思 + reason (softer than direct "no")\n'
              '• Agreements: 没问题 (méi wèn tí - no problem)',
          vocabulary: [
            '谢谢 (xiè xie - thank you)',
            '对不起 (duì bu qǐ - sorry)',
            '请 (qǐng - please)',
            '不客气 (bú kè qi - you\'re welcome)',
            '没关系 (méi guān xi - no problem)',
            '麻烦 (má fan - trouble/bother)',
            '不好意思 (bù hǎo yì si - excuse me/sorry)',
            '打扰 (dǎ rǎo - to disturb)',
            '感谢 (gǎn xiè - thank/gratitude)',
            '抱歉 (bào qiàn - apologies)',
            '劳驾 (láo jià - excuse me)',
            '借过 (jiè guò - excuse me, passing)',
            '拜托 (bài tuō - please/beg)',
            '辛苦 (xīn kǔ - hard work)',
            '客气 (kè qi - polite)',
            '随意 (suí yì - as you like)',
            '欢迎 (huān yíng - welcome)',
            '慢用 (màn yòng - enjoy meal)',
            '面子 (miàn zi - face/dignity)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '谢谢你！你帮了我很大的忙。',
                pinyin: 'Xiè xie nǐ! Nǐ bāng le wǒ hěn dà de máng.',
                english: 'Thank you! You helped me a great deal.'),
            MandarinExampleItem(
                mandarin: '非常感谢你的帮助。',
                pinyin: 'Fēi cháng gǎn xiè nǐ de bāng zhù.',
                english: 'Thank you very much for your help.'),
            MandarinExampleItem(
                mandarin: '不客气，应该的。',
                pinyin: 'Bú kè qi, yīng gāi de.',
                english: 'You\'re welcome, as it should be.'),
            MandarinExampleItem(
                mandarin: '对不起，我迟到了。',
                pinyin: 'Duì bu qǐ, wǒ chí dào le.',
                english: 'Sorry, I\'m late.'),
            MandarinExampleItem(
                mandarin: '不好意思，打扰一下。',
                pinyin: 'Bù hǎo yì si, dǎ rǎo yī xià.',
                english: 'Excuse me, sorry to disturb.'),
            MandarinExampleItem(
                mandarin: '没关系，别放在心上。',
                pinyin: 'Méi guān xi, bié fàng zài xīn shang.',
                english: 'No problem, don\'t take it to heart.'),
            MandarinExampleItem(
                mandarin: '请坐，别客气。',
                pinyin: 'Qǐng zuò, bié kè qi.',
                english: 'Please sit, don\'t be polite.'),
            MandarinExampleItem(
                mandarin: '麻烦你帮我一下。',
                pinyin: 'Má fan nǐ bāng wǒ yī xià.',
                english: 'Could you please help me?'),
            MandarinExampleItem(
                mandarin: '辛苦了！今天工作很累吧。',
                pinyin: 'Xīn kǔ le! Jīn tiān gōng zuò hěn lèi ba.',
                english: 'You\'ve worked hard! Today\'s work was tiring, right?'),
            MandarinExampleItem(
                mandarin: '借过一下，谢谢。',
                pinyin: 'Jiè guò yī xià, xiè xie.',
                english: 'Excuse me (passing through), thank you.'),
            MandarinExampleItem(
                mandarin: '请问，洗手间在哪里？',
                pinyin: 'Qǐng wèn, xǐ shǒu jiān zài nǎ li?',
                english: 'Excuse me, where is the restroom?'),
            MandarinExampleItem(
                mandarin: '拜托你了，这件事很重要。',
                pinyin: 'Bài tuō nǐ le, zhè jiàn shì hěn zhòng yào.',
                english: 'Please, this matter is very important.'),
            MandarinExampleItem(
                mandarin: '欢迎光临！请问需要什么？',
                pinyin: 'Huān yíng guāng lín! Qǐng wèn xū yào shén me?',
                english: 'Welcome! May I ask what you need?'),
            MandarinExampleItem(
                mandarin: '慢用，请随意。',
                pinyin: 'Màn yòng, qǐng suí yì.',
                english: 'Enjoy your meal, please help yourself.'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What\'s the appropriate response to 谢谢?',
              options: ['对不起', '不客气', '再见', '你好'],
              correctAnswer: 1,
              explanation:
                  '不客气 (bú kè qi) means "you\'re welcome" or literally "don\'t be polite". Other options include 不用谢 or 没事儿.',
            ),
            MandarinPracticeItem(
              question: 'Which is more appropriate for a minor inconvenience?',
              options: ['对不起', '不好意思', '抱歉', '非常抱歉'],
              correctAnswer: 1,
              explanation:
                  '不好意思 (bù hǎo yì si) is better for minor situations. 对不起 is for more serious apologies that require taking responsibility.',
            ),
            MandarinPracticeItem(
              question: 'How do you politely ask for someone\'s attention?',
              options: ['喂！', '打扰一下', '你！', '听我说'],
              correctAnswer: 1,
              explanation:
                  '打扰一下 (dǎ rǎo yī xià) means "excuse me for disturbing" and is very polite. It acknowledges you\'re interrupting.',
            ),
            MandarinPracticeItem(
              question: 'What do you say when passing through a crowd?',
              options: ['谢谢', '借过', '对不起', '请'],
              correctAnswer: 1,
              explanation:
                  '借过 (jiè guò) literally means "borrow passage" and is specifically used when you need to pass by people in crowded spaces.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'phone_digital',
          title: 'Phone & Digital Communication',
          content:
              '【Phone Etiquette - Answering Calls】\n'
              '喂 (wèi) - "Hello" (phone-specific)\n'
              '• Usage: Answering phone only (not face-to-face)\n'
              '• Tone: Can sound abrupt, but is standard\n'
              '• Rising intonation shows you\'re answering\n'
              '• Cultural note: More casual than 你好\n\n'
              '你好 (nǐ hǎo) - "Hello" (polite phone answer)\n'
              '• Usage: More polite than 喂\n'
              '• Business calls, formal situations\n'
              '• Can combine: 喂，你好\n\n'
              '【Phone Etiquette - Making Calls】\n'
              'Identifying yourself:\n'
              '• 我是... (wǒ shì...) - "This is..."\n'
              '• Pattern: 喂，你好，我是[name]\n'
              '• Business: 您好，我是[company]的[name]\n'
              '• Example: 您好，我是ABC公司的李明 (nín hǎo, wǒ shì ABC gōng sī de Lǐ Míng)\n\n'
              'Asking to speak to someone:\n'
              '• 请问是...吗？(qǐng wèn shì... ma?) - "May I ask if this is...?"\n'
              '• Example: 请问是王经理吗？(qǐng wèn shì Wáng jīng lǐ ma?)\n'
              '• More polite than direct questions\n\n'
              '【Asking Who\'s Calling】\n'
              '你是谁？(nǐ shì shéi?) - "Who are you?"\n'
              '• Problem: Too direct, can sound rude\n'
              '• Avoid using this on phone\n\n'
              '请问您是哪位？(qǐng wèn nín shì nǎ wèi?) - "May I ask who\'s calling?"\n'
              '• Polite, respectful\n'
              '• Standard business/formal phone etiquette\n'
              '• 哪位 is more polite than 谁\n\n'
              '哪位？(nǎ wèi?) - "Who is this?"\n'
              '• Neutral, acceptable\n'
              '• Less formal than 请问您是哪位？\n'
              '• Common in casual situations\n\n'
              '请问怎么称呼您？(qǐng wèn zěn me chēng hu nín?) - "May I ask how to address you?"\n'
              '• Very polite\n'
              '• Professional contexts\n\n'
              '【Common Phone Phrases】\n'
              '请稍等 (qǐng shāo děng) - "Please wait a moment"\n'
              '• Usage: Putting someone on hold, checking information\n'
              '• Variants: 请等一下 (qǐng děng yī xià)\n'
              '• Can add: 我帮你看一下 (wǒ bāng nǐ kàn yī xià - let me check for you)\n\n'
              '他/她不在 (tā bú zài) - "He/She is not here"\n'
              '• Usage: Person being called is unavailable\n'
              '• Follow-up: Offer to take message\n\n'
              '要留言吗？(yào liú yán ma?) - "Would you like to leave a message?"\n'
              '• Usage: When person unavailable\n'
              '• Professional courtesy\n'
              '• Alternative: 需要留言吗？(xū yào liú yán ma?)\n\n'
              '不好意思，打错了 (bù hǎo yì si, dǎ cuò le) - "Sorry, wrong number"\n'
              '• Literal: "Sorry, dialed wrong"\n'
              '• Response: 没关系 (méi guān xi - no problem)\n\n'
              '听不清楚 (tīng bu qīng chu) - "Can\'t hear clearly"\n'
              '• Usage: Bad connection, noise\n'
              '• Request: 你能说大声一点儿吗？(nǐ néng shuō dà shēng yī diǎn r ma? - Can you speak louder?)\n\n'
              '信号不好 (xìn hào bù hǎo) - "Bad signal"\n'
              '• Explanation for poor connection\n'
              '• Suggest: 我一会儿再打给你 (wǒ yī huì r zài dǎ gěi nǐ - I\'ll call you back in a bit)\n\n'
              '【Ending Phone Calls】\n'
              '就这样，再见 (jiù zhè yàng, zài jiàn) - "That\'s it, goodbye"\n'
              '• Standard phone ending\n'
              '• Summarizes conversation finished\n\n'
              '先这样 (xiān zhè yàng) - "Leave it at this for now"\n'
              '• Casual ending\n'
              '• Implies might continue later\n\n'
              '挂了啊 (guà le a) - "Hanging up now"\n'
              '• Very casual\n'
              '• Among friends\n'
              '• 挂 = to hang up\n\n'
              '回头再聊 (huí tóu zài liáo) - "Talk later"\n'
              '• Friendly ending\n'
              '• Plans to continue conversation\n\n'
              '【WeChat & Text Messaging】\n'
              'Opening messages:\n\n'
              '在吗？(zài ma?) - "Are you there?"\n'
              '• Most common WeChat opening\n'
              '• Checks availability before launching into topic\n'
              '• Can seem abrupt to some\n'
              '• Response: 在 (zài - here) or 在的 (zài de)\n\n'
              '在干嘛？(zài gàn má?) - "What are you doing?"\n'
              '• Casual greeting\n'
              '• Shows interest in their activity\n'
              '• Friends, casual relationships\n\n'
              '有空吗？(yǒu kòng ma?) - "Are you free?"\n'
              '• Checking availability\n'
              '• Usually precedes request or invitation\n'
              '• More purposeful than 在吗？\n\n'
              '方便吗？(fāng biàn ma?) - "Is it convenient?"\n'
              '• More polite than 有空吗？\n'
              '• Acknowledges may be busy\n\n'
              '【Text Message Etiquette】\n'
              'Proper greetings:\n'
              '• Don\'t just say 在吗？and wait - state your purpose\n'
              '• Better: 在吗？想问你一个问题 (zài ma? Xiǎng wèn nǐ yī ge wèn tí - Are you there? Want to ask you a question)\n\n'
              'Responding:\n'
              '• 嗯 (ǹg/ń/ň) - "Mm/Yeah" (can seem cold if only response)\n'
              '• 好的 (hǎo de) - "Okay" (more friendly)\n'
              '• 收到 (shōu dào) - "Received/Got it" (acknowledging)\n'
              '• 明白了 (míng bai le) - "Understood"\n\n'
              '【Digital Communication Shortcuts】\n'
              'Common abbreviations:\n\n'
              '88 or 886 (bā bā/bā bā liù) - "Bye-bye/Bye-bye now"\n'
              '• Sounds like bye-bye\n'
              '• 886 sounds like "bye-bye now"\n\n'
              '3Q - "Thank you"\n'
              '• Sounds like "thank you"\n'
              '• Very casual, playful\n\n'
              '4 (sì) - "Yes"\n'
              '• Sounds like 是 (shì - yes)\n'
              '• In some contexts\n\n'
              '9 (jiǔ) - "Long time"\n'
              '• Sounds like 久 (jiǔ)\n'
              '• 99 = 久久 (jiǔ jiǔ - forever)\n\n'
              '【Pinyin/English Mix】\n'
              'Common mixed expressions:\n\n'
              'zz - "Doing something" \n'
              '• From 做 (zuò - to do)\n'
              '• Example: 吃饭zz (eating)\n\n'
              'gg - "Good game" or "哥哥" (brother)\n'
              '• Context dependent\n'
              '• Gaming or addressing someone\n\n'
              'dddd - "顶顶顶顶" (support/bump)\n'
              '• Online forums\n'
              '• Showing support\n\n'
              '【Emoji & Sticker Culture】\n'
              'WeChat sticker etiquette:\n'
              '• Extremely common in China\n'
              '• Often replace words entirely\n'
              '• Generations differ in usage\n'
              '• Professional contexts: Use sparingly\n\n'
              'Common meanings:\n'
              '• [抱拳] Clasped hands - Thank you, respect\n'
              '• [微笑] Smile - Can seem passive-aggressive to young people!\n'
              '• [呲牙] Grinning - Friendly, joking\n'
              '• [OK] - Agreement, sounds good\n\n'
              '【Voice Messages】\n'
              'Chinese voice message culture:\n'
              '• Very common, especially among older generation\n'
              '• Can be long (several minutes)\n'
              '• Etiquette: Okay in casual settings, avoid in professional contexts\n'
              '• Consideration: May be inconvenient for recipient to listen\n\n'
              'When to use:\n'
              '• Complex explanations\n'
              '• When typing is difficult\n'
              '• Elderly family members (easier than typing)\n\n'
              'When not to:\n'
              '• Professional communication\n'
              '• When recipient is likely in public\n'
              '• If information needs to be referenced later\n\n'
              '【Video Calls】\n'
              'Starting video call:\n'
              '• Ask first: 方便视频吗？(fāng biàn shì pín ma? - Convenient for video call?)\n'
              '• Don\'t surprise call without checking\n\n'
              'During call:\n'
              '• Greeting: Same as phone (喂，你好)\n'
              '• Consider appearance (especially in Chinese culture)\n'
              '• Background matters in professional calls\n\n'
              '【Red Envelopes (红包)】\n'
              'Digital red envelopes on WeChat:\n'
              '• Cultural significance: Gift of money\n'
              '• Occasions: Holidays, birthdays, thanks\n'
              '• Etiquette: \n'
              '  - Say 谢谢 when receiving\n'
              '  - Reciprocate appropriately\n'
              '  - Auspicious numbers: 8, 6, 9\n'
              '  - Avoid: 4 (sounds like death)\n\n'
              'Common amounts:\n'
              '• 5.20 or 52.0 = 我爱你 (wǒ ài nǐ - I love you)\n'
              '• 6.66 = 六六六 smooth/lucky\n'
              '• 8.88 = 发发发 prosperity\n'
              '• 13.14 = 一生一世 (yī shēng yī shì - lifetime)\n\n'
              '【Group Chat Etiquette】\n'
              'Joining group:\n'
              '• Introduce yourself when added\n'
              '• Thank person who added you\n\n'
              'Participation:\n'
              '• Don\'t dominate conversation\n'
              '• Avoid sending too many messages in row\n'
              '• Consider time zones/sleep hours\n\n'
              'Professional groups:\n'
              '• Keep on-topic\n'
              '• Avoid excessive emojis/stickers\n'
              '• Don\'t share personal red envelopes in work groups',
          vocabulary: [
            '喂 (wèi - hello on phone)',
            '请问 (qǐng wèn - may I ask)',
            '哪位 (nǎ wèi - who/which person)',
            '稍等 (shāo děng - wait a moment)',
            '留言 (liú yán - leave a message)',
            '挂了 (guà le - hang up)',
            '在吗 (zài ma - are you there)',
            '有空 (yǒu kòng - have time/free)',
            '方便 (fāng biàn - convenient)',
            '信号 (xìn hào - signal)',
            '打错 (dǎ cuò - dial wrong)',
            '听不清 (tīng bu qīng - can\'t hear clearly)',
            '视频 (shì pín - video)',
            '红包 (hóng bāo - red envelope)',
            '收到 (shōu dào - received)',
            '明白 (míng bai - understand)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '喂，你好！请问是李经理吗？',
                pinyin: 'Wèi, nǐ hǎo! Qǐng wèn shì Lǐ jīng lǐ ma?',
                english: 'Hello! May I ask if this is Manager Li?'),
            MandarinExampleItem(
                mandarin: '请问您是哪位？',
                pinyin: 'Qǐng wèn nín shì nǎ wèi?',
                english: 'May I ask who\'s calling?'),
            MandarinExampleItem(
                mandarin: '我是张明，找王经理。',
                pinyin: 'Wǒ shì Zhāng Míng, zhǎo Wáng jīng lǐ.',
                english: 'This is Zhang Ming, looking for Manager Wang.'),
            MandarinExampleItem(
                mandarin: '请稍等，我帮你转接。',
                pinyin: 'Qǐng shāo děng, wǒ bāng nǐ zhuǎn jiē.',
                english: 'Please wait a moment, I\'ll transfer you.'),
            MandarinExampleItem(
                mandarin: '不好意思，打错了。',
                pinyin: 'Bù hǎo yì si, dǎ cuò le.',
                english: 'Sorry, wrong number.'),
            MandarinExampleItem(
                mandarin: '他现在不在，要留言吗？',
                pinyin: 'Tā xiàn zài bú zài, yào liú yán ma?',
                english: 'He\'s not here now, would you like to leave a message?'),
            MandarinExampleItem(
                mandarin: '在吗？有事找你。',
                pinyin: 'Zài ma? Yǒu shì zhǎo nǐ.',
                english: 'Are you there? I need to talk to you about something.'),
            MandarinExampleItem(
                mandarin: '方便视频吗？',
                pinyin: 'Fāng biàn shì pín ma?',
                english: 'Is it convenient for a video call?'),
            MandarinExampleItem(
                mandarin: '信号不好，我一会儿再打。',
                pinyin: 'Xìn hào bù hǎo, wǒ yī huì r zài dǎ.',
                english: 'Bad signal, I\'ll call again in a bit.'),
            MandarinExampleItem(
                mandarin: '好的，收到了。',
                pinyin: 'Hǎo de, shōu dào le.',
                english: 'Okay, got it.'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What\'s the polite way to ask who\'s calling?',
              options: ['你是谁？', '请问您是哪位？', '你叫什么？', '喂！'],
              correctAnswer: 1,
              explanation:
                  '请问您是哪位？(qǐng wèn nín shì nǎ wèi?) is polite and respectful. 你是谁？is too direct and can sound rude on the phone.',
            ),
            MandarinPracticeItem(
              question: 'How do you say "please wait" on the phone?',
              options: ['等等', '请稍等', '你等', '慢慢等'],
              correctAnswer: 1,
              explanation:
                  '请稍等 (qǐng shāo děng) is the polite way to ask someone to wait. 稍 means "briefly" and 请 adds politeness.',
            ),
            MandarinPracticeItem(
              question: 'What\'s the most common WeChat greeting?',
              options: ['你好', '在吗', '喂', '您好'],
              correctAnswer: 1,
              explanation:
                  '在吗？(zài ma? - are you there?) is the most common way to start a WeChat conversation, checking if someone is available.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'cultural_context',
          title: 'Cultural Context & Social Hierarchy',
          content:
              '【Understanding Chinese Social Structure】\n'
              'Chinese communication is deeply influenced by Confucian values emphasizing hierarchy, respect, and social harmony. Understanding these principles is essential for appropriate greetings and interactions.\n\n'
              '【Age Hierarchy (长幼有序)】\n'
              'Respecting Elders:\n'
              '• Principle: 长幼有序 (zhǎng yòu yǒu xù) - "elder-younger have order"\n'
              '• Always greet elders first in group settings\n'
              '• Use 您 instead of 你 with people 15+ years older\n'
              '• Stand when elders enter room (formal settings)\n'
              '• Wait for elders to sit before sitting\n'
              '• Defer to elders\' opinions, even if you disagree\n\n'
              'Age-Based Addressing:\n'
              '• 爷爷 (yé ye) - Grandfather/elderly man\n'
              '• 奶奶 (nǎi nai) - Grandmother/elderly woman\n'
              '• 叔叔 (shū shu) - Uncle/middle-aged man\n'
              '• 阿姨 (ā yí) - Auntie/middle-aged woman\n'
              '• 哥哥 (gē ge) - Older brother/slightly older male\n'
              '• 姐姐 (jiě jie) - Older sister/slightly older female\n'
              '• Usage: Even with non-relatives as sign of respect\n\n'
              '【Professional Hierarchy】\n'
              'Title Usage:\n'
              '• Always use titles in professional settings\n'
              '• Pattern: Surname + Title\n'
              '• Never use first name alone with superiors\n\n'
              'Common Professional Titles:\n'
              '• 老师 (lǎo shī) - Teacher (also used respectfully for experts)\n'
              '• 教授 (jiào shòu) - Professor\n'
              '• 医生 (yī shēng) - Doctor\n'
              '• 经理 (jīng lǐ) - Manager\n'
              '• 总经理 (zǒng jīng lǐ) - General Manager\n'
              '• 董事长 (dǒng shì zhǎng) - Chairman\n'
              '• 总裁 (zǒng cái) - President/CEO\n'
              '• 老板 (lǎo bǎn) - Boss\n'
              '• 师傅 (shī fu) - Master/skilled worker\n\n'
              'Addressing Patterns:\n'
              '• Formal: 王总经理 (Wáng zǒng jīng lǐ - General Manager Wang)\n'
              '• Common: 王经理 (Wáng jīng lǐ - Manager Wang)\n'
              '• Shortened: 王总 (Wáng zǒng - President Wang, abbreviated)\n'
              '• Never: 明 (given name alone) with superiors\n\n'
              '【The Concept of Face (面子)】\n'
              '面子 (miàn zi) - Social Standing:\n'
              '• Definition: Public image, dignity, reputation, social standing\n'
              '• Importance: Core Chinese cultural concept\n'
              '• Two aspects: 要面子 (yào miàn zi - wanting face) and 给面子 (gěi miàn zi - giving face)\n\n'
              'Protecting Others\' Face:\n'
              '• Never criticize publicly\n'
              '• Avoid direct refusals (use 不太方便 bù tài fāng biàn - not very convenient)\n'
              '• Don\'t contradict superiors openly\n'
              '• Praise publicly, criticize privately\n'
              '• Help others avoid embarrassment\n\n'
              'Losing Face (丢脸 diū liǎn):\n'
              '• Public embarrassment\n'
              '• Failure to meet expectations\n'
              '• Being corrected publicly\n'
              '• Not knowing something you should\n'
              '• Breaking social norms\n\n'
              'Giving Face (给面子):\n'
              '• Showing respect publicly\n'
              '• Accepting invitations\n'
              '• Praising achievements\n'
              '• Deferring to their opinion\n'
              '• Using proper titles and respect\n\n'
              '【Name Usage & Forms of Address】\n'
              'Full Names:\n'
              '• First meetings: Always use full name\n'
              '• Formal contexts: Continue using full name\n'
              '• Documents: Full name required\n'
              '• Example: 王明 (Wáng Míng)\n\n'
              'Surname + Title:\n'
              '• Most common professional form\n'
              '• Shows respect while being personal\n'
              '• Example: 王老师 (Wáng lǎo shī - Teacher Wang)\n\n'
              'Given Name Only:\n'
              '• ONLY with very close friends or family\n'
              '• Using given name shows intimacy\n'
              '• Never appropriate with: Superiors, elders, new acquaintances\n'
              '• Example: 明 (Míng) - only among close friends\n\n'
              'Diminutive Forms:\n'
              '• 小 (xiǎo - little) + Surname: For younger/junior people\n'
              '  Example: 小王 (Xiǎo Wáng)\n'
              '  Usage: Affectionate, casual, shows familiarity\n'
              '  Appropriate: Colleagues, friends, subordinates\n'
              '  Not appropriate: With superiors or elders\n\n'
              '• 老 (lǎo - old) + Surname: For older/senior people\n'
              '  Example: 老李 (Lǎo Lǐ)\n'
              '  Usage: Respectful familiarity\n'
              '  Shows: Long-term relationship, respect\n'
              '  Context: Among peers or by superiors to subordinates\n\n'
              '【Physical Greetings & Body Language】\n'
              'Handshakes:\n'
              '• Modern China: Common in business\n'
              '• Technique: Not too firm, not too soft\n'
              '• Duration: Brief, 2-3 seconds\n'
              '• Who initiates: Senior person or host\n'
              '• Both hands: Shows extra respect (hold with both hands)\n\n'
              'Bowing:\n'
              '• Frequency: Less common in modern China than Japan\n'
              '• Usage: Formal ceremonies, very respectful situations\n'
              '• Slight nod: More common than full bow\n'
              '• Depth: Deeper bow = more respect\n\n'
              'Hugging:\n'
              '• Rarity: Uncommon except between close friends\n'
              '• Western influence: Growing among young people\n'
              '• Traditional view: Too intimate for greetings\n'
              '• Avoid: With elders, business contexts, opposite gender\n\n'
              'Kissing:\n'
              '• Not traditional: Not part of Chinese greeting culture\n'
              '• Avoid: In all contexts except Western-influenced young people\n'
              '• Cultural note: Can make Chinese people very uncomfortable\n\n'
              'Personal Space:\n'
              '• Distance: Generally more than Western close-talkers\n'
              '• Comfort zone: Arm\'s length in professional settings\n'
              '• Same gender: May stand closer\n'
              '• Opposite gender: Maintain greater distance\n\n'
              'Eye Contact:\n'
              '• Moderate: Some eye contact shows respect and honesty\n'
              '• Too much: Can seem aggressive or disrespectful\n'
              '• Too little: May seem dishonest or unconfident\n'
              '• With elders: Brief eye contact, then lower gaze shows deference\n'
              '• Cultural difference: Less direct than Western cultures\n\n'
              'Hand Gestures:\n'
              '• Pointing: Use full hand, not single finger (rude)\n'
              '• Beckoning: Palm down, fingers waving (palm up is for animals)\n'
              '• Counting: Different finger system (learn Chinese finger counting)\n'
              '• Touching: Avoid touching head (considered sacred)\n\n'
              '【Gift Giving & Receiving】\n'
              'Presenting Gifts:\n'
              '• Both hands: Always present with both hands\n'
              '• Modesty: Downplay gift "小意思" (xiǎo yì si - small token)\n'
              '• Wrapping: Presentation matters\n'
              '• Colors: Red/gold = good; white/black = avoid (funeral colors)\n'
              '• Numbers: Even numbers good (except 4); odd for flowers\n\n'
              'Receiving Gifts:\n'
              '• Both hands: Accept with both hands\n'
              '• Gratitude: Express thanks sincerely\n'
              '• Opening: Traditionally don\'t open immediately\n'
              '• Modern: May open if encouraged, especially in casual settings\n'
              '• Reciprocity: Expected to give back eventually\n\n'
              'Taboo Gifts:\n'
              '• Clocks: 送钟 (sòng zhōng) sounds like "attending funeral"\n'
              '• Umbrellas: 伞 (sǎn) sounds like 散 (sàn - separate)\n'
              '• Sharp objects: Cuts relationship\n'
              '• White/black items: Funeral associations\n'
              '• Number 4: Sounds like 死 (sǐ - death)\n'
              '• Shoes: 鞋 (xié) sounds like 邪 (xié - evil)\n'
              '• Pears: 梨 (lí) sounds like 离 (lí - separation)\n\n'
              '【Business Card Etiquette】\n'
              'Presenting Your Card:\n'
              '• Both hands: Hold card with both hands\n'
              '• Orientation: Text facing recipient, readable\n'
              '• Timing: After introduction, before sitting\n'
              '• Order: Junior gives to senior first\n'
              '• Slight bow: While presenting shows respect\n\n'
              'Receiving Cards:\n'
              '• Both hands: Receive with both hands\n'
              '• Examine: Look at card carefully, show interest\n'
              '• Comment: Acknowledge something (title, company)\n'
              '• Place: On table during meeting (shows respect)\n'
              '• Never: Put in back pocket, write on it, or immediately pocket\n'
              '• Storage: Place carefully in card holder or wallet\n\n'
              '【Dining Etiquette & Greetings】\n'
              'Before Meals:\n'
              '• 请慢用 (qǐng màn yòng) - Please enjoy (said by host)\n'
              '• Wait for host or eldest to start\n'
              '• Toast: 干杯 (gān bēi - cheers/bottoms up)\n'
              '• Modesty: Initially decline food offered\n\n'
              'During Meals:\n'
              '• Serve others: Especially elders and guests\n'
              '• Use serving utensils: Don\'t use personal chopsticks\n'
              '• Toasting: Junior toasts senior first\n'
              '• Glass position: Lower than senior\'s when toasting\n\n'
              'After Meals:\n'
              '• 吃饱了 (chī bǎo le) - I\'m full\n'
              '• Thank host: 谢谢招待 (xiè xie zhāo dài - thanks for hosting)\n'
              '• Fight for bill: Cultural expectation (host usually wins)\n\n'
              '【Group Dynamics】\n'
              'Entering Rooms:\n'
              '• Order: Seniors/important people first\n'
              '• Hold door: For elders and superiors\n'
              '• Greet: Most senior person first\n\n'
              'Seating:\n'
              '• Hierarchy: Specific seat positions matter\n'
              '• Best seat: Facing door, farthest from entrance\n'
              '• Host: Positions guests by importance\n'
              '• Wait: Don\'t sit until directed or senior sits\n\n'
              'Introductions:\n'
              '• Order: Introduce junior to senior\n'
              '• Pattern: "(Senior name), this is (junior name and details)"\n'
              '• Details: Include relevant context about junior\n'
              '• Respect: More detail for senior person\n\n'
              '【Regional Variations】\n'
              'Northern China (Beijing area):\n'
              '• More formal hierarchy\n'
              '• Stronger face culture\n'
              '• Direct but respectful\n'
              '• Common greeting: 吃了吗？\n'
              '• Dialect influence: 儿化音 (r-coloring)\n\n'
              'Southern China (Guangdong, Shanghai):\n'
              '• More casual in some aspects\n'
              '• Business-oriented\n'
              '• Less dialect influence on Mandarin\n'
              '• More pragmatic communication\n\n'
              'Taiwan:\n'
              '• Generally more formal politeness\n'
              '• More frequent use of 您\n'
              '• Different expressions (不会 for you\'re welcome)\n'
              '• Japanese influence in older generation\n'
              '• More preserved traditional culture\n\n'
              'Hong Kong:\n'
              '• Cantonese primary language\n'
              '• Mandarin increasing but different style\n'
              '• British colonial influence\n'
              '• More international business culture\n\n'
              '【Modern Changes & Generational Differences】\n'
              'Traditional Generation (60+):\n'
              '• Strict hierarchy adherence\n'
              '• Formal communication preferred\n'
              '• Face extremely important\n'
              '• Traditional titles essential\n\n'
              'Middle Generation (30-60):\n'
              '• Balance traditional and modern\n'
              '• Context-dependent formality\n'
              '• Understanding both worlds\n'
              '• Professional titles important\n\n'
              'Young Generation (Under 30):\n'
              '• More casual with peers\n'
              '• Western influence\n'
              '• Still respectful to elders\n'
              '• Digital communication savvy\n'
              '• May use English mixed with Chinese\n\n'
              '【Common Cultural Mistakes to Avoid】\n'
              'Name Mistakes:\n'
              '• Using given name with superiors/elders\n'
              '• Forgetting titles in professional settings\n'
              '• Mispronouncing names (always confirm)\n\n'
              'Hierarchy Mistakes:\n'
              '• Greeting junior person first in group\n'
              '• Sitting before seniors\n'
              '• Using 你 instead of 您 with elders\n'
              '• Contradicting superiors publicly\n\n'
              'Physical Mistakes:\n'
              '• Too much physical contact\n'
              '• Touching someone\'s head\n'
              '• Pointing with one finger\n'
              '• Inappropriate eye contact\n\n'
              'Gift Mistakes:\n'
              '• Giving taboo items\n'
              '• Not using both hands\n'
              '• Opening gift immediately without permission\n'
              '• Not reciprocating eventually\n\n'
              '【Success Tips for Cultural Navigation】\n'
              '1. Observe: Watch how Chinese people interact\n'
              '2. Ask: When unsure, politely ask about customs\n'
              '3. Err formal: Better too polite than too casual\n'
              '4. Use titles: Always safer to use titles\n'
              '5. Show respect: Especially to elders and superiors\n'
              '6. Be humble: Downplay your achievements\n'
              '7. Consider face: Avoid embarrassing others\n'
              '8. Be patient: Cultural learning takes time\n'
              '9. Stay flexible: Modern China is diverse\n'
              '10. Maintain positivity: Friendly attitude bridges gaps',
          vocabulary: [
            '老师 (lǎo shī - teacher)',
            '医生 (yī shēng - doctor)',
            '经理 (jīng lǐ - manager)',
            '小 (xiǎo - little/young)',
            '老 (lǎo - old)',
            '先生 (xiān sheng - Mr.)',
            '女士 (nǚ shì - Ms.)',
            '尊重 (zūn zhòng - respect)',
            '面子 (miàn zi - face/dignity)',
            '长幼有序 (zhǎng yòu yǒu xù - elder-younger order)',
            '礼貌 (lǐ mào - polite/courtesy)',
            '等级 (děng jí - hierarchy)',
            '叔叔 (shū shu - uncle)',
            '阿姨 (ā yí - auntie)',
            '哥哥 (gē ge - older brother)',
            '姐姐 (jiě jie - older sister)',
            '名片 (míng piàn - business card)',
            '礼物 (lǐ wù - gift)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '王老师好！很荣幸见到您。',
                pinyin: 'Wáng lǎo shī hǎo! Hěn róng xìng jiàn dào nín.',
                english: 'Hello Teacher Wang! It\'s an honor to meet you.'),
            MandarinExampleItem(
                mandarin: '张经理，这是我的名片。',
                pinyin: 'Zhāng jīng lǐ, zhè shì wǒ de míng piàn.',
                english: 'Manager Zhang, this is my business card.'),
            MandarinExampleItem(
                mandarin: '小李，帮我一下好吗？',
                pinyin: 'Xiǎo Lǐ, bāng wǒ yī xià hǎo ma?',
                english: 'Xiao Li, can you help me?'),
            MandarinExampleItem(
                mandarin: '请慢用，大家别客气。',
                pinyin: 'Qǐng màn yòng, dà jiā bié kè qi.',
                english: 'Please enjoy, everyone don\'t be polite.'),
            MandarinExampleItem(
                mandarin: '这是小意思，请收下。',
                pinyin: 'Zhè shì xiǎo yì si, qǐng shōu xià.',
                english: 'This is just a small token, please accept it.'),
            MandarinExampleItem(
                mandarin: '您先请。',
                pinyin: 'Nín xiān qǐng.',
                english: 'After you (respectful).'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How should you address someone significantly older?',
              options: ['Use 你', 'Use 您', 'Use their first name', 'Use 老板'],
              correctAnswer: 1,
              explanation:
                  'Always use 您 (nín) with people significantly older or in superior positions. It shows respect and awareness of social hierarchy.',
            ),
            MandarinPracticeItem(
              question: 'When presenting a business card, how should you hold it?',
              options: ['One hand', 'Both hands', 'Between fingers', 'In your pocket'],
              correctAnswer: 1,
              explanation:
                  'Always present business cards with both hands, with the text facing the recipient. This shows respect and professionalism.',
            ),
            MandarinPracticeItem(
              question: 'What does 小王 (Xiǎo Wáng) indicate?',
              options: ['Young Wang', 'Little Wang', 'Casual/familiar address', 'All of the above'],
              correctAnswer: 3,
              explanation:
                  '小 (xiǎo) before a surname indicates the person is younger or junior, and is used as a casual, familiar form of address among colleagues or friends.',
            ),
            MandarinPracticeItem(
              question: 'Which gift should you avoid in Chinese culture?',
              options: ['Red envelope', 'Tea', 'Clock', 'Fruit basket'],
              correctAnswer: 2,
              explanation:
                  'Never give clocks as gifts! 送钟 (sòng zhōng - giving a clock) sounds like attending a funeral. It\'s considered very unlucky.',
            ),
          ],
        ),
      ],
    );
  }
  // Topic 8: Hospitality Phrases - Expanded and In-Depth
static MandarinTopicContent _getHospitalityPhrasesToptic() {
  return MandarinTopicContent(
    id: 'hospitality_phrases',
    title: 'Hospitality Phrases',
    description: 'Comprehensive phrases for tourism, hospitality, and service interactions',
    color: Colors.amber,
    icon: Icons.hotel,
    sections: [
      MandarinContentSection(
        id: 'hospitality_introduction',
        title: 'Introduction to Chinese Hospitality Culture',
        content:
            'Chinese hospitality culture emphasizes warmth, respect, and attention to detail. Understanding key phrases helps you navigate hotels, restaurants, and tourist sites smoothly. Chinese service staff often use formal, polite language, especially in upscale establishments. The concept of 服务 (fú wù - service) is highly valued, and customers are typically addressed with respect using 您 (nín) instead of 你 (nǐ). Tipping is not traditionally part of Chinese culture, though it\'s becoming more common in international hotels. Many hospitality phrases use 请 (qǐng - please) to show politeness. Understanding both customer and service staff perspectives helps you communicate effectively in any hospitality setting.',
        vocabulary: [
          '好客 (hào kè - hospitable)',
          '礼貌 (lǐ mào - polite/courtesy)',
          '服务 (fú wù - service)',
          '客人 (kè ren - guest)',
          '尊重 (zūn zhòng - respect)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '中国人很好客',
              pinyin: 'zhōng guó rén hěn hào kè',
              english: 'Chinese people are very hospitable'),
          MandarinExampleItem(
              mandarin: '我们重视服务质量',
              pinyin: 'wǒ men zhòng shì fú wù zhì liàng',
              english: 'We value service quality'),
        ],
      ),
      MandarinContentSection(
        id: 'hotel_basics',
        title: 'Hotel Basics',
        content:
            'Essential hotel vocabulary: 酒店 (jiǔ diàn) = hotel, 宾馆 (bīn guǎn) = guesthouse/hotel, 房间 (fáng jiān) = room, 预订 (yù dìng) = reservation/booking, 入住 (rù zhù) = check in, 退房 (tuì fáng) = check out, 前台 (qián tái) = front desk/reception, 大堂 (dà táng) = lobby, 钥匙 (yào shi) = key, 房卡 (fáng kǎ) = room key card, 行李 (xíng li) = luggage, 电梯 (diàn tī) = elevator. Note: 酒店 typically refers to hotels, while 宾馆 can be guesthouses or smaller hotels. Most modern hotels use 房卡 (key cards) rather than traditional keys.',
        vocabulary: [
          '酒店 (jiǔ diàn - hotel)',
          '宾馆 (bīn guǎn - guesthouse)',
          '房间 (fáng jiān - room)',
          '预订 (yù dìng - reservation)',
          '前台 (qián tái - front desk)',
          '大堂 (dà táng - lobby)',
          '行李 (xíng li - luggage)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '我在网上预订了房间',
              pinyin: 'wǒ zài wǎng shàng yù dìng le fáng jiān',
              english: 'I booked a room online'),
          MandarinExampleItem(
              mandarin: '前台在哪里？',
              pinyin: 'qián tái zài nǎ lǐ?',
              english: 'Where is the front desk?'),
          MandarinExampleItem(
              mandarin: '请帮我拿行李',
              pinyin: 'qǐng bāng wǒ ná xíng li',
              english: 'Please help me with my luggage'),
        ],
      ),
      MandarinContentSection(
        id: 'hotel_check_in',
        title: 'Hotel Check-in Procedures',
        content:
            'Check-in conversations typically follow a pattern. **Arrival**: 我有预订 (wǒ yǒu yù dìng) = I have a reservation. 我想办理入住 (wǒ xiǎng bàn lǐ rù zhù) = I\'d like to check in. **Documentation**: 请出示您的护照/身份证 (qǐng chū shì nín de hù zhào/shēn fèn zhèng) = Please show your passport/ID. **Room types**: 单人房 (dān rén fáng) = single room, 双人房 (shuāng rén fáng) = double room, 套房 (tào fáng) = suite, 标准间 (biāo zhǔn jiān) = standard room, 大床房 (dà chuáng fáng) = king bed room, 双床房 (shuāng chuáng fáng) = twin bed room. **Questions**: 住几晚？(zhù jǐ wǎn?) = How many nights?, 包含早餐吗？(bāo hán zǎo cān ma?) = Does it include breakfast?, WiFi密码是多少？(WiFi mì mǎ shì duō shao?) = What\'s the WiFi password?',
        vocabulary: [
          '办理 (bàn lǐ - to handle/process)',
          '入住 (rù zhù - check in)',
          '护照 (hù zhào - passport)',
          '身份证 (shēn fèn zhèng - ID card)',
          '单人房 (dān rén fáng - single room)',
          '双人房 (shuāng rén fáng - double room)',
          '套房 (tào fáng - suite)',
          '早餐 (zǎo cān - breakfast)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '我想办理入住',
              pinyin: 'wǒ xiǎng bàn lǐ rù zhù',
              english: 'I\'d like to check in'),
          MandarinExampleItem(
              mandarin: '我有预订，名字是Smith',
              pinyin: 'wǒ yǒu yù dìng, míng zi shì Smith',
              english: 'I have a reservation under Smith'),
          MandarinExampleItem(
              mandarin: '我要一间双人房',
              pinyin: 'wǒ yào yì jiān shuāng rén fáng',
              english: 'I want a double room'),
          MandarinExampleItem(
              mandarin: '住三晚',
              pinyin: 'zhù sān wǎn',
              english: 'Staying three nights'),
          MandarinExampleItem(
              mandarin: '包含早餐吗？',
              pinyin: 'bāo hán zǎo cān ma?',
              english: 'Does it include breakfast?'),
          MandarinExampleItem(
              mandarin: 'WiFi密码是多少？',
              pinyin: 'WiFi mì mǎ shì duō shao?',
              english: 'What\'s the WiFi password?'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'How do you say "I have a reservation"?',
            options: ['我要退房', '我有预订', '有空房间吗', '请稍等'],
            correctAnswer: 1,
            explanation: '我有预订 (wǒ yǒu yù dìng) means "I have a reservation".',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'hotel_services',
        title: 'Hotel Services and Amenities',
        content:
            'Common hotel services: 客房服务 (kè fáng fú wù) = room service, 洗衣服务 (xǐ yī fú wù) = laundry service, 叫醒服务 (jiào xǐng fú wù) = wake-up call, 打扫房间 (dǎ sǎo fáng jiān) = room cleaning, 换床单 (huàn chuáng dān) = change sheets, 换毛巾 (huàn máo jīn) = change towels. **Amenities**: 空调 (kōng tiáo) = air conditioning, 暖气 (nuǎn qì) = heating, 热水 (rè shuǐ) = hot water, 吹风机 (chuī fēng jī) = hair dryer, 保险箱 (bǎo xiǎn xiāng) = safe, 迷你吧 (mí nǐ bā) = minibar, 游泳池 (yóu yǒng chí) = swimming pool, 健身房 (jiàn shēn fáng) = gym, 停车场 (tíng chē chǎng) = parking lot. **Requests**: 我需要... (wǒ xū yào...) = I need..., 可以给我...吗？(kě yǐ gěi wǒ... ma?) = Can you give me...?, 请送到我房间 (qǐng sòng dào wǒ fáng jiān) = Please send it to my room.',
        vocabulary: [
          '客房服务 (kè fáng fú wù - room service)',
          '洗衣服务 (xǐ yī fú wù - laundry service)',
          '打扫 (dǎ sǎo - to clean)',
          '空调 (kōng tiáo - air conditioning)',
          '毛巾 (máo jīn - towel)',
          '牙刷 (yá shuā - toothbrush)',
          '拖鞋 (tuō xié - slippers)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '我需要更多毛巾',
              pinyin: 'wǒ xū yào gèng duō máo jīn',
              english: 'I need more towels'),
          MandarinExampleItem(
              mandarin: '空调坏了',
              pinyin: 'kōng tiáo huài le',
              english: 'The air conditioning is broken'),
          MandarinExampleItem(
              mandarin: '请明天早上七点叫醒我',
              pinyin: 'qǐng míng tiān zǎo shang qī diǎn jiào xǐng wǒ',
              english: 'Please wake me up at 7am tomorrow'),
          MandarinExampleItem(
              mandarin: '可以打扫房间吗？',
              pinyin: 'kě yǐ dǎ sǎo fáng jiān ma?',
              english: 'Can you clean the room?'),
          MandarinExampleItem(
              mandarin: '健身房在几楼？',
              pinyin: 'jiàn shēn fáng zài jǐ lóu?',
              english: 'What floor is the gym on?'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'How do you say "air conditioning"?',
            options: ['暖气', '空调', '热水', '电梯'],
            correctAnswer: 1,
            explanation: '空调 (kōng tiáo) means air conditioning.',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'hotel_problems',
        title: 'Handling Hotel Problems',
        content:
            'Problem reporting phrases: 出问题了 (chū wèn tí le) = there\'s a problem, 坏了 (huài le) = broken/not working, 不工作 (bù gōng zuò) = doesn\'t work, 太... (tài...) = too... (noisy/cold/hot). **Common issues**: 房间太吵 (fáng jiān tài chǎo) = room too noisy, 没有热水 (méi yǒu rè shuǐ) = no hot water, 电视坏了 (diàn shì huài le) = TV is broken, WiFi连接不上 (WiFi lián jiē bú shàng) = WiFi won\'t connect, 房间很脏 (fáng jiān hěn zāng) = room is dirty, 床单不干净 (chuáng dān bù gān jìng) = sheets aren\'t clean. **Solutions**: 可以换房间吗？(kě yǐ huàn fáng jiān ma?) = Can I change rooms?, 请派人来修理 (qǐng pài rén lái xiū lǐ) = Please send someone to repair it, 我要投诉 (wǒ yào tóu sù) = I want to make a complaint. Be polite but firm when reporting issues.',
        vocabulary: [
          '问题 (wèn tí - problem)',
          '坏了 (huài le - broken)',
          '修理 (xiū lǐ - to repair)',
          '换 (huàn - to change/exchange)',
          '吵 (chǎo - noisy)',
          '脏 (zāng - dirty)',
          '投诉 (tóu sù - to complain)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '房间有问题',
              pinyin: 'fáng jiān yǒu wèn tí',
              english: 'There\'s a problem with the room'),
          MandarinExampleItem(
              mandarin: '热水器坏了',
              pinyin: 'rè shuǐ qì huài le',
              english: 'The water heater is broken'),
          MandarinExampleItem(
              mandarin: '隔壁太吵了',
              pinyin: 'gé bì tài chǎo le',
              english: 'Next door is too noisy'),
          MandarinExampleItem(
              mandarin: '可以换一个房间吗？',
              pinyin: 'kě yǐ huàn yí ge fáng jiān ma?',
              english: 'Can I change to another room?'),
          MandarinExampleItem(
              mandarin: '请尽快解决',
              pinyin: 'qǐng jǐn kuài jiě jué',
              english: 'Please resolve this quickly'),
        ],
      ),
      MandarinContentSection(
        id: 'hotel_checkout',
        title: 'Hotel Check-out',
        content:
            'Check-out procedures: 我要退房 (wǒ yào tuì fáng) = I want to check out, 办理退房手续 (bàn lǐ tuì fáng shǒu xù) = process check-out procedures, 几点退房？(jǐ diǎn tuì fáng?) = What time is check-out?, 可以延迟退房吗？(kě yǐ yán chí tuì fáng ma?) = Can I have a late checkout? **Payment**: 一共多少钱？(yì gòng duō shao qián?) = How much total?, 可以刷卡吗？(kě yǐ shuā kǎ ma?) = Can I pay by card?, 可以用现金吗？(kě yǐ yòng xiàn jīn ma?) = Can I pay cash?, 请给我发票 (qǐng gěi wǒ fā piào) = Please give me a receipt/invoice, 押金 (yā jīn) = deposit. **Final requests**: 可以帮我叫出租车吗？(kě yǐ bāng wǒ jiào chū zū chē ma?) = Can you call me a taxi?, 可以寄存行李吗？(kě yǐ jì cún xíng li ma?) = Can I store my luggage?',
        vocabulary: [
          '退房 (tuì fáng - check out)',
          '延迟 (yán chí - to delay/extend)',
          '刷卡 (shuā kǎ - to swipe card/pay by card)',
          '现金 (xiàn jīn - cash)',
          '发票 (fā piào - invoice/receipt)',
          '押金 (yā jīn - deposit)',
          '寄存 (jì cún - to store/deposit)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '我现在要退房',
              pinyin: 'wǒ xiàn zài yào tuì fáng',
              english: 'I want to check out now'),
          MandarinExampleItem(
              mandarin: '账单对吗？',
              pinyin: 'zhàng dān duì ma?',
              english: 'Is the bill correct?'),
          MandarinExampleItem(
              mandarin: '我可以刷卡',
              pinyin: 'wǒ kě yǐ shuā kǎ',
              english: 'I can pay by card'),
          MandarinExampleItem(
              mandarin: '请退还押金',
              pinyin: 'qǐng tuì huán yā jīn',
              english: 'Please refund the deposit'),
          MandarinExampleItem(
              mandarin: '谢谢你们的服务',
              pinyin: 'xiè xie nǐ men de fú wù',
              english: 'Thank you for your service'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'How do you say "I want to check out"?',
            options: ['我要入住', '我要退房', '我有预订', '办理入住'],
            correctAnswer: 1,
            explanation: '我要退房 (wǒ yào tuì fáng) means "I want to check out".',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'restaurant_basics',
        title: 'Restaurant Basics',
        content:
            'Essential restaurant vocabulary: 餐厅 (cān tīng) = restaurant, 饭店 (fàn diàn) = restaurant/hotel with restaurant, 饭馆 (fàn guǎn) = restaurant (casual), 菜单 (cài dān) = menu, 点菜 (diǎn cài) = to order food, 服务员 (fú wù yuán) = waiter/waitress, 厨师 (chú shī) = chef, 座位 (zuò wèi) = seat. **Arrival**: 几位？(jǐ wèi?) = How many people?, 有位子吗？(yǒu wèi zi ma?) = Do you have seats?, 需要等多久？(xū yào děng duō jiǔ?) = How long do we need to wait?, 可以坐这里吗？(kě yǐ zuò zhè lǐ ma?) = Can we sit here? **Menu requests**: 请给我菜单 (qǐng gěi wǒ cài dān) = Please give me the menu, 有英文菜单吗？(yǒu yīng wén cài dān ma?) = Do you have an English menu?, 今天的特色菜是什么？(jīn tiān de tè sè cài shì shén me?) = What\'s today\'s special?',
        vocabulary: [
          '餐厅 (cān tīng - restaurant)',
          '饭馆 (fàn guǎn - restaurant)',
          '菜单 (cài dān - menu)',
          '点菜 (diǎn cài - to order)',
          '服务员 (fú wù yuán - waiter/waitress)',
          '座位 (zuò wèi - seat)',
          '特色菜 (tè sè cài - specialty dish)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '我们有三个人',
              pinyin: 'wǒ men yǒu sān ge rén',
              english: 'We have three people'),
          MandarinExampleItem(
              mandarin: '请给我们菜单',
              pinyin: 'qǐng gěi wǒ men cài dān',
              english: 'Please give us the menu'),
          MandarinExampleItem(
              mandarin: '有素食菜单吗？',
              pinyin: 'yǒu sù shí cài dān ma?',
              english: 'Do you have a vegetarian menu?'),
          MandarinExampleItem(
              mandarin: '我们坐外面好吗？',
              pinyin: 'wǒ men zuò wài miàn hǎo ma?',
              english: 'Can we sit outside?'),
        ],
      ),
      MandarinContentSection(
        id: 'ordering_food',
        title: 'Ordering Food',
        content:
            'Ordering phrases: 我想点菜 (wǒ xiǎng diǎn cài) = I\'d like to order, 我要... (wǒ yào...) = I want..., 给我... (gěi wǒ...) = Give me..., 来一份... (lái yí fèn...) = Bring one portion of..., 请推荐一下 (qǐng tuī jiàn yí xià) = Please recommend something. **Quantities**: 一份 (yí fèn) = one portion, 两份 (liǎng fèn) = two portions, 一碗 (yì wǎn) = one bowl, 一盘 (yì pán) = one plate, 一杯 (yì bēi) = one cup/glass, 一瓶 (yì píng) = one bottle. **Preferences**: 不要辣 (bú yào là) = not spicy, 少油 (shǎo yóu) = less oil, 不要葱 (bú yào cōng) = no green onions, 多放醋 (duō fàng cù) = more vinegar, 要热的 (yào rè de) = I want it hot, 我吃素 (wǒ chī sù) = I\'m vegetarian, 我对...过敏 (wǒ duì... guò mǐn) = I\'m allergic to...',
        vocabulary: [
          '点菜 (diǎn cài - to order)',
          '推荐 (tuī jiàn - to recommend)',
          '份 (fèn - portion/serving)',
          '辣 (là - spicy)',
          '油 (yóu - oil)',
          '素食 (sù shí - vegetarian)',
          '过敏 (guò mǐn - allergic)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '我要一份宫保鸡丁',
              pinyin: 'wǒ yào yí fèn gōng bǎo jī dīng',
              english: 'I want one Kung Pao Chicken'),
          MandarinExampleItem(
              mandarin: '请给我推荐',
              pinyin: 'qǐng gěi wǒ tuī jiàn',
              english: 'Please give me a recommendation'),
          MandarinExampleItem(
              mandarin: '不要太辣',
              pinyin: 'bú yào tài là',
              english: 'Not too spicy'),
          MandarinExampleItem(
              mandarin: '我对花生过敏',
              pinyin: 'wǒ duì huā shēng guò mǐn',
              english: 'I\'m allergic to peanuts'),
          MandarinExampleItem(
              mandarin: '来两瓶啤酒',
              pinyin: 'lái liǎng píng pí jiǔ',
              english: 'Bring two bottles of beer'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'How do you say "not spicy"?',
            options: ['很辣', '不要辣', '少油', '多放醋'],
            correctAnswer: 1,
            explanation: '不要辣 (bú yào là) means "not spicy" or "no spice".',
          ),
          MandarinPracticeItem(
            question: 'What does 我吃素 mean?',
            options: [
              'I\'m allergic',
              'I\'m vegetarian',
              'I\'m hungry',
              'I want less oil'
            ],
            correctAnswer: 1,
            explanation: '我吃素 (wǒ chī sù) means "I\'m vegetarian".',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'during_meal',
        title: 'During the Meal',
        content:
            'Mid-meal phrases: 好吃 (hǎo chī) = delicious/tasty, 很好吃 (hěn hǎo chī) = very delicious, 不好吃 (bù hǎo chī) = not tasty, 太咸了 (tài xián le) = too salty, 太甜了 (tài tián le) = too sweet, 凉了 (liáng le) = it\'s cold (food), 还没上菜 (hái méi shàng cài) = the food hasn\'t come yet. **Additional requests**: 再来一份 (zài lái yí fèn) = bring another portion, 我们还要... (wǒ men hái yào...) = we also want..., 可以加饭吗？(kě yǐ jiā fàn ma?) = can I have more rice?, 请给我筷子 (qǐng gěi wǒ kuài zi) = please give me chopsticks, 请给我勺子 (qǐng gěi wǒ sháo zi) = please give me a spoon, 请给我叉子 (qǐng gěi wǒ chā zi) = please give me a fork, 纸巾 (zhǐ jīn) = napkins. **Problems**: 这不是我点的 (zhè bú shì wǒ diǎn de) = this isn\'t what I ordered, 可以换一下吗？(kě yǐ huàn yí xià ma?) = can you change it?',
        vocabulary: [
          '好吃 (hǎo chī - delicious)',
          '咸 (xián - salty)',
          '甜 (tián - sweet)',
          '筷子 (kuài zi - chopsticks)',
          '勺子 (sháo zi - spoon)',
          '叉子 (chā zi - fork)',
          '纸巾 (zhǐ jīn - napkin/tissue)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '这道菜很好吃！',
              pinyin: 'zhè dào cài hěn hǎo chī!',
              english: 'This dish is very delicious!'),
          MandarinExampleItem(
              mandarin: '请再给我一双筷子',
              pinyin: 'qǐng zài gěi wǒ yì shuāng kuài zi',
              english: 'Please give me another pair of chopsticks'),
          MandarinExampleItem(
              mandarin: '我的菜还没来',
              pinyin: 'wǒ de cài hái méi lái',
              english: 'My dish hasn\'t arrived yet'),
          MandarinExampleItem(
              mandarin: '请给我们纸巾',
              pinyin: 'qǐng gěi wǒ men zhǐ jīn',
              english: 'Please give us napkins'),
        ],
      ),
      MandarinContentSection(
        id: 'paying_bill',
        title: 'Paying the Bill',
        content:
            'Bill payment phrases: 买单 (mǎi dān) = check/bill (casual), 结账 (jié zhàng) = settle the bill (formal), 埋单 (mái dān) = pay the bill (Cantonese origin, used in south), 服务员，买单！(fú wù yuán, mǎi dān!) = Waiter, check please! **Payment questions**: 一共多少钱？(yì gòng duō shao qián?) = How much total?, 可以刷卡吗？(kě yǐ shuā kǎ ma?) = Can I pay by card?, 可以用微信/支付宝吗？(kě yǐ yòng wēi xìn/zhī fù bǎo ma?) = Can I use WeChat/Alipay?, 可以开发票吗？(kě yǐ kāi fā piào ma?) = Can you issue a receipt?, 不用找了 (bú yòng zhǎo le) = keep the change, 分开付 (fēn kāi fù) = pay separately, AA制 (AA zhì) = split the bill/go Dutch. **Mobile payment dominance**: Most Chinese restaurants accept 微信支付 (WeChat Pay) and 支付宝 (Alipay). Cash is less common in cities.',
        vocabulary: [
          '买单 (mǎi dān - check/bill)',
          '结账 (jié zhàng - to settle bill)',
          '刷卡 (shuā kǎ - pay by card)',
          '微信 (wēi xìn - WeChat)',
          '支付宝 (zhī fù bǎo - Alipay)',
          '发票 (fā piào - receipt/invoice)',
          '找钱 (zhǎo qián - change)',
          'AA制 (AA zhì - split bill)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '服务员，买单！',
              pinyin: 'fú wù yuán, mǎi dān!',
              english: 'Waiter, check please!'),
          MandarinExampleItem(
              mandarin: '一共多少钱？',
              pinyin: 'yì gòng duō shao qián?',
              english: 'How much in total?'),
          MandarinExampleItem(
              mandarin: '可以刷卡吗？',
              pinyin: 'kě yǐ shuā kǎ ma?',
              english: 'Can I pay by card?'),
          MandarinExampleItem(
              mandarin: '我用微信付',
              pinyin: 'wǒ yòng wēi xìn fù',
              english: 'I\'ll pay with WeChat'),
          MandarinExampleItem(
              mandarin: '我们AA吧',
              pinyin: 'wǒ men AA ba',
              english: 'Let\'s split the bill'),
          MandarinExampleItem(
              mandarin: '不用找了',
              pinyin: 'bú yòng zhǎo le',
              english: 'Keep the change'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'How do you ask for the bill in a restaurant?',
            options: ['买单', '点菜', '好吃', '谢谢'],
            correctAnswer: 0,
            explanation: '买单 (mǎi dān) means "check/bill please".',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'customer_service_detailed',
        title: 'Customer Service Excellence',
        content:
            'Professional service phrases: 欢迎光临 (huān yíng guāng lín) = welcome (formal, literally "welcome your presence"), 您好 (nín hǎo) = hello (polite form), 请问有什么可以帮您的？(qǐng wèn yǒu shén me kě yǐ bāng nín de?) = How may I help you?, 需要帮助吗？(xū yào bāng zhù ma?) = Do you need help?, 请稍等 (qǐng shāo děng) = please wait a moment, 让您久等了 (ràng nín jiǔ děng le) = sorry to keep you waiting, 这边请 (zhè biān qǐng) = this way please, 请跟我来 (qǐng gēn wǒ lái) = please follow me. **Closing**: 祝您愉快 (zhù nín yú kuài) = have a nice day, 欢迎下次光临 (huān yíng xià cì guāng lín) = welcome back next time, 慢走 (màn zǒu) = take care (literally "walk slowly"), 再见 (zài jiàn) = goodbye. **Apologies**: 对不起 (duì bu qǐ) = sorry, 不好意思 (bù hǎo yì si) = excuse me/sorry (softer), 给您添麻烦了 (gěi nín tiān má fan le) = sorry for the inconvenience.',
        vocabulary: [
          '欢迎 (huān yíng - welcome)',
          '光临 (guāng lín - to visit/presence)',
          '帮助 (bāng zhù - help)',
          '稍等 (shāo děng - wait a moment)',
          '愉快 (yú kuài - pleasant/happy)',
          '慢走 (màn zǒu - take care)',
          '麻烦 (má fan - trouble/inconvenience)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '欢迎光临我们酒店',
              pinyin: 'huān yíng guāng lín wǒ men jiǔ diàn',
              english: 'Welcome to our hotel'),
          MandarinExampleItem(
              mandarin: '请问有什么可以帮您？',
              pinyin: 'qǐng wèn yǒu shén me kě yǐ bāng nín?',
              english: 'How may I help you?'),
          MandarinExampleItem(
              mandarin: '让您久等了',
              pinyin: 'ràng nín jiǔ děng le',
              english: 'Sorry to keep you waiting'),
          MandarinExampleItem(
              mandarin: '祝您旅途愉快',
              pinyin: 'zhù nín lǚ tú yú kuài',
              english: 'Have a pleasant journey'),
          MandarinExampleItem(
              mandarin: '欢迎下次光临',
              pinyin: 'huān yíng xià cì guāng lín',
              english: 'Welcome back next time'),
        ],
      ),
      MandarinContentSection(
        id: 'tourist_attractions',
        title: 'Tourist Attractions and Sightseeing',
        content:
            'Travel vocabulary: 旅游 (lǚ yóu) = tourism/travel, 景点 (jǐng diǎn) = scenic spot/attraction, 名胜古迹 (míng shèng gǔ jì) = famous historic sites, 博物馆 (bó wù guǎn) = museum, 公园 (gōng yuán) = park, 寺庙 (sì miào) = temple, 长城 (cháng chéng) = Great Wall, 故宫 (gù gōng) = Forbidden City. **Inquiries**: 这个景点在哪里？(zhè ge jǐng diǎn zài nǎ lǐ?) = Where is this attraction?, 怎么去？(zěn me qù?) = How do I get there?, 要门票吗？(yào mén piào ma?) = Do I need a ticket?, 门票多少钱？(mén piào duō shao qián?) = How much is the ticket?, 开放时间是什么？(kāi fàng shí jiān shì shén me?) = What are the opening hours?, 可以拍照吗？(kě yǐ pāi zhào ma?) = Can I take photos? **Navigation**: 离这里远吗？(lí zhè lǐ yuǎn ma?) = Is it far from here?, 走路要多久？(zǒu lù yào duō jiǔ?) = How long does it take to walk?, 有地铁吗？(yǒu dì tiě ma?) = Is there a subway?',
        vocabulary: [
          '旅游 (lǚ yóu - tourism/travel)',
          '景点 (jǐng diǎn - tourist attraction)',
          '博物馆 (bó wù guǎn - museum)',
          '门票 (mén piào - entrance ticket)',
          '开放 (kāi fàng - open)',
          '拍照 (pāi zhào - take photos)',
          '导游 (dǎo yóu - tour guide)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '故宫怎么去？',
              pinyin: 'gù gōng zěn me qù?',
              english: 'How do I get to the Forbidden City?'),
          MandarinExampleItem(
              mandarin: '门票多少钱？',
              pinyin: 'mén piào duō shao qián?',
              english: 'How much is the ticket?'),
          MandarinExampleItem(
              mandarin: '这里可以拍照吗？',
              pinyin: 'zhè lǐ kě yǐ pāi zhào ma?',
              english: 'Can I take photos here?'),
          MandarinExampleItem(
              mandarin: '有中文导游吗？',
              pinyin: 'yǒu zhōng wén dǎo yóu ma?',
              english: 'Is there a Chinese guide?'),
        ],
      ),
      MandarinContentSection(
        id: 'directions_transport',
        title: 'Getting Directions and Transportation',
        content:
            'Direction phrases: 在哪里？(zài nǎ lǐ?) = where is it?, 怎么走？(zěn me zǒu?) = how do I get there?, 往前走 (wǎng qián zǒu) = go straight, 左转 (zuǒ zhuǎn) = turn left, 右转 (yòu zhuǎn) = turn right, 在...对面 (zài... duì miàn) = opposite to..., 在...旁边 (zài... páng biān) = next to..., 在...附近 (zài... fù jìn) = near... **Transportation**: 出租车 (chū zū chē) = taxi, 地铁 (dì tiě) = subway/metro, 公交车 (gōng jiāo chē) = bus, 火车 (huǒ chē) = train, 飞机 (fēi jī) = airplane, 高铁 (gāo tiě) = high-speed rail. **Taxi phrases**: 去...多少钱？(qù... duō shao qián?) = How much to go to...?, 请打表 (qǐng dǎ biǎo) = Please use the meter, 请开发票 (qǐng kāi fā piào) = Please give me a receipt, 在这里停 (zài zhè lǐ tíng) = Stop here. **Maps**: 地图 (dì tú) = map, 这是什么地方？(zhè shì shén me dì fang?) = What place is this?, 我在这里 (wǒ zài zhè lǐ) = I am here.',
        vocabulary: [
          '方向 (fāng xiàng - direction)',
          '左 (zuǒ - left)',
          '右 (yòu - right)',
          '前 (qián - front/forward)',
          '后 (hòu - back/behind)',
          '出租车 (chū zū chē - taxi)',
          '地铁 (dì tiě - subway)',
          '地图 (dì tú - map)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '地铁站在哪里？',
              pinyin: 'dì tiě zhàn zài nǎ lǐ?',
              english: 'Where is the subway station?'),
          MandarinExampleItem(
              mandarin: '往前走，然后右转',
              pinyin: 'wǎng qián zǒu, rán hòu yòu zhuǎn',
              english: 'Go straight, then turn right'),
          MandarinExampleItem(
              mandarin: '去机场多少钱？',
              pinyin: 'qù jī chǎng duō shao qián?',
              english: 'How much to the airport?'),
          MandarinExampleItem(
              mandarin: '请在下一个路口停',
              pinyin: 'qǐng zài xià yí ge lù kǒu tíng',
              english: 'Please stop at the next intersection'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'How do you say "turn left"?',
            options: ['右转', '左转', '往前走', '在旁边'],
            correctAnswer: 1,
            explanation: '左转 (zuǒ zhuǎn) means "turn left".',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'shopping_phrases',
        title: 'Shopping and Bargaining',
        content:
            'Shopping vocabulary: 买 (mǎi) = to buy, 卖 (mài) = to sell, 商店 (shāng diàn) = shop/store, 超市 (chāo shì) = supermarket, 市场 (shì chǎng) = market, 价格 (jià gé) = price. **Price inquiries**: 多少钱？(duō shao qián?) = How much?, 这个多少钱？(zhè ge duō shao qián?) = How much is this?, 太贵了 (tài guì le) = too expensive, 有便宜一点的吗？(yǒu pián yi yì diǎn de ma?) = Do you have something cheaper?, 能便宜一点吗？(néng pián yi yì diǎn ma?) = Can you make it cheaper? **Bargaining**: 打折吗？(dǎ zhé ma?) = Is there a discount?, 能不能便宜？(néng bu néng pián yi?) = Can you lower the price?, 最低多少？(zuì dī duō shao?) = What\'s your lowest price?, 算便宜一点吧 (suàn pián yi yì diǎn ba) = Please calculate a lower price. **Sizes and colors**: 有大号的吗？(yǒu dà hào de ma?) = Do you have a large size?, 有别的颜色吗？(yǒu bié de yán sè ma?) = Do you have other colors?, 可以试一下吗？(kě yǐ shì yí xià ma?) = Can I try it on?',
        vocabulary: [
          '买 (mǎi - to buy)',
          '卖 (mài - to sell)',
          '价格 (jià gé - price)',
          '贵 (guì - expensive)',
          '便宜 (pián yi - cheap)',
          '打折 (dǎ zhé - discount)',
          '颜色 (yán sè - color)',
          '尺寸 (chǐ cùn - size)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '这个多少钱？',
              pinyin: 'zhè ge duō shao qián?',
              english: 'How much is this?'),
          MandarinExampleItem(
              mandarin: '太贵了！',
              pinyin: 'tài guì le!',
              english: 'Too expensive!'),
          MandarinExampleItem(
              mandarin: '能便宜一点吗？',
              pinyin: 'néng pián yi yì diǎn ma?',
              english: 'Can you make it cheaper?'),
          MandarinExampleItem(
              mandarin: '我买两个，便宜一点',
              pinyin: 'wǒ mǎi liǎng ge, pián yi yì diǎn',
              english: 'I\'ll buy two, make it cheaper'),
          MandarinExampleItem(
              mandarin: '有红色的吗？',
              pinyin: 'yǒu hóng sè de ma?',
              english: 'Do you have red ones?'),
        ],
        practice: [
          MandarinPracticeItem(
            question: 'What does 太贵了 mean?',
            options: ['Too cheap', 'Too expensive', 'Very good', 'How much'],
            correctAnswer: 1,
            explanation: '太贵了 (tài guì le) means "too expensive".',
          ),
        ],
      ),
      MandarinContentSection(
        id: 'emergency_phrases',
        title: 'Emergency Phrases',
        content:
            'Critical emergency vocabulary: 救命 (jiù mìng) = help/save me, 帮帮我 (bāng bang wǒ) = help me, 小心 (xiǎo xīn) = be careful/watch out, 危险 (wēi xiǎn) = danger, 报警 (bào jǐng) = call the police, 叫救护车 (jiào jiù hù chē) = call an ambulance, 着火了 (zháo huǒ le) = there\'s a fire. **Medical**: 我需要医生 (wǒ xū yào yī shēng) = I need a doctor, 我生病了 (wǒ shēng bìng le) = I\'m sick, 我受伤了 (wǒ shòu shāng le) = I\'m injured, 医院在哪里？(yī yuàn zài nǎ lǐ?) = Where is the hospital?, 请叫警察 (qǐng jiào jǐng chá) = Please call the police. **Lost items**: 我的...丢了 (wǒ de... diū le) = I lost my..., 护照 (hù zhào) = passport, 钱包 (qián bāo) = wallet, 手机 (shǒu jī) = cell phone. **Important numbers in China**: 110 = police, 120 = ambulance, 119 = fire department.',
        vocabulary: [
          '救命 (jiù mìng - help/save me)',
          '危险 (wēi xiǎn - danger)',
          '警察 (jǐng chá - police)',
          '医生 (yī shēng - doctor)',
          '医院 (yī yuàn - hospital)',
          '受伤 (shòu shāng - injured)',
          '丢了 (diū le - lost)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '救命！',
              pinyin: 'jiù mìng!',
              english: 'Help!'),
          MandarinExampleItem(
              mandarin: '请叫救护车',
              pinyin: 'qǐng jiào jiù hù chē',
              english: 'Please call an ambulance'),
          MandarinExampleItem(
              mandarin: '我的护照丢了',
              pinyin: 'wǒ de hù zhào diū le',
              english: 'I lost my passport'),
          MandarinExampleItem(
              mandarin: '最近的医院在哪里？',
              pinyin: 'zuì jìn de yī yuàn zài nǎ lǐ?',
              english: 'Where is the nearest hospital?'),
        ],
      ),
      MandarinContentSection(
        id: 'cultural_etiquette',
        title: 'Cultural Etiquette in Hospitality',
        content:
            'Understanding Chinese hospitality etiquette enhances your experience. **Greetings**: Use 您 (nín) for respect, especially with service staff and elders. A slight nod or handshake is appropriate. **Dining**: Don\'t stick chopsticks upright in rice (resembles incense at funerals). Tap the table lightly twice to say "thank you" when someone pours tea. The host typically pays - offering to split may be polite but expect resistance. **Tipping**: Not expected in most places, though luxury hotels may accept it. **Gift giving**: If invited to someone\'s home, bring fruit or local specialties. Avoid clocks, white flowers, or sharp objects as gifts. **Face**: 面子 (miàn zi) or "face" is important. Avoid causing embarrassment in public. Be indirect with criticism. **Numbers**: 8 is lucky (sounds like "prosper"), 4 is unlucky (sounds like "death"). Many buildings skip 4th floor. **Tea culture**: When someone pours tea, tap your fingers on the table as thanks. This gesture shows gratitude and respect.',
        vocabulary: [
          '礼貌 (lǐ mào - politeness)',
          '尊重 (zūn zhòng - respect)',
          '面子 (miàn zi - face/dignity)',
          '习俗 (xí sú - custom)',
          '文化 (wén huà - culture)',
          '传统 (chuán tǒng - tradition)',
        ],
        examples: [
          MandarinExampleItem(
              mandarin: '这是中国的传统',
              pinyin: 'zhè shì zhōng guó de chuán tǒng',
              english: 'This is Chinese tradition'),
          MandarinExampleItem(
              mandarin: '我们要尊重当地习俗',
              pinyin: 'wǒ men yào zūn zhòng dāng dì xí sú',
              english: 'We should respect local customs'),
          MandarinExampleItem(
              mandarin: '给你面子',
              pinyin: 'gěi nǐ miàn zi',
              english: 'Giving you face/respect'),
        ],
      ),
    ],
  );
}
  // Lesson 1 Topics - Introduction to China (Expanded and In-Depth)
static List<MandarinTopicContent> getLesson1Topics() {
  return [
    MandarinTopicContent(
      id: 'china_overview',
      title: 'Introduction to China',
      description: 'Comprehensive overview of Chinese culture, civilization, and society',
      color: Colors.red,
      icon: Icons.language,
      sections: [
        MandarinContentSection(
          id: 'china_ancient_history',
          title: 'Ancient Chinese Civilization',
          content:
              'China boasts one of the world\'s oldest continuous civilizations, with recorded history spanning over 5,000 years. The civilization began along the Yellow River (黄河 huáng hé) valley. **Prehistoric Era**: The Neolithic period saw the development of agriculture, pottery, and early settlements. Legendary figures include the Yellow Emperor (黄帝 huáng dì) and the Xia Dynasty (夏朝 xià cháo), though archaeological evidence is still debated. **Shang Dynasty (1600-1046 BC)**: First dynasty with written records. Oracle bone script, the earliest Chinese writing, was used for divination. Bronze work reached high sophistication. **Zhou Dynasty (1046-256 BC)**: Longest-lasting dynasty. Introduced the "Mandate of Heaven" (天命 tiān mìng) concept - rulers governed by divine right but could lose it through poor governance. This era produced Confucius (孔子 kǒng zǐ) and Laozi (老子 lǎo zǐ), foundational philosophers. **Warring States Period (475-221 BC)**: Despite conflict, this was intellectually fertile - the "Hundred Schools of Thought" flourished, including Confucianism, Taoism, Legalism, and Mohism.',
          vocabulary: [
            '文明 (wén míng - civilization)',
            '古代 (gǔ dài - ancient times)',
            '朝代 (cháo dài - dynasty)',
            '黄河 (huáng hé - Yellow River)',
            '甲骨文 (jiǎ gǔ wén - oracle bone script)',
            '孔子 (kǒng zǐ - Confucius)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '中国有悠久的历史',
                pinyin: 'zhōng guó yǒu yōu jiǔ de lì shǐ',
                english: 'China has a long history'),
            MandarinExampleItem(
                mandarin: '黄河是中华文明的摇篮',
                pinyin: 'huáng hé shì zhōng huá wén míng de yáo lán',
                english: 'The Yellow River is the cradle of Chinese civilization'),
            MandarinExampleItem(
                mandarin: '孔子是伟大的思想家',
                pinyin: 'kǒng zǐ shì wěi dà de sī xiǎng jiā',
                english: 'Confucius was a great thinker'),
          ],
        ),
        MandarinContentSection(
          id: 'imperial_china',
          title: 'Imperial China - Major Dynasties',
          content:
              '**Qin Dynasty (221-206 BC)**: First unified Chinese empire under Emperor Qin Shi Huang (秦始皇 qín shǐ huáng). Standardized writing, currency, weights, and measures. Built early Great Wall sections. Buried with the famous Terracotta Army. **Han Dynasty (206 BC - 220 AD)**: Golden age establishing many Chinese cultural foundations. Opened Silk Road trade routes. Confucianism became state ideology. Paper was invented. Chinese identity still references this era - ethnic Chinese call themselves "Han people" (汉族 hàn zú). **Tang Dynasty (618-907 AD)**: Considered China\'s cultural zenith. Capital Chang\'an (modern Xi\'an) was the world\'s largest city. Poetry flourished with masters like Li Bai (李白 lǐ bái) and Du Fu (杜甫 dù fǔ). Buddhism reached peak influence. International trade and cultural exchange thrived. **Song Dynasty (960-1279)**: Economic and technological golden age. Invented gunpowder, movable type printing, and the compass. Neo-Confucianism developed. Landscape painting and ceramics reached artistic heights. **Yuan Dynasty (1271-1368)**: Established by Mongol ruler Kublai Khan. First time China was completely ruled by foreigners. Marco Polo visited during this period. **Ming Dynasty (1368-1644)**: Han Chinese rule restored. Built most of the current Great Wall. Forbidden City constructed in Beijing. Zheng He\'s (郑和 zhèng hé) naval expeditions reached Africa. **Qing Dynasty (1644-1912)**: Last imperial dynasty, ruled by Manchus. Expanded to largest territorial extent. Faced Western imperialism and internal rebellions. Ended with 1911 Revolution.',
          vocabulary: [
            '帝国 (dì guó - empire)',
            '皇帝 (huáng dì - emperor)',
            '朝代 (cháo dài - dynasty)',
            '秦始皇 (qín shǐ huáng - Emperor Qin Shi Huang)',
            '汉族 (hàn zú - Han ethnic group)',
            '唐朝 (táng cháo - Tang Dynasty)',
            '明朝 (míng cháo - Ming Dynasty)',
            '清朝 (qīng cháo - Qing Dynasty)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '秦始皇统一了中国',
                pinyin: 'qín shǐ huáng tǒng yī le zhōng guó',
                english: 'Emperor Qin unified China'),
            MandarinExampleItem(
                mandarin: '唐朝是中国文化的黄金时代',
                pinyin: 'táng cháo shì zhōng guó wén huà de huáng jīn shí dài',
                english: 'The Tang Dynasty was the golden age of Chinese culture'),
            MandarinExampleItem(
                mandarin: '故宫是明清两代的皇宫',
                pinyin: 'gù gōng shì míng qīng liǎng dài de huáng gōng',
                english: 'The Forbidden City was the imperial palace of Ming and Qing dynasties'),
          ],
        ),
        MandarinContentSection(
          id: 'modern_china',
          title: 'Modern China',
          content:
              '**Republic of China (1912-1949)**: Qing Dynasty fell in 1911 Revolution led by Sun Yat-sen (孙中山 sūn zhōng shān). Period of political fragmentation, warlordism, and conflict. Japanese invasion (1937-1945) during WWII caused immense suffering. Civil war between Nationalists (国民党 guó mín dǎng) and Communists (共产党 gòng chǎn dǎng). **People\'s Republic of China (1949-present)**: Founded October 1, 1949 by Mao Zedong (毛泽东 máo zé dōng). Early years saw land reform and collectivization. Great Leap Forward (1958-1962) caused widespread famine. Cultural Revolution (1966-1976) brought political turmoil and cultural destruction. **Reform Era (1978-present)**: Deng Xiaoping (邓小平 dèng xiǎo píng) initiated "Reform and Opening Up" (改革开放 gǎi gé kāi fàng) policy. Shifted to "socialist market economy." Dramatic economic growth transformed China into world\'s second-largest economy. Lifted hundreds of millions out of poverty. Major infrastructure development: high-speed rail network, modern cities, technological advancement. **Contemporary China**: Global manufacturing hub, major trading nation. Belt and Road Initiative connecting Asia, Europe, Africa. Technological leader in mobile payments, e-commerce, renewable energy. One-party socialist state with growing international influence.',
          vocabulary: [
            '革命 (gé mìng - revolution)',
            '共和国 (gòng hé guó - republic)',
            '人民共和国 (rén mín gòng hé guó - People\'s Republic)',
            '改革开放 (gǎi gé kāi fàng - Reform and Opening Up)',
            '发展 (fā zhǎn - development)',
            '经济 (jīng jì - economy)',
            '现代化 (xiàn dài huà - modernization)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '中华人民共和国成立于1949年',
                pinyin: 'zhōng huá rén mín gòng hé guó chéng lì yú 1949 nián',
                english: 'The People\'s Republic of China was founded in 1949'),
            MandarinExampleItem(
                mandarin: '改革开放改变了中国',
                pinyin: 'gǎi gé kāi fàng gǎi biàn le zhōng guó',
                english: 'Reform and Opening Up changed China'),
            MandarinExampleItem(
                mandarin: '中国经济快速发展',
                pinyin: 'zhōng guó jīng jì kuài sù fā zhǎn',
                english: 'China\'s economy is developing rapidly'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'When was the People\'s Republic of China founded?',
              options: ['1911', '1949', '1978', '1912'],
              correctAnswer: 1,
              explanation: 'The PRC was founded on October 1, 1949.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'chinese_philosophy',
          title: 'Chinese Philosophy and Thought',
          content:
              '**Confucianism (儒家 rú jiā)**: Founded by Confucius (551-479 BC). Emphasizes 仁 (rén - benevolence/humaneness), 礼 (lǐ - ritual propriety), 孝 (xiào - filial piety), and proper social relationships. Five key relationships: ruler-subject, father-son, husband-wife, elder-younger, friend-friend. Education and self-cultivation are paramount. Shaped Chinese governance, family structure, and social values for millennia. Key texts: The Analects (论语 lún yǔ), Mencius (孟子 mèng zǐ). **Taoism/Daoism (道家 dào jiā)**: Attributed to Laozi. Central concept: 道 (dào - the Way), the natural order of the universe. Emphasizes 无为 (wú wéi - non-action/effortless action), harmony with nature, simplicity, spontaneity. Yin-yang (阴阳 yīn yáng) duality. Key text: Dao De Jing (道德经 dào dé jīng). Influenced Chinese medicine, martial arts, arts. **Buddhism (佛教 fó jiào)**: Arrived from India around 1st century AD. Chinese Buddhism developed unique schools: Chan (禅 chán, Zen in Japanese), Pure Land. Concepts: karma, reincarnation, enlightenment, compassion. Coexisted and blended with Confucianism and Taoism, forming "Three Teachings" (三教 sān jiào). **Legalism (法家 fǎ jiā)**: Emphasized strict laws, strong central authority, and pragmatic governance. Influenced Qin Dynasty. Less emphasized in later periods but impacted Chinese legal thought.',
          vocabulary: [
            '儒家 (rú jiā - Confucianism)',
            '道家 (dào jiā - Taoism)',
            '佛教 (fó jiào - Buddhism)',
            '哲学 (zhé xué - philosophy)',
            '仁 (rén - benevolence)',
            '道 (dào - the Way)',
            '禅 (chán - Chan/Zen Buddhism)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '儒家思想影响深远',
                pinyin: 'rú jiā sī xiǎng yǐng xiǎng shēn yuǎn',
                english: 'Confucian thought has far-reaching influence'),
            MandarinExampleItem(
                mandarin: '道家强调自然和谐',
                pinyin: 'dào jiā qiáng diào zì rán hé xié',
                english: 'Taoism emphasizes natural harmony'),
            MandarinExampleItem(
                mandarin: '佛教从印度传入中国',
                pinyin: 'fó jiào cóng yìn dù chuán rù zhōng guó',
                english: 'Buddhism was introduced to China from India'),
          ],
        ),
        MandarinContentSection(
          id: 'chinese_culture_deep',
          title: 'Chinese Cultural Values and Traditions',
          content:
              '**Family (家庭 jiā tíng)**: Foundation of Chinese society. 孝 (xiào - filial piety) is paramount - respecting and caring for parents and elders. Extended family important. Family name comes first in Chinese names. Ancestor worship and remembrance remain significant. **Harmony (和谐 hé xié)**: Maintaining social harmony is valued over individual expression. "Face" (面子 miàn zi) - social dignity and reputation - is crucial. Indirect communication to preserve harmony. Collectivism over individualism. **Education (教育 jiào yù)**: Deeply valued since ancient times. Confucian emphasis on learning and self-improvement. Competitive education system. Historical imperial examination system (科举 kē jǔ) shaped meritocratic values. **Respect for Hierarchy**: Age, position, and experience command respect. Forms of address reflect relationships and status. Younger defer to older, junior to senior. **Guanxi (关系)**: Networks of relationships and mutual obligations. Personal connections crucial in business and social life. Based on reciprocity and trust. **Lucky and Unlucky**: Number 8 (八 bā) is lucky (sounds like "prosperity" 发 fā). Number 4 (四 sì) is unlucky (sounds like "death" 死 sǐ). Red symbolizes luck, happiness, prosperity. White associated with death and mourning. **Modesty**: Self-deprecation valued. Displaying humility even when accomplished. Avoiding boastfulness.',
          vocabulary: [
            '家庭 (jiā tíng - family)',
            '孝顺 (xiào shùn - filial piety)',
            '和谐 (hé xié - harmony)',
            '面子 (miàn zi - face/dignity)',
            '教育 (jiào yù - education)',
            '关系 (guān xi - relationships/connections)',
            '谦虚 (qiān xū - modest/humble)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '家庭是最重要的',
                pinyin: 'jiā tíng shì zuì zhòng yào de',
                english: 'Family is the most important'),
            MandarinExampleItem(
                mandarin: '我们要孝顺父母',
                pinyin: 'wǒ men yào xiào shùn fù mǔ',
                english: 'We should be filial to our parents'),
            MandarinExampleItem(
                mandarin: '中国人重视教育',
                pinyin: 'zhōng guó rén zhòng shì jiào yù',
                english: 'Chinese people value education highly'),
            MandarinExampleItem(
                mandarin: '关系很重要',
                pinyin: 'guān xi hěn zhòng yào',
                english: 'Relationships are very important'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What does 孝 (xiào) mean?',
              options: ['Education', 'Harmony', 'Filial piety', 'Respect'],
              correctAnswer: 2,
              explanation: '孝 (xiào) means filial piety - respect and care for parents and elders.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'festivals_celebrations',
          title: 'Traditional Festivals and Celebrations',
          content:
              '**Spring Festival/Chinese New Year (春节 chūn jié)**: Most important celebration, based on lunar calendar (January/February). Family reunions, feasts, red envelopes (红包 hóng bāo) with money, firecrackers, lion dances. Homes cleaned before New Year. Each year associated with zodiac animal. Lasts 15 days, ending with Lantern Festival. **Lantern Festival (元宵节 yuán xiāo jié)**: 15th day of lunar new year. Colorful lantern displays, riddles, eating 汤圆 (tāng yuán - sweet rice balls). **Qingming Festival/Tomb Sweeping Day (清明节 qīng míng jié)**: Early April. Families visit ancestral graves, clean tombstones, make offerings. Time to honor deceased relatives. **Dragon Boat Festival (端午节 duān wǔ jié)**: Fifth lunar month. Commemorates poet Qu Yuan. Dragon boat races, eating 粽子 (zòng zi - sticky rice dumplings wrapped in bamboo leaves). **Mid-Autumn Festival/Moon Festival (中秋节 zhōng qiū jié)**: 15th day of 8th lunar month (September/October). Family gatherings, eating 月饼 (yuè bǐng - mooncakes), admiring full moon. Symbolizes reunion and harmony. **Double Ninth Festival (重阳节 chóng yáng jié)**: Ninth day of 9th lunar month. Respect for elderly, climbing mountains, chrysanthemum appreciation. **Modern holidays**: National Day (国庆节 guó qìng jié) October 1st celebrates PRC founding. Labor Day (劳动节 láo dòng jié) May 1st.',
          vocabulary: [
            '春节 (chūn jié - Spring Festival)',
            '中秋节 (zhōng qiū jié - Mid-Autumn Festival)',
            '端午节 (duān wǔ jié - Dragon Boat Festival)',
            '红包 (hóng bāo - red envelope)',
            '月饼 (yuè bǐng - mooncake)',
            '粽子 (zòng zi - rice dumpling)',
            '节日 (jié rì - festival)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '春节是最重要的节日',
                pinyin: 'chūn jié shì zuì zhòng yào de jié rì',
                english: 'Spring Festival is the most important holiday'),
            MandarinExampleItem(
                mandarin: '中秋节我们吃月饼',
                pinyin: 'zhōng qiū jié wǒ men chī yuè bǐng',
                english: 'We eat mooncakes during Mid-Autumn Festival'),
            MandarinExampleItem(
                mandarin: '端午节赛龙舟',
                pinyin: 'duān wǔ jié sài lóng zhōu',
                english: 'We race dragon boats during Dragon Boat Festival'),
            MandarinExampleItem(
                mandarin: '过年了，恭喜发财！',
                pinyin: 'guò nián le, gōng xǐ fā cái!',
                english: 'Happy New Year, wishing you prosperity!'),
          ],
        ),
        MandarinContentSection(
          id: 'chinese_arts',
          title: 'Traditional Chinese Arts',
          content:
              '**Calligraphy (书法 shū fǎ)**: Considered highest art form in China. Requires mastery of brush, ink, and artistic expression. Five major scripts: seal, clerical, regular, running, cursive. Reflects writer\'s personality, education, cultivation. **Painting (绘画 huì huà)**: Traditional subjects: landscapes (山水 shān shuǐ), flowers-birds, figures. Emphasizes capturing spirit rather than realistic representation. Uses similar tools as calligraphy. Famous painters: Gu Kaizhi, Wu Daozi, Qi Baishi. **Poetry (诗歌 shī gē)**: Rich tradition spanning millennia. Tang Dynasty considered golden age. Forms include 绝句 (jué jù - quatrain), 律诗 (lǜ shī - regulated verse). Famous poets: Li Bai, Du Fu, Bai Juyi, Li Qingzhao. **Music (音乐 yīn yuè)**: Traditional instruments include 古筝 (gǔ zhēng - zither), 二胡 (èr hú - two-stringed fiddle), 笛子 (dí zi - bamboo flute), 琵琶 (pí pa - lute). Beijing Opera (京剧 jīng jù) combines music, dance, acrobatics, elaborate costumes. **Martial Arts (武术 wǔ shù)**: Includes styles like Kung Fu, Tai Chi (太极 tài jí), Shaolin. Philosophy of discipline, self-defense, health cultivation. **Ceramics/Porcelain (瓷器 cí qì)**: China perfected porcelain production. Blue-and-white porcelain world-famous. Pottery from Neolithic times. **Architecture (建筑 jiàn zhù)**: Distinctive features: curved roofs, wooden structures, courtyard layouts, feng shui principles. Famous examples: Forbidden City, Temple of Heaven, traditional gardens.',
          vocabulary: [
            '书法 (shū fǎ - calligraphy)',
            '绘画 (huì huà - painting)',
            '诗歌 (shī gē - poetry)',
            '音乐 (yīn yuè - music)',
            '武术 (wǔ shù - martial arts)',
            '瓷器 (cí qì - porcelain)',
            '艺术 (yì shù - art)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我学书法',
                pinyin: 'wǒ xué shū fǎ',
                english: 'I study calligraphy'),
            MandarinExampleItem(
                mandarin: '中国瓷器很有名',
                pinyin: 'zhōng guó cí qì hěn yǒu míng',
                english: 'Chinese porcelain is very famous'),
            MandarinExampleItem(
                mandarin: '太极对健康很好',
                pinyin: 'tài jí duì jiàn kāng hěn hǎo',
                english: 'Tai Chi is very good for health'),
          ],
        ),
        MandarinContentSection(
          id: 'geography_detailed',
          title: 'Geography and Regions of China',
          content:
              '**Overview**: Third-largest country by area (9.6 million km²), fourth-largest by total area. Borders 14 countries. Diverse geography from high plateaus to coastal plains. **Major Regions**: **North China**: Includes Beijing, Tianjin. Four distinct seasons. Wheat-based cuisine. Mandarin heartland. Historical political center. **Northeast (Manchuria)**: Heilongjiang, Jilin, Liaoning. Cold winters. Heavy industry. Korean ethnic minority. **East China**: Shanghai, Jiangsu, Zhejiang. Economic powerhouse. Yangtze River Delta. Rice cultivation, manufacturing, finance. **South China**: Guangdong, Fujian, Hainan. Subtropical/tropical. Cantonese culture. International trade hub. **Southwest**: Sichuan, Yunnan, Tibet. Mountains, ethnic diversity. Spicy Sichuan cuisine. Tibetan Plateau. **Northwest**: Xinjiang, Gansu, Qinghai. Deserts, grasslands. Silk Road routes. Ethnic minorities (Uyghurs, Kazakhs). **Central China**: Henan, Hubei, Hunan. Agricultural heartland. Rich history. **Major Rivers**: Yangtze (长江 cháng jiāng) - longest in Asia, 6,300 km. Yellow River (黄河 huáng hé) - "Mother River" of Chinese civilization. Pearl River (珠江 zhū jiāng) - South China major waterway. **Mountains**: Himalayas (世界屋脊 - "Roof of the World") along southwest border. Mount Everest (珠穆朗玛峰 zhū mù lǎng mǎ fēng) on Nepal-Tibet border. **Climate**: Varies from tropical south to subarctic northeast. Monsoon influences east and south. **Major Cities**: Beijing (北京 běi jīng) - capital, political center. Shanghai (上海 shàng hǎi) - financial hub, largest city. Guangzhou (广州 guǎng zhōu) - trade center, Cantonese culture. Shenzhen (深圳 shēn zhèn) - technology hub, special economic zone. Chengdu (成都 chéng dū) - Southwest center, pandas, spicy food. Xi\'an (西安 xī ān) - ancient capital, Terracotta Army. Hangzhou (杭州 háng zhōu) - scenic West Lake, e-commerce hub.',
          vocabulary: [
            '首都 (shǒu dū - capital)',
            '城市 (chéng shì - city)',
            '山 (shān - mountain)',
            '河 (hé - river)',
            '长江 (cháng jiāng - Yangtze River)',
            '黄河 (huáng hé - Yellow River)',
            '地理 (dì lǐ - geography)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '北京是中国的首都',
                pinyin: 'běi jīng shì zhōng guó de shǒu dū',
                english: 'Beijing is China\'s capital'),
            MandarinExampleItem(
                mandarin: '上海是一个大城市',
                pinyin: 'shàng hǎi shì yí gè dà chéng shì',
                english: 'Shanghai is a big city'),
            MandarinExampleItem(
                mandarin: '长江是中国最长的河',
                pinyin: 'cháng jiāng shì zhōng guó zuì cháng de hé',
                english: 'The Yangtze is China\'s longest river'),
            MandarinExampleItem(
                mandarin: '中国地理很多样',
                pinyin: 'zhōng guó dì lǐ hěn duō yàng',
                english: 'China\'s geography is very diverse'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is China\'s capital city?',
              options: ['Shanghai', 'Beijing', 'Guangzhou', 'Shenzhen'],
              correctAnswer: 1,
              explanation: 'Beijing (北京) is the capital of China.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'ethnic_diversity',
          title: 'Ethnic Groups and Diversity',
          content:
              'China officially recognizes 56 ethnic groups (民族 mín zú). **Han Chinese (汉族 hàn zú)**: Largest group, about 92% of population. Share common written language, though spoken dialects vary. Historically dominant in politics, culture. **Major Minorities**: **Zhuang (壮族)**: Largest minority, mainly in Guangxi. Related to Thai peoples. **Hui (回族)**: Chinese-speaking Muslims, spread throughout China. **Uyghurs (维吾尔族 wéi wú ěr zú)**: Turkic people in Xinjiang. Islamic faith, distinct language and culture. **Miao/Hmong (苗族)**: Southwest China, known for colorful embroidery, festivals. **Yi (彝族)**: Yunnan, Sichuan. Unique script and fire worship traditions. **Tujia (土家族)**: Central-South China. **Tibetans (藏族 zàng zú)**: Tibetan Plateau. Tibetan Buddhism, unique language and culture. **Mongols (蒙古族 měng gǔ zú)**: Inner Mongolia. Nomadic heritage, still practice traditional lifestyle. **Manchus (满族 mǎn zú)**: Northeast. Ruled China during Qing Dynasty. **Korean (朝鲜族 cháo xiān zú)**: Northeast, border with North Korea. **Ethnic Policies**: Minorities have certain privileges: university admission advantages, exemption from one-child policy (now relaxed for all), cultural preservation programs. Autonomous regions established: Tibet, Xinjiang, Inner Mongolia, Guangxi, Ningxia. Each minority has distinct languages, customs, clothing, festivals, and cuisines. Cultural diversity adds richness to Chinese civilization.',
          vocabulary: [
            '民族 (mín zú - ethnic group/nationality)',
            '少数民族 (shǎo shù mín zú - ethnic minority)',
            '汉族 (hàn zú - Han ethnicity)',
            '文化 (wén huà - culture)',
            '多样性 (duō yàng xìng - diversity)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '中国有56个民族',
                pinyin: 'zhōng guó yǒu 56 ge mín zú',
                english: 'China has 56 ethnic groups'),
            MandarinExampleItem(
                mandarin: '汉族人口最多',
                pinyin: 'hàn zú rén kǒu zuì duō',
                english: 'Han ethnicity has the largest population'),
            MandarinExampleItem(
                mandarin: '少数民族有自己的文化',
                pinyin: 'shǎo shù mín zú yǒu zì jǐ de wén huà',
                english: 'Ethnic minorities have their own cultures'),
          ],
        ),
      ],
    ),
    MandarinTopicContent(
      id: 'mandarin_intro',
      title: 'Introduction to Mandarin Chinese',
      description: 'Comprehensive understanding of the Chinese language system',
      color: Colors.orange,
      icon: Icons.record_voice_over,
      sections: [
        MandarinContentSection(
          id: 'language_overview',
          title: 'Overview of Chinese Language',
          content:
              '**Chinese Language Family**: Chinese belongs to Sino-Tibetan language family. It\'s actually a group of related but often mutually unintelligible varieties called "dialects" or better termed "languages." **Standard Mandarin (普通话 pǔ tōng huà)**: Literally "common speech." Based on Beijing dialect pronunciation, northern Chinese grammar, and classical written vernacular vocabulary. Official language of China, Taiwan (国语 guó yǔ - national language), Singapore. One of six official UN languages. **Speakers**: Over 1 billion native speakers, making it the world\'s most spoken first language. Additional hundreds of millions speak it as second language. **Major Chinese Varieties**: **Mandarin (官话 guān huà)**: Largest group, northern and southwestern China. Includes Standard Mandarin, Sichuan dialect, etc. **Wu (吴语 wú yǔ)**: Shanghai, Jiangsu, Zhejiang. Includes Shanghainese. **Yue/Cantonese (粤语 yuè yǔ)**: Guangdong, Hong Kong, Macau, overseas Chinese communities. Second most widely spoken variety. **Min (闽语 mǐn yǔ)**: Fujian, Taiwan. Includes Hokkien, Taiwanese. **Hakka (客家话 kè jiā huà)**: Scattered in south China. **Xiang (湘语 xiāng yǔ)**: Hunan province. **Gan (赣语 gàn yǔ)**: Jiangxi province. These varieties differ in pronunciation, vocabulary, and grammar - often mutually unintelligible. However, they share the same written system. **Why "Mandarin"?**: English term comes from Portuguese "mandarim," referring to Chinese officials who spoke this northern dialect.',
          vocabulary: [
            '普通话 (pǔ tōng huà - Mandarin)',
            '汉语 (hàn yǔ - Chinese language)',
            '中文 (zhōng wén - Chinese)',
            '方言 (fāng yán - dialect)',
            '粤语 (yuè yǔ - Cantonese)',
            '语言 (yǔ yán - language)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我学中文',
                pinyin: 'wǒ xué zhōng wén',
                english: 'I study Chinese'),
            MandarinExampleItem(
                mandarin: '你会说普通话吗？',
                pinyin: 'nǐ huì shuō pǔ tōng huà ma?',
                english: 'Can you speak Mandarin?'),
            MandarinExampleItem(
                mandarin: '汉语很有意思',
                pinyin: 'hàn yǔ hěn yǒu yì si',
                english: 'Chinese is very interesting'),
            MandarinExampleItem(
                mandarin: '中国有很多方言',
                pinyin: 'zhōng guó yǒu hěn duō fāng yán',
                english: 'China has many dialects'),
          ],
        ),
        MandarinContentSection(
          id: 'tonal_nature',
          title: 'Mandarin as a Tonal Language',
          content:
              '**What is a Tonal Language?**: Pitch/tone of a syllable changes its meaning. Unlike English where pitch mainly conveys emotion or emphasis, in Mandarin it distinguishes different words. About 70% of world\'s languages are tonal, mostly in Asia and Africa. **Mandarin\'s Tone System**: Four main tones plus neutral tone. Each syllable pronounced with specific pitch contour. Same syllable sound with different tones = completely different words. Example: "ma" can mean mother (mā), hemp (má), horse (mǎ), scold (mà), or question particle (ma). **Why Tones Exist**: Historical sound changes led to tone development. Ancient Chinese had consonant endings that disappeared, leaving pitch distinctions. Tones help distinguish homophones - words that sound the same. **Tone Importance**: Crucial for communication. Wrong tone = wrong word = confusion or misunderstanding. "Wǒ xiǎng mǎi" (I want to buy) vs "wǒ xiǎng mài" (I want to sell). Native speakers rely heavily on tones. **Learning Challenge**: One of biggest hurdles for non-tonal language speakers. Requires training ear to distinguish pitch differences and mouth to produce them. With practice, becomes natural. Children learning Mandarin master tones by age 3-4. **Context Helps**: In natural conversation, context often clarifies meaning even if tone isn\'t perfect. Native speakers are increasingly accustomed to non-native accents.',
          vocabulary: [
            '声调 (shēng diào - tone)',
            '音调 (yīn diào - pitch/intonation)',
            '发音 (fā yīn - pronunciation)',
            '音节 (yīn jié - syllable)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '汉语有四个声调',
                pinyin: 'hàn yǔ yǒu sì ge shēng diào',
                english: 'Chinese has four tones'),
            MandarinExampleItem(
                mandarin: '声调很重要',
                pinyin: 'shēng diào hěn zhòng yào',
                english: 'Tones are very important'),
            MandarinExampleItem(
                mandarin: '我的发音不好',
                pinyin: 'wǒ de fā yīn bù hǎo',
                english: 'My pronunciation is not good'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How many main tones does Mandarin have?',
              options: ['Three', 'Four', 'Five', 'Six'],
              correctAnswer: 1,
              explanation: 'Mandarin has four main tones plus a neutral tone.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'writing_system_detailed',
          title: 'Chinese Writing System in Depth',
          content:
              '**Chinese Characters (汉字 hàn zì)**: Logographic system - each character represents morpheme (meaningful unit) and syllable. One of oldest continuously used writing systems (3,000+ years). **Character Composition**: Characters built from radicals (部首 bù shǒu) - semantic or phonetic components. 214 traditional radicals (simplified to 189). Radicals indicate meaning category or pronunciation hints. Example: 妈 (mā - mother): 女 (woman radical) + 马 (mǎ - pronunciation). **Character Types**: **Pictographs (象形 xiàng xíng)**: Pictures of objects. 日 (sun), 月 (moon), 山 (mountain), 水 (water). About 4% of characters. **Ideographs (指事 zhǐ shì)**: Abstract concepts. 上 (up), 下 (down), 一二三 (numbers). **Compound ideographs (会意 huì yì)**: Combine meanings. 明 (bright) = 日 (sun) + 月 (moon). 休 (rest) = 人 (person) + 木 (tree). **Phono-semantic compounds (形声 xíng shēng)**: Semantic radical + phonetic component. About 80% of characters. 清 (qīng - clear) = 水 (water) + 青 (qīng). **Simplified vs Traditional**: **Traditional (繁体字 fán tǐ zì)**: Original complex forms. Used in Taiwan, Hong Kong, Macau, overseas communities. **Simplified (简体字 jiǎn tǐ zì)**: Created 1950s-60s to improve literacy. Reduced stroke counts. Mainland China, Singapore, Malaysia use simplified. Some characters unchanged, others dramatically different. Example: 龜 → 龟 (turtle), 愛 → 爱 (love). Controversial - critics say lost cultural heritage; proponents cite improved literacy. **How Many Characters?**: Total characters: 50,000+. Most are archaic or rare. Educated person knows 5,000-8,000. Need 2,500-3,000 for basic literacy. 3,500 covers 99.5% of modern texts. HSK (Chinese proficiency test) levels: HSK 1 (150 characters) to HSK 6 (2,500+). **Character Learning**: Initially daunting but becomes easier. Patterns emerge. Radicals help memorization. Characters group by components. Modern students use spaced repetition systems, apps. **Beauty and Art**: Calligraphy elevates characters to high art. Stroke order matters. Each character has aesthetic qualities.',
          vocabulary: [
            '汉字 (hàn zì - Chinese characters)',
            '简体字 (jiǎn tǐ zì - simplified characters)',
            '繁体字 (fán tǐ zì - traditional characters)',
            '部首 (bù shǒu - radical)',
            '笔画 (bǐ huà - stroke)',
            '书写 (shū xiě - to write)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这个字怎么写？',
                pinyin: 'zhè ge zì zěn me xiě?',
                english: 'How do you write this character?'),
            MandarinExampleItem(
                mandarin: '汉字很美',
                pinyin: 'hàn zì hěn měi',
                english: 'Chinese characters are beautiful'),
            MandarinExampleItem(
                mandarin: '我在学简体字',
                pinyin: 'wǒ zài xué jiǎn tǐ zì',
                english: 'I\'m learning simplified characters'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which writing system is used in mainland China?',
              options: ['Traditional', 'Simplified', 'Both equally', 'Neither'],
              correctAnswer: 1,
              explanation: 'Mainland China uses simplified characters (简体字).',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'pinyin_system',
          title: 'Pinyin - Romanization System',
          content:
              '**What is Pinyin?**: 拼音 (pīn yīn) literally means "spell sound." Romanization system using Latin alphabet to represent Mandarin pronunciation. Official system adopted in 1950s, standardized internationally 1980s. **Purpose**: Help learners pronounce characters, teach children, input characters on computers/phones, alphabetize (dictionaries, phone books). Not used in regular Chinese writing. **Pinyin Components**: **Initials (声母 shēng mǔ)**: Consonants at syllable beginning. 21 initials: b, p, m, f, d, t, n, l, g, k, h, j, q, x, zh, ch, sh, r, z, c, s. **Finals (韵母 yùn mǔ)**: Vowel sounds, with or without consonant endings. 35 finals including: a, o, e, i, u, ü, ai, ei, ao, ou, an, en, ang, eng, etc. **Tone Marks**: Placed over vowels to indicate which tone. **Special Sounds**: Some pinyin letters pronounced differently than English. "q" = "ch" sound, "x" = "sh" sound, "zh" = "j" sound, "c" = "ts" sound. **Pinyin Rules**: When syllables stand alone: "yi" (i), "wu" (u), "yu" (ü). Apostrophe separates ambiguous syllables: "Xi\'an" vs "Xian." **Learning Pinyin**: Essential first step for Mandarin learners. Allows pronunciation without knowing characters. However, ultimately must learn characters - pinyin is just a tool. **Limitations**: Homophones create ambiguity. "shì" could be 是 (be), 市 (city), 事 (matter), 室 (room), etc. Context needed. **Input Methods**: Type pinyin on keyboards to input Chinese characters. System shows character options matching pinyin.',
          vocabulary: [
            '拼音 (pīn yīn - pinyin)',
            '声母 (shēng mǔ - initial consonant)',
            '韵母 (yùn mǔ - final/vowel)',
            '音节 (yīn jié - syllable)',
            '字母 (zì mǔ - letter)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '你会拼音吗？',
                pinyin: 'nǐ huì pīn yīn ma?',
                english: 'Do you know pinyin?'),
            MandarinExampleItem(
                mandarin: '拼音很有用',
                pinyin: 'pīn yīn hěn yǒu yòng',
                english: 'Pinyin is very useful'),
            MandarinExampleItem(
                mandarin: '先学拼音，再学汉字',
                pinyin: 'xiān xué pīn yīn, zài xué hàn zì',
                english: 'First learn pinyin, then learn characters'),
          ],
        ),
        MandarinContentSection(
          id: 'grammar_overview',
          title: 'Chinese Grammar Overview',
          content:
              '**Grammar Characteristics**: Chinese grammar is relatively simple in some ways, complex in others. **No Conjugation**: Verbs don\'t change for person, number, or tense. 我是 (I am), 你是 (you are), 他是 (he is) - verb 是 stays the same. 我吃 (I eat/ate/will eat) - context or time words indicate tense. **No Plural Markers on Nouns**: Usually context makes clear. Can add 们 (men) for people: 学生 (student/students), 学生们 (students, emphasis on plurality). Numbers and measure words: 一本书 (one book), 三本书 (three books). **Measure Words (量词 liàng cí)**: Required between numbers and nouns. Different nouns use specific measure words. 一个人 (one person) - 个 is measure word. 一本书 (one book) - 本 for books. 一只猫 (one cat) - 只 for animals. **Word Order**: Subject-Verb-Object (SVO) like English. 我喜欢茶 (I like tea). Time and place before verb. 我明天去北京 (I tomorrow go Beijing = I\'ll go to Beijing tomorrow). **Particles**: Grammatical particles indicate aspect, mood, questions. 了 (le) - completed action. 吗 (ma) - yes/no question. 的 (de) - possession/description. 着 (zhe) - continuous state. 过 (guo) - past experience. **Topic-Comment Structure**: Often place topic first, then comment. 这本书，我看过了 (This book, I\'ve read it). **Questions**: Can add 吗 (ma) to statement: 你好 (hello) → 你好吗？(how are you?). Question words: 谁 (who), 什么 (what), 哪里 (where), 几/多少 (how many/much), 为什么 (why), 怎么 (how). **Aspects Not Tenses**: Chinese marks aspect (how action relates to time) rather than tense. Completed, continuous, experiential aspects. **Classifiers**: Beyond measure words, classifiers categorize nouns. Reflects traditional Chinese categorization of world.',
          vocabulary: [
            '语法 (yǔ fǎ - grammar)',
            '动词 (dòng cí - verb)',
            '名词 (míng cí - noun)',
            '量词 (liàng cí - measure word)',
            '句子 (jù zi - sentence)',
            '词 (cí - word)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我学习汉语',
                pinyin: 'wǒ xué xí hàn yǔ',
                english: 'I study Chinese (SVO order)'),
            MandarinExampleItem(
                mandarin: '我昨天看了电影',
                pinyin: 'wǒ zuó tiān kàn le diàn yǐng',
                english: 'I watched a movie yesterday'),
            MandarinExampleItem(
                mandarin: '你有几本书？',
                pinyin: 'nǐ yǒu jǐ běn shū?',
                english: 'How many books do you have? (measure word 本)'),
          ],
        ),
        MandarinContentSection(
          id: 'learning_mandarin',
          title: 'Learning Mandarin - Challenges and Tips',
          content:
              '**Common Challenges**: **Tones**: Biggest hurdle for most learners. Requires ear and mouth training. Practice daily with audio. Shadow native speakers. Use tone pair drills. Be patient - takes months to internalize. **Characters**: Thousands to learn. Overwhelming initially. Break into components. Use spaced repetition (Anki, Pleco). Learn radicals first. Write characters - muscle memory helps. Focus on most common first. **Homophones**: Many words sound similar or identical. Context crucial. Learn words in context, not isolation. **Listening Comprehension**: Native speech fast, tones blend. Regular listening practice essential. Start slow, increase speed gradually. **Speaking Confidence**: Fear of tones makes learners hesitant. Practice speaking from day one. Make mistakes - they\'re learning opportunities. Native speakers appreciate effort. **Effective Learning Strategies**: **Immersion**: Best method. Study in China/Taiwan if possible. Create Chinese environment at home. **Daily Practice**: Consistency beats long irregular sessions. 30 minutes daily better than 3 hours weekly. **Multiple Skills**: Balance listening, speaking, reading, writing. Don\'t neglect any. **Use Technology**: Apps (Duolingo, HelloChinese, Pleco), YouTube channels, podcasts, language exchange apps (HelloTalk, Tandem). **Find Language Partners**: Conversation practice with natives invaluable. Online tutors affordable and accessible. **Set Realistic Goals**: HSK levels provide framework. Celebrate small victories. **Learn Through Content You Enjoy**: Music, movies, TV shows, books. Makes learning enjoyable. **Study Characters Systematically**: Learn etymology and stories. Makes memorable. Understand radical system. **Don\'t Translate Mentally**: Think in Chinese. Learn chunks and patterns, not word-by-word translation. **Cultural Learning**: Understanding culture deepens language comprehension. Watch Chinese shows, learn about history, customs. **Timeline Expectations**: Basic conversation: 3-6 months intensive study. Intermediate fluency: 1-2 years. Advanced fluency: 3-5+ years. Reading newspapers comfortably: 2-3 years. Varies greatly by individual, study intensity, immersion. **Motivation**: Remember why you started. Connect with Chinese culture, people. Language opens doors to 1.4 billion people, ancient wisdom, career opportunities.',
          vocabulary: [
            '学习 (xué xí - to study/learn)',
            '练习 (liàn xí - to practice)',
            '进步 (jìn bù - progress)',
            '努力 (nǔ lì - to work hard)',
            '坚持 (jiān chí - to persevere)',
            '流利 (liú lì - fluent)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '学中文需要努力',
                pinyin: 'xué zhōng wén xū yào nǔ lì',
                english: 'Learning Chinese requires effort'),
            MandarinExampleItem(
                mandarin: '我每天练习',
                pinyin: 'wǒ měi tiān liàn xí',
                english: 'I practice every day'),
            MandarinExampleItem(
                mandarin: '坚持就会进步',
                pinyin: 'jiān chí jiù huì jìn bù',
                english: 'Persistence leads to progress'),
            MandarinExampleItem(
                mandarin: '我想说得流利',
                pinyin: 'wǒ xiǎng shuō de liú lì',
                english: 'I want to speak fluently'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is often considered the biggest challenge in learning Mandarin?',
              options: ['Grammar', 'Tones', 'Vocabulary', 'Sentence structure'],
              correctAnswer: 1,
              explanation: 'Tones are typically the biggest challenge for learners from non-tonal languages.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'language_resources',
          title: 'Language Resources and HSK',
          content:
              '**HSK (汉语水平考试 hàn yǔ shuǐ píng kǎo shì)**: Hanyu Shuiping Kaoshi = Chinese Proficiency Test. Official standardized test for non-native speakers. Administered internationally. **HSK Levels**: **HSK 1**: 150 words, basic phrases, A1 level. Simple questions and statements. **HSK 2**: 300 words (cumulative), A2. Simple daily topics. **HSK 3**: 600 words, B1. Daily life conversations, travel situations. **HSK 4**: 1,200 words, B2. Discuss abstract topics, express opinions. **HSK 5**: 2,500 words, C1. Read newspapers, watch films, give speeches. **HSK 6**: 5,000+ words, C2. Comprehend complex texts, express fluently. **New HSK (2021)**: Restructured to 9 levels (HSK 1-9) with more detailed proficiency benchmarks. Vocabulary requirements adjusted. **Other Tests**: TOCFL (Taiwan), BCT (Business Chinese Test), YCT (Youth Chinese Test). **Textbooks and Courses**: Integrated Chinese, New Practical Chinese Reader, HSK Standard Course. Online: Coursera, edX Chinese courses. University programs worldwide. **Apps**: **Pleco**: Best Chinese dictionary app. OCR, handwriting recognition. **Anki**: Flashcard system, spaced repetition. **HelloChinese**: Structured beginner course. **Duolingo**: Gamified learning. **LingoDeer**: Grammar-focused. **Media Resources**: **ChinesePod**: Podcast lessons, multiple levels. **FluentU**: Learn through videos. **Chairman\'s Bao**: Graded news reader. **MandarinCorner, ChineseFor.Us**: YouTube channels. **Apps for Practice**: **HelloTalk, Tandem**: Language exchange. **italki, Preply**: Find tutors. **Dictionary**: Pleco, MDBG, iCIBA. **Reading Materials**: The Chairman\'s Bao, Du Chinese, Mandarin Bean. Graded readers for beginners. **Cultural Resources**: Explore Chinese films, music, literature in translation first, then original. **Goals**: HSK 3-4 sufficient for basic jobs, travel. HSK 5-6 for academic study, professional work in China.',
          vocabulary: [
            '考试 (kǎo shì - examination)',
            '水平 (shuǐ píng - level/standard)',
            '词汇 (cí huì - vocabulary)',
            '证书 (zhèng shū - certificate)',
            '教材 (jiào cái - textbook)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我在准备HSK考试',
                pinyin: 'wǒ zài zhǔn bèi HSK kǎo shì',
                english: 'I\'m preparing for the HSK exam'),
            MandarinExampleItem(
                mandarin: '你的汉语水平怎么样？',
                pinyin: 'nǐ de hàn yǔ shuǐ píng zěn me yàng?',
                english: 'What\'s your Chinese level?'),
            MandarinExampleItem(
                mandarin: '我需要更多词汇',
                pinyin: 'wǒ xū yào gèng duō cí huì',
                english: 'I need more vocabulary'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What does HSK stand for?',
              options: [
                'High School Knowledge',
                'Hanyu Shuiping Kaoshi',
                'Hello Study Kit',
                'History and Skills Knowledge'
              ],
              correctAnswer: 1,
              explanation: 'HSK stands for Hanyu Shuiping Kaoshi (汉语水平考试) - Chinese Proficiency Test.',
            ),
          ],
        ),
      ],
    ),
  ];
}
// Lesson 2 Topics - Chinese Culture & Writing (Expanded and In-Depth)
static List<MandarinTopicContent> getLesson2Topics() {
  return [
    MandarinTopicContent(
      id: 'culture_deep_dive',
      title: 'Chinese Culture Deep Dive',
      description: 'Comprehensive exploration of Chinese customs, traditions, and social practices',
      color: Colors.deepOrange,
      icon: Icons.temple_buddhist,
      sections: [
        MandarinContentSection(
          id: 'festivals_comprehensive',
          title: 'Chinese Festivals - Complete Guide',
          content:
              '**Spring Festival/Chinese New Year (春节 chūn jié)**: Most significant Chinese holiday, based on lunar calendar (late January to mid-February). **Preparations**: Deep cleaning houses before New Year to sweep away bad luck (扫尘 sǎo chén). Decorating with red couplets (对联 duì lián), paper cuts (剪纸 jiǎn zhǐ), and character 福 (fú - fortune), sometimes hung upside down (symbolizing fortune "arriving"). Shopping for new clothes, food, gifts. **New Year\'s Eve (除夕 chú xī)**: Family reunion dinner (年夜饭 nián yè fàn) - most important meal of year. Traditional foods: fish (余 yú - surplus), dumplings (饺子 jiǎo zi - wealth), spring rolls, nian gao (sticky rice cake - progress). Staying up late or all night (守岁 shǒu suì). Watching Spring Festival Gala (春晚 chūn wǎn) on TV. Midnight fireworks and firecrackers to scare away evil spirits. **New Year\'s Day**: Wearing new clothes, visiting relatives (拜年 bài nián). Children receive red envelopes (红包 hóng bāo) with money from elders. Greetings: 新年快乐 (xīn nián kuài lè), 恭喜发财 (gōng xǐ fā cái - wishing prosperity). **15 Days Celebration**: Different activities each day. Day 5: welcoming God of Wealth (财神 cái shén). Day 15: Lantern Festival (元宵节 yuán xiāo jié) with lanterns, riddles, eating tangyuan. **Zodiac Animals**: Each year associated with one of 12 animals: Rat, Ox, Tiger, Rabbit, Dragon, Snake, Horse, Goat, Monkey, Rooster, Dog, Pig. Believed to influence personality and fortune.',
          vocabulary: [
            '春节 (chūn jié - Spring Festival)',
            '除夕 (chú xī - New Year\'s Eve)',
            '红包 (hóng bāo - red envelope)',
            '年夜饭 (nián yè fàn - reunion dinner)',
            '对联 (duì lián - couplets)',
            '鞭炮 (biān pào - firecrackers)',
            '生肖 (shēng xiào - zodiac)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '春节快乐！恭喜发财！',
                pinyin: 'chūn jié kuài lè! gōng xǐ fā cái!',
                english: 'Happy Spring Festival! Wishing you prosperity!'),
            MandarinExampleItem(
                mandarin: '我们吃年夜饭',
                pinyin: 'wǒ men chī nián yè fàn',
                english: 'We eat the reunion dinner'),
            MandarinExampleItem(
                mandarin: '红包里有钱',
                pinyin: 'hóng bāo lǐ yǒu qián',
                english: 'There\'s money in the red envelope'),
            MandarinExampleItem(
                mandarin: '今年是龙年',
                pinyin: 'jīn nián shì lóng nián',
                english: 'This year is the Year of the Dragon'),
          ],
        ),
        MandarinContentSection(
          id: 'other_major_festivals',
          title: 'Other Major Traditional Festivals',
          content:
              '**Lantern Festival (元宵节 yuán xiāo jié)**: 15th day of 1st lunar month. Marks end of Spring Festival period. Hang colorful lanterns, solve riddles written on lanterns (猜灯谜 cāi dēng mí). Eat tangyuan (汤圆 tāng yuán) - sweet rice balls symbolizing family unity. Lion and dragon dances. **Qingming Festival/Tomb Sweeping Day (清明节 qīng míng jié)**: Early April (around April 4-5). Honor ancestors by cleaning tombs, offering food, burning incense and paper money. Flying kites. Spring outing (踏青 tà qīng) to enjoy nature. Time for reflection on deceased family members. **Dragon Boat Festival (端午节 duān wǔ jié)**: 5th day of 5th lunar month (May/June). Commemorates patriotic poet Qu Yuan who drowned himself. Dragon boat races (赛龙舟 sài lóng zhōu) - teams paddle long decorated boats. Eating zongzi (粽子 zòng zi) - sticky rice wrapped in bamboo leaves with various fillings. Hanging mugwort and calamus plants to ward off evil. **Qixi Festival/Chinese Valentine\'s Day (七夕节 qī xī jié)**: 7th day of 7th lunar month. Celebrates legendary romance of Cowherd and Weaver Girl. Young women pray for skills and good marriage. Modern celebration similar to Valentine\'s Day. **Mid-Autumn Festival (中秋节 zhōng qiū jié)**: 15th day of 8th lunar month (September/October). Second most important festival after Spring Festival. Family reunions under full moon. Eating mooncakes (月饼 yuè bǐng) - round pastries with various fillings (lotus seed, red bean, egg yolk). Moon worship tradition. Chang\'e (嫦娥 cháng é) moon goddess legend. **Double Ninth Festival (重阳节 chóng yáng jié)**: 9th day of 9th lunar month. Respect for elderly and ancestors. Climbing mountains (登高 dēng gāo), drinking chrysanthemum wine, wearing dogwood. Now also "Senior Citizens\' Day."',
          vocabulary: [
            '元宵节 (yuán xiāo jié - Lantern Festival)',
            '清明节 (qīng míng jié - Qingming Festival)',
            '端午节 (duān wǔ jié - Dragon Boat Festival)',
            '中秋节 (zhōng qiū jié - Mid-Autumn Festival)',
            '月饼 (yuè bǐng - mooncake)',
            '粽子 (zòng zi - zongzi/rice dumpling)',
            '祭祖 (jì zǔ - worship ancestors)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '中秋节我们吃月饼',
                pinyin: 'zhōng qiū jié wǒ men chī yuè bǐng',
                english: 'We eat mooncakes during Mid-Autumn Festival'),
            MandarinExampleItem(
                mandarin: '端午节赛龙舟',
                pinyin: 'duān wǔ jié sài lóng zhōu',
                english: 'Dragon boat racing during Dragon Boat Festival'),
            MandarinExampleItem(
                mandarin: '清明节要扫墓',
                pinyin: 'qīng míng jié yào sǎo mù',
                english: 'We sweep tombs during Qingming Festival'),
            MandarinExampleItem(
                mandarin: '元宵节吃汤圆',
                pinyin: 'yuán xiāo jié chī tāng yuán',
                english: 'Eat tangyuan during Lantern Festival'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which festival is known as Chinese Valentine\'s Day?',
              options: ['Spring Festival', 'Qixi Festival', 'Mid-Autumn Festival', 'Lantern Festival'],
              correctAnswer: 1,
              explanation: 'Qixi Festival (七夕节) is known as Chinese Valentine\'s Day.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'dining_etiquette',
          title: 'Chinese Dining Etiquette',
          content:
              '**Seating Arrangements**: Guest of honor sits facing door or at head of table. Elders and important guests seated first. Host sits near kitchen. Wait for host to invite you to sit. **Using Chopsticks (筷子 kuài zi)**: Hold correctly between thumb and fingers. Never stick upright in rice (resembles incense at funerals). Don\'t point with chopsticks. Don\'t use to move bowls. Don\'t spear food. Rest on chopstick rest or bowl edge. **Serving**: Dishes shared family-style in center. Host serves guests, especially honored guests. Use serving utensils if provided, or reverse chopsticks. Try every dish. Don\'t take last piece without offering to others. **Eating Customs**: Slurping soup shows appreciation. Making noise while eating acceptable. Bones, shells left on table or side plate. Don\'t flip fish (symbolizes boat capsizing for fishing communities). Rice bowl held close to mouth. **Toasting**: Host offers first toast. Respond to toasts. "干杯" (gān bēi - bottoms up/cheers). Can touch glasses lower than elder\'s as sign of respect. Business dinners involve many toasts. **Tea Culture**: Host pours for guests. Tap table twice with fingers to thank (silent bow). Younger pours for elders. Continuous refilling shows hospitality. **Paying Bill**: Fight over bill is customary (but symbolic). Host expected to pay. Guests should offer but accept host\'s insistence. Splitting uncommon in traditional settings. **Finishing Food**: Leaving small amount shows host provided abundantly. Completely clean plate might suggest still hungry or insufficient food. Context varies by region.',
          vocabulary: [
            '筷子 (kuài zi - chopsticks)',
            '碗 (wǎn - bowl)',
            '盘子 (pán zi - plate)',
            '干杯 (gān bēi - cheers)',
            '敬酒 (jìng jiǔ - to toast)',
            '礼节 (lǐ jié - etiquette)',
            '主人 (zhǔ rén - host)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '请用筷子',
                pinyin: 'qǐng yòng kuài zi',
                english: 'Please use chopsticks'),
            MandarinExampleItem(
                mandarin: '我们干杯！',
                pinyin: 'wǒ men gān bēi!',
                english: 'Let\'s toast! Cheers!'),
            MandarinExampleItem(
                mandarin: '请慢用',
                pinyin: 'qǐng màn yòng',
                english: 'Please enjoy your meal (literally: please eat slowly)'),
            MandarinExampleItem(
                mandarin: '菜很好吃',
                pinyin: 'cài hěn hǎo chī',
                english: 'The food is delicious'),
          ],
        ),
        MandarinContentSection(
          id: 'gift_giving_customs',
          title: 'Gift-Giving Customs and Taboos',
          content:
              '**General Principles**: Gifts strengthen relationships and show respect. Reciprocity important - gifts should be returned eventually. Quality matters more than expense. Presentation matters - wrap nicely, use red wrapping paper. **Giving and Receiving**: Use both hands when giving/receiving gifts. Recipient often politely refuses 2-3 times before accepting (推辞 tuī cí). Don\'t open gifts immediately in front of giver unless urged. **Appropriate Gifts**: Tea (茶叶 chá yè) - high-quality tea appreciated. Fruits - even numbers. Local specialties from hometown. Items for children (if visiting family). Quality alcohol for men. Cosmetics, scarves for women. Books for intellectuals. Health products for elderly. **Gift Taboos**: **Clocks (钟 zhōng)**: Sounds like "attending funeral" (送终 sòng zhōng). Never give clocks or watches. **Number 4 (四 sì)**: Sounds like "death" (死 sǐ). Avoid 4 of anything. **Pears (梨 lí)**: Sounds like "separation" (离 lí). Don\'t give to couples or families. **Sharp Objects**: Knives, scissors symbolize cutting relationships. **White or Black Items**: Colors associated with funerals. Use red, gold instead. **Umbrellas (伞 sǎn)**: Sound like "separation" (散 sàn). **Shoes**: Suggestion recipient should "walk away." Exception: gifts to family members. **Handkerchiefs**: Associated with tears and goodbyes. **Green Hats**: Implies infidelity. **Number 8 (八 bā)**: Lucky - sounds like "prosperity" (发 fā). **Red Envelopes (红包 hóng bāo)**: Cash gifts for New Year, weddings, children. Use new bills. Even amounts (except 4). Common amounts: 88, 188, 288, etc. **Business Gifts**: Not too expensive (might seem like bribe). Company branded items acceptable. Given at end of meeting. Research recipient\'s interests.',
          vocabulary: [
            '礼物 (lǐ wù - gift)',
            '红包 (hóng bāo - red envelope)',
            '禁忌 (jìn jì - taboo)',
            '习俗 (xí sú - custom)',
            '送礼 (sòng lǐ - give gifts)',
            '收到 (shōu dào - to receive)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这是给你的小礼物',
                pinyin: 'zhè shì gěi nǐ de xiǎo lǐ wù',
                english: 'This is a small gift for you'),
            MandarinExampleItem(
                mandarin: '不用客气',
                pinyin: 'bú yòng kè qi',
                english: 'You\'re welcome / Don\'t be polite'),
            MandarinExampleItem(
                mandarin: '谢谢你的礼物',
                pinyin: 'xiè xie nǐ de lǐ wù',
                english: 'Thank you for your gift'),
            MandarinExampleItem(
                mandarin: '送钟不好',
                pinyin: 'sòng zhōng bù hǎo',
                english: 'Giving a clock is not good (taboo)'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Why should you avoid giving clocks as gifts?',
              options: [
                'They\'re too expensive',
                'Sounds like attending a funeral',
                'They\'re impractical',
                'They\'re old-fashioned'
              ],
              correctAnswer: 1,
              explanation: 'Clock (钟 zhōng) sounds like "attending funeral" (送终 sòng zhōng) - a serious taboo.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'business_etiquette',
          title: 'Business and Professional Etiquette',
          content:
              '**Business Cards (名片 míng piàn)**: Essential in Chinese business culture. Present and receive with both hands. Study card respectfully before putting away. Never write on someone\'s card in their presence. Keep cards in good condition. Place received cards on table during meeting. Have Chinese translation on reverse side of your card. Include title and company. **Meetings**: Arrive on time or slightly early. Senior person enters first. Seating by hierarchy. Small talk before business. Decision-makers may not speak much initially. Patience important - decisions take time. Building relationship (关系 guān xi) precedes business. **Dress Code**: Conservative, formal attire. Dark suits for men. Modest dress for women. Quality matters. Attention to details. Remove shoes when entering someone\'s home. **Communication Style**: Indirect communication to maintain harmony. Silence means consideration, not disagreement. "Maybe" often means "no." Saving face (面子 miàn zi) crucial. Don\'t cause embarrassment publicly. Avoid direct confrontation. Group consensus valued over individual opinion. **Negotiations**: Building trust essential. Multiple meetings expected. Personal relationships affect business decisions. Emphasize long-term partnership. Be patient with process. Senior executives make final decisions. **Dining and Entertainment**: Business often conducted over meals. Know dining etiquette. Host pays. Accepting dinner invitations important. Toasting shows respect. Moderate alcohol consumption appreciated. KTV (karaoke) common entertainment. **Hierarchy and Respect**: Address people by title + surname. Mr. Wang (王先生 wáng xiān sheng), Director Li (李主任 lǐ zhǔ rèn). Show respect to elders and superiors. Defer to senior team members. **Punctuality**: Being on time shows respect. Traffic is acceptable excuse. Better slightly early than late.',
          vocabulary: [
            '名片 (míng piàn - business card)',
            '会议 (huì yì - meeting)',
            '生意 (shēng yi - business)',
            '谈判 (tán pàn - negotiation)',
            '关系 (guān xi - relationships/connections)',
            '合作 (hé zuò - cooperation)',
            '尊重 (zūn zhòng - respect)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这是我的名片',
                pinyin: 'zhè shì wǒ de míng piàn',
                english: 'This is my business card'),
            MandarinExampleItem(
                mandarin: '很高兴认识你',
                pinyin: 'hěn gāo xìng rèn shi nǐ',
                english: 'Pleased to meet you'),
            MandarinExampleItem(
                mandarin: '我们合作吧',
                pinyin: 'wǒ men hé zuò ba',
                english: 'Let\'s cooperate'),
            MandarinExampleItem(
                mandarin: '希望我们能建立长期关系',
                pinyin: 'xī wàng wǒ men néng jiàn lì cháng qī guān xi',
                english: 'Hope we can establish a long-term relationship'),
          ],
        ),
        MandarinContentSection(
          id: 'social_customs',
          title: 'Social Customs and Daily Life',
          content:
              '**Greetings**: 你好 (nǐ hǎo) standard. 您好 (nín hǎo) for respect. Common question: "吃了吗？" (chī le ma? - Have you eaten?) - shows care, not literal invitation. Handshakes common in business. Slight nod or bow shows respect. Close friends might hug. **Personal Space**: Less personal space than Western cultures. Physical contact among same gender normal (arm around shoulder). Touching opposite gender in public less common. Queuing culture improving but still less orderly than West. **Topics**: Family, food, travel safe topics. Complimenting children welcomed. Avoid: politics, Tibet, Taiwan, human rights initially. Age questions not rude. Income questions increasingly uncommon among younger generation. **Modesty**: Deflect compliments modestly. "哪里哪里" (nǎ lǐ nǎ lǐ - not at all). Self-deprecation valued. Don\'t boast about achievements. Let others praise you. **Visiting Homes**: Bring gifts. Remove shoes. Compliment home. Host offers tea and snacks. Refusing food once polite, accept when offered again. Don\'t overstay welcome. **Time Perception**: Punctuality valued in business. Social events more flexible. "Chinese time" can be flexible. Patience with waiting. Long-term perspective in relationships. **Technology**: Mobile payments (WeChat Pay, Alipay) ubiquitous. Cash becoming rare in cities. QR codes everywhere. Very connected society - phones always present. WeChat essential for communication. **Public Behavior**: Public displays of affection uncommon (changing among youth). Spitting, smoking in public decreasing. Loud phone conversations normal. Staring at foreigners common in smaller cities. Taking photos of/with foreigners occasionally happens.',
          vocabulary: [
            '习惯 (xí guàn - habit/custom)',
            '礼貌 (lǐ mào - polite/politeness)',
            '客气 (kè qi - polite/courteous)',
            '随便 (suí biàn - casual/as you wish)',
            '热情 (rè qíng - warm/enthusiastic)',
            '尊敬 (zūn jìng - respect)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '你吃了吗？',
                pinyin: 'nǐ chī le ma?',
                english: 'Have you eaten? (common greeting)'),
            MandarinExampleItem(
                mandarin: '请进，请坐',
                pinyin: 'qǐng jìn, qǐng zuò',
                english: 'Please come in, please sit'),
            MandarinExampleItem(
                mandarin: '不用客气',
                pinyin: 'bú yòng kè qi',
                english: 'Don\'t be polite / You\'re welcome'),
            MandarinExampleItem(
                mandarin: '中国人很热情',
                pinyin: 'zhōng guó rén hěn rè qíng',
                english: 'Chinese people are very warm/hospitable'),
          ],
        ),
        MandarinContentSection(
          id: 'superstitions_beliefs',
          title: 'Superstitions and Beliefs',
          content:
              '**Numbers**: **Lucky 8 (八 bā)**: Sounds like "prosper" (发 fā). Phone numbers, license plates with 8s valuable. 88, 888 very auspicious. 2008 Olympics opened 8/8/08 at 8:08 PM. **Lucky 6 (六 liù)**: Smooth, everything goes well (六六大顺 liù liù dà shùn). **Lucky 9 (九 jiǔ)**: Longevity, eternity. Emperor\'s number. **Unlucky 4 (四 sì)**: Sounds like "death" (死 sǐ). Buildings skip 4th floor. Avoid giving 4 gifts. Phone numbers without 4 preferred. **Colors**: **Red (红 hóng)**: Luck, happiness, prosperity. Weddings, festivals, celebrations. Red envelopes. Wear red underwear in your zodiac year. **Gold/Yellow**: Imperial color, prestige, wealth. **White (白 bái)**: Death, mourning, funerals. Don\'t wrap gifts in white. **Black (黑 hēi)**: Also associated with negativity, though used more freely in modern times. **Green**: Can have negative connotations (green hat = cuckolded). **Pink**: Happiness, romance. **Feng Shui (风水 fēng shuǐ)**: Ancient practice of harmonizing with environment. Affects building design, interior decoration, grave sites. Considers energy flow (气 qì). Directions, elements (五行 wǔ xíng), balance. Still consulted for major decisions. **Zodiac Year (本命年 běn mìng nián)**: Your birth animal year returns every 12 years. Considered unlucky. Wear red underwear for protection. Give red items. **Other Beliefs**: Mirrors facing beds are bad. Chopsticks length should match. Finishing all rice shows respect to farmers. Pregnant women have many taboos. Sweeping during New Year sweeps away luck.',
          vocabulary: [
            '迷信 (mí xìn - superstition)',
            '运气 (yùn qi - luck)',
            '吉利 (jí lì - auspicious)',
            '禁忌 (jìn jì - taboo)',
            '风水 (fēng shuǐ - feng shui)',
            '生肖 (shēng xiào - zodiac)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '八是吉利的数字',
                pinyin: 'bā shì jí lì de shù zì',
                english: 'Eight is an auspicious number'),
            MandarinExampleItem(
                mandarin: '红色代表好运',
                pinyin: 'hóng sè dài biǎo hǎo yùn',
                english: 'Red represents good luck'),
            MandarinExampleItem(
                mandarin: '今年是我的本命年',
                pinyin: 'jīn nián shì wǒ de běn mìng nián',
                english: 'This year is my zodiac year'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which number is considered unlucky in Chinese culture?',
              options: ['6', '8', '4', '9'],
              correctAnswer: 2,
              explanation: 'Number 4 (四 sì) is unlucky because it sounds like "death" (死 sǐ).',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'regional_differences',
          title: 'Regional Cultural Differences',
          content:
              'China\'s vast geography creates distinct regional cultures. **Northern China (北方 běi fāng)**: Direct communication style. Wheat-based diet (noodles, dumplings, steamed bread). Four distinct seasons. Beijing culture influences - historical, political. Mandarin Chinese standard. More reserved. **Southern China (南方 nán fāng)**: Rice-based diet. Cantonese culture in Guangdong - entrepreneurial, international exposure. Subtropical climate. More indirect communication. Diverse dialects (Cantonese, Hokkien). **Eastern China (华东 huá dōng)**: Economic powerhouse. Shanghai sophistication - cosmopolitan, fashionable. Jiangsu, Zhejiang - wealthy, educated. Tea culture prominent. Sweet cuisine preferences. **Western China (西部 xī bù)**: Ethnic minorities more present. Spicy Sichuan cuisine. More traditional, less developed until recent years. Vast landscapes. Tibetan, Uyghur cultures. **Cuisine Variations**: "八大菜系" (bā dà cài xì - Eight Great Cuisines): Sichuan (spicy), Cantonese (variety), Shandong (seafood), Jiangsu (sweet), Zhejiang (fresh), Fujian (soups), Hunan (spicy), Anhui (wild herbs). Northern: saltier, wheat-based. Southern: lighter, rice-based. **Dialect Diversity**: People from different regions might not understand each other\'s dialects. Written Chinese unifies. Putonghua (Mandarin) promotes communication. **Urban vs Rural**: Urban areas more Westernized. Rural areas preserve traditions. Different lifestyles, values. Migration from rural to urban common. **Generational Differences**: Older generation more traditional. Youth more international, individualistic. Technology adoption rapid among young.',
          vocabulary: [
            '北方 (běi fāng - northern)',
            '南方 (nán fāng - southern)',
            '地区 (dì qū - region)',
            '差异 (chā yì - difference)',
            '传统 (chuán tǒng - tradition)',
            '现代 (xiàn dài - modern)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '北方人喜欢吃面食',
                pinyin: 'běi fāng rén xǐ huan chī miàn shí',
                english: 'Northern people like to eat noodles/wheat foods'),
            MandarinExampleItem(
                mandarin: '南方菜比较清淡',
                pinyin: 'nán fāng cài bǐ jiào qīng dàn',
                english: 'Southern cuisine is relatively light'),
            MandarinExampleItem(
                mandarin: '中国地区差异很大',
                pinyin: 'zhōng guó dì qū chā yì hěn dà',
                english: 'China\'s regional differences are significant'),
          ],
        ),
      ],
    ),
    MandarinTopicContent(
      id: 'chinese_writing',
      title: 'Chinese Writing System Mastery',
      description: 'Comprehensive guide to reading and writing Chinese characters',
      color: Colors.indigo,
      icon: Icons.edit,
      sections: [
        MandarinContentSection(
          id: 'character_structure',
          title: 'Character Structure and Components',
          content:
              '**Building Blocks**: Characters composed of strokes (笔画 bǐ huà) arranged in radicals (部首 bù shǒu) and components. Understanding structure essential for learning, writing, dictionary lookup. **Basic Strokes**: **横 (héng)**: Horizontal line (一). **竖 (shù)**: Vertical line (丨). **撇 (piě)**: Falling left (丿). **捺 (nà)**: Falling right (㇏). **点 (diǎn)**: Dot (丶). **提 (tí)**: Rising stroke. **钩 (gōu)**: Hook. **折 (zhé)**: Turning strokes. Total ~30 stroke types including compound strokes. **Radicals (部首 bù shǒu)**: Semantic or phonetic components. 214 traditional radicals (Kangxi Dictionary). Simplified system uses 189. Radicals aid: dictionary lookup, meaning hints, memorization. **Common Radicals**: 氵(水 shuǐ - water): 河江海 (river, Yangtze, sea). 亻(人 rén - person): 你他们 (you, he, they). 讠(言 yán - speech): 说话语 (speak, speech, language). 忄(心 xīn - heart): 怕情快 (fear, feeling, happy). 扌(手 shǒu - hand): 打拉推 (hit, pull, push). 艹(草 cǎo - grass): 花草茶 (flower, grass, tea). 木 (mù - wood/tree): 林森树 (forest, woods, tree). 女 (nǚ - woman): 妈姐好 (mom, sister, good). 饣(食 shí - food): 饭饿饱 (rice/meal, hungry, full). **Character Configurations**: **Left-right (左右 zuǒ yòu)**: 你 (亻+ 尔), 们 (亻+ 门). **Top-bottom (上下 shàng xià)**: 字 (宀 + 子), 室 (宀 + 至). **Enclosure (包围 bāo wéi)**: 国 (囗 around 玉), 问 (门 around 口). **Semi-enclosure**: 区, 医, 历. **Single component**: 人, 木, 日. Understanding structure helps predict components, aids memory, improves writing accuracy.',
          vocabulary: [
            '笔画 (bǐ huà - stroke)',
            '部首 (bù shǒu - radical)',
            '偏旁 (piān páng - component)',
            '结构 (jié gòu - structure)',
            '汉字 (hàn zì - Chinese character)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这个字有几画？',
                pinyin: 'zhè ge zì yǒu jǐ huà?',
                english: 'How many strokes does this character have?'),
            MandarinExampleItem(
                mandarin: '三点水的字跟水有关',
                pinyin: 'sān diǎn shuǐ de zì gēn shuǐ yǒu guān',
                english: 'Characters with the water radical relate to water'),
            MandarinExampleItem(
                mandarin: '我在学汉字的结构',
                pinyin: 'wǒ zài xué hàn zì de jié gòu',
                english: 'I\'m learning character structure'),
          ],
        ),
        MandarinContentSection(
          id: 'stroke_order',
          title: 'Stroke Order Rules',
          content:
              'Correct stroke order is fundamental to writing Chinese characters properly. It ensures character balance, readability, and is essential for handwriting recognition software. **Basic Principles**: **Top to bottom (从上到下 cóng shàng dào xià)**: 三 (one, two, three), 字 (top part first). **Left to right (从左到右 cóng zuǒ dào yòu)**: 川 (left stroke, middle, right), 你 (亻then 尔). **Horizontal before vertical (先横后竖 xiān héng hòu shù)**: 十 (horizontal first, then vertical), 王 (horizontals, then vertical). **Outside before inside (先外后内 xiān wài hòu nèi)**: 月 (frame first, then inside), 同 (outer box, then contents). **Middle before sides (先中间后两边 xiān zhōng jiān hòu liǎng biān)**: 小 (middle stroke, then sides), 水 (vertical, then left and right). **Enclosures last (先里头后封口 xiān lǐ tou hòu fēng kǒu)**: 国 (inside 玉, then final stroke of 囗), 区 (inside first, seal last). **Dots and minor strokes last**: 太, 主 (main structure, then dot). **Left-falling before right-falling**: 人, 文 (left stroke 撇 before right stroke 捺). **Why Stroke Order Matters**: Creates balanced characters. Essential for cursive/running script. Software recognition requires correct order. Develops muscle memory. Native speakers can identify non-standard writing. Helps remember characters. **Learning Stroke Order**: Study systematically from beginning. Use stroke order animations (apps, websites). Practice writing on squared paper (田字格 tián zì gé). Trace characters initially. Write each character multiple times. Apps with stroke recognition provide feedback.',
          vocabulary: [
            '笔顺 (bǐ shùn - stroke order)',
            '书写 (shū xiě - to write)',
            '规则 (guī zé - rule)',
            '顺序 (shùn xù - order/sequence)',
            '正确 (zhèng què - correct)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '笔顺很重要',
                pinyin: 'bǐ shùn hěn zhòng yào',
                english: 'Stroke order is very important'),
            MandarinExampleItem(
                mandarin: '先写横，后写竖',
                pinyin: 'xiān xiě héng, hòu xiě shù',
                english: 'Write horizontal first, then vertical'),
            MandarinExampleItem(
                mandarin: '这个字的笔顺对吗？',
                pinyin: 'zhè ge zì de bǐ shùn duì ma?',
                english: 'Is this character\'s stroke order correct?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'In stroke order rules, what comes first?',
              options: ['Bottom to top', 'Top to bottom', 'Right to left', 'Inside to outside'],
              correctAnswer: 1,
              explanation: 'Top to bottom is a fundamental stroke order rule in Chinese writing.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'character_etymology',
          title: 'Character Etymology and Meaning',
          content:
              'Understanding character origins aids memorization and reveals Chinese cultural thinking. **Six Categories (六书 liù shū)**: Ancient classification of character formation. **1. Pictographs (象形 xiàng xíng)**: Pictures of physical objects. About 4% of characters. Examples: 日 (rì - sun) - circle with dot representing sun. 月 (yuè - moon) - crescent moon shape. 山 (shān - mountain) - three peaks. 水/氵(shuǐ - water) - flowing water. 火/灬(huǒ - fire) - flames. 木 (mù - tree) - tree with branches and roots. 人/亻(rén - person) - person with legs. 口 (kǒu - mouth) - opening. 目 (mù - eye) - eye turned sideways. **2. Ideographs (指事 zhǐ shì)**: Abstract concepts through symbols. 上 (shàng - up/above) - line above reference. 下 (xià - down/below) - line below reference. 一二三 (yī èr sān) - one, two, three horizontal lines. 本 (běn - root/origin) - tree with emphasis on root. 刃 (rèn - blade) - sword with dot indicating edge. **3. Compound Ideographs (会意 huì yì)**: Combine meanings of components. 明 (míng - bright) = 日 (sun) + 月 (moon) - bright. 休 (xiū - rest) = 人 (person) + 木 (tree) - person resting under tree. 林 (lín - woods) = 木 + 木 - two trees. 森 (sēn - forest) = 木 + 木 + 木 - three trees. 尖 (jiān - pointed) = 小 (small) + 大 (big) - small on big, pointed. 从 (cóng - to follow) = 人 + 人 - person following person. 众 (zhòng - crowd) = 人 + 人 + 人 - many people. **4. Phono-semantic Compounds (形声 xíng shēng)**: Semantic radical + phonetic component. About 80% of all characters. Semantic radical indicates meaning category. Phonetic component suggests pronunciation (though often changed over time). Examples: 妈 (mā - mother) = 女 (woman) + 马 (mǎ - horse sound). 河 (hé - river) = 氵(water) + 可 (kě sound). 请 (qǐng - please/invite) = 讠(speech) + 青 (qīng sound). 晴 (qíng - clear/sunny) = 日 (sun) + 青 (qīng sound). 清 (qīng - clear/pure) = 氵(water) + 青 (qīng sound). 情 (qíng - emotion) = 忄(heart) + 青 (qīng sound). Notice: 青 family shares similar pronunciation but different meanings based on radicals. **5. Mutually Explanatory (转注 zhuǎn zhù)**: Characters that explain each other. Less common, debated category. **6. Borrowings (假借 jiǎ jiè)**: Characters borrowed for sound to represent words without suitable characters. Understanding etymology makes characters less arbitrary, more memorable, reveals cultural insights.',
          vocabulary: [
            '字源 (zì yuán - character origin)',
            '象形字 (xiàng xíng zì - pictograph)',
            '会意字 (huì yì zì - compound ideograph)',
            '形声字 (xíng shēng zì - phono-semantic compound)',
            '意思 (yì si - meaning)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '日是象形字',
                pinyin: 'rì shì xiàng xíng zì',
                english: 'Sun (日) is a pictograph'),
            MandarinExampleItem(
                mandarin: '明字很有意思',
                pinyin: 'míng zì hěn yǒu yì si',
                english: 'The character 明 is very interesting'),
            MandarinExampleItem(
                mandarin: '这个字是会意字',
                pinyin: 'zhè ge zì shì huì yì zì',
                english: 'This character is a compound ideograph'),
          ],
        ),
        MandarinContentSection(
          id: 'learning_characters',
          title: 'Strategies for Learning Characters',
          content:
              '**Systematic Approach**: Learn most common characters first. HSK vocabulary lists provide structure. Start with simple characters (日, 月, 人), build to complex. Learn radicals thoroughly - they appear in thousands of characters. **Component Analysis**: Break characters into components. Understand each part\'s meaning/function. Creates mental associations. Example: 想 (xiǎng - to think) = 相 (mutual) + 心 (heart) = "heart examining mutually" = thinking. **Spaced Repetition**: Review at increasing intervals. Apps like Anki, Pleco optimize review timing. Prevents forgetting, reinforces long-term memory. **Writing Practice**: Handwriting reinforces memory better than typing. Use character practice paper (田字格 tián zì gé - four-square grid). Write each character 10-20 times when first learning. Copy texts. Practice stroke order correctly. **Mnemonics and Stories**: Create memorable stories connecting components. Example: 安 (ān - peace) = 宀 (roof) + 女 (woman) = "woman under roof = peace." More vivid/absurd stories = more memorable. **Context Learning**: Learn characters in words and sentences, not isolation. Understand usage context. Read extensively - graded readers, children\'s books initially. **Audio-Visual Association**: Connect character with sound and meaning simultaneously. Use flashcards with character, pinyin, meaning, example sentence, audio. **Character Families**: Learn related characters together. 青 (qīng) family: 清 (clear), 请 (please), 晴 (sunny), 情 (emotion), 睛 (eye pupil). **Etymology Study**: Understanding character origins and development aids memory. Makes abstract characters concrete. **Frequency-Based Learning**: Focus on high-frequency characters. Top 1,000 characters cover ~90% of texts. Top 2,500 cover ~99%. **Digital Tools**: **Pleco**: Dictionary, OCR, flashcards. **Skritter**: Writing practice with stroke recognition. **Hanping, Yellowbridge**: Additional resources. **Practice Methods**: Flashcards (physical or digital). Character writing apps. Reading practice. Writing journal in Chinese. Labeling objects at home. **Patience and Consistency**: Characters are cumulative - earlier ones aid later ones. Daily practice essential. Celebrate progress. Most learners need 2-3 years for comfortable reading. **Simplified vs Traditional**: Choose based on goals (mainland China = simplified; Taiwan/Hong Kong = traditional). After learning one system, other is learnable (70-80% overlap).',
          vocabulary: [
            '学习 (xué xí - to learn)',
            '记忆 (jì yì - memory/to remember)',
            '方法 (fāng fǎ - method)',
            '练习 (liàn xí - practice)',
            '复习 (fù xí - review)',
            '认识 (rèn shi - to recognize/know)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我每天学十个汉字',
                pinyin: 'wǒ měi tiān xué shí ge hàn zì',
                english: 'I learn ten characters every day'),
            MandarinExampleItem(
                mandarin: '这个方法很有效',
                pinyin: 'zhè ge fāng fǎ hěn yǒu xiào',
                english: 'This method is very effective'),
            MandarinExampleItem(
                mandarin: '我认识一千个汉字',
                pinyin: 'wǒ rèn shi yī qiān ge hàn zì',
                english: 'I recognize/know one thousand characters'),
            MandarinExampleItem(
                mandarin: '要经常复习',
                pinyin: 'yào jīng cháng fù xí',
                english: 'Must review frequently'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What percentage of characters are phono-semantic compounds?',
              options: ['About 20%', 'About 40%', 'About 60%', 'About 80%'],
              correctAnswer: 3,
              explanation: 'Approximately 80% of Chinese characters are phono-semantic compounds (形声字).',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'calligraphy_art',
          title: 'Chinese Calligraphy as Art',
          content:
              'Calligraphy (书法 shū fǎ) is China\'s highest traditional art form, combining visual aesthetics with literary meaning. **Historical Significance**: Over 3,000-year tradition. Considered reflection of writer\'s character, education, cultivation. Scholars, officials expected to excel. One of Four Arts (琴棋书画 qín qí shū huà - music, chess, calligraphy, painting). **Tools - Four Treasures of Study (文房四宝 wén fáng sì bǎo)**: **Brush (毛笔 máo bǐ)**: Animal hair (goat, wolf, rabbit). Different sizes and stiffness. Flexible tip enables varied strokes. Held vertically. **Ink (墨 mò)**: Solid ink stick ground on inkstone with water. Produces rich black ink. Quality affects final appearance. **Paper (纸 zhǐ)**: Rice paper (宣纸 xuān zhǐ) most prized. Absorbent, shows ink gradations. Various textures and thicknesses. **Inkstone (砚 yàn)**: Stone surface for grinding ink. Can be artistic objects themselves. **Five Major Scripts (五体 wǔ tǐ)**: **1. Seal Script (篆书 zhuàn shū)**: Oldest style, formal and decorative. Used in seals/stamps. Rounded, archaic. Qin Dynasty standardization. **2. Clerical Script (隶书 lì shū)**: Han Dynasty. More angular than seal. Wider, flatter characters. Silkworm head, wild goose tail strokes. **3. Regular Script (楷书 kǎi shū)**: Standard modern script. Clear, structured, balanced. Basis for printed characters. Easiest to read. Beginning students start here. **4. Running Script (行书 xíng shū)**: Semi-cursive. Flows naturally, faster than regular script. Most common for handwriting. Balance between clarity and efficiency. **5. Cursive Script (草书 cǎo shū)**: Highly abbreviated, flowing. Difficult to read without training. Artistic expression emphasized. Fastest to write. **Aesthetic Principles**: Balance (平衡 píng héng), rhythm (节奏 jié zòu), power/energy (气势 qì shì), flow (流畅 liú chàng), blank space as important as strokes (留白 liú bái). Each stroke has life - press, lift, turn. Character placement on paper matters. **Famous Calligraphers**: Wang Xizhi (王羲之 - "Sage of Calligraphy"), Yan Zhenqing (颜真卿), Ouyang Xun (欧阳询), Liu Gongquan (柳公权), Zhao Mengfu (赵孟頫), Mi Fu (米芾). Their styles studied for centuries. **Modern Practice**: Still highly valued. Children learn calligraphy in school. Calligraphy clubs common. New Year couplets written in calligraphy. Gifts of calligraphy works meaningful. Meditative practice. **Learning Calligraphy**: Start with regular script. Copy masterworks (临摹 lín mó). Practice fundamental strokes. Study proper posture, brush holding. Requires patience, years of practice for mastery. Online tutorials, classes available. **Cultural Importance**: Connects to language, history, philosophy. Taoism\'s influence visible in flow and naturalness. Confucian discipline in structure. Seals (印章 yìn zhāng) important in calligraphy - artist\'s signature.',
          vocabulary: [
            '书法 (shū fǎ - calligraphy)',
            '毛笔 (máo bǐ - writing brush)',
            '墨 (mò - ink)',
            '宣纸 (xuān zhǐ - rice paper)',
            '字体 (zì tǐ - script/font)',
            '艺术 (yì shù - art)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我在学书法',
                pinyin: 'wǒ zài xué shū fǎ',
                english: 'I\'m learning calligraphy'),
            MandarinExampleItem(
                mandarin: '他的书法很好',
                pinyin: 'tā de shū fǎ hěn hǎo',
                english: 'His calligraphy is very good'),
            MandarinExampleItem(
                mandarin: '书法是中国的传统艺术',
                pinyin: 'shū fǎ shì zhōng guó de chuán tǒng yì shù',
                english: 'Calligraphy is China\'s traditional art'),
          ],
        ),
        MandarinContentSection(
          id: 'character_input',
          title: 'Typing and Inputting Chinese Characters',
          content:
              'Modern technology requires character input methods. Multiple systems exist for different needs and platforms. **Pinyin Input (拼音输入法 pīn yīn shū rù fǎ)**: Most common method for native speakers and learners. Type pinyin, select character from candidates. Smart input predicts words and phrases. Auto-completes based on frequency and context. Example: Type "zhongguo" → candidates include 中国, 中果, 终国, etc. Select correct one (usually 1st). Modern input learns user preferences. Works on all platforms - computers, phones. **Advantages**: Easy to learn, only need to know pronunciation. Fast once proficient. No special keyboard. **Disadvantages**: Requires knowing correct pronunciation. Homophones require selection. **Handwriting Input (手写输入 shǒu xiě shū rù)**: Draw character on touchscreen. Recognition software identifies character. Useful when pronunciation unknown. Available on smartphones, tablets, computers with touchscreens. Works for both simplified and traditional. **Advantages**: Don\'t need to know pronunciation. Good for learners. Can recognize cursive writing (quality varies). **Disadvantages**: Slower than typing. Requires decent character writing. **Voice Input (语音输入 yǔ yīn shū rù)**: Speak Chinese, software converts to text. Increasingly accurate with AI advances. Available on smartphones, computers. Popular in mainland China. **Advantages**: Fastest method. Hands-free. **Disadvantages**: Requires good pronunciation. Background noise interferes. Privacy concerns. **Stroke Order Input (笔画输入 bǐ huà shū rù)**: Input strokes in order: 横竖撇捺点 (horizontal, vertical, left-falling, right-falling, dot). Used on basic phones without full keyboards. Less common now with smartphones. **Wubi Input (五笔输入法 wǔ bǐ shū rù fǎ)**: Based on character components, not pronunciation. Very fast once mastered. Used by professional typists. Steep learning curve. No homophone ambiguity. Requires memorizing component codes. **Zhuyin/Bopomofo (注音输入法 zhù yīn shū rù fǎ)**: Phonetic system used in Taiwan. Alternative to pinyin. Requires learning different phonetic symbols. **OCR (Optical Character Recognition)**: Scan or photograph text, software converts to digital characters. Apps like Pleco have excellent OCR. Useful for reading signs, menus, documents. Instant dictionary lookup. **Smart Features**: Modern input methods have: Word prediction, frequency-based ranking, emoji suggestions, cloud sync across devices, custom dictionaries. Popular software: **Sogou Pinyin (搜狗拼音)**: Most popular in China. **Microsoft Pinyin**: Good for learners, built into Windows. **Google Pinyin**: Android default. **Baidu Input**: Popular alternative. **Tips for Learners**: Start with pinyin input. Enable tone marks if learning (though most don\'t use). Use handwriting input to check characters. Practice regularly - speed increases significantly. Learn common word combinations - input predicts multi-character words.',
          vocabulary: [
            '输入法 (shū rù fǎ - input method)',
            '拼音 (pīn yīn - pinyin)',
            '打字 (dǎ zì - to type)',
            '键盘 (jiàn pán - keyboard)',
            '手写 (shǒu xiě - handwriting)',
            '语音 (yǔ yīn - voice)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '你用什么输入法？',
                pinyin: 'nǐ yòng shén me shū rù fǎ?',
                english: 'What input method do you use?'),
            MandarinExampleItem(
                mandarin: '我用拼音打字',
                pinyin: 'wǒ yòng pīn yīn dǎ zì',
                english: 'I use pinyin to type'),
            MandarinExampleItem(
                mandarin: '手写输入很方便',
                pinyin: 'shǒu xiě shū rù hěn fāng biàn',
                english: 'Handwriting input is very convenient'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is the most common input method for Chinese?',
              options: ['Handwriting', 'Pinyin', 'Voice', 'Stroke order'],
              correctAnswer: 1,
              explanation: 'Pinyin input (拼音输入法) is the most commonly used method for typing Chinese.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'reading_practice',
          title: 'Developing Reading Skills',
          content:
              'Reading Chinese requires systematic development from recognition to comprehension. **Progressive Stages**: **1. Character Recognition (认字 rèn zì)**: Identify individual characters, know pronunciation and meaning. Build foundation vocabulary. Flashcard practice. **2. Word Recognition (认词 rèn cí)**: Recognize multi-character words. Chinese words typically 1-4 characters. Context determines word boundaries (no spaces). **3. Sentence Comprehension (理解句子 lǐ jiě jù zi)**: Understand complete sentences. Grammar knowledge crucial. Recognize sentence patterns. **4. Paragraph/Text Comprehension (理解文章 lǐ jiě wén zhāng)**: Grasp main ideas, supporting details, author\'s purpose. Infer meaning from context. **Reading Materials by Level**: **Beginner (HSK 1-2, 300-600 characters)**: Children\'s picture books, graded readers specifically for learners (The Chairman\'s Bao, Mandarin Companion), simple dialogues, basic signs and labels. **Intermediate (HSK 3-4, 600-1,200 characters)**: Youth novels, news articles with vocabulary guides, blogs, social media posts, simple magazines, product descriptions. **Advanced (HSK 5-6, 2,500+ characters)**: Newspapers, novels, academic texts, professional documents, classical literature with annotations. **Strategies for Reading**: **Context Clues**: Use surrounding characters to guess unknown ones. Radicals provide meaning hints. **Extensive Reading**: Read widely at comfortable level. Focus on general comprehension, not every character. Builds vocabulary naturally. Develops reading speed. **Intensive Reading**: Carefully analyze texts. Look up unknown characters. Study grammar patterns. Write summaries. **Glossing**: Use texts with pinyin or English glosses initially. Gradually remove supports. **Audio Support**: Listen while reading. Reinforces pronunciation. Models natural speed and intonation. **Digital Tools**: Apps with instant dictionary lookup (Pleco popup). Browser extensions for web reading (Zhongwen). E-readers with built-in dictionaries. **Dealing with Unknown Characters**: Skip and continue if not crucial. Use context to guess meaning. Note for later lookup. Some characters appear frequently - prioritize those. Learn to tolerate ambiguity. **Reading Speed**: Initially very slow - normal. With practice, recognition becomes automatic. Native-level speed takes years. Focus on comprehension over speed initially. **Genre Variety**: Different genres use different vocabulary. Expose yourself to: Fiction, non-fiction, news, blogs, social media, signs, advertisements, instructions. **Classical Chinese (文言文 wén yán wén)**: Literary language, very different from modern. Found in ancient texts, poetry, idioms. Requires separate study. Beautiful but challenging. **News Reading**: Current events provide relevant vocabulary. Many news sites have learner versions. Chinese news style differs from Western. **Social Media Chinese**: Internet slang, abbreviations, memes. Reflects contemporary language use. Different from formal written Chinese.',
          vocabulary: [
            '阅读 (yuè dú - reading)',
            '理解 (lǐ jiě - to understand/comprehension)',
            '认识 (rèn shi - to recognize/know)',
            '文章 (wén zhāng - article/essay)',
            '生词 (shēng cí - new word)',
            '词汇 (cí huì - vocabulary)',
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我喜欢阅读中文',
                pinyin: 'wǒ xǐ huan yuè dú zhōng wén',
                english: 'I like reading Chinese'),
            MandarinExampleItem(
                mandarin: '你看懂了吗？',
                pinyin: 'nǐ kàn dǒng le ma?',
                english: 'Did you understand (what you read)?'),
            MandarinExampleItem(
                mandarin: '这篇文章有很多生词',
                pinyin: 'zhè piān wén zhāng yǒu hěn duō shēng cí',
                english: 'This article has many new words'),
            MandarinExampleItem(
                mandarin: '我的阅读水平提高了',
                pinyin: 'wǒ de yuè dú shuǐ píng tí gāo le',
                english: 'My reading level has improved'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What should you focus on initially when learning to read Chinese?',
              options: [
                'Reading speed',
                'Character recognition',
                'Classical Chinese',
                'Speed reading techniques'
              ],
              correctAnswer: 1,
              explanation: 'Character recognition is the foundation - you must first learn to identify individual characters.',
            ),
          ],
        ),
      ],
    ),
  ];
}
  // Lesson 3 Topics - Vocabulary & Pin Yin (Enhanced Version)
static List<MandarinTopicContent> getLesson3Topics() {
  return [
    MandarinTopicContent(
      id: 'chinese_vocab',
      title: 'Chinese Vocabulary',
      description: 'Building essential vocabulary for daily conversations',
      color: Colors.purple,
      icon: Icons.library_books,
      sections: [
        // Section 1: Common Nouns - Expanded
        MandarinContentSection(
          id: 'common_nouns',
          title: 'Common Nouns - Daily Essentials',
          content:
              'Essential nouns for daily use:\n\n'
              '【Food & Drinks】\n'
              '水 (shuǐ) water, 茶 (chá) tea, 咖啡 (kā fēi) coffee, 饭 (fàn) rice/meal, 面包 (miàn bāo) bread, 面条 (miàn tiáo) noodles, 牛奶 (niú nǎi) milk, 果汁 (guǒ zhī) juice.\n\n'
              '【Study Items】\n'
              '书 (shū) book, 笔 (bǐ) pen, 纸 (zhǐ) paper, 桌子 (zhuō zi) desk/table, 椅子 (yǐ zi) chair, 包 (bāo) bag, 本子 (běn zi) notebook.\n\n'
              '【Technology】\n'
              '电话 (diàn huà) telephone, 电脑 (diàn nǎo) computer, 手机 (shǒu jī) mobile phone, 电视 (diàn shì) television, 网络 (wǎng luò) internet.',
          vocabulary: [
            '水 (shuǐ - water)',
            '茶 (chá - tea)',
            '咖啡 (kā fēi - coffee)',
            '饭 (fàn - rice/meal)',
            '面包 (miàn bāo - bread)',
            '面条 (miàn tiáo - noodles)',
            '牛奶 (niú nǎi - milk)',
            '果汁 (guǒ zhī - juice)',
            '书 (shū - book)',
            '笔 (bǐ - pen)',
            '纸 (zhǐ - paper)',
            '桌子 (zhuō zi - desk/table)',
            '椅子 (yǐ zi - chair)',
            '包 (bāo - bag)',
            '本子 (běn zi - notebook)',
            '电话 (diàn huà - telephone)',
            '电脑 (diàn nǎo - computer)',
            '手机 (shǒu jī - mobile phone)',
            '电视 (diàn shì - television)',
            '网络 (wǎng luò - internet)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我要水。',
                pinyin: 'Wǒ yào shuǐ.',
                english: 'I want water.'),
            MandarinExampleItem(
                mandarin: '这是我的书。',
                pinyin: 'Zhè shì wǒ de shū.',
                english: 'This is my book.'),
            MandarinExampleItem(
                mandarin: '你喝茶还是咖啡？',
                pinyin: 'Nǐ hē chá hái shì kā fēi?',
                english: 'Do you drink tea or coffee?'),
            MandarinExampleItem(
                mandarin: '我的电脑在桌子上。',
                pinyin: 'Wǒ de diàn nǎo zài zhuō zi shang.',
                english: 'My computer is on the desk.'),
            MandarinExampleItem(
                mandarin: '他喜欢吃面包。',
                pinyin: 'Tā xǐ huan chī miàn bāo.',
                english: 'He likes to eat bread.'),
            MandarinExampleItem(
                mandarin: '你有笔吗？',
                pinyin: 'Nǐ yǒu bǐ ma?',
                english: 'Do you have a pen?'),
          ],
        ),

        // Section 2: Common Verbs
        MandarinContentSection(
          id: 'common_verbs',
          title: 'Common Verbs - Actions',
          content:
              'Essential action verbs for daily communication:\n\n'
              '【Basic Actions】\n'
              '吃 (chī) to eat, 喝 (hē) to drink, 看 (kàn) to look/watch/read, 听 (tīng) to listen, 说 (shuō) to speak/say, 写 (xiě) to write.\n\n'
              '【Movement】\n'
              '去 (qù) to go, 来 (lái) to come, 走 (zǒu) to walk/leave, 坐 (zuò) to sit, 站 (zhàn) to stand, 跑 (pǎo) to run.\n\n'
              '【Daily Activities】\n'
              '学习 (xué xí) to study, 工作 (gōng zuò) to work, 睡觉 (shuì jiào) to sleep, 买 (mǎi) to buy, 卖 (mài) to sell, 用 (yòng) to use.',
          vocabulary: [
            '吃 (chī - to eat)',
            '喝 (hē - to drink)',
            '看 (kàn - to look/watch/read)',
            '听 (tīng - to listen)',
            '说 (shuō - to speak/say)',
            '写 (xiě - to write)',
            '去 (qù - to go)',
            '来 (lái - to come)',
            '走 (zǒu - to walk/leave)',
            '坐 (zuò - to sit)',
            '站 (zhàn - to stand)',
            '跑 (pǎo - to run)',
            '学习 (xué xí - to study)',
            '工作 (gōng zuò - to work)',
            '睡觉 (shuì jiào - to sleep)',
            '买 (mǎi - to buy)',
            '卖 (mài - to sell)',
            '用 (yòng - to use)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我吃饭。',
                pinyin: 'Wǒ chī fàn.',
                english: 'I eat (a meal).'),
            MandarinExampleItem(
                mandarin: '他喝水。',
                pinyin: 'Tā hē shuǐ.',
                english: 'He drinks water.'),
            MandarinExampleItem(
                mandarin: '她看书。',
                pinyin: 'Tā kàn shū.',
                english: 'She reads a book.'),
            MandarinExampleItem(
                mandarin: '我们去学校。',
                pinyin: 'Wǒ men qù xué xiào.',
                english: 'We go to school.'),
            MandarinExampleItem(
                mandarin: '你听音乐吗？',
                pinyin: 'Nǐ tīng yīn yuè ma?',
                english: 'Do you listen to music?'),
            MandarinExampleItem(
                mandarin: '请坐。',
                pinyin: 'Qǐng zuò.',
                english: 'Please sit.'),
            MandarinExampleItem(
                mandarin: '我在学习汉语。',
                pinyin: 'Wǒ zài xué xí hàn yǔ.',
                english: 'I am studying Chinese.'),
          ],
        ),

        // Section 3: Common Adjectives
        MandarinContentSection(
          id: 'common_adjectives',
          title: 'Common Adjectives - Descriptions',
          content:
              'Useful adjectives for describing things:\n\n'
              '【Size & Amount】\n'
              '大 (dà) big/large, 小 (xiǎo) small, 多 (duō) many/much, 少 (shǎo) few/little, 长 (cháng) long, 短 (duǎn) short.\n\n'
              '【Quality】\n'
              '好 (hǎo) good, 坏 (huài) bad, 新 (xīn) new, 旧 (jiù) old (things), 干净 (gān jìng) clean, 脏 (zāng) dirty.\n\n'
              '【Temperature & Taste】\n'
              '热 (rè) hot, 冷 (lěng) cold, 好吃 (hǎo chī) delicious, 难吃 (nán chī) not tasty, 甜 (tián) sweet, 辣 (là) spicy.',
          vocabulary: [
            '大 (dà - big/large)',
            '小 (xiǎo - small)',
            '多 (duō - many/much)',
            '少 (shǎo - few/little)',
            '长 (cháng - long)',
            '短 (duǎn - short)',
            '好 (hǎo - good)',
            '坏 (huài - bad)',
            '新 (xīn - new)',
            '旧 (jiù - old)',
            '干净 (gān jìng - clean)',
            '脏 (zāng - dirty)',
            '热 (rè - hot)',
            '冷 (lěng - cold)',
            '好吃 (hǎo chī - delicious)',
            '难吃 (nán chī - not tasty)',
            '甜 (tián - sweet)',
            '辣 (là - spicy)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这个苹果很大。',
                pinyin: 'Zhè ge píng guǒ hěn dà.',
                english: 'This apple is very big.'),
            MandarinExampleItem(
                mandarin: '我的房间很小。',
                pinyin: 'Wǒ de fáng jiān hěn xiǎo.',
                english: 'My room is very small.'),
            MandarinExampleItem(
                mandarin: '水很热。',
                pinyin: 'Shuǐ hěn rè.',
                english: 'The water is very hot.'),
            MandarinExampleItem(
                mandarin: '这本书是新的。',
                pinyin: 'Zhè běn shū shì xīn de.',
                english: 'This book is new.'),
            MandarinExampleItem(
                mandarin: '这个菜很好吃。',
                pinyin: 'Zhè ge cài hěn hǎo chī.',
                english: 'This dish is very delicious.'),
            MandarinExampleItem(
                mandarin: '今天很冷。',
                pinyin: 'Jīn tiān hěn lěng.',
                english: 'Today is very cold.'),
          ],
        ),

        // Section 4: Question Words
        MandarinContentSection(
          id: 'question_words',
          title: 'Question Words - Asking Questions',
          content:
              'Important question words for communication:\n\n'
              '什么 (shén me) what, 谁 (shéi/shuí) who, 哪里/哪儿 (nǎ lǐ/nǎr) where, 什么时候 (shén me shí hou) when, 怎么 (zěn me) how, 为什么 (wèi shén me) why, 多少 (duō shao) how many/much, 几 (jǐ) how many (small numbers), 哪个 (nǎ ge) which.',
          vocabulary: [
            '什么 (shén me - what)',
            '谁 (shéi/shuí - who)',
            '哪里/哪儿 (nǎ lǐ/nǎr - where)',
            '什么时候 (shén me shí hou - when)',
            '怎么 (zěn me - how)',
            '为什么 (wèi shén me - why)',
            '多少 (duō shao - how many/much)',
            '几 (jǐ - how many)',
            '哪个 (nǎ ge - which)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这是什么？',
                pinyin: 'Zhè shì shén me?',
                english: 'What is this?'),
            MandarinExampleItem(
                mandarin: '你是谁？',
                pinyin: 'Nǐ shì shéi?',
                english: 'Who are you?'),
            MandarinExampleItem(
                mandarin: '你在哪里？',
                pinyin: 'Nǐ zài nǎ lǐ?',
                english: 'Where are you?'),
            MandarinExampleItem(
                mandarin: '你什么时候来？',
                pinyin: 'Nǐ shén me shí hou lái?',
                english: 'When will you come?'),
            MandarinExampleItem(
                mandarin: '怎么去？',
                pinyin: 'Zěn me qù?',
                english: 'How to get there?'),
            MandarinExampleItem(
                mandarin: '为什么不去？',
                pinyin: 'Wèi shén me bù qù?',
                english: 'Why not go?'),
            MandarinExampleItem(
                mandarin: '多少钱？',
                pinyin: 'Duō shao qián?',
                english: 'How much money?'),
            MandarinExampleItem(
                mandarin: '你有几个苹果？',
                pinyin: 'Nǐ yǒu jǐ ge píng guǒ?',
                english: 'How many apples do you have?'),
          ],
        ),

        // Section 5: Numbers & Time
        MandarinContentSection(
          id: 'numbers_time',
          title: 'Numbers & Time Expressions',
          content:
              'Essential numbers and time vocabulary:\n\n'
              '【Numbers 0-10】\n'
              '零 (líng) 0, 一 (yī) 1, 二 (èr) 2, 三 (sān) 3, 四 (sì) 4, 五 (wǔ) 5, 六 (liù) 6, 七 (qī) 7, 八 (bā) 8, 九 (jiǔ) 9, 十 (shí) 10.\n\n'
              '【Time Words】\n'
              '今天 (jīn tiān) today, 明天 (míng tiān) tomorrow, 昨天 (zuó tiān) yesterday, 现在 (xiàn zài) now, 早上 (zǎo shang) morning, 中午 (zhōng wǔ) noon, 下午 (xià wǔ) afternoon, 晚上 (wǎn shang) evening, 点 (diǎn) o\'clock, 分 (fēn) minute.',
          vocabulary: [
            '零 (líng - 0)',
            '一 (yī - 1)',
            '二 (èr - 2)',
            '三 (sān - 3)',
            '四 (sì - 4)',
            '五 (wǔ - 5)',
            '六 (liù - 6)',
            '七 (qī - 7)',
            '八 (bā - 8)',
            '九 (jiǔ - 9)',
            '十 (shí - 10)',
            '今天 (jīn tiān - today)',
            '明天 (míng tiān - tomorrow)',
            '昨天 (zuó tiān - yesterday)',
            '现在 (xiàn zài - now)',
            '早上 (zǎo shang - morning)',
            '中午 (zhōng wǔ - noon)',
            '下午 (xià wǔ - afternoon)',
            '晚上 (wǎn shang - evening)',
            '点 (diǎn - o\'clock)',
            '分 (fēn - minute)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我有三本书。',
                pinyin: 'Wǒ yǒu sān běn shū.',
                english: 'I have three books.'),
            MandarinExampleItem(
                mandarin: '现在几点？',
                pinyin: 'Xiàn zài jǐ diǎn?',
                english: 'What time is it now?'),
            MandarinExampleItem(
                mandarin: '现在是八点。',
                pinyin: 'Xiàn zài shì bā diǎn.',
                english: 'It is 8 o\'clock now.'),
            MandarinExampleItem(
                mandarin: '今天星期几？',
                pinyin: 'Jīn tiān xīng qī jǐ?',
                english: 'What day is today?'),
            MandarinExampleItem(
                mandarin: '明天见！',
                pinyin: 'Míng tiān jiàn!',
                english: 'See you tomorrow!'),
            MandarinExampleItem(
                mandarin: '早上好！',
                pinyin: 'Zǎo shang hǎo!',
                english: 'Good morning!'),
          ],
        ),

        // Section 6: Pinyin Practice
        MandarinContentSection(
          id: 'pinyin_practice',
          title: 'Pinyin Practice - Tones & Pronunciation',
          content:
              'Master the four tones and special pinyin combinations:\n\n'
              '【Four Tones Practice】\n'
              'First tone (ā): 妈 (mā) mother, 高 (gāo) tall\n'
              'Second tone (á): 麻 (má) hemp, 来 (lái) come\n'
              'Third tone (ǎ): 马 (mǎ) horse, 好 (hǎo) good\n'
              'Fourth tone (à): 骂 (mà) scold, 去 (qù) go\n'
              'Neutral tone (a): 吗 (ma) question particle, 的 (de) possessive\n\n'
              '【Tricky Pinyin Sounds】\n'
              'zh/ch/sh sounds: 中国 (zhōng guó), 茶 (chá), 书 (shū)\n'
              'j/q/x sounds: 鸡 (jī), 七 (qī), 谢谢 (xiè xie)\n'
              'r sound: 人 (rén), 热 (rè)\n'
              'e/ü sounds: 饿 (è), 鱼 (yú)',
          vocabulary: [
            '妈 (mā - mother) - 1st tone',
            '麻 (má - hemp) - 2nd tone',
            '马 (mǎ - horse) - 3rd tone',
            '骂 (mà - scold) - 4th tone',
            '吗 (ma - question particle) - neutral',
            '中国 (zhōng guó - China)',
            '茶 (chá - tea)',
            '书 (shū - book)',
            '鸡 (jī - chicken)',
            '七 (qī - seven)',
            '谢谢 (xiè xie - thank you)',
            '人 (rén - person)',
            '热 (rè - hot)',
            '饿 (è - hungry)',
            '鱼 (yú - fish)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '妈妈买马。',
                pinyin: 'Mā ma mǎi mǎ.',
                english: 'Mother buys a horse. (Tone practice)'),
            MandarinExampleItem(
                mandarin: '我是中国人。',
                pinyin: 'Wǒ shì zhōng guó rén.',
                english: 'I am Chinese.'),
            MandarinExampleItem(
                mandarin: '你喜欢吃鱼吗？',
                pinyin: 'Nǐ xǐ huan chī yú ma?',
                english: 'Do you like to eat fish?'),
            MandarinExampleItem(
                mandarin: '谢谢你！',
                pinyin: 'Xiè xie nǐ!',
                english: 'Thank you!'),
            MandarinExampleItem(
                mandarin: '我很饿。',
                pinyin: 'Wǒ hěn è.',
                english: 'I am very hungry.'),
          ],
        ),
      ],
    ),
  ];
}

// Lesson 4 Topics - Pinyin and Shuyin Recognition (Enhanced Version)
static List<MandarinTopicContent> getLesson4Topics() {
  return [
    MandarinTopicContent(
      id: 'pinyin_initials',
      title: 'Chinese Initials (Consonants)',
      description: 'Master all 21 Chinese initials with proper articulation',
      color: Colors.blue,
      icon: Icons.text_format,
      sections: [
        // Section 1: Basic Initials - Labial & Alveolar
        MandarinContentSection(
          id: 'basic_initials',
          title: 'Basic Initials - Labial & Alveolar Sounds',
          content:
              '【Labial Sounds (唇音 - chún yīn)】\n'
              'Formed with the lips:\n'
              'b (波 bō) - unaspirated, like "b" in "spit"\n'
              'p (坡 pō) - aspirated, like "p" in "pit" with strong breath\n'
              'm (摸 mō) - voiced nasal, like "m" in "map"\n'
              'f (佛 fó) - voiceless fricative, like "f" in "fan"\n\n'
              '【Alveolar Sounds (齿音 - chǐ yīn)】\n'
              'Tongue touches alveolar ridge:\n'
              'd (得 dé) - unaspirated, like "d" in "stop"\n'
              't (特 tè) - aspirated, like "t" in "top" with strong breath\n'
              'n (呢 ne) - voiced nasal, like "n" in "no"\n'
              'l (勒 lè) - lateral approximant, like "l" in "law"\n\n'
              '【Key Distinction】\n'
              'Aspirated (p, t, k) vs. Unaspirated (b, d, g): Hold hand in front of mouth - aspirated sounds produce strong air flow.',
          vocabulary: [
            'b (波 bō) - unaspirated bilabial',
            'p (坡 pō) - aspirated bilabial',
            'm (摸 mō) - bilabial nasal',
            'f (佛 fó) - labiodental fricative',
            'd (得 dé) - unaspirated alveolar',
            't (特 tè) - aspirated alveolar',
            'n (呢 ne) - alveolar nasal',
            'l (勒 lè) - lateral approximant'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '爸爸 (bà ba)',
                pinyin: 'bà ba',
                english: 'dad/father'),
            MandarinExampleItem(
                mandarin: '朋友 (péng yǒu)',
                pinyin: 'péng yǒu',
                english: 'friend'),
            MandarinExampleItem(
                mandarin: '妈妈 (mā ma)',
                pinyin: 'mā ma',
                english: 'mom/mother'),
            MandarinExampleItem(
                mandarin: '飞机 (fēi jī)',
                pinyin: 'fēi jī',
                english: 'airplane'),
            MandarinExampleItem(
                mandarin: '大家 (dà jiā)',
                pinyin: 'dà jiā',
                english: 'everyone'),
            MandarinExampleItem(
                mandarin: '天气 (tiān qì)',
                pinyin: 'tiān qì',
                english: 'weather'),
            MandarinExampleItem(
                mandarin: '你好 (nǐ hǎo)',
                pinyin: 'nǐ hǎo',
                english: 'hello'),
            MandarinExampleItem(
                mandarin: '老师 (lǎo shī)',
                pinyin: 'lǎo shī',
                english: 'teacher'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which initial sound is used in "朋友" (friend)?',
              options: ['b', 'p', 'm', 'f'],
              correctAnswer: 1,
              explanation:
                  'The initial "p" is used in 朋友 (péng yǒu). Notice the strong aspiration.',
            ),
            MandarinPracticeItem(
              question: 'What is the difference between "b" and "p" in Chinese?',
              options: [
                'Voice (voiced vs voiceless)',
                'Aspiration (unaspirated vs aspirated)',
                'Tongue position',
                'Lip rounding'
              ],
              correctAnswer: 1,
              explanation:
                  'The key distinction is aspiration: "p" releases a strong burst of air, while "b" does not.',
            ),
          ],
        ),

        // Section 2: Velar Initials
        MandarinContentSection(
          id: 'velar_initials',
          title: 'Velar Sounds - Back of Throat',
          content:
              '【Velar Sounds (舌根音 - shé gēn yīn)】\n'
              'Produced with the back of the tongue against the soft palate:\n\n'
              'g (哥 gē) - unaspirated velar, like "g" in "skill"\n'
              'k (科 kē) - aspirated velar, like "k" in "kill" with strong breath\n'
              'h (喝 hē) - voiceless velar fricative, like "h" in "hot" but stronger\n\n'
              '【Pronunciation Tips】\n'
              '• g/k: Back of tongue rises to touch soft palate\n'
              '• h: Air flows through narrowed throat, stronger than English "h"\n'
              '• Practice: 哥哥 (gē ge) older brother, 可口可乐 (kě kǒu kě lè) Coca-Cola',
          vocabulary: [
            'g (哥 gē) - unaspirated velar',
            'k (科 kē) - aspirated velar',
            'h (喝 hē) - voiceless velar fricative'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '哥哥 (gē ge)',
                pinyin: 'gē ge',
                english: 'older brother'),
            MandarinExampleItem(
                mandarin: '工作 (gōng zuò)',
                pinyin: 'gōng zuò',
                english: 'work/job'),
            MandarinExampleItem(
                mandarin: '看 (kàn)', pinyin: 'kàn', english: 'to look/watch'),
            MandarinExampleItem(
                mandarin: '快乐 (kuài lè)',
                pinyin: 'kuài lè',
                english: 'happy'),
            MandarinExampleItem(
                mandarin: '好 (hǎo)', pinyin: 'hǎo', english: 'good'),
            MandarinExampleItem(
                mandarin: '喝水 (hē shuǐ)',
                pinyin: 'hē shuǐ',
                english: 'drink water'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which sound is produced at the back of the throat?',
              options: ['b/p/m', 'd/t/n', 'g/k/h', 'j/q/x'],
              correctAnswer: 2,
              explanation:
                  'g/k/h are velar sounds, produced with the back of the tongue against the soft palate.',
            ),
          ],
        ),

        // Section 3: Retroflex Initials
        MandarinContentSection(
          id: 'retroflex_initials',
          title: 'Retroflex Sounds - Tongue Curled Back',
          content:
              '【Retroflex Sounds (翘舌音 - qiào shé yīn)】\n'
              'The most challenging for English speakers! Curl tongue tip backward:\n\n'
              'zh (知 zhī) - unaspirated retroflex affricate\n'
              'ch (吃 chī) - aspirated retroflex affricate\n'
              'sh (是 shì) - retroflex fricative\n'
              'r (日 rì) - voiced retroflex approximant\n\n'
              '【Articulation Guide】\n'
              '1. Curl tongue tip BACK toward roof of mouth (hard palate)\n'
              '2. Tongue tip should NOT touch the roof\n'
              '3. Air flows between curled tongue and palate\n'
              '4. "r" is VOICED - vocal cords vibrate\n\n'
              '【Common Mistakes】\n'
              '❌ Saying "j/ch/sh" as in English "judge/church/shoe"\n'
              '✅ Tongue must curl backward for Chinese zh/ch/sh\n\n'
              '【Practice Words】\n'
              '知道 (zhī dào) to know, 吃饭 (chī fàn) to eat, 是 (shì) is/am/are, 人 (rén) person',
          vocabulary: [
            'zh (知 zhī) - unaspirated retroflex',
            'ch (吃 chī) - aspirated retroflex',
            'sh (是 shì) - retroflex fricative',
            'r (日 rì) - voiced retroflex'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '中国 (zhōng guó)',
                pinyin: 'zhōng guó',
                english: 'China'),
            MandarinExampleItem(
                mandarin: '知道 (zhī dào)',
                pinyin: 'zhī dào',
                english: 'to know'),
            MandarinExampleItem(
                mandarin: '吃饭 (chī fàn)',
                pinyin: 'chī fàn',
                english: 'to eat (meal)'),
            MandarinExampleItem(
                mandarin: '出去 (chū qù)',
                pinyin: 'chū qù',
                english: 'to go out'),
            MandarinExampleItem(
                mandarin: '是 (shì)',
                pinyin: 'shì',
                english: 'is/am/are'),
            MandarinExampleItem(
                mandarin: '书 (shū)', pinyin: 'shū', english: 'book'),
            MandarinExampleItem(
                mandarin: '人 (rén)', pinyin: 'rén', english: 'person'),
            MandarinExampleItem(
                mandarin: '热 (rè)', pinyin: 'rè', english: 'hot'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you pronounce retroflex sounds correctly?',
              options: [
                'Tongue flat',
                'Tongue tip curled backward',
                'Tongue touches teeth',
                'Tongue forward'
              ],
              correctAnswer: 1,
              explanation:
                  'Retroflex sounds require curling the tongue tip backward toward the hard palate.',
            ),
          ],
        ),

        // Section 4: Palatal Initials
        MandarinContentSection(
          id: 'palatal_initials',
          title: 'Palatal Sounds - Tongue at Roof of Mouth',
          content:
              '【Palatal Sounds (舌面音 - shé miàn yīn)】\n'
              'Blade of tongue touches hard palate (roof of mouth):\n\n'
              'j (鸡 jī) - unaspirated palatal affricate, like "j" in "jeep" but softer\n'
              'q (七 qī) - aspirated palatal affricate, unique to Chinese\n'
              'x (西 xī) - palatal fricative, like "sh" with lips spread\n\n'
              '【Critical Difference: j/q/x vs zh/ch/sh】\n'
              '• j/q/x: Tongue BLADE touches FRONT of hard palate, lips SPREAD wide\n'
              '• zh/ch/sh: Tongue TIP curls BACK, lips more rounded\n'
              '• j/q/x ONLY appear before i, ü (never u, a, o)\n\n'
              '【Lip Position Test】\n'
              'Smile widely when saying j/q/x - if lips round, you\'re doing it wrong!\n\n'
              '【Practice Pairs】\n'
              'jī (鸡 chicken) vs zhī (知 know)\n'
              'qī (七 seven) vs chī (吃 eat)\n'
              'xī (西 west) vs shī (十 ten)',
          vocabulary: [
            'j (鸡 jī) - unaspirated palatal',
            'q (七 qī) - aspirated palatal',
            'x (西 xī) - palatal fricative'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '鸡 (jī)', pinyin: 'jī', english: 'chicken'),
            MandarinExampleItem(
                mandarin: '家 (jiā)', pinyin: 'jiā', english: 'home/family'),
            MandarinExampleItem(
                mandarin: '七 (qī)', pinyin: 'qī', english: 'seven'),
            MandarinExampleItem(
                mandarin: '去 (qù)', pinyin: 'qù', english: 'to go'),
            MandarinExampleItem(
                mandarin: '谢谢 (xiè xie)',
                pinyin: 'xiè xie',
                english: 'thank you'),
            MandarinExampleItem(
                mandarin: '西瓜 (xī guā)',
                pinyin: 'xī guā',
                english: 'watermelon'),
            MandarinExampleItem(
                mandarin: '学习 (xué xí)',
                pinyin: 'xué xí',
                english: 'to study'),
            MandarinExampleItem(
                mandarin: '下雨 (xià yǔ)',
                pinyin: 'xià yǔ',
                english: 'to rain'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What vowels can follow j/q/x?',
              options: [
                'a, o, u',
                'i, ü (and their compounds)',
                'e, a, o',
                'All vowels'
              ],
              correctAnswer: 1,
              explanation:
                  'j/q/x can ONLY be followed by i or ü (and compounds like ia, ie, iao). They never appear before u, a, or o.',
            ),
          ],
        ),

        // Section 5: Dental Sibilants
        MandarinContentSection(
          id: 'dental_initials',
          title: 'Dental Sibilants - Tongue at Teeth',
          content:
              '【Dental Sibilant Sounds (平舌音 - píng shé yīn)】\n'
              'Tongue tip touches or approaches upper front teeth:\n\n'
              'z (资 zī) - unaspirated dental affricate, like "ds" in "suds"\n'
              'c (词 cí) - aspirated dental affricate, like "ts" in "cats"\n'
              's (思 sī) - dental fricative, like "s" in "see"\n\n'
              '【Three-Way Contrast】\n'
              '• Retroflex: zh/ch/sh (tongue curled BACK)\n'
              '• Palatal: j/q/x (tongue at ROOF, lips spread)\n'
              '• Dental: z/c/s (tongue at FRONT teeth)\n\n'
              '【Minimal Pairs for Practice】\n'
              'zī (资) vs jī (鸡) vs zhī (知)\n'
              'cí (词) vs qī (七) vs chī (吃)\n'
              'sī (思) vs xī (西) vs shī (十)\n\n'
              '【Common Words】\n'
              '再见 (zài jiàn) goodbye, 错 (cuò) wrong, 四 (sì) four',
          vocabulary: [
            'z (资 zī) - unaspirated dental',
            'c (词 cí) - aspirated dental',
            's (思 sī) - dental fricative'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '再见 (zài jiàn)',
                pinyin: 'zài jiàn',
                english: 'goodbye'),
            MandarinExampleItem(
                mandarin: '坐 (zuò)', pinyin: 'zuò', english: 'to sit'),
            MandarinExampleItem(
                mandarin: '菜 (cài)', pinyin: 'cài', english: 'dish/vegetable'),
            MandarinExampleItem(
                mandarin: '错 (cuò)', pinyin: 'cuò', english: 'wrong/mistake'),
            MandarinExampleItem(
                mandarin: '四 (sì)', pinyin: 'sì', english: 'four'),
            MandarinExampleItem(
                mandarin: '三 (sān)', pinyin: 'sān', english: 'three'),
            MandarinExampleItem(
                mandarin: '早上 (zǎo shang)',
                pinyin: 'zǎo shang',
                english: 'morning'),
            MandarinExampleItem(
                mandarin: '昨天 (zuó tiān)',
                pinyin: 'zuó tiān',
                english: 'yesterday'),
          ],
          practice: [
            MandarinPracticeItem(
              question:
                  'Where is the tongue positioned for z/c/s sounds?',
              options: [
                'Curled back',
                'At roof of mouth',
                'At front teeth',
                'At back of throat'
              ],
              correctAnswer: 2,
              explanation:
                  'Dental sibilants (z/c/s) are pronounced with the tongue tip at or near the upper front teeth.',
            ),
          ],
        ),

        // Section 6: Initial Comparison Chart
        MandarinContentSection(
          id: 'initials_summary',
          title: 'Initials Summary & Comparison',
          content:
              '【All 21 Initials Organized by Articulation】\n\n'
              '1. Labial (唇音): b, p, m, f\n'
              '2. Alveolar (舌尖音): d, t, n, l\n'
              '3. Velar (舌根音): g, k, h\n'
              '4. Retroflex (翘舌音): zh, ch, sh, r\n'
              '5. Palatal (舌面音): j, q, x\n'
              '6. Dental (平舌音): z, c, s\n\n'
              '【Aspiration Pairs】\n'
              'Unaspirated → Aspirated\n'
              'b → p (爸 bà → 怕 pà)\n'
              'd → t (大 dà → 他 tā)\n'
              'g → k (哥 gē → 渴 kě)\n'
              'zh → ch (知 zhī → 吃 chī)\n'
              'j → q (鸡 jī → 七 qī)\n'
              'z → c (字 zì → 次 cì)\n\n'
              '【Most Difficult for English Speakers】\n'
              '1. q, x (no English equivalent)\n'
              '2. r (different from English "r")\n'
              '3. zh, ch, sh (retroflex, not like English)\n'
              '4. ü (rounded front vowel, like German/French)\n\n'
              '【Study Strategy】\n'
              'Master in this order:\n'
              '1st: b/p/m/f, d/t/n/l (similar to English)\n'
              '2nd: g/k/h, z/c/s (manageable)\n'
              '3rd: j/q/x (moderate difficulty)\n'
              '4th: zh/ch/sh/r (most challenging)',
          vocabulary: [
            '送气音 (sòng qì yīn - aspirated)',
            '不送气音 (bù sòng qì yīn - unaspirated)',
            '鼻音 (bí yīn - nasal)',
            '边音 (biān yīn - lateral)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '拼音 (pīn yīn)',
                pinyin: 'pīn yīn',
                english: 'pinyin/romanization'),
            MandarinExampleItem(
                mandarin: '声母 (shēng mǔ)',
                pinyin: 'shēng mǔ',
                english: 'initial consonant'),
            MandarinExampleItem(
                mandarin: '发音 (fā yīn)',
                pinyin: 'fā yīn',
                english: 'pronunciation'),
          ],
        ),
      ],
    ),

    // PART 2: FINALS (VOWELS)
    MandarinTopicContent(
      id: 'pinyin_finals',
      title: 'Chinese Finals (Vowels)',
      description: 'Master all 35 Chinese finals and vowel combinations',
      color: Colors.lightBlue,
      icon: Icons.speaker_notes,
      sections: [
        // Section 1: Simple Finals
        MandarinContentSection(
          id: 'simple_finals',
          title: 'Simple Finals - Single Vowels',
          content:
              '【The 6 Simple Finals (单韵母 - dān yùn mǔ)】\n\n'
              'a (啊 ā) - open mouth wide, like doctor says "ahhh"\n'
              'o (喔 ō) - lips rounded, jaw slightly closed, like "aw" in "saw"\n'
              'e (鹅 é) - lips slightly spread, tongue mid-central, like "uh" but with tongue back\n'
              'i (衣 yī) - lips spread in smile, like "ee" in "see"\n'
              'u (乌 wū) - lips rounded forward, like "oo" in "food"\n'
              'ü (迂 yū) - say "ee" but round your lips, like French "tu" or German "ü"\n\n'
              '【Critical: The "e" Sound】\n'
              'Chinese "e" is NOT like English "e" in "bed"\n'
              '• It\'s a back vowel, tongue pulled back\n'
              '• Similar to "uh" in "duh" but with slight lip rounding\n'
              '• Practice: 饿 (è) hungry, 鹅 (é) goose, 河 (hé) river\n\n'
              '【The Special "ü" Vowel】\n'
              'After j/q/x and y, "ü" is written as "u" but pronounced as "ü"\n'
              'Examples: 鱼 (yú), 去 (qù), 学 (xué) - all use "ü" sound!',
          vocabulary: [
            'a (啊 ā) - open back vowel',
            'o (喔 ō) - mid back rounded',
            'e (鹅 é) - mid central vowel',
            'i (衣 yī) - high front unrounded',
            'u (乌 wū) - high back rounded',
            'ü (迂 yū) - high front rounded'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '他 (tā)', pinyin: 'tā', english: 'he/him'),
            MandarinExampleItem(
                mandarin: '我 (wǒ)', pinyin: 'wǒ', english: 'I/me'),
            MandarinExampleItem(
                mandarin: '鹅 (é)', pinyin: 'é', english: 'goose'),
            MandarinExampleItem(
                mandarin: '衣服 (yī fu)',
                pinyin: 'yī fu',
                english: 'clothes'),
            MandarinExampleItem(
                mandarin: '五 (wǔ)', pinyin: 'wǔ', english: 'five'),
            MandarinExampleItem(
                mandarin: '鱼 (yú)', pinyin: 'yú', english: 'fish'),
            MandarinExampleItem(
                mandarin: '女 (nǚ)', pinyin: 'nǚ', english: 'female'),
            MandarinExampleItem(
                mandarin: '绿 (lǜ)', pinyin: 'lǜ', english: 'green'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which vowel requires lip rounding while saying "ee"?',
              options: ['i', 'u', 'ü', 'e'],
              correctAnswer: 2,
              explanation:
                  'ü is pronounced by saying "ee" (i) while rounding the lips like "oo" (u).',
            ),
          ],
        ),

        // Section 2: Compound Finals - Diphthongs
        MandarinContentSection(
          id: 'compound_finals',
          title: 'Compound Finals - Diphthongs',
          content:
              '【Compound Finals (复韵母 - fù yùn mǔ)】\n'
              'Two or three vowels gliding together:\n\n'
              '【ai, ei, ao, ou Group】\n'
              'ai (爱 ài) - like "eye" in English, 爱 (ài) love, 白 (bái) white\n'
              'ei (美 měi) - like "ay" in "say", 美 (měi) beautiful, 北 (běi) north\n'
              'ao (好 hǎo) - starts with "a", ends with "o", 好 (hǎo) good, 猫 (māo) cat\n'
              'ou (欧 ōu) - like "oh" in "oh no", 欧 (ōu) Europe, 口 (kǒu) mouth\n\n'
              '【ia, ie, ua, uo, üe Group】\n'
              'ia (家 jiā) - "ya" sound, 家 (jiā) home, 下 (xià) down\n'
              'ie (也 yě) - "ye" sound, 也 (yě) also, 谢 (xiè) thanks\n'
              'ua (花 huā) - "wa" sound, 花 (huā) flower, 话 (huà) speech\n'
              'uo (国 guó) - "wo" sound, 国 (guó) country, 说 (shuō) to speak\n'
              'üe (学 xué) - "yue" sound, 学 (xué) to study, 月 (yuè) moon/month\n\n'
              '【Triple Finals】\n'
              'iao (小 xiǎo) - "yow" sound, 小 (xiǎo) small, 鸟 (niǎo) bird\n'
              'iou/iu (九 jiǔ) - "yo" sound, 九 (jiǔ) nine, 六 (liù) six\n'
              'uai (快 kuài) - "why" sound, 快 (kuài) fast, 外 (wài) outside\n'
              'uei/ui (水 shuǐ) - "way" sound, 水 (shuǐ) water, 对 (duì) correct',
          vocabulary: [
            'ai (爱 ài) - diphthong',
            'ei (美 měi) - diphthong',
            'ao (好 hǎo) - diphthong',
            'ou (欧 ōu) - diphthong',
            'ia (家 jiā) - medial + vowel',
            'ie (也 yě) - medial + vowel',
            'ua (花 huā) - medial + vowel',
            'uo (国 guó) - medial + vowel',
            'üe (学 xué) - medial + vowel',
            'iao (小 xiǎo) - triphthong',
            'iou (九 jiǔ) - triphthong',
            'uai (快 kuài) - triphthong',
            'uei (水 shuǐ) - triphthong'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '爱 (ài)', pinyin: 'ài', english: 'love'),
            MandarinExampleItem(
                mandarin: '北京 (běi jīng)',
                pinyin: 'běi jīng',
                english: 'Beijing'),
            MandarinExampleItem(
                mandarin: '好 (hǎo)', pinyin: 'hǎo', english: 'good'),
            MandarinExampleItem(
                mandarin: '口 (kǒu)', pinyin: 'kǒu', english: 'mouth'),
            MandarinExampleItem(
                mandarin: '家 (jiā)', pinyin: 'jiā', english: 'home/family'),
            MandarinExampleItem(
                mandarin: '也 (yě)', pinyin: 'yě', english: 'also/too'),
            MandarinExampleItem(
                mandarin: '国 (guó)', pinyin: 'guó', english: 'country'),
            MandarinExampleItem(
                mandarin: '学生 (xué shēng)',
                pinyin: 'xué shēng',
                english: 'student'),
            MandarinExampleItem(
                mandarin: '小 (xiǎo)', pinyin: 'xiǎo', english: 'small/little'),
            MandarinExampleItem(
                mandarin: '水 (shuǐ)', pinyin: 'shuǐ', english: 'water'),
            MandarinExampleItem(
                mandarin: '快 (kuài)', pinyin: 'kuài', english: 'fast/quick'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which final is used in 学生 (student)?',
              options: ['ie', 'üe', 'ue', 'ia'],
              correctAnswer: 1,
              explanation:
                  'The final "üe" is used in 学 (xué). After j/q/x, ü is written as u.',
            ),
          ],
        ),

        // Section 3: Nasal Finals - Front Nasal
        MandarinContentSection(
          id: 'front_nasal_finals',
          title: 'Front Nasal Finals - "-n" Endings',
          content:
              '【Front Nasal Finals (前鼻韵母 - qián bí yùn mǔ)】\n'
              'End with "-n" sound (tongue tip touches upper teeth/gum):\n\n'
              '【Simple -n Finals】\n'
              'an (安 ān) - like "ahn", 安 (ān) peace, 饭 (fàn) rice/meal\n'
              'en (恩 ēn) - like "un" in "fun", 人 (rén) person, 很 (hěn) very\n'
              'in (因 yīn) - like "een", 音乐 (yīn yuè) music, 新 (xīn) new\n'
              'un (温 wēn) - like "oon", 春 (chūn) spring, 问 (wèn) to ask\n'
              'ün (晕 yūn) - "ü" + "n", 云 (yún) cloud, 军 (jūn) army\n\n'
              '【Compound -n Finals】\n'
              'ian (天 tiān) - "yen" sound, 天 (tiān) sky/day, 年 (nián) year\n'
              'uan (万 wàn) - "wan" sound, 万 (wàn) ten thousand, 饭 (fàn) meal\n'
              'üan (yuan) (元 yuán) - "ywen" sound, 元 (yuán) yuan/unit, 圆 (yuán) circle\n\n'
              '【Pronunciation Key】\n'
              'For all "-n" finals:\n'
              '• Tongue TIP touches the alveolar ridge (behind upper front teeth)\n'
              '• Air flows through NOSE\n'
              '• Hold the "n" sound at the end\n'
              '• Do NOT lift tongue away too quickly',
          vocabulary: [
            'an (安 ān) - simple nasal',
            'en (恩 ēn) - simple nasal',
            'in (因 yīn) - simple nasal',
            'un (温 wēn) - simple nasal',
            'ün (晕 yūn) - simple nasal',
            'ian (天 tiān) - compound nasal',
            'uan (万 wàn) - compound nasal',
            'üan (元 yuán) - compound nasal'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '饭 (fàn)', pinyin: 'fàn', english: 'rice/meal'),
            MandarinExampleItem(
                mandarin: '人 (rén)', pinyin: 'rén', english: 'person/people'),
            MandarinExampleItem(
                mandarin: '很 (hěn)', pinyin: 'hěn', english: 'very'),
            MandarinExampleItem(
                mandarin: '音乐 (yīn yuè)',
                pinyin: 'yīn yuè',
                english: 'music'),
            MandarinExampleItem(
                mandarin: '春天 (chūn tiān)',
                pinyin: 'chūn tiān',
                english: 'spring'),
            MandarinExampleItem(
                mandarin: '云 (yún)', pinyin: 'yún', english: 'cloud'),
            MandarinExampleItem(
                mandarin: '天气 (tiān qì)',
                pinyin: 'tiān qì',
                english: 'weather'),
            MandarinExampleItem(
                mandarin: '晚上 (wǎn shang)',
                pinyin: 'wǎn shang',
                english: 'evening'),
          ],
        ),

        // Section 4: Nasal Finals - Back Nasal
        MandarinContentSection(
          id: 'back_nasal_finals',
          title: 'Back Nasal Finals - "-ng" Endings',
          content:
              '【Back Nasal Finals (后鼻韵母 - hòu bí yùn mǔ)】\n'
              'End with "-ng" sound (back of tongue touches soft palate):\n\n'
              '【Simple -ng Finals】\n'
              'ang (昂 áng) - like "ahng", 忙 (máng) busy, 房 (fáng) room\n'
              'eng (鞥 ēng) - like "ung" in "sung", 风 (fēng) wind, 灯 (dēng) lamp\n'
              'ing (英 yīng) - like "ing" in "sing", 听 (tīng) to listen, 明 (míng) bright\n'
              'ong (轰 hōng) - "oong" sound, 东 (dōng) east, 中 (zhōng) middle\n\n'
              '【Compound -ng Finals】\n'
              'iang (央 yāng) - "yang" sound, 香 (xiāng) fragrant, 亮 (liàng) bright\n'
              'iong (雍 yōng) - "yoong" sound, 熊 (xióng) bear, 穷 (qióng) poor\n'
              'uang (汪 wāng) - "wang" sound, 黄 (huáng) yellow, 光 (guāng) light\n'
              'ueng (翁 wēng) - rare final\n\n'
              '【Critical Difference: -n vs -ng】\n'
              'This is one of the HARDEST distinctions for learners!\n\n'
              '-n endings:\n'
              '• Tongue TIP at front (alveolar ridge)\n'
              '• Like "n" in "pen"\n'
              '• Examples: 天 (tiān), 人 (rén), 很 (hěn)\n\n'
              '-ng endings:\n'
              '• BACK of tongue at soft palate\n'
              '• Like "ng" in "sing" (NOT "n" + "g"!)\n'
              '• Examples: 听 (tīng), 明 (míng), 东 (dōng)\n\n'
              '【Practice Minimal Pairs】\n'
              'an vs ang: 班 (bān) class vs 帮 (bāng) help\n'
              'in vs ing: 金 (jīn) gold vs 京 (jīng) capital\n'
              'en vs eng: 分 (fēn) minute vs 风 (fēng) wind',
          vocabulary: [
            'ang (昂 áng) - back nasal',
            'eng (鞥 ēng) - back nasal',
            'ing (英 yīng) - back nasal',
            'ong (轰 hōng) - back nasal',
            'iang (央 yāng) - compound back nasal',
            'iong (雍 yōng) - compound back nasal',
            'uang (汪 wāng) - compound back nasal'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '忙 (máng)', pinyin: 'máng', english: 'busy'),
            MandarinExampleItem(
                mandarin: '风 (fēng)', pinyin: 'fēng', english: 'wind'),
            MandarinExampleItem(
                mandarin: '听 (tīng)', pinyin: 'tīng', english: 'to listen'),
            MandarinExampleItem(
                mandarin: '明天 (míng tiān)',
                pinyin: 'míng tiān',
                english: 'tomorrow'),
            MandarinExampleItem(
                mandarin: '东西 (dōng xī)',
                pinyin: 'dōng xī',
                english: 'thing/stuff'),
            MandarinExampleItem(
                mandarin: '中国 (zhōng guó)',
                pinyin: 'zhōng guó',
                english: 'China'),
            MandarinExampleItem(
                mandarin: '香港 (xiāng gǎng)',
                pinyin: 'xiāng gǎng',
                english: 'Hong Kong'),
            MandarinExampleItem(
                mandarin: '黄色 (huáng sè)',
                pinyin: 'huáng sè',
                english: 'yellow color'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is the main difference between -n and -ng finals?',
              options: [
                'Volume of sound',
                'Tongue position (front vs back)',
                'Lip rounding',
                'Tone used'
              ],
              correctAnswer: 1,
              explanation:
                  '-n uses the tongue tip at the front (alveolar), while -ng uses the back of the tongue at the soft palate.',
            ),
          ],
        ),

        // Section 5: Special Finals
        MandarinContentSection(
          id: 'special_finals',
          title: 'Special Finals - er, i variants',
          content:
              '【Special Final: er (儿化音 - ér huà yīn)】\n'
              'er (儿 ér) - retroflex vowel, unique to Mandarin\n\n'
              'Pronunciation:\n'
              '• Start with "e" sound (tongue mid-central)\n'
              '• Curl tongue tip backward (retroflex)\n'
              '• Do NOT pronounce as two syllables!\n\n'
              'Common in Beijing dialect:\n'
              '• 儿子 (ér zi) son\n'
              '• 这儿 (zhèr) here\n'
              '• 那儿 (nàr) there\n'
              '• 哪儿 (nǎr) where\n'
              '• 一点儿 (yì diǎnr) a little bit\n\n'
              '【Special: i Variants】\n'
              'The letter "i" represents DIFFERENT sounds depending on the initial:\n\n'
              '1. Standard "i" (衣 yī) - after most initials\n'
              '   Like "ee" in "see": 米 (mǐ), 你 (nǐ), 机 (jī)\n\n'
              '2. Apical vowel after zh/ch/sh/r (知 zhī)\n'
              '   Tongue in retroflex position, no "ee" sound\n'
              '   Practice: 吃 (chī), 是 (shì), 日 (rì)\n\n'
              '3. Apical vowel after z/c/s (资 zī)\n'
              '   Tongue at teeth, buzzing sound\n'
              '   Practice: 字 (zì), 词 (cí), 四 (sì)\n\n'
              '【Important Note】\n'
              'When you see "zhi, chi, shi, ri, zi, ci, si" - the "i" is NOT pronounced like "ee"!\n'
              'It\'s just a placeholder. The sound is actually the consonant held longer.',
          vocabulary: [
            'er (儿 ér) - retroflex final',
            'i after most (衣 yī) - standard i',
            'i after zh/ch/sh/r - apical vowel',
            'i after z/c/s - dental apical'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '儿子 (ér zi)',
                pinyin: 'ér zi',
                english: 'son'),
            MandarinExampleItem(
                mandarin: '这儿 (zhèr)', pinyin: 'zhèr', english: 'here'),
            MandarinExampleItem(
                mandarin: '一点儿 (yì diǎnr)',
                pinyin: 'yì diǎnr',
                english: 'a little bit'),
            MandarinExampleItem(
                mandarin: '知道 (zhī dào)',
                pinyin: 'zhī dào',
                english: 'to know'),
            MandarinExampleItem(
                mandarin: '吃饭 (chī fàn)',
                pinyin: 'chī fàn',
                english: 'to eat'),
            MandarinExampleItem(
                mandarin: '字 (zì)', pinyin: 'zì', english: 'character/word'),
            MandarinExampleItem(
                mandarin: '四 (sì)', pinyin: 'sì', english: 'four'),
          ],
        ),

        // Section 6: Finals Summary
        MandarinContentSection(
          id: 'finals_summary',
          title: 'Finals Summary & Complete Chart',
          content:
              '【All 35+ Finals Organized】\n\n'
              '1. Simple Finals (6): a, o, e, i, u, ü\n\n'
              '2. Compound Finals (13):\n'
              '   - ai, ei, ao, ou\n'
              '   - ia, ie, ua, uo, üe\n'
              '   - iao, iou(iu), uai, uei(ui)\n\n'
              '3. Front Nasal Finals -n (8):\n'
              '   - an, en, in, un, ün\n'
              '   - ian, uan, üan(yuan)\n\n'
              '4. Back Nasal Finals -ng (8):\n'
              '   - ang, eng, ing, ong\n'
              '   - iang, iong, uang, ueng\n\n'
              '5. Special Final: er\n\n'
              '【Finals Distribution Rules】\n'
              '• After j/q/x/y: ONLY i, ü (and compounds)\n'
              '• After zh/ch/sh/r: NEVER ü\n'
              '• After z/c/s: NEVER ü\n'
              '• i/u/ü can be initials when standalone: yi, wu, yu\n\n'
              '【Spelling Rules】\n'
              '1. ü after j/q/x/y → written as "u": 去 (qu), 鱼 (yu)\n'
              '2. iou → iu when spelled: 六 (liu not liou)\n'
              '3. uei → ui when spelled: 水 (shui not shuei)\n'
              '4. uen → un when spelled: 春 (chun not chuen)\n\n'
              '【Most Difficult Finals】\n'
              '1. ü (no English equivalent)\n'
              '2. -n vs -ng distinction\n'
              '3. e (back central vowel)\n'
              '4. er (retroflex)\n'
              '5. üe combinations\n\n'
              '【Study Strategy】\n'
              'Week 1: Master simple finals (a, o, e, i, u, ü)\n'
              'Week 2: Learn compound finals (ai, ei, ao, ou, ia, ie, ua, uo, üe)\n'
              'Week 3: Practice front nasals (an, en, in, un, ün, ian, uan, üan)\n'
              'Week 4: Master back nasals (ang, eng, ing, ong, iang, iong, uang)\n'
              'Week 5: Polish special finals and combinations',
          vocabulary: [
            '韵母 (yùn mǔ - final/rhyme)',
            '单韵母 (dān yùn mǔ - simple final)',
            '复韵母 (fù yùn mǔ - compound final)',
            '鼻韵母 (bí yùn mǔ - nasal final)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '拼音系统 (pīn yīn xì tǒng)',
                pinyin: 'pīn yīn xì tǒng',
                english: 'pinyin system'),
            MandarinExampleItem(
                mandarin: '韵母表 (yùn mǔ biǎo)',
                pinyin: 'yùn mǔ biǎo',
                english: 'finals chart'),
          ],
        ),
      ],
    ),

    // PART 3: TONE MARKS PRACTICE
    MandarinTopicContent(
      id: 'tone_marks_practice',
      title: 'Tone Marks Practice',
      description: 'Mastering the four tones and tone mark placement',
      color: Colors.pink,
      icon: Icons.multiline_chart,
      sections: [
        // Section 1: Tone Overview
        MandarinContentSection(
          id: 'tone_overview',
          title: 'Understanding the Four Tones',
          content:
              '【The 4 Tones + Neutral Tone (四声 - sì shēng)】\n\n'
              '**First Tone (第一声 - dì yī shēng) ¯ (mā 妈)**\n'
              'Description: High and flat, maintain steady pitch\n'
              'Pitch level: 55 (stays at 5 throughout)\n'
              'Voice quality: Clear, sustained, no wavering\n'
              'Like: Singing a sustained high note\n'
              'Examples: 妈 (mā) mother, 高 (gāo) tall, 天 (tiān) sky\n\n'
              '**Second Tone (第二声 - dì èr shēng) ´ (má 麻)**\n'
              'Description: Rising, like asking a question\n'
              'Pitch level: 35 (mid to high)\n'
              'Voice quality: Rising inflection, upward movement\n'
              'Like: English "What?" with rising intonation\n'
              'Examples: 麻 (má) hemp, 来 (lái) come, 人 (rén) person\n\n'
              '**Third Tone (第三声 - dì sān shēng) ˇ (mǎ 马)**\n'
              'Description: Falling-rising, dips low then rises\n'
              'Pitch level: 214 (mid → low → mid-high)\n'
              'Voice quality: Dip down, then bounce up\n'
              'Like: Saying "Oh!" when disappointed, then hopeful\n'
              'Examples: 马 (mǎ) horse, 好 (hǎo) good, 我 (wǒ) I/me\n'
              '**Important**: In normal speech, 3rd tone before another syllable often becomes "half-third" (just the low part)\n\n'
              '**Fourth Tone (第四声 - dì sì shēng) ` (mà 骂)**\n'
              'Description: Sharp falling, quick and emphatic\n'
              'Pitch level: 51 (high to low)\n'
              'Voice quality: Strong, decisive drop\n'
              'Like: Commanding "No!" or "Stop!"\n'
              'Examples: 骂 (mà) scold, 是 (shì) is, 去 (qù) go\n\n'
              '**Neutral Tone (轻声 - qīng shēng) (ma 吗)**\n'
              'Description: Light, unstressed, no tone mark\n'
              'Pitch level: Depends on previous tone\n'
              'Voice quality: Short, weak, reduced\n'
              'Examples: 吗 (ma) question particle, 的 (de) possessive, 们 (men) plural suffix',
          vocabulary: [
            '第一声 (dì yī shēng) - 1st tone, high flat',
            '第二声 (dì èr shēng) - 2nd tone, rising',
            '第三声 (dì sān shēng) - 3rd tone, dipping',
            '第四声 (dì sì shēng) - 4th tone, falling',
            '轻声 (qīng shēng) - neutral tone'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '妈 (mā)',
                pinyin: 'mā - 1st tone (55)',
                english: 'mother'),
            MandarinExampleItem(
                mandarin: '麻 (má)',
                pinyin: 'má - 2nd tone (35)',
                english: 'hemp/numb'),
            MandarinExampleItem(
                mandarin: '马 (mǎ)',
                pinyin: 'mǎ - 3rd tone (214)',
                english: 'horse'),
            MandarinExampleItem(
                mandarin: '骂 (mà)',
                pinyin: 'mà - 4th tone (51)',
                english: 'to scold'),
            MandarinExampleItem(
                mandarin: '吗 (ma)',
                pinyin: 'ma - neutral tone',
                english: 'question particle'),
            MandarinExampleItem(
                mandarin: '妈妈买麻马吗？',
                pinyin: 'Mā ma mǎi má mǎ ma?',
                english: 'Does mother buy the hemp horse?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which tone rises from low to high pitch?',
              options: [
                'First tone (flat)',
                'Second tone (rising)',
                'Third tone (dipping)',
                'Fourth tone (falling)'
              ],
              correctAnswer: 1,
              explanation:
                  'The second tone rises from middle pitch (3) to high pitch (5), like asking "What?"',
            ),
            MandarinPracticeItem(
              question: 'Which tone has the most dramatic pitch change?',
              options: [
                'First tone',
                'Second tone',
                'Third tone',
                'Fourth tone'
              ],
              correctAnswer: 2,
              explanation:
                  'Third tone has the most dramatic change: it falls from mid (2) to low (1) then rises to mid-high (4).',
            ),
          ],
        ),

        // Section 2: Tone Pairs
        MandarinContentSection(
          id: 'tone_pairs',
          title: 'Tone Pair Combinations',
          content:
              '【Two-Syllable Tone Combinations】\n'
              'Practice all 16 possible tone combinations (4×4):\n\n'
              '**1st + 1st (55+55)**: 妈妈 (mā ma) mom, 天天 (tiān tiān) everyday\n'
              '**1st + 2nd (55+35)**: 中国 (zhōng guó) China, 听说 (tīng shuō) hear say\n'
              '**1st + 3rd (55+214)**: 今晚 (jīn wǎn) tonight, 飞机 (fēi jī) airplane\n'
              '**1st + 4th (55+51)**: 工作 (gōng zuò) work, 开始 (kāi shǐ) start\n\n'
              '**2nd + 1st (35+55)**: 学生 (xué shēng) student, 难看 (nán kàn) ugly\n'
              '**2nd + 2nd (35+35)**: 人民 (rén mín) people, 同学 (tóng xué) classmate\n'
              '**2nd + 3rd (35+214)**: 明白 (míng bai) understand, 还有 (hái yǒu) still have\n'
              '**2nd + 4th (35+51)**: 完成 (wán chéng) complete, 别说 (bié shuō) don\'t say\n\n'
              '**3rd + 1st (214+55)**: 老师 (lǎo shī) teacher, 买书 (mǎi shū) buy book\n'
              '**3rd + 2nd (214+35)**: 美国 (měi guó) America, 小孩 (xiǎo hái) child\n'
              '**3rd + 3rd (214+214)**: 你好 (nǐ hǎo) hello → changes to 2nd+3rd!\n'
              '**3rd + 4th (214+51)**: 手机 (shǒu jī) mobile phone, 网上 (wǎng shàng) online\n\n'
              '**4th + 1st (51+55)**: 去医院 (qù yī yuàn) go hospital, 是天 (shì tiān)\n'
              '**4th + 2nd (51+35)**: 上学 (shàng xué) go to school, 电话 (diàn huà) phone\n'
              '**4th + 3rd (51+214)**: 汉语 (hàn yǔ) Chinese language, 再见 (zài jiàn) goodbye\n'
              '**4th + 4th (51+51)**: 现在 (xiàn zài) now, 但是 (dàn shì) but\n\n'
              '【Special Rule: Third Tone Changes】\n'
              'When two 3rd tones meet, the FIRST becomes 2nd tone:\n'
              '• 你好 (nǐ hǎo) → pronounced like "ní hǎo" (2nd + 3rd)\n'
              '• 很好 (hěn hǎo) → pronounced like "hén hǎo" (2nd + 3rd)\n'
              '• 老虎 (lǎo hǔ) → pronounced like "láo hǔ" (2nd + 3rd)\n\n'
              'This is called "tone sandhi" (变调 - biàn diào)',
          vocabulary: [
            '声调组合 (shēng diào zǔ hé - tone combinations)',
            '变调 (biàn diào - tone sandhi/tone change)',
            '练习 (liàn xí - practice)',
            '双音节 (shuāng yīn jié - two syllables)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '老师 (lǎo shī)',
                pinyin: '3rd + 1st tone',
                english: 'teacher'),
            MandarinExampleItem(
                mandarin: '学生 (xué shēng)',
                pinyin: '2nd + 1st tone',
                english: 'student'),
            MandarinExampleItem(
                mandarin: '中国 (zhōng guó)',
                pinyin: '1st + 2nd tone',
                english: 'China'),
            MandarinExampleItem(
                mandarin: '现在 (xiàn zài)',
                pinyin: '4th + 4th tone',
                english: 'now'),
            MandarinExampleItem(
                mandarin: '你好 (nǐ hǎo)',
                pinyin: '3rd + 3rd → 2nd + 3rd',
                english: 'hello'),
            MandarinExampleItem(
                mandarin: '美国 (měi guó)',
                pinyin: '3rd + 2nd tone',
                english: 'America/USA'),
            MandarinExampleItem(
                mandarin: '明天 (míng tiān)',
                pinyin: '2nd + 1st tone',
                english: 'tomorrow'),
            MandarinExampleItem(
                mandarin: '谢谢 (xiè xie)',
                pinyin: '4th + neutral tone',
                english: 'thank you'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What happens when two 3rd tones appear together?',
              options: [
                'Both stay 3rd tone',
                'First becomes 2nd tone',
                'Second becomes 2nd tone',
                'Both become 2nd tone'
              ],
              correctAnswer: 1,
              explanation:
                  'When two 3rd tones meet, the FIRST changes to 2nd tone. Example: 你好 (nǐ hǎo) → ní hǎo',
            ),
          ],
        ),

        // Section 3: Tone Mark Placement Rules
        MandarinContentSection(
          id: 'tone_mark_placement',
          title: 'Tone Mark Placement Rules',
          content:
              '【Where to Put the Tone Mark? (标调规则 - biāo diào guī zé)】\n\n'
              'Tone marks ALWAYS go on vowels, but which vowel when there are multiple?\n\n'
              '**Rule: "a and o head the queue, i and u are in the back"**\n'
              'Priority order: a > o > e > i > u > ü\n\n'
              '**Detailed Rules:**\n\n'
              '1. If "a" or "o" present → mark goes on a or o\n'
              '   • hǎo (好) - mark on "a"\n'
              '   • zǒu (走) - mark on "o"\n'
              '   • bāo (包) - mark on "a"\n\n'
              '2. If "a/o" absent, but "e" present → mark on "e"\n'
              '   • hěn (很) - mark on "e"\n'
              '   • wèi (位) - mark on "e"\n\n'
              '3. If "a/o/e" absent, mark on last vowel\n'
              '   • jiǔ (九) - mark on "u" (last)\n'
              '   • liù (六) - mark on "u" (last)\n'
              '   • xiū (休) - mark on "u" (last)\n\n'
              '4. Exception: When "i" and "u" together, mark the SECOND one\n'
              '   • guī (归) - "u" comes after "i", mark "i"\n'
              '   • huī (灰) - "i" comes after "u", mark "i"\n'
              '   • Rule: Mark whichever vowel comes LAST\n\n'
              '5. Special case: "ü" always gets the mark when it appears\n'
              '   • nǚ (女) - mark on "ü"\n'
              '   • lǜ (绿) - mark on "ü"\n'
              '   • Remember: After j/q/x/y, ü is written as "u" but still gets the mark\n\n'
              '【Memory Trick】\n'
              '"a and o are the bosses, they get priority\n'
              'e is the middle manager\n'
              'When i and u fight, the last one wins\n'
              'ü is special and always gets marked"\n\n'
              '【Common Mistakes】\n'
              '❌ haǒ (wrong - mark on wrong vowel)\n'
              '✅ hǎo (correct - mark on "a")\n\n'
              '❌ guǐ (wrong - mark on wrong vowel)\n'
              '✅ guì (correct - mark on last vowel "i")',
          vocabulary: [
            '标调 (biāo diào - mark tone)',
            '规则 (guī zé - rule)',
            '元音 (yuán yīn - vowel)',
            '声调符号 (shēng diào fú hào - tone mark)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '好 (hǎo)',
                pinyin: 'mark on "a"',
                english: 'good'),
            MandarinExampleItem(
                mandarin: '走 (zǒu)',
                pinyin: 'mark on "o"',
                english: 'walk/leave'),
            MandarinExampleItem(
                mandarin: '很 (hěn)',
                pinyin: 'mark on "e"',
                english: 'very'),
            MandarinExampleItem(
                mandarin: '九 (jiǔ)',
                pinyin: 'mark on "u" (last)',
                english: 'nine'),
            MandarinExampleItem(
                mandarin: '回 (huí)',
                pinyin: 'mark on "i" (last)',
                english: 'return'),
            MandarinExampleItem(
                mandarin: '女 (nǚ)',
                pinyin: 'mark on "ü"',
                english: 'female'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Where should the tone mark go in "bao"?',
              options: ['On "b"', 'On "a"', 'On "o"', 'Either "a" or "o"'],
              correctAnswer: 1,
              explanation:
                  'The tone mark goes on "a" because "a" has priority over "o" in the sequence a > o > e > i > u > ü.',
            ),
            MandarinPracticeItem(
              question: 'In "liu", where does the tone mark go?',
              options: [
                'On "l"',
                'On "i"',
                'On "u"',
                'On both "i" and "u"'
              ],
              correctAnswer: 2,
              explanation:
                  'When "i" and "u" appear together, the tone mark goes on whichever comes LAST. In "liu", "u" is last, so: liù.',
            ),
          ],
        ),

        // Section 4: Tone Change Rules
        MandarinContentSection(
          id: 'tone_change_rules',
          title: 'Tone Change Rules (Tone Sandhi)',
          content:
              '【Tone Sandhi (变调 - biàn diào)】\n'
              'Chinese tones sometimes change based on surrounding tones:\n\n'
              '**Rule 1: Third Tone Before Third Tone → Second Tone**\n'
              'When 3rd + 3rd tones meet, first becomes 2nd:\n'
              '• 你好 (nǐ hǎo) → ní hǎo (2nd + 3rd)\n'
              '• 很好 (hěn hǎo) → hén hǎo (2nd + 3rd)\n'
              '• 老虎 (lǎo hǔ) → láo hǔ (2nd + 3rd)\n'
              '• 美好 (měi hǎo) → méi hǎo (2nd + 3rd)\n'
              '• 小姐 (xiǎo jiě) → xiáo jiě (2nd + 3rd)\n\n'
              '**Rule 2: Third Tone Before Other Tones → Half-Third**\n'
              'Before 1st, 2nd, or 4th tone, 3rd tone becomes "half-third" (just low, no rise):\n'
              '• 我是 (wǒ shì) - "wǒ" stays low, doesn\'t rise\n'
              '• 老师 (lǎo shī) - "lǎo" just dips, doesn\'t rise\n'
              '• 你来 (nǐ lái) - "nǐ" stays low\n\n'
              '**Rule 3: 不 (bù) Tone Changes**\n'
              'bù (不) normally 4th tone, but changes:\n\n'
              '• Before 4th tone → becomes 2nd tone:\n'
              '  不是 (bú shì) - NOT bù shì\n'
              '  不对 (bú duì) - NOT bù duì\n'
              '  不去 (bú qù) - NOT bù qù\n\n'
              '• Before 1st/2nd/3rd tones → stays 4th tone:\n'
              '  不吃 (bù chī) - stays 4th\n'
              '  不来 (bù lái) - stays 4th\n'
              '  不好 (bù hǎo) - stays 4th\n\n'
              '**Rule 4: 一 (yī) Tone Changes**\n'
              'yī (一) normally 1st tone, but changes:\n\n'
              '• Before 4th tone → becomes 2nd tone:\n'
              '  一个 (yí ge) - NOT yī ge\n'
              '  一样 (yí yàng) - NOT yī yàng\n'
              '  一定 (yí dìng) - NOT yī dìng\n\n'
              '• Before 1st/2nd/3rd tones → becomes 4th tone:\n'
              '  一天 (yì tiān) - NOT yī tiān\n'
              '  一年 (yì nián) - NOT yī nián\n'
              '  一起 (yì qǐ) - NOT yī qǐ\n\n'
              '• As standalone number → stays 1st tone:\n'
              '  一、二、三 (yī, èr, sān)\n\n'
              '**Rule 5: Neutral Tone (轻声)**\n'
              'Some syllables lose their tone and become neutral:\n'
              '• 的 (de) - possessive particle\n'
              '• 了 (le) - aspect particle\n'
              '• 吗 (ma) - question particle\n'
              '• 们 (men) - plural suffix\n'
              '• Second syllable in some words: 妈妈 (mā ma), 爸爸 (bà ba)\n\n'
              '【Why Tone Changes Matter】\n'
              'Native speakers do these automatically, but learners must practice!\n'
              'Wrong tones = wrong meaning or confusion:\n'
              '• 买 (mǎi) buy vs 卖 (mài) sell\n'
              '• 妈 (mā) mother vs 马 (mǎ) horse vs 骂 (mà) scold',
          vocabulary: [
            '变调 (biàn diào - tone sandhi)',
            '半三声 (bàn sān shēng - half third tone)',
            '轻声 (qīng shēng - neutral tone)',
            '连读 (lián dú - connected speech)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '你好 (nǐ hǎo)',
                pinyin: 'actually: ní hǎo',
                english: 'hello'),
            MandarinExampleItem(
                mandarin: '不是 (bù shì)',
                pinyin: 'actually: bú shì',
                english: 'is not'),
            MandarinExampleItem(
                mandarin: '一个 (yī ge)',
                pinyin: 'actually: yí ge',
                english: 'one [measure word]'),
            MandarinExampleItem(
                mandarin: '老师 (lǎo shī)',
                pinyin: 'lǎo = half-third',
                english: 'teacher'),
            MandarinExampleItem(
                mandarin: '很好 (hěn hǎo)',
                pinyin: 'actually: hén hǎo',
                english: 'very good'),
            MandarinExampleItem(
                mandarin: '不对 (bù duì)',
                pinyin: 'actually: bú duì',
                english: 'incorrect'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How is 你好 (nǐ hǎo) actually pronounced?',
              options: ['nǐ hǎo', 'ní hǎo', 'nì hǎo', 'ni hao'],
              correctAnswer: 1,
              explanation:
                  'When two 3rd tones meet, the first changes to 2nd tone: nǐ hǎo → ní hǎo',
            ),
            MandarinPracticeItem(
              question: 'What tone is 不 (bù) before a 4th tone?',
              options: ['1st tone', '2nd tone', '3rd tone', '4th tone'],
              correctAnswer: 1,
              explanation:
                  '不 changes to 2nd tone (bú) before 4th tone words. Example: 不是 (bú shì)',
            ),
          ],
        ),

        // Section 5: Tone Practice Exercises
        MandarinContentSection(
          id: 'tone_practice_exercises',
          title: 'Tone Practice - Common Words',
          content:
              '【Practice by Tone Group】\n\n'
              '**All 1st Tone Words:**\n'
              '妈妈 (mā ma), 天天 (tiān tiān), 高高 (gāo gāo), 飞机 (fēi jī), 家家 (jiā jiā)\n\n'
              '**All 2nd Tone Words:**\n'
              '人民 (rén mín), 同学 (tóng xué), 麻烦 (má fan), 银行 (yín háng), 学习 (xué xí)\n\n'
              '**All 3rd Tone Words (with tone changes!):**\n'
              '你好 (nǐ hǎo → ní hǎo), 很好 (hěn hǎo → hén hǎo), 老虎 (lǎo hǔ → láo hǔ), 美好 (měi hǎo → méi hǎo)\n\n'
              '**All 4th Tone Words:**\n'
              '现在 (xiàn zài), 再见 (zài jiàn), 但是 (dàn shì), 后面 (hòu miàn), 认识 (rèn shi)\n\n'
              '【Tone Minimal Pairs - CRUCIAL for pronunciation!】\n'
              'These words differ ONLY in tone:\n\n'
              '妈 (mā) mother, 麻 (má) hemp, 马 (mǎ) horse, 骂 (mà) scold\n'
              '师 (shī) teacher, 十 (shí) ten, 使 (shǐ) use, 是 (shì) is\n'
              '汤 (tāng) soup, 糖 (táng) sugar, 躺 (tǎng) lie down, 烫 (tàng) hot\n'
              '开 (kāi) open, 咳 (ké) cough, 可 (kě) can, 盖 (kài) cover\n'
              '飞 (fēi) fly, 肥 (féi) fat, 匪 (fěi) bandit, 费 (fèi) cost\n\n'
              '【Tongue Twisters for Tone Practice】\n\n'
              '1. 四是四，十是十\n'
              '   (Sì shì sì, shí shì shí)\n'
              '   Four is four, ten is ten\n\n'
              '2. 妈妈骑马，马慢，妈妈骂马\n'
              '   (Mā ma qí mǎ, mǎ màn, mā ma mà mǎ)\n'
              '   Mother rides horse, horse slow, mother scolds horse\n\n'
              '3. 买梅没买煤\n'
              '   (Mǎi méi méi mǎi méi)\n'
              '   Bought plums didn\'t buy coal\n\n'
              '【Daily Practice Routine】\n'
              'Day 1: Focus on single-syllable words, master each tone\n'
              'Day 2: Practice tone pairs (all 16 combinations)\n'
              'Day 3: Work on tone changes (3rd+3rd, 不, 一)\n'
              'Day 4: Practice minimal pairs (same pinyin, different tones)\n'
              'Day 5: Real sentences with mixed tones\n'
              'Day 6-7: Tongue twisters and complex phrases',
          vocabulary: [
            '声调练习 (shēng diào liàn xí - tone practice)',
            '绕口令 (rào kǒu lìng - tongue twister)',
            '最小对立对 (zuì xiǎo duì lì duì - minimal pair)',
            '区别 (qū bié - distinguish)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '他很好。(Tā hěn hǎo.)',
                pinyin: 'Tā hén hǎo. (with tone change)',
                english: 'He is very good.'),
            MandarinExampleItem(
                mandarin: '我不去。(Wǒ bù qù.)',
                pinyin: 'Wǒ bú qù. (with tone change)',
                english: 'I\'m not going.'),
            MandarinExampleItem(
                mandarin: '一个人 (yī ge rén)',
                pinyin: 'yí ge rén (with tone change)',
                english: 'one person'),
            MandarinExampleItem(
                mandarin: '老师好。(Lǎo shī hǎo.)',
                pinyin: 'with half-third tone',
                english: 'Hello, teacher.'),
            MandarinExampleItem(
                mandarin: '四十四 (sì shí sì)',
                pinyin: 'practice 4th-2nd-4th',
                english: 'forty-four'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which word means "horse"?',
              options: ['mā (妈)', 'má (麻)', 'mǎ (马)', 'mà (骂)'],
              correctAnswer: 2,
              explanation: 'mǎ (3rd tone) means "horse". Note: mā=mother, má=hemp, mà=scold',
            ),
          ],
        ),

        // Section 6: Advanced Tone Concepts
        MandarinContentSection(
          id: 'advanced_tone_concepts',
          title: 'Advanced Tone Concepts',
          content:
              '【Tone Contour vs Tone Category】\n\n'
              '**Tone Category**: The abstract tone number (1st, 2nd, 3rd, 4th)\n'
              '**Tone Contour**: The actual pitch pattern in speech\n\n'
              'The 3rd tone is a perfect example:\n'
              '• Full 3rd tone (214): Only at end of phrase or before pause\n'
              '• Half 3rd tone (21): Before other tones (most common)\n'
              '• Changed 3rd → 2nd (35): Before another 3rd tone\n\n'
              'Example: 我很好 (wǒ hěn hǎo)\n'
              '• 我 (wǒ): half-3rd (21)\n'
              '• 很 (hěn): changed to 2nd (35) because next is 3rd\n'
              '• 好 (hǎo): full 3rd (214) at the end\n\n'
              '【Regional Tone Variations】\n\n'
              '**Standard Mandarin (Beijing-based)**:\n'
              '• Strong retroflex (zh/ch/sh/r)\n'
              '• Clear erhua (儿化音)\n'
              '• Many neutral tones\n\n'
              '**Southern Mandarin**:\n'
              '• Less retroflex distinction\n'
              '• Fewer neutral tones\n'
              '• Influence from southern dialects\n\n'
              '**Taiwan Mandarin**:\n'
              '• Different neutral tone patterns\n'
              '• Some vocabulary differences\n'
              '• Slight pronunciation variations\n\n'
              '【Tone and Emotion】\n\n'
              'Tones can carry emotional meaning beyond lexical meaning:\n\n'
              '• Exaggerated tone: Emphasis or emotion\n'
              '  好 (hǎo) said with extra dip = "VERY good!"\n\n'
              '• Flattened tone: Boredom or dismissiveness\n'
              '  好 (hǎo) said flat = "Yeah, sure, whatever"\n\n'
              '• Extended tone: Hesitation or thinking\n'
              '  那个... (nèi ge...) = "umm..." / "well..."\n\n'
              '【Common Learner Mistakes】\n\n'
              '1. **Monotone speech**: Speaking without clear pitch changes\n'
              '   ❌ Everything at same pitch\n'
              '   ✅ Clear, distinct tone patterns\n\n'
              '2. **Over-exaggeration**: Making tones too dramatic\n'
              '   ❌ Singing each syllable separately\n'
              '   ✅ Natural flow with clear distinctions\n\n'
              '3. **Forgetting tone changes**: Not applying sandhi rules\n'
              '   ❌ nǐ hǎo (both full 3rd)\n'
              '   ✅ ní hǎo (1st becomes 2nd)\n\n'
              '4. **Wrong tone in compounds**: Each syllable has a tone!\n'
              '   ❌ Putting tone only on last syllable\n'
              '   ✅ Each syllable gets its tone mark\n\n'
              '【Tone Learning Strategies】\n\n'
              '1. **Shadow listening**: Listen and repeat immediately\n'
              '2. **Record yourself**: Compare with native speakers\n'
              '3. **Use tone pairs**: Practice all combinations\n'
              '4. **Minimal pair drilling**: Distinguish similar sounds\n'
              '5. **Sentence intonation**: Natural flow in context\n'
              '6. **Daily practice**: 15 minutes focused on tones\n\n'
              '【Technology Tools】\n'
              '• Tone analysis apps: Visual feedback on your pitch\n'
              '• Pronunciation apps: HelloChinese, ChineseSkill\n'
              '• Audio resources: Forvo for native pronunciation\n'
              '• Video learning: YouTube channels with tone focus\n\n'
              '【The Ultimate Goal】\n'
              'Tones should become AUTOMATIC, not conscious!\n'
              'Just like English speakers don\'t think about stress patterns,\n'
              'Chinese speakers don\'t consciously think about tones.\n'
              'With practice, your brain will internalize the patterns!',
          vocabulary: [
            '语调 (yǔ diào - intonation)',
            '重音 (zhòng yīn - stress)',
            '语流 (yǔ liú - speech flow)',
            '自然 (zì rán - natural)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '真的吗？(Zhēn de ma?)',
                pinyin: 'rising intonation for questions',
                english: 'Really?'),
            MandarinExampleItem(
                mandarin: '太好了！(Tài hǎo le!)',
                pinyin: 'enthusiastic tone',
                english: 'That\'s great!'),
            MandarinExampleItem(
                mandarin: '我也不知道...(Wǒ yě bù zhī dào...)',
                pinyin: 'trailing off, uncertain',
                english: 'I don\'t know either...'),
          ],
        ),
      ],
    ),
  ];
}

 // Lesson 5 Topics - Chinese Numbers (Enhanced)
static List<MandarinTopicContent> getLesson5Topics() {
  return [
    MandarinTopicContent(
      id: 'numbers_reading_writing',
      title: 'Chinese Numbers Reading & Writing',
      description: 'Master reading and writing Chinese numbers',
      color: Colors.orange,
      icon: Icons.format_list_numbered,
      sections: [
        MandarinContentSection(
          id: 'numbers_characters',
          title: 'Number Characters',
          content:
              'Learn to write number characters: 一 (yī) 1, 二 (èr) 2, 三 (sān) 3, 四 (sì) 4, 五 (wǔ) 5, 六 (liù) 6, 七 (qī) 7, 八 (bā) 8, 九 (jiǔ) 9, 十 (shí) 10, 百 (bǎi) 100, 千 (qiān) 1000, 万 (wàn) 10,000.',
          vocabulary: [
            '零 (líng - zero)',
            '一 (yī - one)',
            '二 (èr - two)',
            '三 (sān - three)',
            '四 (sì - four)',
            '五 (wǔ - five)',
            '六 (liù - six)',
            '七 (qī - seven)',
            '八 (bā - eight)',
            '九 (jiǔ - nine)',
            '十 (shí - ten)',
            '百 (bǎi - hundred)',
            '千 (qiān - thousand)',
            '万 (wàn - ten thousand)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一二三四五',
                pinyin: 'yī èr sān sì wǔ',
                english: '1 2 3 4 5'),
            MandarinExampleItem(
                mandarin: '六七八九十',
                pinyin: 'liù qī bā jiǔ shí',
                english: '6 7 8 9 10'),
            MandarinExampleItem(
                mandarin: '一百', pinyin: 'yī bǎi', english: '100'),
            MandarinExampleItem(
                mandarin: '一千', pinyin: 'yī qiān', english: '1000'),
            MandarinExampleItem(
                mandarin: '一万', pinyin: 'yī wàn', english: '10,000'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you write "8" in Chinese characters?',
              options: ['七', '八', '九', '十'],
              correctAnswer: 1,
              explanation: '八 (bā) is the character for 8.',
            ),
            MandarinPracticeItem(
              question: 'Which character represents "five"?',
              options: ['四', '五', '六', '七'],
              correctAnswer: 1,
              explanation: '五 (wǔ) is the character for 5.',
            ),
            MandarinPracticeItem(
              question: 'What is the character for "hundred"?',
              options: ['十', '百', '千', '万'],
              correctAnswer: 1,
              explanation: '百 (bǎi) means hundred.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'teens_and_tens',
          title: 'Teens and Tens (11-99)',
          content:
              'Numbers 11-19: 十 (shí) + digit. Example: 十一 (shí yī) 11, 十五 (shí wǔ) 15, 十九 (shí jiǔ) 19. Numbers 20-99: digit + 十 + digit. Example: 二十 (èr shí) 20, 三十五 (sān shí wǔ) 35, 九十九 (jiǔ shí jiǔ) 99.',
          vocabulary: [
            '十一 (shí yī - eleven)',
            '十五 (shí wǔ - fifteen)',
            '二十 (èr shí - twenty)',
            '三十 (sān shí - thirty)',
            '九十九 (jiǔ shí jiǔ - ninety-nine)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '十二', pinyin: 'shí èr', english: '12'),
            MandarinExampleItem(
                mandarin: '十八', pinyin: 'shí bā', english: '18'),
            MandarinExampleItem(
                mandarin: '二十一', pinyin: 'èr shí yī', english: '21'),
            MandarinExampleItem(
                mandarin: '三十五', pinyin: 'sān shí wǔ', english: '35'),
            MandarinExampleItem(
                mandarin: '四十四', pinyin: 'sì shí sì', english: '44'),
            MandarinExampleItem(
                mandarin: '五十', pinyin: 'wǔ shí', english: '50'),
            MandarinExampleItem(
                mandarin: '七十七', pinyin: 'qī shí qī', english: '77'),
            MandarinExampleItem(
                mandarin: '九十', pinyin: 'jiǔ shí', english: '90'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "15" in Chinese?',
              options: ['五十', '十五', '十四', '五'],
              correctAnswer: 1,
              explanation: '十五 (shí wǔ) means 15 - literally "ten five".',
            ),
            MandarinPracticeItem(
              question: 'What is 二十三 (èr shí sān)?',
              options: ['13', '23', '32', '33'],
              correctAnswer: 1,
              explanation: '二十三 (èr shí sān) means 23 - "two tens three".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'number_combinations',
          title: 'Number Combinations (Hundreds & Thousands)',
          content:
              'Combine numbers to form larger values: 二十五 (èr shí wǔ) 25, 三百四十六 (sān bǎi sì shí liù) 346, 一千九百九十九 (yī qiān jiǔ bǎi jiǔ shí jiǔ) 1999. Note: Use 两 (liǎng) instead of 二 (èr) for "two" before measure words and large units: 两百 (liǎng bǎi) 200, 两千 (liǎng qiān) 2000.',
          vocabulary: [
            '两 (liǎng - two, with measure words)',
            '零 (líng - zero, in middle of numbers)',
            '两百 (liǎng bǎi - two hundred)',
            '两千 (liǎng qiān - two thousand)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '四十八', pinyin: 'sì shí bā', english: '48'),
            MandarinExampleItem(
                mandarin: '两百', pinyin: 'liǎng bǎi', english: '200'),
            MandarinExampleItem(
                mandarin: '三百五十',
                pinyin: 'sān bǎi wǔ shí',
                english: '350'),
            MandarinExampleItem(
                mandarin: '五百零六',
                pinyin: 'wǔ bǎi líng liù',
                english: '506'),
            MandarinExampleItem(
                mandarin: '九百九十九',
                pinyin: 'jiǔ bǎi jiǔ shí jiǔ',
                english: '999'),
            MandarinExampleItem(
                mandarin: '一千', pinyin: 'yī qiān', english: '1000'),
            MandarinExampleItem(
                mandarin: '两千五百',
                pinyin: 'liǎng qiān wǔ bǎi',
                english: '2500'),
            MandarinExampleItem(
                mandarin: '一千零一',
                pinyin: 'yī qiān líng yī',
                english: '1001'),
            MandarinExampleItem(
                mandarin: '三万五千',
                pinyin: 'sān wàn wǔ qiān',
                english: '35,000'),
            MandarinExampleItem(
                mandarin: '十万', pinyin: 'shí wàn', english: '100,000'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which is correct for "200"?',
              options: ['二百', '两百', '百二', '二两百'],
              correctAnswer: 1,
              explanation:
                  '两百 (liǎng bǎi) is correct. Use 两 before 百, not 二.',
            ),
            MandarinPracticeItem(
              question: 'How do you say "506"?',
              options: [
                '五百六',
                '五百零六',
                '五百十六',
                '五十六'
              ],
              correctAnswer: 1,
              explanation:
                  '五百零六 (wǔ bǎi líng liù) - use 零 when skipping tens place.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'liang_vs_er',
          title: '两 (liǎng) vs 二 (èr)',
          content:
              'Important distinction: Use 二 (èr) when counting or in phone numbers (一、二、三). Use 两 (liǎng) before measure words (两个人 two people) and before 百、千、万 (两百 200, 两千 2000, 两万 20,000). Exception: Use 二 for tens: 二十 (èr shí) 20, not 两十.',
          vocabulary: [
            '二 (èr - two, counting)',
            '两 (liǎng - two, with measures)',
            '两个 (liǎng gè - two items)',
            '两岁 (liǎng suì - two years old)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一、二、三',
                pinyin: 'yī, èr, sān',
                english: '1, 2, 3 (counting)'),
            MandarinExampleItem(
                mandarin: '两个人',
                pinyin: 'liǎng gè rén',
                english: 'two people'),
            MandarinExampleItem(
                mandarin: '两百块',
                pinyin: 'liǎng bǎi kuài',
                english: '200 yuan'),
            MandarinExampleItem(
                mandarin: '二十', pinyin: 'èr shí', english: '20'),
            MandarinExampleItem(
                mandarin: '两千', pinyin: 'liǎng qiān', english: '2000'),
            MandarinExampleItem(
                mandarin: '二号', pinyin: 'èr hào', english: 'number 2'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which is correct for "two people"?',
              options: ['二个人', '两个人', '二人', '两人'],
              correctAnswer: 1,
              explanation: '两个人 (liǎng gè rén) - use 两 before measure words.',
            ),
            MandarinPracticeItem(
              question: 'How do you say "20"?',
              options: ['两十', '二十', '十二', '二'],
              correctAnswer: 1,
              explanation: '二十 (èr shí) - use 二 for tens, not 两.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'ordinal_numbers',
          title: 'Ordinal Numbers',
          content:
              'Add 第 (dì) before numbers to make ordinal numbers: 第一 (dì yī) first, 第二 (dì èr) second, 第三 (dì sān) third. Used for rankings, floors, lessons: 第一名 (dì yī míng) first place, 第三层 (dì sān céng) third floor. Do NOT use 第 for dates or age.',
          vocabulary: [
            '第 (dì - ordinal prefix)',
            '第一 (dì yī - first)',
            '第二 (dì èr - second)',
            '第三 (dì sān - third)',
            '第一名 (dì yī míng - first place)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '第一课', pinyin: 'dì yī kè', english: 'Lesson 1'),
            MandarinExampleItem(
                mandarin: '第五天',
                pinyin: 'dì wǔ tiān',
                english: 'the fifth day'),
            MandarinExampleItem(
                mandarin: '第十二名',
                pinyin: 'dì shí èr míng',
                english: '12th place'),
            MandarinExampleItem(
                mandarin: '第三层',
                pinyin: 'dì sān céng',
                english: 'third floor'),
            MandarinExampleItem(
                mandarin: '第一次',
                pinyin: 'dì yī cì',
                english: 'the first time'),
            MandarinExampleItem(
                mandarin: '第二个月',
                pinyin: 'dì èr gè yuè',
                english: 'the second month'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "first place"?',
              options: ['一名', '第一名', '名第一', '第名一'],
              correctAnswer: 1,
              explanation: '第一名 (dì yī míng) means first place.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'number_culture',
          title: 'Lucky & Unlucky Numbers',
          content:
              'In Chinese culture, some numbers are considered lucky or unlucky. 八 (bā) 8 is very lucky because it sounds like 发 (fā) "to prosper". 六 (liù) 6 means "smooth" and is lucky. 九 (jiǔ) 9 represents longevity. 四 (sì) 4 is unlucky because it sounds like 死 (sǐ) "death" - many buildings skip the 4th floor!',
          vocabulary: [
            '发财 (fā cái - get rich)',
            '六六大顺 (liù liù dà shùn - smooth sailing)',
            '长久 (cháng jiǔ - long-lasting)',
            '吉利 (jí lì - auspicious)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '八八八',
                pinyin: 'bā bā bā',
                english: '888 (very lucky number)'),
            MandarinExampleItem(
                mandarin: '六六六',
                pinyin: 'liù liù liù',
                english: '666 (very smooth)'),
            MandarinExampleItem(
                mandarin: '九九',
                pinyin: 'jiǔ jiǔ',
                english: '99 (long-lasting)'),
            MandarinExampleItem(
                mandarin: '十三层',
                pinyin: 'shí sān céng',
                english: '13th floor (skips 4)'),
          ],
        ),
      ],
    ),
    MandarinTopicContent(
      id: 'measure_words',
      title: 'Measure Words with Numbers',
      description: 'Using counters with numbers',
      color: Colors.deepOrange,
      icon: Icons.calculate,
      sections: [
        MandarinContentSection(
          id: 'measure_word_basics',
          title: 'What Are Measure Words?',
          content:
              'In Chinese, you cannot directly say "three books" - you must use a measure word between the number and noun: Number + Measure Word + Noun. Think of English "a sheet of paper" or "a cup of tea" - Chinese does this for everything! 个 (gè) is the most common and versatile measure word.',
          vocabulary: [
            '量词 (liàng cí - measure word)',
            '一个 (yí gè - one [general])',
            '个 (gè - general counter)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一个苹果',
                pinyin: 'yí gè píngguǒ',
                english: 'one apple'),
            MandarinExampleItem(
                mandarin: '三个人',
                pinyin: 'sān gè rén',
                english: 'three people'),
            MandarinExampleItem(
                mandarin: '五个问题',
                pinyin: 'wǔ gè wèntí',
                english: 'five questions'),
          ],
        ),
        MandarinContentSection(
          id: 'common_measures',
          title: 'Common Measure Words',
          content:
              'Measure words (量词 liàng cí) are used between numbers and nouns. 个 (gè) is the most common general measure word. Others: 本 (běn) for books, 杯 (bēi) for cups, 张 (zhāng) for flat objects, 只 (zhī) for animals, 件 (jiàn) for clothing, 辆 (liàng) for vehicles.',
          vocabulary: [
            '个 (gè - general measure)',
            '本 (běn - for books)',
            '杯 (bēi - for cups)',
            '张 (zhāng - for flat things)',
            '只 (zhī - for animals)',
            '件 (jiàn - for clothing)',
            '辆 (liàng - for vehicles)',
            '条 (tiáo - for long things)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一个人', pinyin: 'yí gè rén', english: 'one person'),
            MandarinExampleItem(
                mandarin: '三本书',
                pinyin: 'sān běn shū',
                english: 'three books'),
            MandarinExampleItem(
                mandarin: '两杯茶',
                pinyin: 'liǎng bēi chá',
                english: 'two cups of tea'),
            MandarinExampleItem(
                mandarin: '五张纸',
                pinyin: 'wǔ zhāng zhǐ',
                english: 'five sheets of paper'),
            MandarinExampleItem(
                mandarin: '四只猫',
                pinyin: 'sì zhī māo',
                english: 'four cats'),
            MandarinExampleItem(
                mandarin: '一件衣服',
                pinyin: 'yī jiàn yīfu',
                english: 'one piece of clothing'),
            MandarinExampleItem(
                mandarin: '两辆车',
                pinyin: 'liǎng liàng chē',
                english: 'two cars'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which measure word is used for books?',
              options: ['个', '本', '杯', '张'],
              correctAnswer: 1,
              explanation: '本 (běn) is the measure word for books.',
            ),
            MandarinPracticeItem(
              question: 'How do you say "two cups of coffee"?',
              options: ['两杯咖啡', '二杯咖啡', '两个咖啡', '两咖啡'],
              correctAnswer: 0,
              explanation:
                  '两杯咖啡 (liǎng bēi kāfēi) - use 杯 for cups and 两 with measures.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'containers_portions',
          title: 'Containers & Portions',
          content:
              'Measure words for containers and portions: 杯 (bēi) cups/glasses, 瓶 (píng) bottles, 碗 (wǎn) bowls, 盘 (pán) plates, 壶 (hú) pots/kettles. These work like English "a cup of" or "a bowl of".',
          vocabulary: [
            '杯 (bēi - cup/glass)',
            '瓶 (píng - bottle)',
            '碗 (wǎn - bowl)',
            '盘 (pán - plate)',
            '壶 (hú - pot/kettle)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一杯水',
                pinyin: 'yī bēi shuǐ',
                english: 'a glass of water'),
            MandarinExampleItem(
                mandarin: '两瓶啤酒',
                pinyin: 'liǎng píng píjiǔ',
                english: 'two bottles of beer'),
            MandarinExampleItem(
                mandarin: '三碗饭',
                pinyin: 'sān wǎn fàn',
                english: 'three bowls of rice'),
            MandarinExampleItem(
                mandarin: '一盘菜',
                pinyin: 'yī pán cài',
                english: 'a plate of food'),
            MandarinExampleItem(
                mandarin: '一壶茶',
                pinyin: 'yī hú chá',
                english: 'a pot of tea'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which measure word is used for bottles?',
              options: ['杯', '瓶', '碗', '盘'],
              correctAnswer: 1,
              explanation: '瓶 (píng) is the measure word for bottles.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'flat_objects',
          title: 'Flat Objects',
          content:
              'Use 张 (zhāng) for flat or thin objects: paper, tickets, photos, tables, beds, maps, cards. Also use 片 (piàn) for slices or thin pieces.',
          vocabulary: [
            '张 (zhāng - for flat things)',
            '片 (piàn - for slices)',
            '张票 (zhāng piào - ticket)',
            '张纸 (zhāng zhǐ - sheet of paper)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一张票',
                pinyin: 'yī zhāng piào',
                english: 'one ticket'),
            MandarinExampleItem(
                mandarin: '两张照片',
                pinyin: 'liǎng zhāng zhàopiàn',
                english: 'two photos'),
            MandarinExampleItem(
                mandarin: '三张桌子',
                pinyin: 'sān zhāng zhuōzi',
                english: 'three tables'),
            MandarinExampleItem(
                mandarin: '一片面包',
                pinyin: 'yī piàn miànbāo',
                english: 'a slice of bread'),
            MandarinExampleItem(
                mandarin: '五张床',
                pinyin: 'wǔ zhāng chuáng',
                english: 'five beds'),
          ],
        ),
        MandarinContentSection(
          id: 'animals',
          title: 'Animals',
          content:
              'Different measure words for animals: 只 (zhī) for small animals and birds, 条 (tiáo) for fish and long animals like snakes, 匹 (pǐ) for horses, 头 (tóu) for large animals like cows and elephants.',
          vocabulary: [
            '只 (zhī - small animals)',
            '条 (tiáo - fish, snakes)',
            '匹 (pǐ - horses)',
            '头 (tóu - large animals)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一只狗',
                pinyin: 'yī zhī gǒu',
                english: 'one dog'),
            MandarinExampleItem(
                mandarin: '三只鸟',
                pinyin: 'sān zhī niǎo',
                english: 'three birds'),
            MandarinExampleItem(
                mandarin: '两条鱼',
                pinyin: 'liǎng tiáo yú',
                english: 'two fish'),
            MandarinExampleItem(
                mandarin: '一匹马',
                pinyin: 'yī pǐ mǎ',
                english: 'one horse'),
            MandarinExampleItem(
                mandarin: '五头牛',
                pinyin: 'wǔ tóu niú',
                english: 'five cows'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which measure word is used for fish?',
              options: ['只', '条', '匹', '头'],
              correctAnswer: 1,
              explanation: '条 (tiáo) is used for fish and long animals.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'clothing',
          title: 'Clothing & Accessories',
          content:
              'Clothing measure words: 件 (jiàn) for general clothing items like shirts and jackets, 条 (tiáo) for pants and skirts, 双 (shuāng) for pairs like shoes and socks, 顶 (dǐng) for hats.',
          vocabulary: [
            '件 (jiàn - clothing items)',
            '条 (tiáo - pants/skirts)',
            '双 (shuāng - pairs)',
            '顶 (dǐng - hats)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一件T恤',
                pinyin: 'yī jiàn T-xù',
                english: 'one T-shirt'),
            MandarinExampleItem(
                mandarin: '两条裤子',
                pinyin: 'liǎng tiáo kùzi',
                english: 'two pairs of pants'),
            MandarinExampleItem(
                mandarin: '一双鞋',
                pinyin: 'yī shuāng xié',
                english: 'one pair of shoes'),
            MandarinExampleItem(
                mandarin: '三件外套',
                pinyin: 'sān jiàn wàitào',
                english: 'three jackets'),
            MandarinExampleItem(
                mandarin: '一顶帽子',
                pinyin: 'yī dǐng màozi',
                english: 'one hat'),
          ],
        ),
        MandarinContentSection(
          id: 'vehicles_buildings',
          title: 'Vehicles & Buildings',
          content:
              'Use 辆 (liàng) for vehicles with wheels: cars, bicycles, buses. Use 架 (jià) for planes. Use 座 (zuò) for buildings, bridges, mountains. Use 栋 (dòng) specifically for multi-story buildings.',
          vocabulary: [
            '辆 (liàng - vehicles)',
            '架 (jià - planes)',
            '座 (zuò - buildings/bridges)',
            '栋 (dòng - multi-story buildings)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '一辆汽车',
                pinyin: 'yī liàng qìchē',
                english: 'one car'),
            MandarinExampleItem(
                mandarin: '两辆自行车',
                pinyin: 'liǎng liàng zìxíngchē',
                english: 'two bicycles'),
            MandarinExampleItem(
                mandarin: '一架飞机',
                pinyin: 'yī jià fēijī',
                english: 'one airplane'),
            MandarinExampleItem(
                mandarin: '三座桥',
                pinyin: 'sān zuò qiáo',
                english: 'three bridges'),
            MandarinExampleItem(
                mandarin: '五栋楼',
                pinyin: 'wǔ dòng lóu',
                english: 'five buildings'),
          ],
        ),
        MandarinContentSection(
          id: 'this_that_measures',
          title: 'This & That with Measure Words',
          content:
              'Combine demonstratives with measure words: 这 (zhè) this + measure word, 那 (nà) that + measure word. Pattern: 这/那 + measure word + noun. You can also add numbers: 这三个 (zhè sān gè) these three.',
          vocabulary: [
            '这个 (zhège - this one)',
            '那个 (nàge - that one)',
            '这些 (zhèxiē - these)',
            '那些 (nàxiē - those)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这个人',
                pinyin: 'zhège rén',
                english: 'this person'),
            MandarinExampleItem(
                mandarin: '那本书',
                pinyin: 'nà běn shū',
                english: 'that book'),
            MandarinExampleItem(
                mandarin: '这两杯茶',
                pinyin: 'zhè liǎng bēi chá',
                english: 'these two cups of tea'),
            MandarinExampleItem(
                mandarin: '那三只猫',
                pinyin: 'nà sān zhī māo',
                english: 'those three cats'),
            MandarinExampleItem(
                mandarin: '这些东西',
                pinyin: 'zhèxiē dōngxi',
                english: 'these things'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "this book"?',
              options: ['这书', '这本书', '书这', '本这书'],
              correctAnswer: 1,
              explanation: '这本书 (zhè běn shū) - use measure word 本 between 这 and 书.',
            ),
          ],
        ),
      ],
    ),
    MandarinTopicContent(
      id: 'practical_numbers',
      title: 'Numbers in Daily Life',
      description: 'Using numbers practically',
      color: Colors.red,
      icon: Icons.phone_android,
      sections: [
        MandarinContentSection(
          id: 'phone_numbers',
          title: 'Phone Numbers',
          content:
              'Chinese phone numbers are read digit by digit. Use 二 (èr) for the digit 2, not 两. Use 零 (líng) for 0. Sometimes 幺 (yāo) is used for 1 to avoid confusion. Chinese mobile numbers have 11 digits, starting with 1.',
          vocabulary: [
            '电话号码 (diànhuà hàomǎ - phone number)',
            '手机号 (shǒujī hào - mobile number)',
            '幺 (yāo - one, in phone numbers)',
            '零 (líng - zero)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '138-1234-5678',
                pinyin: 'yāo sān bā yāo èr sān sì wǔ liù qī bā',
                english: '138-1234-5678'),
            MandarinExampleItem(
                mandarin: '我的电话是一三五零零八八',
                pinyin: 'wǒ de diànhuà shì yī sān wǔ líng líng bā bā',
                english: 'My phone number is 135-0088'),
          ],
        ),
        MandarinContentSection(
          id: 'money_prices',
          title: 'Money & Prices',
          content:
              'Chinese currency: 元 (yuán) or colloquially 块 (kuài) for yuan, 角 (jiǎo) or 毛 (máo) for 0.1 yuan, 分 (fēn) for 0.01 yuan. Pattern: number + 块 + number + 毛. Often 毛 is omitted in speech: 三块五 means 3.50 yuan.',
          vocabulary: [
            '元/块 (yuán/kuài - yuan)',
            '角/毛 (jiǎo/máo - 10 cents)',
            '分 (fēn - 1 cent)',
            '钱 (qián - money)',
            '多少钱? (duōshao qián - how much?)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '五块钱',
                pinyin: 'wǔ kuài qián',
                english: '5 yuan'),
            MandarinExampleItem(
                mandarin: '两块五',
                pinyin: 'liǎng kuài wǔ',
                english: '2.50 yuan'),
            MandarinExampleItem(
                mandarin: '十五块八毛',
                pinyin: 'shí wǔ kuài bā máo',
                english: '15.80 yuan'),
            MandarinExampleItem(
                mandarin: '一百块',
                pinyin: 'yī bǎi kuài',
                english: '100 yuan'),
            MandarinExampleItem(
                mandarin: '三十八块九',
                pinyin: 'sān shí bā kuài jiǔ',
                english: '38.90 yuan'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "10.50 yuan" colloquially?',
              options: ['十块五', '十块五十', '十元五角', '十五块'],
              correctAnswer: 0,
              explanation: '十块五 (shí kuài wǔ) - short for 十块五毛.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'dates',
          title: 'Dates',
          content:
              'Date format: year + 年 (nián) + month + 月 (yuè) + day + 号/日 (hào/rì). Years are read digit by digit. Use cardinal numbers for dates, NOT ordinal numbers (no 第). 号 is colloquial, 日 is formal.',
          vocabulary: [
            '年 (nián - year)',
            '月 (yuè - month)',
            '号/日 (hào/rì - day)',
            '今天 (jīntiān - today)',
            '明天 (míngtiān - tomorrow)',
            '昨天 (zuótiān - yesterday)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '2024年3月15号',
                pinyin: 'èr líng èr sì nián sān yuè shí wǔ hào',
                english: 'March 15, 2024'),
            MandarinExampleItem(
                mandarin: '今天是几号?',
                pinyin: 'jīntiān shì jǐ hào?',
                english: 'What day is today?'),
            MandarinExampleItem(
                mandarin: '十二月二十五日',
                pinyin: 'shí èr yuè èr shí wǔ rì',
                english: 'December 25'),
            MandarinExampleItem(
                mandarin: '我的生日是八月八号',
                pinyin: 'wǒ de shēngrì shì bā yuè bā hào',
                english: 'My birthday is August 8'),
          ],
        ),
        MandarinContentSection(
          id: 'age',
          title: 'Age',
          content:
              'Express age with 岁 (suì) for years old. Pattern: number + 岁. For children under 10, can also use 岁 or omit it. Do NOT use 第 with age.',
          vocabulary: [
            '岁 (suì - years old)',
            '多大 (duō dà - how old)',
            '几岁 (jǐ suì - how old, for children)',
            '年纪 (niánjì - age)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我二十岁',
                pinyin: 'wǒ èr shí suì',
                english: "I'm 20 years old"),
            MandarinExampleItem(
                mandarin: '她三十五岁',
                pinyin: 'tā sān shí wǔ suì',
                english: "She's 35 years old"),
            MandarinExampleItem(
                mandarin: '你多大?',
                pinyin: 'nǐ duō dà?',
                english: 'How old are you?'),
            MandarinExampleItem(
                mandarin: '小孩五岁',
                pinyin: 'xiǎohái wǔ suì',
                english: 'The child is 5 years old'),
          ],
        ),
        MandarinContentSection(
          id: 'time',
          title: 'Telling Time',
          content:
              'Time structure: hour + 点 (diǎn) + minute + 分 (fēn). Use 半 (bàn) for half past, 刻 (kè) for quarter. Pattern: number + 点 + number + 分.',
          vocabulary: [
            '点 (diǎn - o\'clock)',
            '分 (fēn - minute)',
            '半 (bàn - half)',
            '刻 (kè - quarter)',
            '现在 (xiànzài - now)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '三点', pinyin: 'sān diǎn', english: "3 o'clock"),
            MandarinExampleItem(
                mandarin: '五点半',
                pinyin: 'wǔ diǎn bàn',
                english: '5:30'),
            MandarinExampleItem(
                mandarin: '七点十五分',
                pinyin: 'qī diǎn shí wǔ fēn',
                english: '7:15'),
            MandarinExampleItem(
                mandarin: '十二点三刻',
                pinyin: 'shí èr diǎn sān kè',
                english: '12:45'),
            MandarinExampleItem(
                mandarin: '现在几点?',
                pinyin: 'xiànzài jǐ diǎn?',
                english: 'What time is it now?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "2:30"?',
              options: ['两点三十', '二点半', '两点半', '二点三'],
              correctAnswer: 2,
              explanation: '两点半 (liǎng diǎn bàn) - use 两 for 2 and 半 for 30.',
            ),
          ],
        ),
      ],
    ),
  ];
}
  // Lesson 6 Topics - Telling Time (Enhanced with In-Depth Discussion)
  static List<MandarinTopicContent> getLesson6Topics() {
    return [
      MandarinTopicContent(
        id: 'time_expressions',
        title: 'Telling Time in Chinese',
        description: 'Complete guide to expressing time',
        color: Colors.indigo,
        icon: Icons.access_time,
        sections: [
          MandarinContentSection(
            id: 'in_depth_discussion',
            title: 'In-Depth Discussion: The Chinese Time System',
            content:
                '''Understanding time expressions in Chinese requires grasping several key concepts that differ from English:

**1. The Modular Structure**
Chinese time expressions follow a strict hierarchical order from largest to smallest unit: time period → hour → minute → second. Unlike English where we might say "quarter past three," Chinese maintains this logical sequence consistently.

**2. Cultural Context of Time Periods**
The Chinese division of the day reflects traditional agricultural society and aligns with Traditional Chinese Medicine concepts:
- 凌晨 (líng chén) represents the "twilight hours" when yin transitions to yang
- 早上 (zǎo shang) is the active morning period
- 上午 (shàng wǔ) specifically means "before noon" (literally "up noon")
- 中午 (zhōng wǔ) is "middle day," the peak yang time
- 下午 (xià wǔ) means "after noon" (literally "down noon")
- 傍晚 (bàng wǎn) is the brief transitional evening
- 晚上 (wǎn shang) covers the entire night period
- 半夜 (bàn yè) is "half night," referring to midnight

**3. Measurement Words (量词)**
Notice the crucial difference:
- 点 (diǎn) is used for clock time (points on the clock)
- 小时 (xiǎo shí) is for duration (hours of time)
- 分 (fēn) for clock minutes vs 分钟 (fēn zhōng) for duration
This distinction doesn't exist in English but is fundamental in Chinese.

**4. Colloquial vs. Formal Usage**
- In spoken Chinese, 半 (bàn) for "30 minutes" is far more common than 三十分
- 一刻 (yí kè) for 15 minutes is somewhat formal/literary
- Young people increasingly use digital format: 三点四十五 instead of traditional 差一刻四点

**5. The 差 (chà) Construction**
The "minutes to" construction using 差 literally means "lacking" or "short of." It's more common in northern China and formal contexts. Many speakers prefer simply stating the actual time.

**6. Omission Rules**
In context, Chinese speakers often drop:
- 分 when the minute number is clear: 三点十五 instead of 三点十五分
- The time period when obvious from context
- 个 (gè) in duration expressions in casual speech

**7. Regional Variations**
- Taiwan tends to use 鐘 (zhōng) instead of 钟 in 分钟
- Some regions use 钟头 (zhōng tóu) instead of 小时
- Southern dialects may have different time period divisions

**8. Modern Digital Influence**
With smartphones, younger Chinese speakers increasingly use 24-hour format in writing but still use 12-hour format with time periods in speech. The format "15:30" in text becomes 下午三点半 in conversation.''',
            vocabulary: [
              '量词 (liàng cí - measure word)',
              '口语 (kǒu yǔ - colloquial/spoken language)',
              '书面语 (shū miàn yǔ - written/formal language)',
              '地区差异 (dì qū chā yì - regional differences)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我们三点见面吧',
                  pinyin: 'Wǒ men sān diǎn jiàn miàn ba',
                  english: 'Let\'s meet at 3 o\'clock (time period understood from context)'),
              MandarinExampleItem(
                  mandarin: '从这里到机场要一个半小时',
                  pinyin: 'Cóng zhè lǐ dào jī chǎng yào yí gè bàn xiǎo shí',
                  english: 'From here to the airport takes one and a half hours (duration)'),
              MandarinExampleItem(
                  mandarin: '电影三点半开始',
                  pinyin: 'Diàn yǐng sān diǎn bàn kāi shǐ',
                  english: 'The movie starts at 3:30 (clock time)'),
            ],
          ),
          MandarinContentSection(
            id: 'hours_minutes',
            title: 'Hours and Minutes',
            content:
                'Format: [time period] + [hour] + 点 (diǎn) + [minute] + 分 (fēn). Examples: 三点 (sān diǎn) 3:00, 五点十五分 (wǔ diǎn shí wǔ fēn) 5:15, 九点半 (jiǔ diǎn bàn) 9:30. Use 差 (chà) for "to": 差五分三点 (chà wǔ fēn sān diǎn) 5 minutes to 3.',
            vocabulary: [
              '点 (diǎn - o\'clock)',
              '分 (fēn - minute)',
              '半 (bàn - half)',
              '刻 (kè - quarter, 15 minutes)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '现在几点？',
                  pinyin: 'Xiàn zài jǐ diǎn?',
                  english: 'What time is it now?'),
              MandarinExampleItem(
                  mandarin: '七点半', pinyin: 'qī diǎn bàn', english: '7:30'),
              MandarinExampleItem(
                  mandarin: '十一点五十分',
                  pinyin: 'shí yī diǎn wǔ shí fēn',
                  english: '11:50'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'How do you say "4:30" in Mandarin?',
                options: ['四点半', '四点三十', '半四点', '四半点'],
                correctAnswer: 0,
                explanation: '四点半 (sì diǎn bàn) is the common way to say 4:30.',
              ),
            ],
          ),
          MandarinContentSection(
            id: 'time_of_day',
            title: 'Time of Day Expressions',
            content:
                'Early morning (凌晨 líng chén) 1-5am, morning (早上 zǎo shang) 5-9am, late morning (上午 shàng wǔ) 9am-12pm, noon (中午 zhōng wǔ) 12pm, afternoon (下午 xià wǔ) 12-6pm, evening (傍晚 bàng wǎn) 6-7pm, night (晚上 wǎn shang) 7pm-12am, midnight (半夜 bàn yè).',
            vocabulary: [
              '早上 (zǎo shang - morning)',
              '中午 (zhōng wǔ - noon)',
              '下午 (xià wǔ - afternoon)',
              '晚上 (wǎn shang - evening/night)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '早上好！',
                  pinyin: 'Zǎo shang hǎo!',
                  english: 'Good morning!'),
              MandarinExampleItem(
                  mandarin: '下午三点',
                  pinyin: 'xià wǔ sān diǎn',
                  english: '3:00 PM'),
              MandarinExampleItem(
                  mandarin: '晚上见！',
                  pinyin: 'Wǎn shang jiàn!',
                  english: 'See you tonight!'),
            ],
          ),
          MandarinContentSection(
            id: 'time_duration',
            title: 'Duration of Time',
            content:
                'Express duration with: 小时 (xiǎo shí) hour, 分钟 (fēn zhōng) minute, 秒 (miǎo) second. Examples: 两个小时 (liǎng gè xiǎo shí) 2 hours, 三十分钟 (sān shí fēn zhōng) 30 minutes, 半个小时 (bàn gè xiǎo shí) half an hour.',
            vocabulary: [
              '小时 (xiǎo shí - hour)',
              '分钟 (fēn zhōng - minute)',
              '秒 (miǎo - second)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '一个小时',
                  pinyin: 'yí gè xiǎo shí',
                  english: 'one hour'),
              MandarinExampleItem(
                  mandarin: '十五分钟',
                  pinyin: 'shí wǔ fēn zhōng',
                  english: '15 minutes'),
              MandarinExampleItem(
                  mandarin: '半个小时',
                  pinyin: 'bàn gè xiǎo shí',
                  english: 'half an hour'),
            ],
          ),
          MandarinContentSection(
            id: 'common_mistakes',
            title: 'Common Learner Mistakes',
            content:
                '''**Mistake 1: Confusing Clock Time and Duration**
❌ 我等了三点 (I waited three o'clock)
✅ 我等了三个小时 (I waited three hours)
Remember: 点 is for clock positions, 小时 is for duration.

**Mistake 2: Wrong Word Order**
❌ 半九点 (half nine o'clock)
✅ 九点半 (nine o'clock half)
The number always comes before 点, and 半 comes after.

**Mistake 3: Forgetting Time Period for Clarity**
❌ 我们三点见 (when 3am? 3pm?)
✅ 我们下午三点见 (Let's meet at 3 PM)
Always include time period to avoid confusion.

**Mistake 4: Mixing 两 and 二**
❌ 二个小时 (incorrect in this context)
✅ 两个小时 (two hours)
Use 两 (liǎng) with measure words, but 二点 (èr diǎn) for 2 o'clock.

**Mistake 5: Overusing 分钟 for Clock Time**
❌ 三点十五分钟
✅ 三点十五分 or 三点十五
For clock time, use 分 or omit it entirely, not 分钟.''',
            vocabulary: [
              '常见错误 (cháng jiàn cuò wù - common mistakes)',
              '注意 (zhù yì - pay attention)',
              '区别 (qū bié - distinction/difference)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '会议从两点开到四点',
                  pinyin: 'Huì yì cóng liǎng diǎn kāi dào sì diǎn',
                  english: 'The meeting goes from 2 o\'clock to 4 o\'clock'),
              MandarinExampleItem(
                  mandarin: '会议开了两个小时',
                  pinyin: 'Huì yì kāi le liǎng gè xiǎo shí',
                  english: 'The meeting lasted two hours'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'Which is correct for expressing "I studied for 3 hours"?',
                options: ['我学习了三点', '我学习了三个小时', '我学习了三点钟', '我学习三小时了'],
                correctAnswer: 1,
                explanation: '三个小时 (sān gè xiǎo shí) correctly expresses duration. 点 is for clock time, not duration.',
              ),
            ],
          ),
        ],
      ),
    ];
  }
  // Lesson 7 Topics - Mandarin Calendar (Enhanced with In-Depth Discussion)
  static List<MandarinTopicContent> getLesson7Topics() {
    return [
      MandarinTopicContent(
        id: 'calendar_system',
        title: 'Chinese Calendar System',
        description: 'Days, months, and dates in Mandarin',
        color: Colors.green,
        icon: Icons.calendar_today,
        sections: [
          MandarinContentSection(
            id: 'calendar_in_depth',
            title: 'In-Depth Discussion: Chinese Calendar Concepts',
            content:
                '''Understanding the Chinese calendar system reveals fascinating aspects of Chinese culture and language structure:

**1. Dual Calendar Systems**
Modern China uses the Gregorian calendar (阳历 yáng lì "solar calendar") for official purposes, but the traditional Lunar Calendar (阴历 yīn lì or 农历 nóng lì "agricultural calendar") remains culturally significant. Many festivals and important dates follow the lunar calendar:
- Spring Festival (春节 chūn jié) - Chinese New Year
- Mid-Autumn Festival (中秋节 zhōng qiū jié)
- Dragon Boat Festival (端午节 duān wǔ jié)

**2. The Logic Behind Day Names**
Unlike English's Roman god names (Monday = Moon's day, Thursday = Thor's day), Chinese days are purely numerical:
- 星期 (xīng qī) literally means "star period"
- 周 (zhōu) means "cycle" or "circuit"
- This reflects a more mathematical, systematic approach
- Sunday breaks the pattern: 星期天 (heaven/sky) or 星期日 (sun/day) instead of "星期七"

**3. Month Naming Simplicity**
Chinese months are brilliantly simple: just number + 月 (yuè). This contrasts with:
- English: Latin names (January = Janus, August = Augustus)
- This systematic approach makes learning months trivial for Chinese speakers
- However, it lacks the cultural-historical richness of Western month names

**4. Date Format: Big to Small**
Chinese follows the logical pattern: Year → Month → Day → Hour → Minute
- 2024年11月15日下午3点30分
- This hierarchical structure matches Chinese address format (country → province → city → street)
- Western format often goes small to big or mixed: November 15, 2024 (US) or 15/11/2024 (UK)
- The Chinese system is more database-friendly and sortable

**5. 号 (hào) vs 日 (rì) for Dates**
Two ways to express dates:
- 号 (hào) is colloquial, used in everyday speech: "今天几号？"
- 日 (rì) is formal/written, used in documents: "2024年11月15日"
- 日 also means "sun" and "day," connecting celestial and temporal concepts
- In compound words, 日 is standard: 生日 (birthday), 假日 (holiday)

**6. Time Word Patterns**
Notice the beautiful symmetry:
- 前天 (qián tiān) - day BEFORE yesterday
- 昨天 (zuó tiān) - yesterday
- 今天 (jīn tiān) - today
- 明天 (míng tiān) - tomorrow
- 后天 (hòu tiān) - day AFTER tomorrow

Same pattern for weeks and years:
- 上周/去年 (shàng/qù - last)
- 这周/今年 (zhè/jīn - this)
- 下周/明年 (xià/míng - next)

**7. Cultural Note: Asking Age and Dates**
In Chinese culture, asking someone's age or birth date is not considered rude—it's often necessary for:
- Determining proper terms of address (respect for elders)
- Calculating compatibility (Chinese astrology based on birth year)
- Social bonding and relationship building

**8. The Zodiac Connection**
Each year in the 12-year cycle has an animal:
- 2024: 龙年 (lóng nián) - Year of the Dragon
- Birth year: 属 (shǔ) + animal, e.g., 我属龙 (I'm [born in the year of] Dragon)
- This adds another layer to date/year discussions

**9. Working Week Structure**
- 工作日 (gōng zuò rì) - working day/weekday
- 周末 (zhōu mò) - weekend (literally "week end")
- 双休日 (shuāng xiū rì) - two rest days (Saturday & Sunday)
- The concept of 996 (9am-9pm, 6 days) in Chinese work culture has sparked debates

**10. Festival Time Expressions**
Chinese has specific time vocabulary for festivals:
- 除夕 (chú xī) - New Year's Eve
- 初一 (chū yī) - first day (of lunar month)
- 十五 (shí wǔ) - 15th (traditionally significant, full moon)
- 节日 (jié rì) - festival/holiday
- 假期 (jià qī) - vacation period

**11. Reading Years Aloud**
Unlike English, where 2024 is "twenty twenty-four," Chinese reads each digit:
- 2024 = 二零二四年 (èr líng èr sì nián)
- This prevents ambiguity and follows the mathematical precision theme
- Historic years: 1949 = 一九四九年 (yī jiǔ sì jiǔ nián)''',
            vocabulary: [
              '阳历 (yáng lì - solar/Gregorian calendar)',
              '阴历/农历 (yīn lì/nóng lì - lunar calendar)',
              '节日 (jié rì - festival)',
              '假期 (jià qī - vacation period)',
              '工作日 (gōng zuò rì - weekday)',
              '属 (shǔ - to belong to [zodiac])'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '今年是龙年',
                  pinyin: 'Jīn nián shì lóng nián',
                  english: 'This year is the Year of the Dragon'),
              MandarinExampleItem(
                  mandarin: '春节是农历新年',
                  pinyin: 'Chūn jié shì nóng lì xīn nián',
                  english: 'Spring Festival is the Lunar New Year'),
              MandarinExampleItem(
                  mandarin: '你属什么？',
                  pinyin: 'Nǐ shǔ shén me?',
                  english: 'What\'s your zodiac animal?'),
            ],
          ),
          MandarinContentSection(
            id: 'days_week_detail',
            title: 'Days of the Week',
            content:
                'Use 星期 (xīng qī) + number, or 周 (zhōu) + number. Monday to Saturday use numbers 1-6. Sunday is 星期天 (xīng qī tiān) or 星期日 (xīng qī rì). To ask: 今天星期几？(jīn tiān xīng qī jǐ?) What day is today?',
            vocabulary: [
              '星期 (xīng qī - week)',
              '周 (zhōu - week)',
              '天 (tiān - day)',
              '日 (rì - day/sun)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '今天星期几？',
                  pinyin: 'Jīn tiān xīng qī jǐ?',
                  english: 'What day is today?'),
              MandarinExampleItem(
                  mandarin: '今天星期一。',
                  pinyin: 'Jīn tiān xīng qī yī.',
                  english: 'Today is Monday.'),
              MandarinExampleItem(
                  mandarin: '周末', pinyin: 'zhōu mò', english: 'weekend'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'How do you say "Friday" in Mandarin?',
                options: ['星期四', '星期五', '星期六', '星期天'],
                correctAnswer: 1,
                explanation: '星期五 (xīng qī wǔ) is Friday.',
              ),
            ],
          ),
          MandarinContentSection(
            id: 'months_detail',
            title: 'Months of the Year',
            content:
                'Months are number + 月 (yuè): 一月 (yī yuè) January through 十二月 (shí èr yuè) December. To ask: 几月？(jǐ yuè?) Which month? Current month: 这个月 (zhè ge yuè), last month: 上个月 (shàng ge yuè), next month: 下个月 (xià ge yuè).',
            vocabulary: [
              '月 (yuè - month)',
              '这个月 (zhè ge yuè - this month)',
              '上个月 (shàng ge yuè - last month)',
              '下个月 (xià ge yuè - next month)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '现在几月？',
                  pinyin: 'Xiàn zài jǐ yuè?',
                  english: 'What month is it now?'),
              MandarinExampleItem(
                  mandarin: '五月', pinyin: 'wǔ yuè', english: 'May'),
              MandarinExampleItem(
                  mandarin: '下个月见！',
                  pinyin: 'Xià ge yuè jiàn!',
                  english: 'See you next month!'),
            ],
          ),
          MandarinContentSection(
            id: 'dates_detail',
            title: 'Dates and Years',
            content:
                'Full date format: [year]年 (nián) [month]月 (yuè) [date]号 (hào)/日 (rì). Example: 2024年11月15号 (èr líng èr sì nián shí yī yuè shí wǔ hào) November 15, 2024. Yesterday: 昨天 (zuó tiān), today: 今天 (jīn tiān), tomorrow: 明天 (míng tiān).',
            vocabulary: [
              '年 (nián - year)',
              '号 (hào - date)',
              '今天 (jīn tiān - today)',
              '明天 (míng tiān - tomorrow)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '今天几号？',
                  pinyin: 'Jīn tiān jǐ hào?',
                  english: 'What\'s the date today?'),
              MandarinExampleItem(
                  mandarin: '十月一号',
                  pinyin: 'shí yuè yī hào',
                  english: 'October 1st'),
              MandarinExampleItem(
                  mandarin: '我的生日是五月二十号。',
                  pinyin: 'Wǒ de shēng rì shì wǔ yuè èr shí hào.',
                  english: 'My birthday is May 20th.'),
            ],
            practice: [
              MandarinPracticeItem(
                question:
                    'How do you ask "What\'s the date today?" in Mandarin?',
                options: ['今天星期几？', '今天几号？', '现在几点？', '今天几月？'],
                correctAnswer: 1,
                explanation: '今天几号？(Jīn tiān jǐ hào?) asks for the date.',
              ),
            ],
          ),
          MandarinContentSection(
            id: 'common_calendar_mistakes',
            title: 'Common Calendar Mistakes',
            content:
                '''**Mistake 1: Using Wrong Date Format**
❌ November 15, 2024 (English order in Chinese)
✅ 2024年11月15号 (year → month → date)
Always follow the hierarchical order from largest to smallest unit.

**Mistake 2: Saying Sunday Wrong**
❌ 星期七 (There is no "week seven")
✅ 星期天 or 星期日 or 周日
Sunday breaks the numerical pattern—memorize these forms.

**Mistake 3: Confusing Time Reference Patterns**
❌ 明周 or 去天 (mixing wrong prefixes)
✅ 下周 (next week), 昨天 (yesterday)
Each time unit has specific prefixes: 前/后 for 天, 上/下 for 周, 去/明 for 年.

**Mistake 4: Reading Years Wrong**
❌ 二千二十四年 (two thousand twenty-four)
✅ 二零二四年 (èr líng èr sì nián)
Read each digit separately in Chinese.

**Mistake 5: Using 号 in Formal Writing**
❌ 2024年11月15号 (in official documents)
✅ 2024年11月15日
Use 日 (rì) for formal/written contexts, 号 (hào) for spoken.

**Mistake 6: Wrong Measure Word**
❌ 一个星期一 (one Monday)
✅ 星期一 (Monday) or 一个星期 (one week)
Don't use 个 with days of the week.

**Mistake 7: Forgetting 这/那 with 个月**
❌ 个月我很忙 (which month?)
✅ 这个月我很忙 (this month I'm busy)
Always specify which month with 这/上/下.''',
            vocabulary: [
              '格式 (gé shì - format)',
              '正式 (zhèng shì - formal)',
              '口语 (kǒu yǔ - spoken language)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我的生日是一九九五年三月十二日',
                  pinyin: 'Wǒ de shēng rì shì yī jiǔ jiǔ wǔ nián sān yuè shí èr rì',
                  english: 'My birthday is March 12, 1995 (formal)'),
              MandarinExampleItem(
                  mandarin: '我们下个星期三见面',
                  pinyin: 'Wǒ men xià ge xīng qī sān jiàn miàn',
                  english: 'We\'ll meet next Wednesday'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'How do you read the year 2008 in Chinese?',
                options: ['二千零八年', '二零零八年', '二十零八年', '两千零八年'],
                correctAnswer: 1,
                explanation: 'Read each digit: 二零零八年 (èr líng líng bā nián).',
              ),
            ],
          ),
        ],
      ),
      MandarinTopicContent(
        id: 'time_words',
        title: 'Time-Related Words',
        description: 'Essential time vocabulary',
        color: Colors.lightGreen,
        icon: Icons.schedule,
        sections: [
          MandarinContentSection(
            id: 'time_words_in_depth',
            title: 'In-Depth Discussion: Time Reference Patterns',
            content:
                '''Understanding Chinese time reference words reveals elegant linguistic patterns:

**1. The Three-Tier Time Reference System**
Chinese has systematic prefixes for past and future across different time scales:

**For Days (天 tiān):**
- 前天 (qián tiān) - day before yesterday [前 = before/front]
- 昨天 (zuó tiān) - yesterday [unique word]
- 今天 (jīn tiān) - today [今 = current/now]
- 明天 (míng tiān) - tomorrow [明 = bright/clear]
- 后天 (hòu tiān) - day after tomorrow [后 = after/behind]

**For Weeks (周/星期):**
- 上(个)周 (shàng gè zhōu) - last week [上 = up/previous]
- 这(个)周 (zhè gè zhōu) - this week [这 = this]
- 下(个)周 (xià gè zhōu) - next week [下 = down/next]

**For Months (月 yuè):**
Same pattern as weeks: 上个月, 这个月, 下个月

**For Years (年 nián):**
- 前年 (qián nián) - year before last
- 去年 (qù nián) - last year [去 = go/past]
- 今年 (jīn nián) - this year
- 明年 (míng nián) - next year
- 后年 (hòu nián) - year after next

**2. Why Different Prefixes?**
The variation isn't random:
- 前/后 (qián/hòu) - spatial metaphors (front/back) for distant past/future
- 上/下 (shàng/xià) - vertical metaphors (up/down) for previous/next cycles
- 去/明 (qù/míng) - semantic: "gone year" vs "bright/coming year"
- 昨 (zuó) - unique classical character specifically for "yesterday"

**3. Counting Time Units**
When counting multiple units, use 个 (ge):
- 三个星期 (sān gè xīng qī) - three weeks
- 两个月 (liǎng gè yuè) - two months
- But NOT with days of week: ❌ 三个星期一

**4. Relative vs. Specific Time**
Chinese distinguishes clearly:
- Relative: 明天 (tomorrow - relative to now)
- Specific: 11月16号 (November 16 - absolute date)
- You can combine: 明天11月16号 (tomorrow, November 16)

**5. Time Adverbs Position**
Time words typically come before the verb or at sentence start:
- 明天我去北京 (Tomorrow I go to Beijing)
- 我明天去北京 (I tomorrow go to Beijing)
Both are correct, but first emphasizes time.

**6. Duration vs. Point in Time**
Clear distinction needed:
- Point: 星期一 (Monday - a point)
- Duration: 一个星期 (one week - a duration)
- Never mix: ❌ 我等了星期一

**7. The 每 (měi) Pattern**
For "every," use 每 + time unit:
- 每天 (měi tiān) - every day
- 每周 (měi zhōu) - every week
- 每个月 (měi gè yuè) - every month
- 每年 (měi nián) - every year

**8. Literary Time Expressions**
Classical Chinese has poetic time words still used:
- 翌日 (yì rì) - next day (literary)
- 隔天 (gé tiān) - alternate days
- 翌年 (yì nián) - following year (formal)
- 来年 (lái nián) - coming year

**9. Approximate Time**
- 前几天 (qián jǐ tiān) - a few days ago
- 过几天 (guò jǐ tiān) - in a few days
- 这几天 (zhè jǐ tiān) - these days/recently
- 那几天 (nà jǐ tiān) - those days

**10. Colloquial Shortcuts**
In casual speech:
- 上星期 often → 上礼拜 (lǐ bài - from Japanese 礼拝日)
- 明天见 → 明儿见 (míngr jiàn - Beijing dialect)
- Regional variations exist across China''',
            vocabulary: [
              '相对时间 (xiāng duì shí jiān - relative time)',
              '绝对时间 (jué duì shí jiān - absolute time)',
              '时间副词 (shí jiān fù cí - time adverb)',
              '每 (měi - every)',
              '前几天 (qián jǐ tiān - a few days ago)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我每天早上七点起床',
                  pinyin: 'Wǒ měi tiān zǎo shang qī diǎn qǐ chuáng',
                  english: 'I get up at 7am every day'),
              MandarinExampleItem(
                  mandarin: '前几天我见到了老朋友',
                  pinyin: 'Qián jǐ tiān wǒ jiàn dào le lǎo péng you',
                  english: 'A few days ago I met an old friend'),
              MandarinExampleItem(
                  mandarin: '这个月特别忙',
                  pinyin: 'Zhè ge yuè tè bié máng',
                  english: 'This month is especially busy'),
            ],
          ),
          MandarinContentSection(
            id: 'time_references',
            title: 'Time Reference Words',
            content:
                'Past: 昨天 (zuó tiān) yesterday, 前天 (qián tiān) day before yesterday, 上周 (shàng zhōu) last week, 去年 (qù nián) last year. Future: 明天 (míng tiān) tomorrow, 后天 (hòu tiān) day after tomorrow, 下周 (xià zhōu) next week, 明年 (míng nián) next year.',
            vocabulary: [
              '昨天 (zuó tiān - yesterday)',
              '前天 (qián tiān - day before yesterday)',
              '后天 (hòu tiān - day after tomorrow)',
              '去年 (qù nián - last year)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '昨天我去了学校。',
                  pinyin: 'Zuó tiān wǒ qù le xué xiào.',
                  english: 'I went to school yesterday.'),
              MandarinExampleItem(
                  mandarin: '明天见！',
                  pinyin: 'Míng tiān jiàn!',
                  english: 'See you tomorrow!'),
              MandarinExampleItem(
                  mandarin: '下周一',
                  pinyin: 'xià zhōu yī',
                  english: 'next Monday'),
            ],
          ),
          MandarinContentSection(
            id: 'time_reference_practice',
            title: 'Time Reference Common Mistakes',
            content:
                '''**Mistake 1: Mixing Prefix Systems**
❌ 明周 (míng zhōu) for "next week"
✅ 下周 (xià zhōu)
Use 下 (xià) for weeks/months, not 明 (míng).

**Mistake 2: Wrong Word Order**
❌ 我去明天学校
✅ 我明天去学校 or 明天我去学校
Time words come before the verb, not after.

**Mistake 3: Omitting 个 with Months**
❌ 上月我去了上海
✅ 上个月我去了上海
Months need 个 (ge) with 上/这/下.

**Mistake 4: Using 每个 Wrong**
❌ 每个天 (měi gè tiān)
✅ 每天 (měi tiān)
Don't use 个 after 每 with 天/年, but DO use it with 月/周.

**Mistake 5: Confusing Point vs. Duration**
❌ 我学了明天
✅ 我学了一天 (I studied for one day)
明天 is a time point, not a duration.''',
            vocabulary: [
              '时间点 (shí jiān diǎn - time point)',
              '时间段 (shí jiān duàn - time period)',
              '词序 (cí xù - word order)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我每个星期都去健身房',
                  pinyin: 'Wǒ měi gè xīng qī dōu qù jiàn shēn fáng',
                  english: 'I go to the gym every week'),
              MandarinExampleItem(
                  mandarin: '后天是我妈妈的生日',
                  pinyin: 'Hòu tiān shì wǒ mā ma de shēng rì',
                  english: 'The day after tomorrow is my mom\'s birthday'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'Which is correct for "last month"?',
                options: ['上月', '上个月', '去月', '前月'],
                correctAnswer: 1,
                explanation: '上个月 (shàng gè yuè) is correct. Months need 个.',
              ),
            ],
          ),
        ],
      ),
    ];
  }

  // Lesson 8 Topics - Advanced Vocabulary (Enhanced Version)
  static List<MandarinTopicContent> getLesson8Topics() {
    return [
      MandarinTopicContent(
        id: 'hospitality_vocab',
        title: 'Hospitality Industry Vocabulary',
        description: 'Essential terms for tourism and hospitality',
        color: Colors.amber,
        icon: Icons.business_center,
        sections: [
          // Introduction and Cultural Context
          MandarinContentSection(
            id: 'lesson_overview',
            title: 'Lesson 8: Introduction & Cultural Context',
            content:
                '''Welcome to Lesson 8! This lesson focuses on practical vocabulary for China's hospitality and food service industries.

WHY THIS LESSON MATTERS:
China's tourism sector is one of the world's largest. Whether you're traveling, working in hospitality, or conducting business, these phrases are essential for daily interactions.

CULTURAL INSIGHTS:
• Chinese hospitality emphasizes respect and formal service
• Use 您 (nín) instead of 你 (nǐ) in professional settings
• Hotels require passport registration by law
• Hot water (热水 - rè shuǐ) for tea is commonly requested
• One person typically pays for the entire meal (请客 - qǐng kè)
• Tipping is NOT customary in mainland China
• Calling "服务员！" loudly to get a waiter's attention is normal

LEARNING STRATEGY:
Practice phrases in realistic scenarios. Pair food vocabulary with taste descriptors for better retention. Role-play hotel check-ins and restaurant orders to build confidence.

TONE IMPORTANCE:
Pay attention to tones! 饭 (fàn - rice) vs 反 (fǎn - opposite), or 酒 (jiǔ - alcohol) vs 九 (jiǔ - nine) - small differences, big confusion!''',
            vocabulary: [],
            examples: [],
          ),
          
          // Hotel Vocabulary
          MandarinContentSection(
            id: 'hotel_vocab',
            title: 'Hotel Vocabulary',
            content:
                '''Complete hotel terms and phrases:

ACCOMMODATION TYPES:
宾馆 (bīn guǎn) - hotel/guesthouse (mid-range)
酒店 (jiǔ diàn) - hotel (more upscale)
旅馆 (lǚ guǎn) - inn/lodge (budget)
青年旅社 (qīng nián lǚ shè) - youth hostel

HOTEL AREAS:
大堂 (dà táng) - lobby
前台 (qián tái) - front desk/reception
电梯 (diàn tī) - elevator
楼梯 (lóu tī) - stairs
停车场 (tíng chē chǎng) - parking lot

ROOM TYPES:
单人间 (dān rén jiān) - single room
双人间 (shuāng rén jiān) - double room
标准间 (biāo zhǔn jiān) - standard room
套房 (tào fáng) - suite
豪华套房(háo huá tào fáng) - luxury suite

AMENITIES:
空调 (kōng tiáo) - air conditioning
暖气 (nuǎn qì) - heating
热水 (rè shuǐ) - hot water
WiFi (WiFi) - wireless internet
保险箱 (bǎo xiǎn xiāng) - safe
吹风机 (chuī fēng jī) - hair dryer

CULTURAL NOTE: Always carry your passport - hotels must register foreign guests with local police.''',
            vocabulary: [
              '酒店 (jiǔ diàn - hotel)',
              '房间 (fáng jiān - room)',
              '预订 (yù dìng - reservation)',
              '入住 (rù zhù - check in)',
              '退房 (tuì fáng - check out)',
              '房卡 (fáng kǎ - room card)',
              '押金 (yā jīn - deposit)',
              '发票 (fā piào - receipt/invoice)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我想预订一个房间。',
                  pinyin: 'Wǒ xiǎng yù dìng yí gè fáng jiān.',
                  english: 'I want to book a room.'),
              MandarinExampleItem(
                  mandarin: '这是您的房卡。',
                  pinyin: 'Zhè shì nín de fáng kǎ.',
                  english: 'This is your room card.'),
              MandarinExampleItem(
                  mandarin: '几点退房？',
                  pinyin: 'Jǐ diǎn tuì fáng?',
                  english: 'What time is check-out?'),
              MandarinExampleItem(
                  mandarin: '房间里有WiFi吗？',
                  pinyin: 'Fáng jiān lǐ yǒu WiFi ma?',
                  english: 'Is there WiFi in the room?'),
              MandarinExampleItem(
                  mandarin: '我需要加床。',
                  pinyin: 'Wǒ xū yào jiā chuáng.',
                  english: 'I need an extra bed.'),
              MandarinExampleItem(
                  mandarin: '空调坏了。',
                  pinyin: 'Kōng tiáo huài le.',
                  english: 'The air conditioning is broken.'),
              MandarinExampleItem(
                  mandarin: '请帮我叫出租车。',
                  pinyin: 'Qǐng bāng wǒ jiào chū zū chē.',
                  english: 'Please help me call a taxi.'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'What does "入住" (rù zhù) mean?',
                options: ['Check out', 'Check in', 'Reservation', 'Room service'],
                correctAnswer: 1,
                explanation: '入住 (rù zhù) means to check in to a hotel.',
              ),
              MandarinPracticeItem(
                question: 'How do you say "front desk" in Mandarin?',
                options: ['大堂 (dà táng)', '前台 (qián tái)', '房间 (fáng jiān)', '电梯 (diàn tī)'],
                correctAnswer: 1,
                explanation: '前台 (qián tái) is the front desk or reception area.',
              ),
              MandarinPracticeItem(
                question: 'Which room type is for one person?',
                options: ['双人间 (shuāng rén jiān)', '套房 (tào fáng)', '单人间 (dān rén jiān)', '标准间 (biāo zhǔn jiān)'],
                correctAnswer: 2,
                explanation: '单人间 (dān rén jiān) means single room.',
              ),
            ],
          ),
          
          // Restaurant Vocabulary
          MandarinContentSection(
            id: 'restaurant_vocab',
            title: 'Restaurant Vocabulary',
            content:
                '''Essential dining terms and phrases:

RESTAURANT TYPES:
餐厅 (cān tīng) - restaurant
饭店 (fàn diàn) - restaurant
快餐 (kuài cān) - fast food
自助餐 (zì zhù cān) - buffet
火锅 (huǒ guō) - hot pot restaurant
茶馆 (chá guǎn) - teahouse
小吃店 (xiǎo chī diàn) - snack shop

STAFF & ROLES:
服务员 (fú wù yuán) - waiter/waitress
厨师 (chú shī) - chef
经理 (jīng lǐ) - manager
收银员 (shōu yín yuán) - cashier

MEAL COMPONENTS:
主菜 (zhǔ cài) - main course
前菜 (qián cài) - appetizer
甜点 (tián diǎn) - dessert
饮料 (yǐn liào) - beverage
汤 (tāng) - soup
配菜 (pèi cài) - side dish

DINING ACTIONS:
预订 (yù dìng) - to make a reservation
点菜 (diǎn cài) - to order food
上菜 (shàng cài) - to serve dishes
加菜 (jiā cài) - to add more dishes
打包 (dǎ bāo) - to pack (leftovers)

CULTURAL TIP: It's polite to wait until everyone is served before eating. The host usually orders for the table.''',
            vocabulary: [
              '菜单 (cài dān - menu)',
              '点菜 (diǎn cài - to order)',
              '买单 (mǎi dān - bill/check)',
              '小费 (xiǎo fèi - tip)',
              '筷子 (kuài zi - chopsticks)',
              '勺子 (sháo zi - spoon)',
              '盘子 (pán zi - plate)',
              '碗 (wǎn - bowl)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我要点菜。',
                  pinyin: 'Wǒ yào diǎn cài.',
                  english: 'I want to order.'),
              MandarinExampleItem(
                  mandarin: '这道菜很好吃。',
                  pinyin: 'Zhè dào cài hěn hǎo chī.',
                  english: 'This dish is delicious.'),
              MandarinExampleItem(
                  mandarin: '请给我一杯水。',
                  pinyin: 'Qǐng gěi wǒ yì bēi shuǐ.',
                  english: 'Please give me a glass of water.'),
              MandarinExampleItem(
                  mandarin: '买单，谢谢。',
                  pinyin: 'Mǎi dān, xiè xie.',
                  english: 'Check please, thank you.'),
              MandarinExampleItem(
                  mandarin: '有英文菜单吗？',
                  pinyin: 'Yǒu yīng wén cài dān ma?',
                  english: 'Do you have an English menu?'),
              MandarinExampleItem(
                  mandarin: '我是素食者。',
                  pinyin: 'Wǒ shì sù shí zhě.',
                  english: 'I am a vegetarian.'),
              MandarinExampleItem(
                  mandarin: '不要辣椒。',
                  pinyin: 'Bú yào là jiāo.',
                  english: 'No chili peppers.'),
              MandarinExampleItem(
                  mandarin: '可以打包吗？',
                  pinyin: 'Kě yǐ dǎ bāo ma?',
                  english: 'Can I get this to go?'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'What is the proper way to ask for the bill?',
                options: ['小费 (xiǎo fèi)', '买单 (mǎi dān)', '菜单 (cài dān)', '点菜 (diǎn cài)'],
                correctAnswer: 1,
                explanation: '买单 (mǎi dān) means to ask for the bill or check.',
              ),
              MandarinPracticeItem(
                question: 'How do you say "chopsticks"?',
                options: ['勺子 (sháo zi)', '筷子 (kuài zi)', '盘子 (pán zi)', '碗 (wǎn)'],
                correctAnswer: 1,
                explanation: '筷子 (kuài zi) means chopsticks.',
              ),
              MandarinPracticeItem(
                question: 'What does "打包" (dǎ bāo) mean?',
                options: ['To order', 'To pay', 'To pack leftovers', 'To make a reservation'],
                correctAnswer: 2,
                explanation: '打包 (dǎ bāo) means to pack food to take away.',
              ),
            ],
          ),
          
          // Tourism Vocabulary
          MandarinContentSection(
            id: 'tourism_vocab',
            title: 'Tourism Vocabulary',
            content:
                '''Travel and tourism terms:

ATTRACTIONS:
景点 (jǐng diǎn) - tourist attraction
名胜古迹 (míng shèng gǔ jì) - historic sites
博物馆 (bó wù guǎn) - museum
美术馆 (měi shù guǎn) - art gallery
公园 (gōng yuán) - park
寺庙 (sì miào) - temple
长城 (cháng chéng) - Great Wall
故宫 (gù gōng) - Forbidden City

TOURISM SERVICES:
导游 (dǎo yóu) - tour guide
旅行社 (lǚ xíng shè) - travel agency
游客 (yóu kè) - tourist
纪念品 (jì niàn pǐn) - souvenir
门票 (mén piào) - admission ticket
地图 (dì tú) - map
照相 (zhào xiàng) - to take photos

TRAVEL LOGISTICS:
旅游 (lǚ yóu) - tourism/travel
行程 (xíng chéng) - itinerary
团队游 (tuán duì yóu) - group tour
自由行 (zì yóu xíng) - independent travel

SAFETY TIP: Keep copies of important documents. Tourist areas can be crowded, so watch your belongings.''',
            vocabulary: [
              '旅游 (lǚ yóu - tourism/travel)',
              '景点 (jǐng diǎn - attraction)',
              '导游 (dǎo yóu - tour guide)',
              '门票 (mén piào - ticket)',
              '纪念品 (jì niàn pǐn - souvenir)',
              '地图 (dì tú - map)',
              '拍照 (pāi zhào - take a photo)',
              '开放时间 (kāi fàng shí jiān - opening hours)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '这个景点很有名。',
                  pinyin: 'Zhè ge jǐng diǎn hěn yǒu míng.',
                  english: 'This attraction is very famous.'),
              MandarinExampleItem(
                  mandarin: '门票多少钱？',
                  pinyin: 'Mén piào duō shao qián?',
                  english: 'How much is the ticket?'),
              MandarinExampleItem(
                  mandarin: '我想买纪念品。',
                  pinyin: 'Wǒ xiǎng mǎi jì niàn pǐn.',
                  english: 'I want to buy souvenirs.'),
              MandarinExampleItem(
                  mandarin: '可以拍照吗？',
                  pinyin: 'Kě yǐ pāi zhào ma?',
                  english: 'Can I take photos?'),
              MandarinExampleItem(
                  mandarin: '洗手间在哪里？',
                  pinyin: 'Xǐ shǒu jiān zài nǎ lǐ?',
                  english: 'Where is the restroom?'),
              MandarinExampleItem(
                  mandarin: '有学生折扣吗？',
                  pinyin: 'Yǒu xué sheng zhé kòu ma?',
                  english: 'Is there a student discount?'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'What does "导游" (dǎo yóu) mean?',
                options: ['Tourist', 'Tour guide', 'Travel agency', 'Souvenir'],
                correctAnswer: 1,
                explanation: '导游 (dǎo yóu) means tour guide.',
              ),
              MandarinPracticeItem(
                question: 'How do you ask "Can I take photos?"',
                options: ['可以拍照吗？', '门票多少钱？', '洗手间在哪里？', '有地图吗？'],
                correctAnswer: 0,
                explanation: '可以拍照吗？(Kě yǐ pāi zhào ma?) means "Can I take photos?"',
              ),
            ],
          ),
        ],
      ),
      
      // Food and Drinks Topic
      MandarinTopicContent(
        id: 'food_drinks',
        title: 'Food and Drinks',
        description: 'Common Chinese food and beverage vocabulary',
        color: Colors.orange,
        icon: Icons.restaurant_menu,
        sections: [
          // Chinese Dishes
          MandarinContentSection(
            id: 'chinese_dishes',
            title: 'Chinese Dishes',
            content:
                '''Popular Chinese dishes and staples:

STAPLE FOODS:
米饭 (mǐ fàn) - steamed rice
面条 (miàn tiáo) - noodles
馒头 (mán tou) - steamed bread
饺子 (jiǎo zi) - dumplings
包子 (bāo zi) - steamed buns
炒饭 (chǎo fàn) - fried rice
粥 (zhōu) - congee/rice porridge
春卷 (chūn juǎn) - spring rolls

FAMOUS DISHES:
宫保鸡丁 (gōng bǎo jī dīng) - kung pao chicken
麻婆豆腐 (má pó dòu fu) - mapo tofu
北京烤鸭 (běi jīng kǎo yā) - Peking duck
糖醋里脊 (táng cù lǐ jǐ) - sweet and sour pork
回锅肉 (huí guō ròu) - twice-cooked pork
鱼香肉丝 (yú xiāng ròu sī) - fish-flavored shredded pork
青椒肉丝 (qīng jiāo ròu sī) - green pepper with shredded pork

COOKING METHODS:
炒 (chǎo) - stir-fry
煮 (zhǔ) - boil
蒸 (zhēng) - steam
烤 (kǎo) - roast/grill
炸 (zhá) - deep fry
炖 (dùn) - stew

REGIONAL NOTE: Northern China favors wheat-based foods (noodles, buns), while Southern China prefers rice. Sichuan is famous for spicy food, Cantonese cuisine is mild and fresh.''',
            vocabulary: [
              '米饭 (mǐ fàn - rice)',
              '面条 (miàn tiáo - noodles)',
              '饺子 (jiǎo zi - dumplings)',
              '包子 (bāo zi - steamed buns)',
              '豆腐 (dòu fu - tofu)',
              '鸡肉 (jī ròu - chicken)',
              '猪肉 (zhū ròu - pork)',
              '牛肉 (niú ròu - beef)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我想吃饺子。',
                  pinyin: 'Wǒ xiǎng chī jiǎo zi.',
                  english: 'I want to eat dumplings.'),
              MandarinExampleItem(
                  mandarin: '这个包子很好吃。',
                  pinyin: 'Zhè ge bāo zi hěn hǎo chī.',
                  english: 'This steamed bun is delicious.'),
              MandarinExampleItem(
                  mandarin: '来一碗面条。',
                  pinyin: 'Lái yì wǎn miàn tiáo.',
                  english: 'Bring a bowl of noodles.'),
              MandarinExampleItem(
                  mandarin: '我不吃猪肉。',
                  pinyin: 'Wǒ bù chī zhū ròu.',
                  english: 'I don\'t eat pork.'),
              MandarinExampleItem(
                  mandarin: '有素菜吗？',
                  pinyin: 'Yǒu sù cài ma?',
                  english: 'Do you have vegetarian dishes?'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'What is "饺子" (jiǎo zi)?',
                options: ['Noodles', 'Dumplings', 'Rice', 'Steamed buns'],
                correctAnswer: 1,
                explanation: '饺子 (jiǎo zi) are dumplings, a popular Chinese food.',
              ),
              MandarinPracticeItem(
                question: 'Which cooking method means "stir-fry"?',
                options: ['煮 (zhǔ)', '炒 (chǎo)', '蒸 (zhēng)', '烤 (kǎo)'],
                correctAnswer: 1,
                explanation: '炒 (chǎo) means to stir-fry.',
              ),
            ],
          ),
          
          // Beverages
          MandarinContentSection(
            id: 'beverages',
            title: 'Beverages',
            content:
                '''Common drinks in Chinese culture:

NON-ALCOHOLIC:
水 (shuǐ) - water
茶 (chá) - tea
绿茶 (lǜ chá) - green tea
红茶 (hóng chá) - black tea
咖啡 (kā fēi) - coffee
果汁 (guǒ zhī) - juice
橙汁 (chéng zhī) - orange juice
可乐 (kě lè) - cola
牛奶 (niú nǎi) - milk
豆浆 (dòu jiāng) - soy milk
酸奶 (suān nǎi) - yogurt
奶茶 (nǎi chá) - milk tea

ALCOHOLIC:
啤酒 (pí jiǔ) - beer
红酒 (hóng jiǔ) - red wine
白酒 (bái jiǔ) - Chinese liquor
黄酒 (huáng jiǔ) - rice wine

TEMPERATURE:
冰的 (bīng de) - cold/iced
热的 (rè de) - hot
温的 (wēn de) - warm
常温 (cháng wēn) - room temperature

CULTURAL NOTE: Tea culture is ancient in China. Serving tea shows respect. Hot water is preferred over cold - requesting 热水 (rè shuǐ) is common even in summer!''',
            vocabulary: [
              '茶 (chá - tea)',
              '咖啡 (kā fēi - coffee)',
              '果汁 (guǒ zhī - juice)',
              '啤酒 (pí jiǔ - beer)',
              '水 (shuǐ - water)',
              '奶茶 (nǎi chá - milk tea)',
              '冰 (bīng - ice)',
              '热 (rè - hot)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我要一杯茶。',
                  pinyin: 'Wǒ yào yì bēi chá.',
                  english: 'I want a cup of tea.'),
              MandarinExampleItem(
                  mandarin: '来一瓶啤酒。',
                  pinyin: 'Lái yì píng pí jiǔ.',
                  english: 'Bring a bottle of beer.'),
              MandarinExampleItem(
                  mandarin: '你喝什么？',
                  pinyin: 'Nǐ hē shén me?',
                  english: 'What do you drink?'),
              MandarinExampleItem(
                  mandarin: '要冰的还是热的？',
                  pinyin: 'Yào bīng de hái shì rè de?',
                  english: 'Do you want it cold or hot?'),
              MandarinExampleItem(
                  mandarin: '不要加糖。',
                  pinyin: 'Bú yào jiā táng.',
                  english: 'No sugar, please.'),
              MandarinExampleItem(
                  mandarin: '来杯奶茶。',
                  pinyin: 'Lái bēi nǎi chá.',
                  english: 'Bring a milk tea.'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'What is "豆浆" (dòu jiāng)?',
                options: ['Milk', 'Soy milk', 'Yogurt', 'Juice'],
                correctAnswer: 1,
                explanation: '豆浆 (dòu jiāng) is soy milk, a popular breakfast drink.',
              ),
              MandarinPracticeItem(
                question: 'How do you say "iced/cold" in Chinese?',
                options: ['热的 (rè de)', '温的 (wēn de)', '冰的 (bīng de)', '常温 (cháng wēn)'],
                correctAnswer: 2,
                explanation: '冰的 (bīng de) means iced or cold.',
              ),
            ],
          ),
          
          // Taste and Flavors
          MandarinContentSection(
            id: 'taste_flavors',
            title: 'Taste and Flavors',
            content:
                '''Describing taste and flavors:

BASIC TASTES:
好吃 (hǎo chī) - delicious/tasty
难吃 (nán chī) - bad-tasting
甜 (tián) - sweet
酸 (suān) - sour
苦 (kǔ) - bitter
辣 (là) - spicy/hot
咸 (xián) - salty
淡 (dàn) - bland/mild
香 (xiāng) - fragrant/aromatic

TEXTURE & QUALITY:
嫩 (nèn) - tender
老 (lǎo) - tough/overcooked
脆 (cuì) - crispy
软 (ruǎn) - soft
硬 (yìng) - hard
油腻 (yóu nì) - oily/greasy
清淡 (qīng dàn) - light/mild
新鲜 (xīn xiān) - fresh

INTENSITY:
很 (hěn) - very
太 (tài) - too
有点 (yǒu diǎn) - a little bit
不太 (bú tài) - not very
特别 (tè bié) - especially

USAGE TIP: Chinese often describe food as 香 (xiāng - fragrant) rather than just 好吃 (delicious). It's a high compliment!''',
            vocabulary: [
              '好吃 (hǎo chī - delicious)',
              '辣 (là - spicy)',
              '甜 (tián - sweet)',
              '咸 (xián - salty)',
              '酸 (suān - sour)',
              '苦 (kǔ - bitter)',
              '香 (xiāng - fragrant)',
              '新鲜 (xīn xiān - fresh)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '这个菜很辣。',
                  pinyin: 'Zhè ge cài hěn là.',
                  english: 'This dish is very spicy.'),
              MandarinExampleItem(
                  mandarin: '太甜了。',
                  pinyin: 'Tài tián le.',
                  english: 'Too sweet.'),
              MandarinExampleItem(
                  mandarin: '不要太咸。',
                  pinyin: 'Bú yào tài xián.',
                  english: 'Don\'t make it too salty.'),
              MandarinExampleItem(
                  mandarin: '很香！',
                  pinyin: 'Hěn xiāng!',
                  english: 'Very fragrant!'),
              MandarinExampleItem(
                  mandarin: '有点酸。',
                  pinyin: 'Yǒu diǎn suān.',
                  english: 'A little bit sour.'),
              MandarinExampleItem(
                  mandarin: '这个肉很嫩。',
                  pinyin: 'Zhè ge ròu hěn nèn.',
                  english: 'This meat is very tender.'),
              MandarinExampleItem(
                  mandarin: '太油腻了。',
                  pinyin: 'Tài yóu nì le.',
                  english: 'Too oily.'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'What does "香" (xiāng) mean?',
                options: ['Spicy', 'Sweet', 'Fragrant', 'Salty'],
                correctAnswer: 2,
                explanation: '香 (xiāng) means fragrant or aromatic, a high compliment for food.',
              ),
              MandarinPracticeItem(
                question: 'How do you say "too spicy"?',
                options: ['很辣 (hěn là)', '太辣 (tài là)', '有点辣 (yǒu diǎn là)', '不太辣 (bú tài là)'],
                correctAnswer: 1,
                explanation: '太辣 (tài là) means "too spicy".',
              ),
              MandarinPracticeItem(
                question: 'Which word describes "tender" meat?',
                options: ['老 (lǎo)', '嫩 (nèn)', '硬 (yìng)', '脆 (cuì)'],
                correctAnswer: 1,
                explanation: '嫩 (nèn) means tender, used to describe well-cooked, soft meat.',
              ),
            ],
          ),
          
          // Dietary Restrictions & Preferences
          MandarinContentSection(
            id: 'dietary_restrictions',
            title: 'Dietary Restrictions & Preferences',
            content:
                '''Important phrases for dietary needs:

DIETARY TYPES:
素食 (sù shí) - vegetarian
素食者 (sù shí zhě) - vegetarian person
严格素食 (yán gé sù shí) - vegan
清真 (qīng zhēn) - halal
海鲜 (hǎi xiān) - seafood

ALLERGIES & RESTRICTIONS:
过敏 (guò mǐn) - allergy
对...过敏 (duì...guò mǐn) - allergic to...
不能吃 (bù néng chī) - cannot eat
不喜欢 (bù xǐ huan) - don't like
忌口 (jì kǒu) - dietary restrictions

COMMON INGREDIENTS TO AVOID:
花生 (huā shēng) - peanuts
海鲜 (hǎi xiān) - seafood
鸡蛋 (jī dàn) - eggs
牛奶 (niú nǎi) - dairy/milk
大蒜 (dà suàn) - garlic
葱 (cōng) - green onions
香菜 (xiāng cài) - cilantro
味精 (wèi jīng) - MSG

USEFUL PHRASES:
不要放... (bú yào fàng...) - don't put...
没有...的菜 (méi yǒu...de cài) - dishes without...
可以不加...吗？(kě yǐ bù jiā...ma?) - can you not add...?

CULTURAL NOTE: Vegetarianism is well-understood due to Buddhist traditions. However, veganism is less common, so be specific about no eggs, dairy, or animal products.''',
            vocabulary: [
              '素食 (sù shí - vegetarian)',
              '过敏 (guò mǐn - allergy)',
              '不能吃 (bù néng chī - cannot eat)',
              '海鲜 (hǎi xiān - seafood)',
              '花生 (huā shēng - peanuts)',
              '鸡蛋 (jī dàn - eggs)',
              '不要放 (bú yào fàng - don\'t put)',
              '清真 (qīng zhēn - halal)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '我是素食者。',
                  pinyin: 'Wǒ shì sù shí zhě.',
                  english: 'I am a vegetarian.'),
              MandarinExampleItem(
                  mandarin: '我对花生过敏。',
                  pinyin: 'Wǒ duì huā shēng guò mǐn.',
                  english: 'I am allergic to peanuts.'),
              MandarinExampleItem(
                  mandarin: '不要放辣椒。',
                  pinyin: 'Bú yào fàng là jiāo.',
                  english: 'Don\'t put chili peppers.'),
              MandarinExampleItem(
                  mandarin: '有没有素菜？',
                  pinyin: 'Yǒu méi yǒu sù cài?',
                  english: 'Do you have vegetarian dishes?'),
              MandarinExampleItem(
                  mandarin: '我不吃海鲜。',
                  pinyin: 'Wǒ bù chī hǎi xiān.',
                  english: 'I don\'t eat seafood.'),
              MandarinExampleItem(
                  mandarin: '可以不加味精吗？',
                  pinyin: 'Kě yǐ bù jiā wèi jīng ma?',
                  english: 'Can you not add MSG?'),
              MandarinExampleItem(
                  mandarin: '我需要清真食品。',
                  pinyin: 'Wǒ xū yào qīng zhēn shí pǐn.',
                  english: 'I need halal food.'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'How do you say "I am allergic to..."?',
                options: ['我喜欢...', '我对...过敏', '我不喜欢...', '我想要...'],
                correctAnswer: 1,
                explanation: '我对...过敏 (wǒ duì...guò mǐn) means "I am allergic to..."',
              ),
              MandarinPracticeItem(
                question: 'What does "素食" (sù shí) mean?',
                options: ['Seafood', 'Vegetarian', 'Halal', 'Spicy food'],
                correctAnswer: 1,
                explanation: '素食 (sù shí) means vegetarian food or diet.',
              ),
              MandarinPracticeItem(
                question: 'How do you request "Don\'t put MSG"?',
                options: ['不要味精', '要味精', '有味精吗？', '味精很好'],
                correctAnswer: 0,
                explanation: '不要味精 (bú yào wèi jīng) means "don\'t put MSG" or "no MSG please".',
              ),
            ],
          ),
          
          // Common Restaurant Situations
          MandarinContentSection(
            id: 'restaurant_situations',
            title: 'Common Restaurant Situations',
            content:
                '''Practical phrases for real restaurant scenarios:

MAKING RESERVATIONS:
我想订位。(wǒ xiǎng dìng wèi) - I want to make a reservation
几个人？(jǐ ge rén?) - How many people?
今晚七点 (jīn wǎn qī diǎn) - tonight at 7pm
有位子吗？(yǒu wèi zi ma?) - Do you have seats available?

ARRIVING:
有预订吗？(yǒu yù dìng ma?) - Do you have a reservation?
吸烟区还是非吸烟区？(xī yān qū hái shì fēi xī yān qū?) - Smoking or non-smoking section?
靠窗的位子 (kào chuāng de wèi zi) - window seat
等位 (děng wèi) - to wait for a table

ORDERING:
推荐什么？(tuī jiàn shén me?) - What do you recommend?
招牌菜是什么？(zhāo pái cài shì shén me?) - What's the signature dish?
这个怎么做的？(zhè ge zěn me zuò de?) - How is this made?
够了 (gòu le) - that's enough (food)
再来一份 (zài lái yí fèn) - one more order of this

DURING THE MEAL:
再来一瓶啤酒 (zài lái yì píng pí jiǔ) - another bottle of beer
请加热一下 (qǐng jiā rè yí xià) - please heat this up
这个不是我点的 (zhè ge bú shì wǒ diǎn de) - this isn't what I ordered
好吃极了！(hǎo chī jí le!) - extremely delicious!

PAYING:
可以刷卡吗？(kě yǐ shuā kǎ ma?) - Can I pay by card?
可以用微信支付吗？(kě yǐ yòng wēi xìn zhī fù ma?) - Can I use WeChat Pay?
支付宝 (zhī fù bǎo) - Alipay
发票 (fā piào) - receipt/invoice
AA制 (AA zhì) - split the bill (go Dutch)

PROBLEMS:
太慢了 (tài màn le) - too slow
菜还没来 (cài hái méi lái) - the food hasn't arrived yet
有问题 (yǒu wèn tí) - there's a problem
叫经理来 (jiào jīng lǐ lái) - call the manager

CULTURAL TIP: Chinese often order family-style with shared dishes in the center. It's polite to let elders or guests choose dishes first.''',
            vocabulary: [
              '订位 (dìng wèi - make reservation)',
              '推荐 (tuī jiàn - recommend)',
              '招牌菜 (zhāo pái cài - signature dish)',
              '刷卡 (shuā kǎ - pay by card)',
              '微信支付 (wēi xìn zhī fù - WeChat Pay)',
              '支付宝 (zhī fù bǎo - Alipay)',
              '发票 (fā piào - receipt)',
              'AA制 (AA zhì - split bill)'
            ],
            examples: [
              MandarinExampleItem(
                  mandarin: '推荐什么菜？',
                  pinyin: 'Tuī jiàn shén me cài?',
                  english: 'What dishes do you recommend?'),
              MandarinExampleItem(
                  mandarin: '可以刷卡吗？',
                  pinyin: 'Kě yǐ shuā kǎ ma?',
                  english: 'Can I pay by card?'),
              MandarinExampleItem(
                  mandarin: '我们AA制吧。',
                  pinyin: 'Wǒ men AA zhì ba.',
                  english: 'Let\'s split the bill.'),
              MandarinExampleItem(
                  mandarin: '招牌菜是什么？',
                  pinyin: 'Zhāo pái cài shì shén me?',
                  english: 'What\'s the signature dish?'),
              MandarinExampleItem(
                  mandarin: '可以用微信支付吗？',
                  pinyin: 'Kě yǐ yòng wēi xìn zhī fù ma?',
                  english: 'Can I use WeChat Pay?'),
            ],
            practice: [
              MandarinPracticeItem(
                question: 'What does "招牌菜" (zhāo pái cài) mean?',
                options: ['Side dish', 'Signature dish', 'Breakfast', 'Dessert'],
                correctAnswer: 1,
                explanation: '招牌菜 (zhāo pái cài) means the signature or specialty dish of a restaurant.',
              ),
              MandarinPracticeItem(
                question: 'How do you ask if you can pay by card?',
                options: ['可以刷卡吗？', '买单吗？', '多少钱？', '有发票吗？'],
                correctAnswer: 0,
                explanation: '可以刷卡吗？(Kě yǐ shuā kǎ ma?) means "Can I pay by card?"',
              ),
            ],
          ),
          
          // Review and Practice
          MandarinContentSection(
            id: 'lesson_review',
            title: 'Lesson 8 Review & Key Takeaways',
            content:
                '''Congratulations on completing Lesson 8! Let's review the key concepts:

KEY VOCABULARY GROUPS:
1. HOTEL TERMS: 酒店, 房间, 预订, 入住, 退房, 前台
2. RESTAURANT TERMS: 餐厅, 菜单, 点菜, 买单, 服务员
3. FOOD & DRINKS: 米饭, 面条, 饺子, 茶, 咖啡, 啤酒
4. TASTE DESCRIPTORS: 好吃, 辣, 甜, 咸, 香
5. TOURISM TERMS: 旅游, 景点, 导游, 门票, 纪念品

PRACTICAL SKILLS YOU'VE LEARNED:
✓ Checking into hotels and requesting amenities
✓ Ordering food and drinks in restaurants
✓ Describing taste preferences and dietary restrictions
✓ Asking about tourist attractions and buying tickets
✓ Handling payment and common service situations

CULTURAL INSIGHTS REVIEW:
• Use formal language (您) in service settings
• One person typically pays the restaurant bill
• Tipping is not customary in mainland China
• Hot water is preferred even in summer
• Tea culture shows respect and hospitality
• Vegetarianism is understood; veganism requires explanation
• WeChat Pay and Alipay are more common than cards
• Family-style dining with shared dishes is the norm

PRONUNCIATION REMINDERS:
• Pay attention to tones: 饭 (fàn) vs 反 (fǎn)
• Practice measure words: 一杯茶 (yì bēi chá), 一碗面 (yì wǎn miàn)
• Master the "ü" sound in: 旅游 (lǚ yóu), 绿茶 (lǜ chá)

NEXT STEPS:
1. Practice ordering at a Chinese restaurant
2. Role-play hotel check-in scenarios
3. Watch Chinese food vlogs or travel shows
4. Try describing tastes of your meals in Chinese
5. Memorize at least 10 dishes you like

CONVERSATION PRACTICE:
Try combining phrases from different sections:
"我想订位。两个人，今晚七点。我是素食者，有素菜吗？"
(I want to make a reservation. Two people, tonight at 7pm. I'm vegetarian, do you have vegetarian dishes?)

Remember: Language learning is like cooking - you need to practice the recipe many times before it becomes natural. Don't be afraid to make mistakes in real situations. Chinese people appreciate foreigners who try to speak their language!

加油！(jiā yóu - Keep going! You can do it!)''',
            vocabulary: [],
            examples: [],
            practice: [
              MandarinPracticeItem(
                question: 'COMPREHENSIVE: You arrive at a hotel. What\'s the first thing you say?',
                options: [
                  '我要退房。(I want to check out)',
                  '我想预订房间。(I want to book a room)',
                  '房间在哪里？(Where is the room?)',
                  '几点吃早餐？(What time is breakfast?)'
                ],
                correctAnswer: 1,
                explanation: '我想预订房间 is appropriate when arriving to book or check in. If you already have a reservation, you could also say 我有预订 (I have a reservation).',
              ),
              MandarinPracticeItem(
                question: 'COMPREHENSIVE: A waiter asks "要冰的还是热的？" What is he asking?',
                options: [
                  'Do you want spicy or mild?',
                  'Do you want meat or vegetables?',
                  'Do you want cold or hot?',
                  'Do you want large or small?'
                ],
                correctAnswer: 2,
                explanation: '要冰的还是热的？(Yào bīng de hái shì rè de?) means "Do you want it cold or hot?" - a common question about beverage temperature.',
              ),
              MandarinPracticeItem(
                question: 'COMPREHENSIVE: You want to pay. What do you say?',
                options: ['谢谢 (thank you)', '买单 (check please)', '好吃 (delicious)', '再见 (goodbye)'],
                correctAnswer: 1,
                explanation: '买单 (mǎi dān) is how you ask for the bill/check in a restaurant.',
              ),
              MandarinPracticeItem(
                question: 'SCENARIO: You\'re allergic to peanuts. What phrase do you need?',
                options: [
                  '我喜欢花生 (I like peanuts)',
                  '我对花生过敏 (I\'m allergic to peanuts)',
                  '花生很好吃 (peanuts are delicious)',
                  '没有花生 (there are no peanuts)'
                ],
                correctAnswer: 1,
                explanation: '我对花生过敏 (wǒ duì huā shēng guò mǐn) means "I am allergic to peanuts" - a crucial phrase for safety.',
              ),
              MandarinPracticeItem(
                question: 'SCENARIO: The dish is too spicy. What do you say?',
                options: ['很好吃 (very delicious)', '太辣了 (too spicy)', '很香 (very fragrant)', '不够咸 (not salty enough)'],
                correctAnswer: 1,
                explanation: '太辣了 (tài là le) means "too spicy" - use this if the dish is uncomfortably hot.',
              ),
            ],
          ),
        ],
      ),
    ];
  }
  // Enhanced Lesson 9 Topics - Conversational Mandarin & Comprehensive Review
static List<MandarinTopicContent> getLesson9Topics() {
  return [
    MandarinTopicContent(
      id: 'daily_conversations',
      title: 'Daily Conversations',
      description: 'Master common conversation patterns and question structures',
      color: Colors.cyan,
      icon: Icons.chat,
      sections: [
        MandarinContentSection(
          id: 'asking_questions',
          title: 'Asking Questions',
          content:
              'Mandarin questions use specific question words and particles. Understanding question patterns is essential for daily communication.\n\n'
              'Core Question Words:\n'
              '• 什么 (shén me) - what: Used for asking about things, actions, or identities\n'
              '• 谁 (shéi/shuí) - who: For asking about people\n'
              '• 哪里/哪儿 (nǎ lǐ/nǎr) - where: For asking about locations\n'
              '• 什么时候 (shén me shí hou) - when: For asking about time\n'
              '• 为什么 (wèi shén me) - why: For asking about reasons\n'
              '• 怎么 (zěn me) - how: For asking about methods or ways\n'
              '• 多少 (duō shao) - how much/many: For quantities (typically informal counting)\n'
              '• 几 (jǐ) - how many: For small quantities (usually under 10) with measure words\n\n'
              'Question Particle 吗 (ma): Add to statements to form yes/no questions.\n'
              'Pattern: Statement + 吗？\n'
              'Example: 你好吗？(Nǐ hǎo ma?) - Are you well?\n\n'
              'Cultural Note: Direct questions are acceptable in Mandarin. There\'s no need to be overly indirect as in some Western cultures.',
          vocabulary: [
            '什么 (shén me - what)',
            '谁 (shéi - who)',
            '哪里 (nǎ lǐ - where)',
            '哪儿 (nǎr - where, colloquial)',
            '怎么 (zěn me - how)',
            '为什么 (wèi shén me - why)',
            '什么时候 (shén me shí hou - when)',
            '多少 (duō shao - how much/many)',
            '几 (jǐ - how many, small numbers)',
            '哪个 (nǎ ge - which one)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这是什么？',
                pinyin: 'Zhè shì shén me?',
                english: 'What is this?'),
            MandarinExampleItem(
                mandarin: '你是谁？',
                pinyin: 'Nǐ shì shéi?',
                english: 'Who are you?'),
            MandarinExampleItem(
                mandarin: '厕所在哪里？',
                pinyin: 'Cè suǒ zài nǎ lǐ?',
                english: 'Where is the restroom?'),
            MandarinExampleItem(
                mandarin: '怎么去机场？',
                pinyin: 'Zěn me qù jī chǎng?',
                english: 'How do I get to the airport?'),
            MandarinExampleItem(
                mandarin: '你为什么学中文？',
                pinyin: 'Nǐ wèi shén me xué Zhōng wén?',
                english: 'Why are you learning Chinese?'),
            MandarinExampleItem(
                mandarin: '你什么时候来？',
                pinyin: 'Nǐ shén me shí hou lái?',
                english: 'When will you come?'),
            MandarinExampleItem(
                mandarin: '这个多少钱？',
                pinyin: 'Zhè ge duō shao qián?',
                english: 'How much is this?'),
            MandarinExampleItem(
                mandarin: '你有几个孩子？',
                pinyin: 'Nǐ yǒu jǐ ge hái zi?',
                english: 'How many children do you have?'),
            MandarinExampleItem(
                mandarin: '你喜欢哪个？',
                pinyin: 'Nǐ xǐ huan nǎ ge?',
                english: 'Which one do you like?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which word means "where" in Mandarin?',
              options: ['什么', '谁', '哪里', '怎么'],
              correctAnswer: 2,
              explanation: '哪里 (nǎ lǐ) means "where" in Mandarin.',
            ),
            MandarinPracticeItem(
              question: 'How do you ask "Why are you late?" in Mandarin?',
              options: ['你什么时候迟到？', '你为什么迟到？', '你怎么迟到？', '你哪里迟到？'],
              correctAnswer: 1,
              explanation: '你为什么迟到？(Nǐ wèi shén me chí dào?) uses 为什么 (why) to ask for a reason.',
            ),
            MandarinPracticeItem(
              question: 'Which question word is used for small quantities (under 10)?',
              options: ['多少', '什么', '几', '哪个'],
              correctAnswer: 2,
              explanation: '几 (jǐ) is used for asking about small quantities, typically under 10, and requires a measure word.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'making_requests',
          title: 'Making Requests',
          content:
              'Politeness is crucial in Mandarin communication. Understanding how to make requests properly shows cultural awareness and respect.\n\n'
              'Key Request Structures:\n\n'
              '1. 请 (qǐng) + Verb - "Please do..."\n'
              '   Most polite and formal way to make requests\n'
              '   Example: 请坐 (qǐng zuò) - Please sit\n\n'
              '2. 能/可以 (néng/kě yǐ) + Verb + 吗？ - "Can/May I...?"\n'
              '   能 (néng) - emphasizes ability or possibility\n'
              '   可以 (kě yǐ) - emphasizes permission\n'
              '   Example: 我可以进来吗？(Wǒ kě yǐ jìn lái ma?) - May I come in?\n\n'
              '3. 我想 (wǒ xiǎng) + Verb - "I want to/would like to..."\n'
              '   Softer than 我要 (wǒ yào), more polite\n'
              '   Example: 我想喝水 (wǒ xiǎng hē shuǐ) - I would like to drink water\n\n'
              '4. 我要 (wǒ yào) + Noun - "I want..."\n'
              '   Direct but acceptable in service contexts\n'
              '   Example: 我要这个 (wǒ yào zhè ge) - I want this\n\n'
              '5. 麻烦你 (má fan nǐ) + Verb - "May I trouble you to..."\n'
              '   Very polite, shows consideration\n'
              '   Example: 麻烦你帮我 (má fan nǐ bāng wǒ) - May I trouble you to help me\n\n'
              'Cultural Insight: Adding 一下 (yí xià) after verbs softens requests and makes them more polite.',
          vocabulary: [
            '请 (qǐng - please)',
            '可以 (kě yǐ - may/can)',
            '能 (néng - can/able to)',
            '想 (xiǎng - want/would like)',
            '要 (yào - want/need)',
            '帮忙 (bāng máng - help)',
            '麻烦 (má fan - trouble/bother)',
            '一下 (yí xià - a bit, softening particle)',
            '借 (jiè - borrow/lend)',
            '给 (gěi - give)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '请进。',
                pinyin: 'Qǐng jìn.',
                english: 'Please come in.'),
            MandarinExampleItem(
                mandarin: '我想要一杯咖啡。',
                pinyin: 'Wǒ xiǎng yào yì bēi kā fēi.',
                english: 'I would like a cup of coffee.'),
            MandarinExampleItem(
                mandarin: '可以帮我吗？',
                pinyin: 'Kě yǐ bāng wǒ ma?',
                english: 'Can you help me?'),
            MandarinExampleItem(
                mandarin: '我要买这个。',
                pinyin: 'Wǒ yào mǎi zhè ge.',
                english: 'I want to buy this.'),
            MandarinExampleItem(
                mandarin: '请问，厕所在哪里？',
                pinyin: 'Qǐng wèn, cè suǒ zài nǎ lǐ?',
                english: 'Excuse me, where is the restroom?'),
            MandarinExampleItem(
                mandarin: '麻烦你给我菜单。',
                pinyin: 'Má fan nǐ gěi wǒ cài dān.',
                english: 'Could you please give me the menu?'),
            MandarinExampleItem(
                mandarin: '我可以看一下吗？',
                pinyin: 'Wǒ kě yǐ kàn yí xià ma?',
                english: 'May I take a look?'),
            MandarinExampleItem(
                mandarin: '能不能慢一点说？',
                pinyin: 'Néng bu néng màn yì diǎn shuō?',
                english: 'Could you speak a bit slower?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which is the most polite way to ask someone to sit?',
              options: ['你坐', '请坐', '坐吧', '要坐'],
              correctAnswer: 1,
              explanation: '请坐 (qǐng zuò) uses 请 (please) which is the most polite and formal way to make requests.',
            ),
            MandarinPracticeItem(
              question: 'What does adding 一下 (yí xià) to a verb do?',
              options: ['Makes it future tense', 'Makes it more polite', 'Makes it negative', 'Makes it past tense'],
              correctAnswer: 1,
              explanation: '一下 (yí xià) softens requests and makes them sound more polite and less demanding.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'expressing_opinions',
          title: 'Expressing Opinions',
          content:
              'Expressing opinions in Mandarin involves various degrees of intensity and certainty. Understanding these nuances helps in natural communication.\n\n'
              'Opinion Phrases:\n'
              '• 我觉得 (wǒ jué de) - I think/feel (subjective, personal opinion)\n'
              '• 我认为 (wǒ rèn wéi) - I believe (more formal, reasoned opinion)\n'
              '• 我想 (wǒ xiǎng) - I think (tentative opinion)\n'
              '• 在我看来 (zài wǒ kàn lái) - In my opinion (formal)\n\n'
              'Intensity Modifiers:\n'
              '• 很 (hěn) - very (standard intensity)\n'
              '• 非常 (fēi cháng) - extremely/very much (higher intensity)\n'
              '• 特别 (tè bié) - especially/particularly (emphasis)\n'
              '• 太 (tài) - too/excessively (often with 了 le)\n'
              '• 真 (zhēn) - really/truly\n'
              '• 有点儿 (yǒu diǎnr) - a little bit (often negative feelings)\n\n'
              'Agreement & Disagreement:\n'
              '• 对 (duì) - correct/right\n'
              '• 是的 (shì de) - yes (formal)\n'
              '• 没错 (méi cuò) - that\'s right\n'
              '• 不对 (bú duì) - incorrect\n'
              '• 不是 (bú shì) - it\'s not/no\n'
              '• 我不同意 (wǒ bù tóng yì) - I disagree\n\n'
              'Cultural Note: Chinese speakers often soften disagreement with phrases like "也对，但是..." (That\'s also right, but...)',
          vocabulary: [
            '觉得 (jué de - think/feel)',
            '认为 (rèn wéi - believe)',
            '很 (hěn - very)',
            '太 (tài - too)',
            '非常 (fēi cháng - extremely)',
            '特别 (tè bié - especially)',
            '真 (zhēn - really)',
            '有点儿 (yǒu diǎnr - a little bit)',
            '对 (duì - correct)',
            '不错 (bú cuò - not bad/pretty good)',
            '同意 (tóng yì - agree)',
            '但是 (dàn shì - but)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我觉得很好。',
                pinyin: 'Wǒ jué de hěn hǎo.',
                english: 'I think it\'s very good.'),
            MandarinExampleItem(
                mandarin: '太贵了！',
                pinyin: 'Tài guì le!',
                english: 'Too expensive!'),
            MandarinExampleItem(
                mandarin: '非常好吃。',
                pinyin: 'Fēi cháng hǎo chī.',
                english: 'Extremely delicious.'),
            MandarinExampleItem(
                mandarin: '我认为这个主意不错。',
                pinyin: 'Wǒ rèn wéi zhè ge zhǔ yi bú cuò.',
                english: 'I believe this idea is pretty good.'),
            MandarinExampleItem(
                mandarin: '你说得对。',
                pinyin: 'Nǐ shuō de duì.',
                english: 'You\'re right.'),
            MandarinExampleItem(
                mandarin: '有点儿难。',
                pinyin: 'Yǒu diǎnr nán.',
                english: 'It\'s a bit difficult.'),
            MandarinExampleItem(
                mandarin: '真的很漂亮！',
                pinyin: 'Zhēn de hěn piào liang!',
                english: 'Really beautiful!'),
            MandarinExampleItem(
                mandarin: '也对，但是太远了。',
                pinyin: 'Yě duì, dàn shì tài yuǎn le.',
                english: 'That\'s also right, but it\'s too far.'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which phrase is more formal for expressing belief?',
              options: ['我觉得', '我认为', '我想', '我要'],
              correctAnswer: 1,
              explanation: '我认为 (wǒ rèn wéi) is more formal and suggests a reasoned opinion, while 我觉得 is more casual and subjective.',
            ),
            MandarinPracticeItem(
              question: 'What does 有点儿 (yǒu diǎnr) typically express?',
              options: ['Very positive feelings', 'Slight negative feelings', 'Strong agreement', 'Complete disagreement'],
              correctAnswer: 1,
              explanation: '有点儿 (yǒu diǎnr) "a little bit" is often used with negative adjectives to express mild dissatisfaction or discomfort.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'conversation_flow',
          title: 'Conversation Flow & Fillers',
          content:
              'Natural conversation includes transition words, fillers, and phrases that maintain flow and show you\'re engaged.\n\n'
              'Conversation Fillers:\n'
              '• 那个/那 (nà ge/nà) - um, uh (like "that" as filler)\n'
              '• 就是 (jiù shì) - I mean, that is to say\n'
              '• 嗯 (en/ng) - mm, uh-huh (agreement/acknowledgment)\n'
              '• 啊 (a) - ah, oh (realization or softening)\n\n'
              'Transition Words:\n'
              '• 然后 (rán hòu) - then, after that\n'
              '• 所以 (suǒ yǐ) - so, therefore\n'
              '• 但是 (dàn shì) - but, however\n'
              '• 因为 (yīn wèi) - because\n'
              '• 还有 (hái yǒu) - also, and also\n'
              '• 或者 (huò zhě) - or\n\n'
              'Maintaining Engagement:\n'
              '• 是吗？(shì ma?) - Really? Is that so?\n'
              '• 真的吗？(zhēn de ma?) - Really? Truly?\n'
              '• 我明白了 (wǒ míng bai le) - I understand\n'
              '• 原来如此 (yuán lái rú cǐ) - I see, so that\'s how it is',
          vocabulary: [
            '然后 (rán hòu - then)',
            '所以 (suǒ yǐ - so/therefore)',
            '但是 (dàn shì - but)',
            '因为 (yīn wèi - because)',
            '还有 (hái yǒu - also)',
            '是吗 (shì ma - really?)',
            '明白 (míng bai - understand)',
            '原来 (yuán lái - so that\'s how)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我先去吃饭，然后去上班。',
                pinyin: 'Wǒ xiān qù chī fàn, rán hòu qù shàng bān.',
                english: 'I\'ll eat first, then go to work.'),
            MandarinExampleItem(
                mandarin: '因为下雨，所以我不去。',
                pinyin: 'Yīn wèi xià yǔ, suǒ yǐ wǒ bú qù.',
                english: 'Because it\'s raining, so I\'m not going.'),
            MandarinExampleItem(
                mandarin: '我喜欢咖啡，但是太贵了。',
                pinyin: 'Wǒ xǐ huan kā fēi, dàn shì tài guì le.',
                english: 'I like coffee, but it\'s too expensive.'),
            MandarinExampleItem(
                mandarin: '真的吗？太好了！',
                pinyin: 'Zhēn de ma? Tài hǎo le!',
                english: 'Really? That\'s great!'),
          ],
        ),
      ],
    ),
    MandarinTopicContent(
      id: 'emergency_phrases',
      title: 'Emergency Phrases',
      description: 'Critical phrases for emergencies and health situations',
      color: Colors.red,
      icon: Icons.emergency,
      sections: [
        MandarinContentSection(
          id: 'help_emergency',
          title: 'Asking for Help',
          content:
              'Emergency situations require clear, direct communication. These phrases can be life-saving.\n\n'
              'Urgent Help Phrases:\n'
              '• 救命！(jiù mìng!) - Help! Save me! (most urgent)\n'
              '• 帮帮我！(bāng bang wǒ!) - Help me!\n'
              '• 有人吗？(yǒu rén ma?) - Is anyone there?\n\n'
              'Emergency Services:\n'
              '• 报警 (bào jǐng) - call the police / report to police\n'
              '• 火警 (huǒ jǐng) - fire department\n'
              '• 急救 (jí jiù) - emergency/first aid\n\n'
              'Important Numbers in China:\n'
              '• 110 - Police\n'
              '• 119 - Fire Department\n'
              '• 120 - Ambulance\n\n'
              'Key Phrases for Reporting:\n'
              '• 我需要帮助 (wǒ xū yào bāng zhù) - I need help\n'
              '• 发生了事故 (fā shēng le shì gù) - An accident happened\n'
              '• 有人受伤了 (yǒu rén shòu shāng le) - Someone is injured\n'
              '• 快！(kuài!) - Quick! Hurry!\n\n'
              'Location Information:\n'
              '• 我在... (wǒ zài...) - I am at...\n'
              '• 地址是... (dì zhǐ shì...) - The address is...\n'
              '• 我不知道地址 (wǒ bù zhī dào dì zhǐ) - I don\'t know the address',
          vocabulary: [
            '救命 (jiù mìng - help/save me)',
            '医院 (yī yuàn - hospital)',
            '警察 (jǐng chá - police)',
            '帮忙 (bāng máng - help)',
            '救护车 (jiù hù chē - ambulance)',
            '火 (huǒ - fire)',
            '急诊 (jí zhěn - emergency room)',
            '事故 (shì gù - accident)',
            '受伤 (shòu shāng - injured)',
            '危险 (wēi xiǎn - danger/dangerous)',
            '安全 (ān quán - safe/safety)',
            '快 (kuài - quick/hurry)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '救命！有人吗？',
                pinyin: 'Jiù mìng! Yǒu rén ma?',
                english: 'Help! Is anyone there?'),
            MandarinExampleItem(
                mandarin: '请叫救护车！',
                pinyin: 'Qǐng jiào jiù hù chē!',
                english: 'Please call an ambulance!'),
            MandarinExampleItem(
                mandarin: '我需要帮忙。',
                pinyin: 'Wǒ xū yào bāng máng.',
                english: 'I need help.'),
            MandarinExampleItem(
                mandarin: '医院在哪里？',
                pinyin: 'Yī yuàn zài nǎ lǐ?',
                english: 'Where is the hospital?'),
            MandarinExampleItem(
                mandarin: '快报警！',
                pinyin: 'Kuài bào jǐng!',
                english: 'Call the police quickly!'),
            MandarinExampleItem(
                mandarin: '这里不安全！',
                pinyin: 'Zhè lǐ bù ān quán!',
                english: 'It\'s not safe here!'),
            MandarinExampleItem(
                mandarin: '发生了车祸。',
                pinyin: 'Fā shēng le chē huò.',
                english: 'There was a car accident.'),
            MandarinExampleItem(
                mandarin: '我在酒店门口。',
                pinyin: 'Wǒ zài jiǔ diàn mén kǒu.',
                english: 'I\'m at the hotel entrance.'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What is the emergency number for ambulance in China?',
              options: ['110', '119', '120', '911'],
              correctAnswer: 2,
              explanation: '120 is the emergency ambulance number in China. 110 is police, 119 is fire department.',
            ),
            MandarinPracticeItem(
              question: 'Which phrase means "Help!" in the most urgent way?',
              options: ['帮忙', '救命', '帮帮我', '有人吗'],
              correctAnswer: 1,
              explanation: '救命！(jiù mìng!) literally means "save life" and is the most urgent cry for help.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'health_issues',
          title: 'Health Issues',
          content:
              'Communicating health problems accurately is essential when seeking medical help.\n\n'
              'General Health Status:\n'
              '• 我不舒服 (wǒ bù shū fu) - I don\'t feel well\n'
              '• 我生病了 (wǒ shēng bìng le) - I\'m sick\n'
              '• 我需要看医生 (wǒ xū yào kàn yī shēng) - I need to see a doctor\n\n'
              'Body Parts:\n'
              '• 头 (tóu) - head\n'
              '• 肚子/胃 (dù zi/wèi) - stomach\n'
              '• 喉咙 (hóu long) - throat\n'
              '• 牙齿 (yá chǐ) - tooth/teeth\n'
              '• 背 (bèi) - back\n'
              '• 腿 (tuǐ) - leg\n\n'
              'Common Symptoms:\n'
              '• 疼/痛 (téng/tòng) - hurt/pain\n'
              '• 发烧 (fā shāo) - fever\n'
              '• 咳嗽 (ké sou) - cough\n'
              '• 感冒 (gǎn mào) - cold/flu\n'
              '• 流鼻涕 (liú bí tì) - runny nose\n'
              '• 头晕 (tóu yūn) - dizzy\n'
              '• 恶心 (ě xīn) - nauseous\n'
              '• 拉肚子 (lā dù zi) - diarrhea\n\n'
              'Medical Needs:\n'
              '• 药 (yào) - medicine\n'
              '• 处方 (chǔ fāng) - prescription\n'
              '• 过敏 (guò mǐn) - allergy\n'
              '• 我对...过敏 (wǒ duì... guò mǐn) - I\'m allergic to...\n\n'
              'Pain Description:\n'
              'Use measure word pattern: [Body part] + 疼/痛\n'
              'Example: 头疼 (tóu téng) - headache',
          vocabulary: [
            '生病 (shēng bìng - sick/ill)',
            '疼 (téng - hurt/pain)',
            '医生 (yī shēng - doctor)',
            '药 (yào - medicine)',
            '发烧 (fā shāo - fever)',
            '咳嗽 (ké sou - cough)',
            '头晕 (tóu yūn - dizzy)',
            '恶心 (ě xīn - nauseous)',
            '过敏 (guò mǐn - allergy)',
            '处方 (chǔ fāng - prescription)',
            '保险 (bǎo xiǎn - insurance)',
            '医院 (yī yuàn - hospital)',
            '诊所 (zhěn suǒ - clinic)',
            '药店 (yào diàn - pharmacy)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我不舒服。',
                pinyin: 'Wǒ bù shū fu.',
                english: 'I don\'t feel well.'),
            MandarinExampleItem(
                mandarin: '我头疼。',
                pinyin: 'Wǒ tóu téng.',
                english: 'I have a headache.'),
            MandarinExampleItem(
                mandarin: '我需要看医生。',
                pinyin: 'Wǒ xū yào kàn yī shēng.',
                english: 'I need to see a doctor.'),
            MandarinExampleItem(
                mandarin: '我发烧了。',
                pinyin: 'Wǒ fā shāo le.',
                english: 'I have a fever.'),
            MandarinExampleItem(
                mandarin: '我对花生过敏。',
                pinyin: 'Wǒ duì huā shēng guò mǐn.',
                english: 'I\'m allergic to peanuts.'),
            MandarinExampleItem(
                mandarin: '我肚子疼。',
                pinyin: 'Wǒ dù zi téng.',
                english: 'I have a stomachache.'),
            MandarinExampleItem(
                mandarin: '药店在哪里？',
                pinyin: 'Yào diàn zài nǎ lǐ?',
                english: 'Where is the pharmacy?'),
            MandarinExampleItem(
                mandarin: '我需要这个药的处方吗？',
                pinyin: 'Wǒ xū yào zhè ge yào de chǔ fāng ma?',
                english: 'Do I need a prescription for this medicine?'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you say "I have a fever" in Mandarin?',
              options: ['我头疼', '我发烧了', '我感冒了', '我咳嗽'],
              correctAnswer: 1,
              explanation: '我发烧了 (wǒ fā shāo le) means "I have a fever". The 了 (le) indicates a change of state.',
            ),
            MandarinPracticeItem(
              question: 'What does 过敏 (guò mǐn) mean?',
              options: ['Fever', 'Allergy', 'Pain', 'Medicine'],
              correctAnswer: 1,
              explanation: '过敏 (guò mǐn) means "allergy". Use pattern: 我对...过敏 (I\'m allergic to...).',
            ),
            MandarinPracticeItem(
              question: 'Which phrase means "I don\'t feel well"?',
              options: ['我很好', '我不舒服', '我喜欢', '我明白'],
              correctAnswer: 1,
              explanation: '我不舒服 (wǒ bù shū fu) means "I don\'t feel well" or "I\'m uncomfortable".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'describing_symptoms',
          title: 'Describing Symptoms in Detail',
          content:
              'Being able to describe symptoms with more specificity helps medical professionals diagnose issues more effectively.\n\n'
              'Severity Descriptions:\n'
              '• 有一点 (yǒu yì diǎn) - a little bit\n'
              '• 很 (hěn) - very\n'
              '• 非常 (fēi cháng) - extremely\n'
              '• 特别 (tè bié) - especially\n\n'
              'Duration:\n'
              '• 刚才 (gāng cái) - just now\n'
              '• 今天 (jīn tiān) - today\n'
              '• 昨天 (zuó tiān) - yesterday\n'
              '• 三天了 (sān tiān le) - for three days\n'
              '• 一个星期 (yí gè xīng qī) - one week\n\n'
              'Frequency:\n'
              '• 一直 (yì zhí) - continuously\n'
              '• 有时候 (yǒu shí hou) - sometimes\n'
              '• 经常 (jīng cháng) - often\n\n'
              'Pattern: [Body part] + 很/非常 + 疼 + 了 + Duration\n'
              'Example: 头很疼，已经两天了 (My head hurts a lot, already for two days)',
          vocabulary: [
            '严重 (yán zhòng - serious/severe)',
            '轻微 (qīng wēi - mild/slight)',
            '刚才 (gāng cái - just now)',
            '一直 (yì zhí - continuously)',
            '已经 (yǐ jīng - already)',
            '还 (hái - still)',
            '症状 (zhèng zhuàng - symptom)',
            '检查 (jiǎn chá - examine/check)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '我头很疼，已经三天了。',
                pinyin: 'Wǒ tóu hěn téng, yǐ jīng sān tiān le.',
                english: 'My head hurts a lot, already for three days.'),
            MandarinExampleItem(
                mandarin: '我有时候头晕。',
                pinyin: 'Wǒ yǒu shí hou tóu yūn.',
                english: 'I sometimes feel dizzy.'),
            MandarinExampleItem(
                mandarin: '症状很严重。',
                pinyin: 'Zhèng zhuàng hěn yán zhòng.',
                english: 'The symptoms are serious.'),
          ],
        ),
      ],
    ),
    MandarinTopicContent(
      id: 'shopping_money',
      title: 'Shopping and Money',
      description: 'Master shopping vocabulary and transaction phrases',
      color: Colors.green,
      icon: Icons.shopping_bag,
      sections: [
        MandarinContentSection(
          id: 'shopping_phrases',
          title: 'Shopping Phrases',
          content:
              'Shopping in Chinese-speaking regions requires understanding prices, negotiation, and transaction vocabulary.\n\n'
              'Basic Shopping Actions:\n'
              '• 买 (mǎi) - to buy\n'
              '• 卖 (mài) - to sell\n'
              '• 看 (kàn) - to look at\n'
              '• 试 (shì) - to try (clothes/shoes)\n'
              '• 换 (huàn) - to exchange/change\n'
              '• 退 (tuì) - to return (merchandise)\n\n'
              'Asking About Price:\n'
              '• 多少钱？(duō shao qián?) - How much?\n'
              '• 这个多少钱？(zhè ge duō shao qián?) - How much is this?\n'
              '• 一共多少钱？(yí gòng duō shao qián?) - How much altogether?\n\n'
              'Negotiation Phrases:\n'
              '• 太贵了 (tài guì le) - Too expensive\n'
              '• 便宜一点 (pián yi yì diǎn) - A bit cheaper\n'
              '• 可以便宜一点吗？(kě yǐ pián yi yì diǎn ma?) - Can it be cheaper?\n'
              '• 有折扣吗？(yǒu zhé kòu ma?) - Is there a discount?\n'
              '• 打几折？(dǎ jǐ zhé?) - What\'s the discount percentage?\n\n'
              'Common Shopping Vocabulary:\n'
              '• 大 (dà) - large/big\n'
              '• 小 (xiǎo) - small\n'
              '• 颜色 (yán sè) - color\n'
              '• 尺寸 (chǐ cùn) - size\n'
              '• 质量 (zhì liàng) - quality\n\n'
              'Cultural Note: Bargaining is common in markets but not in fixed-price stores or malls. The phrase 打折 (dǎ zhé) uses a special system: 九折 = 10% off (paying 90%), 八折 = 20% off (paying 80%).',
          vocabulary: [
            '买 (mǎi - buy)',
            '卖 (mài - sell)',
            '多少钱 (duō shao qián - how much)',
            '便宜 (pián yi - cheap)',
            '贵 (guì - expensive)',
            '打折 (dǎ zhé - discount)',
            '试 (shì - try)',
            '付钱 (fù qián - pay)',
            '换 (huàn - exchange)',
            '退 (tuì - return)',
            '收据 (shōu jù - receipt)',
            '发票 (fā piào - invoice/official receipt)',
            '包装 (bāo zhuāng - wrap/package)',
            '袋子 (dài zi - bag)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '这个多少钱？',
                pinyin: 'Zhè ge duō shao qián?',
                english: 'How much is this?'),
            MandarinExampleItem(
                mandarin: '太贵了。',
                pinyin: 'Tài guì le.',
                english: 'Too expensive.'),
            MandarinExampleItem(
                mandarin: '可以便宜一点吗？',
                pinyin: 'Kě yǐ pián yi yì diǎn ma?',
                english: 'Can it be cheaper?'),
            MandarinExampleItem(
                mandarin: '我买这个。',
                pinyin: 'Wǒ mǎi zhè ge.',
                english: 'I\'ll buy this.'),
            MandarinExampleItem(
                mandarin: '有大号的吗？',
                pinyin: 'Yǒu dà hào de ma?',
                english: 'Do you have a large size?'),
            MandarinExampleItem(
                mandarin: '我可以试试吗？',
                pinyin: 'Wǒ kě yǐ shì shi ma?',
                english: 'May I try it?'),
            MandarinExampleItem(
                mandarin: '打几折？',
                pinyin: 'Dǎ jǐ zhé?',
                english: 'What\'s the discount?'),
            MandarinExampleItem(
                mandarin: '我要退货。',
                pinyin: 'Wǒ yào tuì huò.',
                english: 'I want to return this.'),
            MandarinExampleItem(
                mandarin: '请给我发票。',
                pinyin: 'Qǐng gěi wǒ fā piào.',
                english: 'Please give me a receipt.'),
            MandarinExampleItem(
                mandarin: '一共一百块。',
                pinyin: 'Yí gòng yì bǎi kuài.',
                english: 'One hundred yuan altogether.'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'How do you ask "How much is this?" in Mandarin?',
              options: ['这是什么？', '这个多少钱？', '这个在哪里？', '这个怎么样？'],
              correctAnswer: 1,
              explanation:
                  '这个多少钱？(Zhè ge duō shao qián?) means "How much is this?"',
            ),
            MandarinPracticeItem(
              question: 'What does 打八折 (dǎ bā zhé) mean?',
              options: ['80% off', '20% off', '8% off', 'Buy 8 get discount'],
              correctAnswer: 1,
              explanation:
                  '打八折 means 20% off (you pay 80%). In Chinese discount system, the number represents what you pay, not what you save.',
            ),
            MandarinPracticeItem(
              question: 'Which word means "to try on" clothes?',
              options: ['买', '看', '试', '换'],
              correctAnswer: 2,
              explanation: '试 (shì) means "to try". Use 试试 (shì shi) for "try it out".',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'payment_methods',
          title: 'Payment Methods',
          content:
              'Modern China is highly digitized. Understanding payment methods is crucial for daily transactions.\n\n'
              'Payment Types:\n'
              '• 现金 (xiàn jīn) - cash (less common in major cities)\n'
              '• 信用卡 (xìn yòng kǎ) - credit card\n'
              '• 借记卡 (jiè jì kǎ) - debit card\n'
              '• 微信支付 (wēi xìn zhī fù) - WeChat Pay (very common)\n'
              '• 支付宝 (zhī fù bǎo) - Alipay (very common)\n\n'
              'Payment Actions:\n'
              '• 付钱 (fù qián) - to pay money\n'
              '• 刷卡 (shuā kǎ) - to swipe/use card\n'
              '• 扫码 (sǎo mǎ) - to scan QR code\n'
              '• 找钱 (zhǎo qián) - to give change\n'
              '• 零钱 (líng qián) - small change/coins\n\n'
              'Common Questions:\n'
              '• 可以刷卡吗？(kě yǐ shuā kǎ ma?) - Can I use a card?\n'
              '• 收现金吗？(shōu xiàn jīn ma?) - Do you accept cash?\n'
              '• 可以用微信吗？(kě yǐ yòng wēi xìn ma?) - Can I use WeChat?\n\n'
              'Money Vocabulary:\n'
              '• 元/块 (yuán/kuài) - yuan (块 is colloquial)\n'
              '• 角/毛 (jiǎo/máo) - 1/10 yuan (毛 is colloquial)\n'
              '• 分 (fēn) - 1/100 yuan (rarely used now)\n\n'
              'Cultural Note: QR code payments (WeChat Pay and Alipay) dominate in China. Many vendors prefer or only accept mobile payments. Always ask payment options before ordering.',
          vocabulary: [
            '现金 (xiàn jīn - cash)',
            '信用卡 (xìn yòng kǎ - credit card)',
            '付钱 (fù qián - pay)',
            '找钱 (zhǎo qián - change)',
            '刷卡 (shuā kǎ - swipe card)',
            '扫码 (sǎo mǎ - scan QR code)',
            '零钱 (líng qián - small change)',
            '收据 (shōu jù - receipt)',
            '密码 (mì mǎ - password/PIN)',
            '签名 (qiān míng - signature)',
            '账单 (zhàng dān - bill)',
            '小费 (xiǎo fèi - tip)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '可以刷卡吗？',
                pinyin: 'Kě yǐ shuā kǎ ma?',
                english: 'Can I pay by card?'),
            MandarinExampleItem(
                mandarin: '我用微信付。',
                pinyin: 'Wǒ yòng wēi xìn fù.',
                english: 'I\'ll pay with WeChat.'),
            MandarinExampleItem(
                mandarin: '这是找您的钱。',
                pinyin: 'Zhè shì zhǎo nín de qián.',
                english: 'This is your change.'),
            MandarinExampleItem(
                mandarin: '可以扫这个码。',
                pinyin: 'Kě yǐ sǎo zhè ge mǎ.',
                english: 'You can scan this QR code.'),
            MandarinExampleItem(
                mandarin: '你们收现金吗？',
                pinyin: 'Nǐ men shōu xiàn jīn ma?',
                english: 'Do you accept cash?'),
            MandarinExampleItem(
                mandarin: '不用找了。',
                pinyin: 'Bú yòng zhǎo le.',
                english: 'Keep the change. (No need to give change)'),
            MandarinExampleItem(
                mandarin: '请给我收据。',
                pinyin: 'Qǐng gěi wǒ shōu jù.',
                english: 'Please give me a receipt.'),
            MandarinExampleItem(
                mandarin: '一共五十块五。',
                pinyin: 'Yí gòng wǔ shí kuài wǔ.',
                english: 'Fifty yuan and fifty cents altogether.'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'What does 扫码 (sǎo mǎ) mean?',
              options: ['Swipe card', 'Scan QR code', 'Pay cash', 'Give change'],
              correctAnswer: 1,
              explanation: '扫码 (sǎo mǎ) means "scan QR code", a very common payment method in China.',
            ),
            MandarinPracticeItem(
              question: 'Which is the colloquial word for yuan (Chinese currency)?',
              options: ['元', '块', '角', '分'],
              correctAnswer: 1,
              explanation: '块 (kuài) is the colloquial term for 元 (yuán). Both mean the same currency unit.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'shopping_locations',
          title: 'Shopping Locations',
          content:
              'Different shopping venues in Chinese-speaking regions:\n\n'
              'Types of Stores:\n'
              '• 商店 (shāng diàn) - store/shop\n'
              '• 超市 (chāo shì) - supermarket\n'
              '• 商场 (shāng chǎng) - shopping mall\n'
              '• 市场 (shì chǎng) - market\n'
              '• 便利店 (biàn lì diàn) - convenience store\n'
              '• 专卖店 (zhuān mài diàn) - specialty store/flagship store\n'
              '• 药店 (yào diàn) - pharmacy\n'
              '• 书店 (shū diàn) - bookstore\n\n'
              'Asking for Directions in Stores:\n'
              '• ...在哪里？(...zài nǎ lǐ?) - Where is...?\n'
              '• 在几楼？(zài jǐ lóu?) - On which floor?\n'
              '• 怎么走？(zěn me zǒu?) - How do I get there?',
          vocabulary: [
            '商店 (shāng diàn - store)',
            '超市 (chāo shì - supermarket)',
            '商场 (shāng chǎng - mall)',
            '市场 (shì chǎng - market)',
            '楼 (lóu - floor/building)',
            '收银台 (shōu yín tái - cashier/checkout)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '收银台在哪里？',
                pinyin: 'Shōu yín tái zài nǎ lǐ?',
                english: 'Where is the cashier?'),
            MandarinExampleItem(
                mandarin: '化妆品在几楼？',
                pinyin: 'Huà zhuāng pǐn zài jǐ lóu?',
                english: 'On which floor are cosmetics?'),
            MandarinExampleItem(
                mandarin: '附近有超市吗？',
                pinyin: 'Fù jìn yǒu chāo shì ma?',
                english: 'Is there a supermarket nearby?'),
          ],
        ),
      ],
    ),
    MandarinTopicContent(
      id: 'review_comprehensive',
      title: 'Comprehensive Review',
      description: 'Integration of all lessons for practical application',
      color: Colors.deepPurple,
      icon: Icons.checklist,
      sections: [
        MandarinContentSection(
          id: 'key_phrases_review',
          title: 'Key Phrases Review',
          content:
              'This section integrates essential vocabulary and structures from all previous lessons. Mastery of these phrases demonstrates comprehensive beginner-level proficiency.\n\n'
              'Review Categories:\n\n'
              '1. Greetings & Introductions (Lesson 1)\n'
              '   - Self-introduction patterns\n'
              '   - Courtesy phrases\n'
              '   - Basic social exchanges\n\n'
              '2. Numbers & Counting (Lesson 2-3)\n'
              '   - Cardinal and ordinal numbers\n'
              '   - Measure words\n'
              '   - Money and quantities\n\n'
              '3. Time Expressions (Lesson 4)\n'
              '   - Telling time\n'
              '   - Days, months, years\n'
              '   - Time-related phrases\n\n'
              '4. Daily Activities (Lesson 5)\n'
              '   - Routine actions\n'
              '   - Frequency expressions\n'
              '   - Daily schedule vocabulary\n\n'
              '5. Food & Dining (Lesson 6)\n'
              '   - Ordering food\n'
              '   - Restaurant vocabulary\n'
              '   - Dietary preferences\n\n'
              '6. Hospitality & Travel (Lesson 7-8)\n'
              '   - Hotel interactions\n'
              '   - Transportation\n'
              '   - Tourist phrases\n\n'
              '7. Conversations (Lesson 9)\n'
              '   - Question patterns\n'
              '   - Requests and opinions\n'
              '   - Emergency phrases\n'
              '   - Shopping transactions\n\n'
              'Practice Strategy:\n'
              'Combine vocabulary from different lessons to create natural conversations. Real communication requires integrating multiple topics simultaneously.',
          vocabulary: ['Review all vocabulary from Lessons 1-9'],
          examples: [
            MandarinExampleItem(
                mandarin: '你好，我叫玛丽亚。',
                pinyin: 'Nǐ hǎo, wǒ jiào Mǎ lì yà.',
                english: 'Hello, my name is Maria.'),
            MandarinExampleItem(
                mandarin: '现在三点半。',
                pinyin: 'Xiàn zài sān diǎn bàn.',
                english: 'It\'s 3:30 now.'),
            MandarinExampleItem(
                mandarin: '这个多少钱？',
                pinyin: 'Zhè ge duō shao qián?',
                english: 'How much is this?'),
            MandarinExampleItem(
                mandarin: '我想预订一个房间。',
                pinyin: 'Wǒ xiǎng yù dìng yí gè fáng jiān.',
                english: 'I want to book a room.'),
            MandarinExampleItem(
                mandarin: '我每天早上七点起床。',
                pinyin: 'Wǒ měi tiān zǎo shang qī diǎn qǐ chuáng.',
                english: 'I get up at 7 AM every day.'),
            MandarinExampleItem(
                mandarin: '我想要一杯咖啡，谢谢。',
                pinyin: 'Wǒ xiǎng yào yì bēi kā fēi, xiè xie.',
                english: 'I would like a cup of coffee, thank you.'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which phrase combines time and daily activity correctly?',
              options: [
                '我七点每天起床',
                '我每天七点起床',
                '我起床七点每天',
                '每天我起床七点'
              ],
              correctAnswer: 1,
              explanation:
                  '我每天七点起床 follows correct word order: Subject + Time + Action. 每天 (every day) comes before specific time.',
            ),
            MandarinPracticeItem(
              question: 'Complete the hotel check-in: "我想____一个双人间。"',
              options: ['买', '预订', '卖', '看'],
              correctAnswer: 1,
              explanation: '预订 (yù dìng) means "to book/reserve", appropriate for hotel rooms.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'practical_scenarios',
          title: 'Practical Scenarios',
          content:
              'Apply learned vocabulary in realistic multi-turn dialogues. These scenarios combine grammar, vocabulary, and cultural appropriateness.\n\n'
              'Scenario 1: Hotel Check-in\n'
              'Skills: Greetings, making reservations, numbers, time, payment\n\n'
              'Scenario 2: Restaurant Dining\n'
              'Skills: Reading menus, ordering, asking questions, expressing preferences, paying\n\n'
              'Scenario 3: Shopping Excursion\n'
              'Skills: Asking prices, negotiating, trying items, payment methods, making exchanges\n\n'
              'Scenario 4: Asking for Directions\n'
              'Skills: Question words, location vocabulary, polite requests, understanding responses\n\n'
              'Scenario 5: Daily Routine Discussion\n'
              'Skills: Time expressions, daily activities, frequency, opinions\n\n'
              'Scenario 6: Emergency Situation\n'
              'Skills: Urgent requests, health vocabulary, location information, clear communication\n\n'
              'Key Dialogue Patterns:\n'
              '• Opening: Greeting + Purpose statement\n'
              '• Middle: Question/Answer exchanges + Clarifications\n'
              '• Closing: Thanks + Farewell\n\n'
              'Cultural Tips for Dialogues:\n'
              '• Use 请问 (qǐng wèn) before questions to be polite\n'
              '• Respond to thanks with 不客气 (bú kè qi) or 不用谢 (bú yòng xiè)\n'
              '• Use appropriate titles: 先生 (xiān sheng) Mr., 女士 (nǚ shì) Ms.\n'
              '• Age and status affect language formality - use 您 (nín) for respect',
          vocabulary: ['Combine all learned patterns'],
          examples: [
            MandarinExampleItem(
              mandarin:
                  'A: 你好，我想预订一个房间。\nB: 好的，单人间还是双人间？\nA: 双人间，住两晚。\nB: 没问题。请问您的名字？\nA: 我叫约翰·史密斯。',
              pinyin:
                  'A: Nǐ hǎo, wǒ xiǎng yù dìng yí gè fáng jiān.\nB: Hǎo de, dān rén jiān hái shì shuāng rén jiān?\nA: Shuāng rén jiān, zhù liǎng wǎn.\nB: Méi wèn tí. Qǐng wèn nín de míng zi?\nA: Wǒ jiào Yuē hàn · Shǐ mì sī.',
              english:
                  'A: Hello, I want to book a room.\nB: Okay, single or double room?\nA: Double room, for two nights.\nB: No problem. May I ask your name?\nA: My name is John Smith.',
            ),
            MandarinExampleItem(
              mandarin:
                  'A: 服务员，我想点菜。\nB: 好的，您要吃什么？\nA: 我要一碗牛肉面，一杯茶。\nB: 辣不辣？\nA: 不要太辣。',
              pinyin:
                  'A: Fú wù yuán, wǒ xiǎng diǎn cài.\nB: Hǎo de, nín yào chī shén me?\nA: Wǒ yào yì wǎn niú ròu miàn, yì bēi chá.\nB: Là bu là?\nA: Bú yào tài là.',
              english:
                  'A: Waiter, I\'d like to order.\nB: Okay, what would you like to eat?\nA: I want a bowl of beef noodles and a cup of tea.\nB: Spicy or not?\nA: Not too spicy.',
            ),
            MandarinExampleItem(
              mandarin:
                  'A: 请问，这件衣服多少钱？\nB: 三百块。\nA: 太贵了，可以便宜一点吗？\nB: 可以打九折，两百七。\nA: 好的，我买了。',
              pinyin:
                  'A: Qǐng wèn, zhè jiàn yī fu duō shao qián?\nB: Sān bǎi kuài.\nA: Tài guì le, kě yǐ pián yi yì diǎn ma?\nB: Kě yǐ dǎ jiǔ zhé, liǎng bǎi qī.\nA: Hǎo de, wǒ mǎi le.',
              english:
                  'A: Excuse me, how much is this clothing?\nB: 300 yuan.\nA: Too expensive, can it be cheaper?\nB: I can give 10% off, 270.\nA: Okay, I\'ll buy it.',
            ),
            MandarinExampleItem(
              mandarin:
                  'A: 不好意思，请问厕所在哪里？\nB: 直走，然后右转。\nA: 谢谢！\nB: 不客气。',
              pinyin:
                  'A: Bù hǎo yì si, qǐng wèn cè suǒ zài nǎ lǐ?\nB: Zhí zǒu, rán hòu yòu zhuǎn.\nA: Xiè xie!\nB: Bú kè qi.',
              english:
                  'A: Excuse me, where is the restroom?\nB: Go straight, then turn right.\nA: Thank you!\nB: You\'re welcome.',
            ),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'In a hotel scenario, what comes after greeting the receptionist?',
              options: [
                'Immediately pay',
                'State your purpose (booking/checking in)',
                'Ask for directions',
                'Order food'
              ],
              correctAnswer: 1,
              explanation:
                  'After greeting, clearly state your purpose: 我想预订房间 (I want to book a room) or 我要办理入住 (I want to check in).',
            ),
            MandarinPracticeItem(
              question: 'Which phrase is most appropriate for asking directions politely?',
              options: [
                '厕所在哪里？',
                '请问，厕所在哪里？',
                '厕所！',
                '我要去厕所'
              ],
              correctAnswer: 1,
              explanation:
                  '请问，厕所在哪里？(Excuse me, where is the restroom?) uses 请问 to show politeness before asking.',
            ),
            MandarinPracticeItem(
              question: 'What should you say when someone thanks you in Chinese?',
              options: ['对不起', '不客气', '再见', '你好'],
              correctAnswer: 1,
              explanation:
                  '不客气 (bú kè qi) means "you\'re welcome". Other options: 不用谢 (bú yòng xiè) or 没关系 (méi guān xi).',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'final_project_prep',
          title: 'Final Project Preparation',
          content:
              'Prepare for comprehensive demonstration of Mandarin proficiency. The final project should showcase integration of all learned skills.\n\n'
              'Project Components:\n\n'
              '1. Self-Introduction (2-3 minutes)\n'
              '   Include:\n'
              '   • Name, nationality, occupation\n'
              '   • Where you live/work\n'
              '   • Languages you speak\n'
              '   • Interests or hobbies\n'
              '   • Why you\'re learning Mandarin\n\n'
              '2. Daily Routine Description\n'
              '   Include:\n'
              '   • Wake-up and morning routine\n'
              '   • Work/study schedule with specific times\n'
              '   • Meal times and preferences\n'
              '   • Evening activities\n'
              '   • Use time expressions and frequency words\n\n'
              '3. Role-Play Scenario (Choose one)\n'
              '   A. Hotel Check-in\n'
              '   B. Restaurant Ordering\n'
              '   C. Shopping Transaction\n'
              '   D. Asking for Directions\n'
              '   Demonstrate: Questions, responses, problem-solving, politeness\n\n'
              '4. Cultural Awareness\n'
              '   Show understanding of:\n'
              '   • Appropriate greetings for different contexts\n'
              '   • Use of 您 vs 你\n'
              '   • Politeness markers (请, 麻烦, 不好意思)\n'
              '   • Response patterns (agreeing, disagreeing politely)\n\n'
              '5. Number & Time Demonstration\n'
              '   Be prepared to:\n'
              '   • Count from 1-100\n'
              '   • Tell current time\n'
              '   • State dates and days of week\n'
              '   • Discuss prices and quantities\n\n'
              'Pronunciation Focus:\n'
              '• Clear articulation of tones (especially tone pairs)\n'
              '• Proper rhythm and pacing\n'
              '• Correct measure word usage\n'
              '• Natural sentence intonation\n\n'
              'Evaluation Criteria:\n'
              '• Vocabulary range and accuracy\n'
              '• Grammar structure correctness\n'
              '• Pronunciation and tone accuracy\n'
              '• Fluency and natural delivery\n'
              '• Cultural appropriateness\n'
              '• Ability to respond to unexpected questions\n\n'
              'Preparation Tips:\n'
              '1. Write out your script but practice until you can speak naturally\n'
              '2. Record yourself and listen for tone mistakes\n'
              '3. Practice with a partner for role-plays\n'
              '4. Prepare backup phrases if you forget something\n'
              '5. Review common questions you might be asked\n'
              '6. Stay calm and use filler phrases if you need time to think',
          vocabulary: [
            'All course vocabulary',
            'Natural conversation patterns',
            'Cultural appropriateness',
            '职业 (zhí yè - occupation)',
            '国籍 (guó jí - nationality)',
            '爱好 (ài hào - hobby/interest)',
            '介绍 (jiè shào - introduce)',
            '演示 (yǎn shì - demonstrate)',
            '流利 (liú lì - fluent)',
            '发音 (fā yīn - pronunciation)'
          ],
          examples: [
            MandarinExampleItem(
              mandarin:
                  '大家好！我叫约翰。我是菲律宾人。我在一家酒店工作。我每天早上七点起床。我的爱好是学习语言。我学中文因为我想跟中国客人交流。',
              pinyin:
                  'Dà jiā hǎo! Wǒ jiào Yuē hàn. Wǒ shì Fēi lǜ bīn rén. Wǒ zài yì jiā jiǔ diàn gōng zuò. Wǒ měi tiān zǎo shang qī diǎn qǐ chuáng. Wǒ de ài hào shì xué xí yǔ yán. Wǒ xué Zhōng wén yīn wèi wǒ xiǎng gēn Zhōng guó kè rén jiāo liú.',
              english:
                  'Hello everyone! My name is John. I am Filipino. I work at a hotel. I get up at 7 AM every day. My hobby is learning languages. I study Chinese because I want to communicate with Chinese guests.',
            ),
            MandarinExampleItem(
              mandarin:
                  '我的一天很忙。早上八点，我去上班。中午十二点，我吃午饭。下午我工作到六点。晚上我喜欢看电视或者看书。十一点我睡觉。',
              pinyin:
                  'Wǒ de yì tiān hěn máng. Zǎo shang bā diǎn, wǒ qù shàng bān. Zhōng wǔ shí èr diǎn, wǒ chī wǔ fàn. Xià wǔ wǒ gōng zuò dào liù diǎn. Wǎn shang wǒ xǐ huan kàn diàn shì huò zhě kàn shū. Shí yī diǎn wǒ shuì jiào.',
              english:
                  'My day is very busy. At 8 AM, I go to work. At noon (12 PM), I eat lunch. In the afternoon I work until 6 PM. In the evening I like to watch TV or read books. At 11 PM I go to sleep.',
            ),
            MandarinExampleItem(
              mandarin:
                  '角色扮演示范：\nA: 你好，欢迎光临！\nB: 你好，我想预订一个房间。\nA: 好的，请问您要住几晚？\nB: 三晚，从明天开始。\nA: 单人间还是双人间？\nB: 单人间。多少钱一晚？\nA: 三百五十块一晚。\nB: 好的，我要预订。',
              pinyin:
                  'Jué sè bàn yǎn shì fàn:\nA: Nǐ hǎo, huān yíng guāng lín!\nB: Nǐ hǎo, wǒ xiǎng yù dìng yí gè fáng jiān.\nA: Hǎo de, qǐng wèn nín yào zhù jǐ wǎn?\nB: Sān wǎn, cóng míng tiān kāi shǐ.\nA: Dān rén jiān hái shì shuāng rén jiān?\nB: Dān rén jiān. Duō shao qián yì wǎn?\nA: Sān bǎi wǔ shí kuài yì wǎn.\nB: Hǎo de, wǒ yào yù dìng.',
              english:
                  'Role-play demonstration:\nA: Hello, welcome!\nB: Hello, I want to book a room.\nA: Okay, how many nights will you stay?\nB: Three nights, starting tomorrow.\nA: Single or double room?\nB: Single room. How much per night?\nA: 350 yuan per night.\nB: Okay, I want to book it.',
            ),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'In a self-introduction, what should come first after greeting?',
              options: [
                'Your hobby',
                'Your name',
                'Your daily routine',
                'Why you study Chinese'
              ],
              correctAnswer: 1,
              explanation:
                  'After greeting (你好/大家好), introduce your name first: 我叫... This is the natural order.',
            ),
            MandarinPracticeItem(
              question: 'Which expression shows the reason for an action?',
              options: ['然后', '因为', '但是', '还有'],
              correctAnswer: 1,
              explanation:
                  '因为 (yīn wèi) means "because" and introduces reasons. Often paired with 所以 (suǒ yǐ) "so".',
            ),
            MandarinPracticeItem(
              question: 'What is the correct order for describing daily routine?',
              options: [
                'Activity + Time',
                'Time + Activity',
                'Activity + Place + Time',
                'Time + Place + Activity'
              ],
              correctAnswer: 1,
              explanation:
                  'Standard order is Time + Activity: 早上七点我起床 (At 7 AM I get up). Time expressions come before the action.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'common_mistakes',
          title: 'Common Mistakes to Avoid',
          content:
              'Understanding common errors helps prevent them in your final project and future communication.\n\n'
              '1. Tone Mistakes:\n'
              '   ✗ 买 (mǎi - buy) vs 卖 (mài - sell) confusion\n'
              '   ✗ 请 (qǐng - please) vs 亲 (qīn - kiss/親 親)\n'
              '   ✓ Practice tone pairs carefully\n\n'
              '2. Measure Word Omission:\n'
              '   ✗ 一苹果 (one apple)\n'
              '   ✓ 一个苹果 (yí gè píng guǒ - one apple)\n'
              '   Remember: Number + Measure Word + Noun\n\n'
              '3. Time Expression Order:\n'
              '   ✗ 我起床七点 (I get up seven o\'clock)\n'
              '   ✓ 我七点起床 (Wǒ qī diǎn qǐ chuáng)\n'
              '   Time comes before action\n\n'
              '4. Question Word Position:\n'
              '   ✗ 什么这是？\n'
              '   ✓ 这是什么？(Zhè shì shén me?)\n'
              '   Question word stays in statement position\n\n'
              '5. 是 (shì) Overuse:\n'
              '   ✗ 我是很好 (I am very good)\n'
              '   ✓ 我很好 (Wǒ hěn hǎo)\n'
              '   Don\'t use 是 with adjectives unless comparing\n\n'
              '6. Politeness Level:\n'
              '   ✗ Using 你 for elders or service staff\n'
              '   ✓ Use 您 (nín) to show respect\n\n'
              '7. Missing Particles:\n'
              '   ✗ 太贵 (Too expensive - incomplete)\n'
              '   ✓ 太贵了 (Tài guì le - Too expensive!)\n'
              '   了 (le) completes the excessive meaning\n\n'
              '8. Direct Translation:\n'
              '   ✗ 我有十八岁 (I have 18 years)\n'
              '   ✓ 我十八岁 (Wǒ shí bā suì - I am 18)\n'
              '   Don\'t translate word-by-word from English\n\n'
              '9. Forgetting Topic Marker:\n'
              '   ✗ 今天很冷 (Today very cold - too abrupt)\n'
              '   ✓ 今天很冷 (acceptable) OR 今天，天气很冷 (better)\n\n'
              '10. Wrong Negation:\n'
              '    ✗ 我不有钱 (I not have money)\n'
              '    ✓ 我没有钱 (Wǒ méi yǒu qián - I don\'t have money)\n'
              '    Use 没 (méi) to negate 有 (yǒu), not 不 (bù)',
          vocabulary: [
            '错误 (cuò wù - mistake)',
            '正确 (zhèng què - correct)',
            '语法 (yǔ fǎ - grammar)',
            '声调 (shēng diào - tone)',
            '词序 (cí xù - word order)',
            '量词 (liàng cí - measure word)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '✗ 我有二十岁 → ✓ 我二十岁',
                pinyin: '✗ Wǒ yǒu èr shí suì → ✓ Wǒ èr shí suì',
                english: '✗ I have 20 years → ✓ I am 20 years old'),
            MandarinExampleItem(
                mandarin: '✗ 一人 → ✓ 一个人',
                pinyin: '✗ Yì rén → ✓ Yí gè rén',
                english: '✗ One person → ✓ One person (with measure word)'),
            MandarinExampleItem(
                mandarin: '✗ 我不有时间 → ✓ 我没有时间',
                pinyin: '✗ Wǒ bù yǒu shí jiān → ✓ Wǒ méi yǒu shí jiān',
                english: '✗ Wrong negation → ✓ I don\'t have time'),
            MandarinExampleItem(
                mandarin: '✗ 您好吗你？ → ✓ 您好吗？/ 你好吗？',
                pinyin: '✗ Nín hǎo ma nǐ? → ✓ Nín hǎo ma? / Nǐ hǎo ma?',
                english: '✗ Mixed formality → ✓ Consistent formality level'),
          ],
          practice: [
            MandarinPracticeItem(
              question: 'Which sentence is correct?',
              options: [
                '我起床早上七点',
                '早上七点我起床',
                '起床我早上七点',
                '我早上起床七点'
              ],
              correctAnswer: 1,
              explanation:
                  '早上七点我起床 follows correct order: Time phrase + Subject + Verb. Time comes before the action.',
            ),
            MandarinPracticeItem(
              question: 'How do you correctly negate "I have money"?',
              options: ['我不有钱', '我没有钱', '我不钱', '我没钱有'],
              correctAnswer: 1,
              explanation:
                  '我没有钱 (wǒ méi yǒu qián) is correct. Use 没 (not 不) to negate 有.',
            ),
            MandarinPracticeItem(
              question: 'Which uses the measure word correctly?',
              options: ['一书', '书一', '一个书', '一本书'],
              correctAnswer: 3,
              explanation:
                  '一本书 (yì běn shū) is correct. 本 is the measure word for books. Pattern: Number + MW + Noun.',
            ),
          ],
        ),
        MandarinContentSection(
          id: 'study_tips',
          title: 'Continuing Your Mandarin Journey',
          content:
              'Completing this course is just the beginning. Here are strategies for continued improvement:\n\n'
              'Daily Practice:\n'
              '• Speak Chinese daily, even if just to yourself\n'
              '• Label items in your home with Chinese names\n'
              '• Set your phone to Chinese language\n'
              '• Think in Chinese during routine activities\n\n'
              'Listening Practice:\n'
              '• Watch Chinese shows with subtitles\n'
              '• Listen to Chinese music and podcasts\n'
              '• Use language learning apps (HelloChinese, ChineseSkill)\n'
              '• Watch Chinese YouTubers\n\n'
              'Speaking Practice:\n'
              '• Find language exchange partners\n'
              '• Join Chinese conversation groups\n'
              '• Use speech-to-text to check pronunciation\n'
              '• Record yourself speaking\n\n'
              'Reading Practice:\n'
              '• Start with children\'s books\n'
              '• Read bilingual texts\n'
              '• Use apps like Du Chinese or The Chairman\'s Bao\n'
              '• Follow Chinese social media accounts\n\n'
              'Writing Practice:\n'
              '• Keep a daily journal in Chinese\n'
              '• Practice stroke order\n'
              '• Write characters repeatedly\n'
              '• Use apps like Skritter\n\n'
              'Cultural Immersion:\n'
              '• Visit Chinese restaurants and practice ordering\n'
              '• Attend Chinese cultural events\n'
              '• Make Chinese friends\n'
              '• Travel to Chinese-speaking regions when possible\n\n'
              'Next Steps:\n'
              '• HSK Exam Preparation (Start with HSK 1-2)\n'
              '• Advanced grammar patterns\n'
              '• Specialized vocabulary (business, medical, etc.)\n'
              '• Classical Chinese literature\n'
              '• Regional dialects and variations\n\n'
              'Remember: 熟能生巧 (shú néng shēng qiǎo) - Practice makes perfect!\n'
              'Consistency is more important than intensity. 15 minutes daily is better than 2 hours once a week.',
          vocabulary: [
            '学习 (xué xí - study/learn)',
            '练习 (liàn xí - practice)',
            '进步 (jìn bù - progress/improve)',
            '坚持 (jiān chí - persevere)',
            '流利 (liú lì - fluent)',
            '母语 (mǔ yǔ - native language)',
            '外语 (wài yǔ - foreign language)',
            '词汇 (cí huì - vocabulary)',
            '语法 (yǔ fǎ - grammar)',
            '发音 (fā yīn - pronunciation)',
            '听力 (tīng lì - listening)',
            '口语 (kǒu yǔ - speaking)',
            '阅读 (yuè dú - reading)',
            '写作 (xiě zuò - writing)',
            '加油 (jiā yóu - keep going/add oil)'
          ],
          examples: [
            MandarinExampleItem(
                mandarin: '学习中文要坚持。',
                pinyin: 'Xué xí Zhōng wén yào jiān chí.',
                english: 'Learning Chinese requires perseverance.'),
            MandarinExampleItem(
                mandarin: '我每天练习说中文。',
                pinyin: 'Wǒ měi tiān liàn xí shuō Zhōng wén.',
                english: 'I practice speaking Chinese every day.'),
            MandarinExampleItem(
                mandarin: '你的中文进步很快！',
                pinyin: 'Nǐ de Zhōng wén jìn bù hěn kuài!',
                english: 'Your Chinese is improving quickly!'),
            MandarinExampleItem(
                mandarin: '加油！你可以的！',
                pinyin: 'Jiā yóu! Nǐ kě yǐ de!',
                english: 'Keep going! You can do it!'),
          ],
        ),
      ],
    ),
  ];
}
}