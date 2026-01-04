import 'package:flutter/material.dart';
import 'japanese_topics_system.dart';

class JapaneseTopicsData {
  static List<TopicContent> getAllTopics() {
    return [
      _getHiraganaKatakanaTopic(),
      _getBasicGreetingsTopic(),
      _getNumbersTopic(),
      _getBasicGrammarTopic(),
      _getFamilyTopic(),
      _getColorsAndShapesTopic(),
      _getTimeDateTopic(),
      _getFoodDrinkTopic(),
      _getDirectionsTopic(),
      _getVerbConjugationTopic(),
      _getPolitenessTopic(),
      _getShoppingTopic(),
    ];
  }

  // TOPIC 1: HIRAGANA & KATAKANA
  static TopicContent _getHiraganaKatakanaTopic() {
    return TopicContent(
      id: 'hiragana_katakana',
      title: 'Hiragana & Katakana',
      description: 'Master the two basic Japanese writing systems',
      color: Colors.blue,
      icon: Icons.text_fields,
      sections: [
        ContentSection(
          id: 'hiragana_intro',
          title: 'Introduction to Hiragana - Your Foundation',
          content:
              '''Hiragana (ひらがな) is the foundation of Japanese writing and should be your first priority when learning the language. Think of it as the "alphabet" of Japanese, though it works quite differently.

WHY HIRAGANA MATTERS:
Hiragana represents the basic sounds of Japanese. Unlike English letters that can have multiple pronunciations (think of "a" in "cat" vs "cake" vs "car"), each hiragana character represents exactly ONE sound (called a "mora"). This consistency makes Japanese pronunciation remarkably predictable once you learn the characters.

HISTORICAL CONTEXT:
Hiragana evolved from cursive Chinese characters (kanji) around the 9th century. It was originally called "onnade" (女手) meaning "women's hand" because it was primarily used by women in the Heian period, while men used formal kanji. The classic novel "The Tale of Genji" by Murasaki Shikibu was written in hiragana! Today, it's used by everyone for native Japanese words, verb endings, and grammatical particles.

THE STRUCTURE - THE GOJŪON:
The 46 basic hiragana characters are organized in a chart called "gojūon" (五十音), literally "fifty sounds" (though there are only 46 basic ones). They follow a beautiful pattern:
- 5 VOWELS: あ(a) い(i) う(u) え(e) お(o)
- 9 CONSONANT ROWS: k, s, t, n, h, m, y, r, w
- Plus the standalone ん(n)

Each consonant combines with each vowel to create sounds like:
か(ka) き(ki) く(ku) け(ke) こ(ko)

LEARNING STRATEGY:
1. MASTER THE VOWELS FIRST: あ い う え お - These are your building blocks
2. LEARN ONE ROW AT A TIME: Start with か-row (ka ki ku ke ko)
3. PRACTICE DAILY: Write each character 20 times
4. USE MNEMONICS: Create visual associations (あ looks like a person saying "ah!")
5. READ EVERYTHING: Children's books, signs, anything in hiragana

STROKE ORDER IMPORTANCE:
Japanese writing has specific stroke orders that make writing natural and efficient:
- TOP TO BOTTOM: Write upper parts before lower parts
- LEFT TO RIGHT: Write left components before right
- HORIZONTAL BEFORE VERTICAL: When strokes cross, horizontal comes first

Think of it like learning to write in English - you wouldn't start writing "A" from the bottom up! Proper stroke order makes your writing faster, neater, and helps with memory retention.

THE POWER OF HIRAGANA:
Once you master hiragana, you can:
✓ Read children's books and simple manga
✓ Type in Japanese (all keyboards use hiragana input)
✓ Understand verb conjugations and grammar particles
✓ Read furigana (small hiragana above kanji to show pronunciation)
✓ Communicate basic ideas even without knowing kanji!''',
          vocabulary: [
            'ひらがな (hiragana) - the cursive phonetic script, foundation of Japanese writing',
            'もじ (moji) - character/letter, any written symbol',
            'おん (on) - sound/pronunciation, the vocal sound a character represents',
            'ごじゅうおん (gojūon) - the fifty-sound chart organizing all kana',
            'かくじゅん (kakujun) - stroke order, the correct sequence for writing',
            'ふりがな (furigana) - small hiragana above kanji showing pronunciation'
          ],
          examples: [
            ExampleItem(
                japanese: 'あ',
                romaji: 'a',
                english:
                    'The first vowel - open your mouth wide and say "ah" like at the doctor'),
            ExampleItem(
                japanese: 'か',
                romaji: 'ka',
                english:
                    'Combines "k" and "a" - like "car" but stop before the "r"'),
            ExampleItem(
                japanese: 'さくら',
                romaji: 'sakura',
                english:
                    'Cherry blossom - さ(sa) く(ku) ら(ra) - notice each character = one syllable'),
            ExampleItem(
                japanese: 'ひらがな',
                romaji: 'hiragana',
                english:
                    'The word "hiragana" written in hiragana itself! Meta, right?'),
            ExampleItem(
                japanese: 'ありがとう',
                romaji: 'arigatō',
                english:
                    'Thank you - one of your first practical phrases in hiragana!'),
          ],
          practice: [
            PracticeItem(
              question:
                  'Why is learning hiragana considered essential before kanji?',
              options: [
                'Hiragana is used to show pronunciation of kanji (furigana)',
                'Kanji is easier than hiragana',
                'You don\'t need hiragana if you know kanji',
                'It\'s just tradition'
              ],
              correctAnswer: 0,
              explanation:
                  'Hiragana is fundamental because it\'s used as furigana - small characters written above kanji to show pronunciation. Even advanced texts use furigana for rare or difficult kanji. Plus, all grammar particles, verb endings, and many common words are written in hiragana. You literally cannot read Japanese without knowing hiragana!',
            ),
            PracticeItem(
              question: 'Which character represents the sound "ka"?',
              options: ['か', 'さ', 'た', 'あ'],
              correctAnswer: 0,
              explanation:
                  'か (ka) combines the "k" consonant with the "a" vowel. The か-row is usually the first consonant row learned because it follows the vowel pattern: か(ka) き(ki) く(ku) け(ke) こ(ko). Notice how each character in the row has the same basic shape with slight variations.',
            ),
          ],
        ),
        ContentSection(
          id: 'katakana_intro',
          title: 'Introduction to Katakana - The Angular Sister',
          content:
              '''Katakana (カタカナ) is the second phonetic writing system in Japanese. It represents the exact same 46 sounds as hiragana but serves completely different purposes and has a distinctly angular, geometric appearance.

WHEN TO USE KATAKANA - THE FOUR MAIN RULES:

1. FOREIGN WORDS (GAIRAIGO):
Most loanwords from other languages use katakana. Japan has borrowed thousands of words from English, French, German, and other languages:
- コーヒー (kōhī) - coffee
- コンピューター (konpyūtā) - computer  
- テレビ (terebi) - television (from TV)
- パン (pan) - bread (from Portuguese "pão")

2. FOREIGN NAMES:
Your name will be written in katakana! The rule is simple: if you're not Japanese, your name gets katakana treatment:
- マリア (Maria) - Maria
- ジョン (Jon) - John
- サラ (Sara) - Sarah
- Place names: アメリカ (Amerika), フィリピン (Firipin)

3. ONOMATOPOEIA:
Sound effects and animal sounds often use katakana for emphasis:
- ワンワン (wanwan) - dog barking (woof woof)
- ニャーニャー (nyānyā) - cat meowing (meow meow)
- ドキドキ (dokidoki) - heart pounding
- キラキラ (kirakira) - sparkling

4. EMPHASIS & STYLE:
Like italics or bold in English, katakana can emphasize words in text. You might see:
- バカ (baka - idiot) - in manga for emotional impact
- Scientific terms: カルシウム (karushiumu - calcium)
- Technical terminology
- Menu items to make them stand out

VISUAL DIFFERENCES FROM HIRAGANA:
Compare these pairs - notice the angular vs. curved nature:
- Hiragana あ (curved, flowing) vs Katakana ア (angular, sharp)
- Hiragana か (rounded) vs Katakana カ (geometric)
- Hiragana さ (graceful) vs Katakana サ (stark)

The angular design makes katakana "pop" visually on the page, which is perfect for its role in highlighting foreign words.

LEARNING STRATEGY:
Many students find katakana slightly easier to memorize than hiragana because:
✓ The shapes are simpler and more geometric
✓ Many characters look like simplified Chinese characters
✓ There are fewer curved strokes to master

HOWEVER, katakana is harder to RETAIN because it appears less frequently in text. Solution? Active practice!

PRONUNCIATION CHALLENGES:
Japanese doesn't have all the sounds of English, so foreign words get adapted:
- "Strike" → ストライク (sutoraiku) - adds vowels between consonants
- "McDonald's" → マクドナルド (Makudonarudo)
- "Christmas" → クリスマス (Kurisumasu)

Understanding these patterns helps you decode katakana words back to their English origins!

LONG VOWEL MARKS (ー):
In katakana, long vowels use a horizontal line called "chōonpu" (長音符):
- コーヒー (kōhī) - coffee - notice the two ー marks
- ラーメン (rāmen) - ramen
- ケーキ (kēki) - cake

This is MUCH simpler than hiragana, which requires doubling vowel characters!

CULTURAL INSIGHT:
The heavy use of katakana loanwords in modern Japanese shows the language's flexibility and Japan's global connections. From business (ビジネス) to fashion (ファッション), katakana bridges Japanese and international culture.''',
          vocabulary: [
            'カタカナ (katakana) - the angular phonetic script for foreign words',
            'がいらいご (gairaigo) - loanword borrowed from foreign languages',
            'きょうちょう (kyōchō) - emphasis, highlighting, stress',
            'ちょうおんぷ (chōonpu) - long vowel mark (ー), the horizontal line',
            'オノマトペ (onomatope) - onomatopoeia, sound-symbolic words'
          ],
          examples: [
            ExampleItem(
                japanese: 'ア',
                romaji: 'a',
                english:
                    'The same "a" sound as あ, but written with angular strokes'),
            ExampleItem(
                japanese: 'カ',
                romaji: 'ka',
                english:
                    'The same "ka" sound as か, notice how much more geometric it looks'),
            ExampleItem(
                japanese: 'コーヒー',
                romaji: 'kōhī',
                english:
                    'Coffee - see the long vowel marks (ー)? They extend the コ and ヒ sounds'),
            ExampleItem(
                japanese: 'フィリピン',
                romaji: 'firipin',
                english:
                    'Philippines - フィ is a special combination for the "fi" sound'),
            ExampleItem(
                japanese: 'ハンバーガー',
                romaji: 'hanbāgā',
                english:
                    'Hamburger - can you hear the English word in the katakana?'),
          ],
          practice: [
            PracticeItem(
              question:
                  'You see the word "レストラン" in a menu. What does it likely mean?',
              options: [
                'Restaurant',
                'A Japanese traditional dish',
                'Restroom',
                'Reservation'
              ],
              correctAnswer: 0,
              explanation:
                  'レストラン (resutoran) is the katakana version of "restaurant"! When you see katakana words, try pronouncing them out loud - often they\'re English or other foreign words adapted to Japanese sounds. The pattern "re-su-to-ra-n" sounds like "restaurant" when you say it. This is a key skill for reading Japanese!',
            ),
            PracticeItem(
              question: 'How do you write your name "Maria" in Japanese?',
              options: [
                'マリア (in katakana)',
                'まりあ (in hiragana)',
                '真理亜 (in kanji)',
                'maria (in romaji)'
              ],
              correctAnswer: 0,
              explanation:
                  'Foreign names are ALWAYS written in katakana: マリア (Maria). This convention makes it immediately clear that someone is not Japanese. Even if a foreign name sounds Japanese (like "Ken"), it would still be written in katakana (ケン) to indicate the person is non-Japanese. Only Japanese citizens typically have their names written in kanji.',
            ),
          ],
        ),
        ContentSection(
          id: 'writing_practice',
          title: 'Writing Practice & Stroke Order - Building Muscle Memory',
          content:
              '''Mastering Japanese writing isn't just about memorizing shapes—it's about developing muscle memory through proper technique. Think of it like learning to play piano: correct form from the beginning prevents bad habits and makes playing faster and more fluid.

THE UNIVERSAL STROKE ORDER PRINCIPLES:

These five rules govern ALL Japanese character writing:

1. TOP TO BOTTOM (上から下へ):
Always write the top parts of a character before the bottom parts.
Example: In き, write the top horizontal stroke before the bottom curves.

2. LEFT TO RIGHT (左から右へ):
Write left components before right components.
Example: In か, the left vertical comes before the right curves.

3. HORIZONTAL BEFORE VERTICAL (横から縦へ):
When strokes cross, write horizontal lines first, then vertical.
Example: In た, the horizontal stroke comes before the vertical stroke.

4. OUTSIDE BEFORE INSIDE (外から内へ):
Write the outer frame, then fill in the contents.
Example: In ロ, draw the box frame first, completing it afterward.

5. MIDDLE BEFORE SIDES (中から両端へ):
For symmetrical characters, write the center stroke first.
Example: In 小, the center vertical comes first.

WHY STROKE ORDER MATTERS - THE SCIENCE:

1. MUSCLE MEMORY:
Your hand learns the "motion" of each character. After writing あ correctly 100 times, your hand will know how to write it without thinking. Wrong stroke order creates conflicting muscle memories.

2. WRITING SPEED:
Proper stroke order follows the natural flow of hand movement. It's like drawing a shape in one smooth motion rather than jumping around the paper.

3. LEGIBILITY:
Characters written with correct stroke order have better balance and proportion. The character "feels" right because each stroke builds naturally on the last.

4. READING HANDWRITING:
When Japanese people write quickly, strokes blend together. Knowing stroke order helps you recognize these cursive forms because you understand how they were constructed.

EFFECTIVE PRACTICE TECHNIQUES:

METHOD 1: THE TRACE-COPY-RECALL PROGRESSION
1. TRACE: Put thin paper over printed characters, trace 10 times
2. COPY: Write beside a model, checking each stroke
3. RECALL: Cover the model, write from memory
4. VERIFY: Compare with the model, correct mistakes
5. REPEAT: Do 5-10 more from memory

METHOD 2: THE SENTENCE METHOD
Instead of writing か 50 times in a row (boring!), write different words:
かき (oyster), かさ (umbrella), かめ (turtle)
This maintains interest and teaches vocabulary simultaneously!

METHOD 3: THE DAILY REVIEW SCHEDULE
- Day 1: Learn 5 new characters (write each 20 times)
- Day 2: Review Day 1 (write each 10 times) + 5 new characters (20 times)
- Day 3: Review Day 1-2 (5 times each) + 5 new characters (20 times)
- Day 7: Review all characters learned that week

USING GENKOUYOUSHI (原稿用紙) - GRID PAPER:
This specialized graph paper has squares specifically designed for Japanese writing:
- Each character occupies ONE square
- Characters should fill about 80% of the square
- Leave small margins on all sides
- Proper spacing is automatic!

You can print genkouyoushi paper free online or buy notebooks at Japanese bookstores.

COMMON MISTAKES TO AVOID:

❌ WRONG: Writing strokes in random order because "it looks the same"
✓ RIGHT: Follow proper stroke order - it matters for muscle memory!

❌ WRONG: Writing too small (using only 40% of the square)
✓ RIGHT: Make characters fill 80% of the square - be confident!

❌ WRONG: Inconsistent stroke thickness and pressure
✓ RIGHT: Use consistent pressure, with slight emphasis on horizontal strokes

❌ WRONG: Rushing through practice, focusing on quantity
✓ RIGHT: Write slowly and deliberately - quality over quantity!

❌ WRONG: Practicing only by looking at charts
✓ RIGHT: Write real words and sentences to see characters in context

THE 1000 CHARACTER MILESTONE:

Research shows that writing each character about 1000 times total (distributed over weeks) makes it automatic. This sounds overwhelming but breaks down to:
- 20 times/day × 50 days = 1000 repetitions
- Or 10 times/day × 100 days

The key is DISTRIBUTED practice (a little every day) rather than MASSED practice (a lot once).

MENTAL TECHNIQUES:

1. VISUALIZATION: Before writing, visualize the stroke order in your mind
2. VOCALIZATION: Say the sound out loud as you write
3. ASSOCIATION: Create memory stories (あ looks like a person saying "Ah!")
4. APPLICATION: Use new characters immediately in sentences

TRACKING PROGRESS:

Keep a practice journal:
- Date learned
- Number of times practiced  
- Difficulty level (1-5 stars)
- Words containing this character
- Review dates

After 2-3 weeks of daily practice, you'll notice characters flowing from your pen naturally. That's muscle memory working!

ADVANCED TIP - LEARNING FROM MISTAKES:

When you write a character wrong, don't just erase it. Instead:
1. Circle the mistake
2. Write the correct version beside it  
3. Write it correctly 5 more times
4. Come back to it later the same day

This "mistake-correction" loop is more effective than just drilling correct versions.''',
          vocabulary: [
            'かくじゅん (kakujun) - stroke order, the proper sequence of writing strokes',
            'れんしゅう (renshū) - practice, repeated training for skill development',
            'かく (kaku) - to write, the act of putting characters on paper',
            'げんこうようし (genkouyoushi) - manuscript paper, traditional grid paper',
            'とめ・はね・はらい (tome/hane/harai) - stop/hook/sweep (three stroke endings)',
            'きんにくきおく (kin\'niku kioku) - muscle memory, physical memory of motion'
          ],
          examples: [
            ExampleItem(
                japanese: 'あいうえお',
                romaji: 'aiueo',
                english:
                    'The five vowels - master these first! Practice writing them in order daily'),
            ExampleItem(
                japanese: 'かきくけこ',
                romaji: 'kakikukeko',
                english:
                    'Ka-row - notice each character starts with similar strokes on the left'),
            ExampleItem(
                japanese: 'アイウエオ',
                romaji: 'aiueo',
                english:
                    'Same vowels in katakana - compare with hiragana shapes above'),
            ExampleItem(
                japanese: 'さくら',
                romaji: 'sakura',
                english:
                    'Cherry blossom - a complete word! Practice writing this as one flowing unit'),
            ExampleItem(
                japanese: 'ありがとう',
                romaji: 'arigatō',
                english:
                    'Thank you - practice this phrase daily for both writing and memory'),
          ],
          practice: [
            PracticeItem(
              question:
                  'You\'re learning to write き. Which stroke should you write first?',
              options: [
                'The top horizontal stroke',
                'The bottom curve',
                'The vertical line',
                'All strokes simultaneously'
              ],
              correctAnswer: 0,
              explanation:
                  'Following the "top to bottom" principle, you write the top horizontal stroke first in き. Then you write the vertical line, followed by the two curved strokes at the bottom. This creates a natural flow from top to bottom, making the character balanced. Try writing it wrong on purpose - you\'ll feel how awkward it is!',
            ),
            PracticeItem(
              question:
                  'What\'s the most effective way to practice a new character?',
              options: [
                'Write it correctly 100 times in one sitting',
                'Write it 10-20 times daily over several weeks',
                'Just look at it and try to memorize it',
                'Only practice when you forget it'
              ],
              correctAnswer: 1,
              explanation:
                  'DISTRIBUTED practice (spreading practice over time) is far more effective than MASSED practice (cramming). Writing 10-20 times daily over weeks builds lasting muscle memory. Your brain consolidates the memory overnight, making each day\'s practice build on the last. Cramming 100 repetitions creates short-term memory that fades quickly. This is backed by decades of learning science research!',
            ),
          ],
        ),
      ],
    );
  }

  // TOPIC 2: BASIC GREETINGS - Complete Enhancement
  static TopicContent _getBasicGreetingsTopic() {
    return TopicContent(
      id: 'basic_greetings',
      title: 'Basic Greetings',
      description: 'Master Japanese greetings with cultural understanding',
      color: Colors.green,
      icon: Icons.waving_hand,
      sections: [
        ContentSection(
          id: 'morning_greetings',
          title: 'Morning Greetings - Starting the Day Right',
          content:
              '''Morning greetings in Japanese culture are more than just "hello"—they're essential social rituals that acknowledge relationships, show respect, and set a positive tone for the day.

UNDERSTANDING "OHAYŌ":
おはよう (ohayō) comes from the adjective 早い (hayai) meaning "early." The full historical phrase was "お早うございます" - literally "it is early!" This reflects Japan's cultural appreciation for early risers and the virtue of starting your day with energy.

THE FORMALITY SPECTRUM:

LEVEL 1: おはよう (Ohayō) - CASUAL
Who: Family members, close friends, classmates of equal status
When: Home, with friends, casual social situations
Age range: Typically used by young people with each other
Politeness: Friendly, warm, intimate

Example situations:
- Greeting your siblings at breakfast
- Saying hi to your classmate in the morning
- Texting a close friend who just woke up

LEVEL 2: おはようございます (Ohayō gozaimasu) - POLITE/FORMAL
Who: Teachers, bosses, customers, strangers, parents' friends
When: School (to teachers), workplace, stores, formal situations
Age considerations: Always use with elders or superiors
Politeness: Respectful, professional, appropriate for public

Example situations:
- Greeting your teacher as you enter school
- First words to coworkers at the office
- Meeting your friend's parents
- Speaking to shop staff in the morning

THE CRITICAL DIFFERENCE:
The addition of "gozaimasu" (ございます) is a formal copula that elevates the politeness level significantly. Think of it as the difference between "Hey" and "Good morning, sir/ma'am" in English.

WORKPLACE CULTURE - THE "OHAYŌ GOZAIMASU" RULE:

In Japanese companies, "ohayō gozaimasu" isn't just polite—it's mandatory:

1. THE FIRST GREETING RULE:
Say "ohayō gozaimasu" to EVERYONE you see for the first time each day, regardless of the actual time! Even if you arrive at 3 PM, you greet colleagues with "ohayō gozaimasu" if it's your first meeting that day.

2. THE ORIGIN STORY:
This practice comes from the theater and entertainment industry, where performers and staff might start work at any hour. "Ohayō gozaimasu" became their universal greeting meaning "Let's start our work day together!"

3. MODERN APPLICATION:
Now common in:
- Service industry (restaurants, hotels, shops)
- Entertainment companies
- Some traditional businesses
- Any workplace emphasizing teamwork

TIMING GUIDELINES:

MORNING PERIOD:
- Sunrise to approximately 10:00-11:00 AM
- Use: おはよう / おはようございます

TRANSITION PERIOD (10:00-11:00 AM):
- Either greeting is acceptable
- Consider: formal situations lean toward こんにちは

AFTERNOON PERIOD (11:00 AM onward):
- Switch to: こんにちは (konnichiwa)

THE BOW - PHYSICAL GREETING ETIQUETTE:

Greetings are virtually always accompanied by a bow (お辞儀, ojigi):

CASUAL BOW (会釈, eshaku):
- Angle: 15 degrees
- Duration: 1 second
- Used with: Friends, casual situations
- While saying: "おはよう"

POLITE BOW (敬礼, keirei):  
- Angle: 30 degrees
- Duration: 2 seconds
- Used with: Teachers, colleagues, customers
- While saying: "おはようございます"

FORMAL BOW (最敬礼, saikeirei):
- Angle: 45 degrees
- Duration: 3 seconds
- Used with: Very important people, serious apologies
- While saying: "おはようございます" with deep respect

BOW TECHNIQUE:
- Keep back straight
- Bend from the waist, not neck
- Hands at sides (men) or clasped in front (women)
- Make eye contact before bowing, then lower gaze
- Hold the bow briefly, don't rush back up

RESPONSE ETIQUETTE:

The Golden Rule: MATCH OR ELEVATE THE FORMALITY

Scenario 1: Friend says "おはよう"
Your response: "おはよう" (match the casualness)

Scenario 2: Teacher says "おはようございます"
Your response: "おはようございます" (match the formality)

Scenario 3: You greet your boss
You say: "おはようございます" (elevated)
Boss responds: "おはよう" (can be more casual down the hierarchy)

NEVER RESPOND:
❌ With silence (very rude!)
❌ With just a nod if they spoke (acknowledge verbally)
❌ With lower formality to a superior (disrespectful)
❌ While looking at your phone (shows disinterest)

CULTURAL INSIGHT - THE SOCIAL GLUE:

In Japan, greetings serve as "social oil" that keeps relationships running smoothly:

1. ACKNOWLEDGMENT:
Not greeting someone you know is like pretending they don't exist—extremely rude!

2. GROUP HARMONY (和, wa):
Everyone greeting each other reinforces the group bond and workplace unity.

3. RESPECT HIERARCHY:
The greeting you use instantly communicates your understanding of social relationships.

4. DAILY RESET:
Each morning's greeting is a fresh start, putting aside any previous issues.

SPECIAL SITUATIONS:

NEIGHBORS:
Always greet neighbors with "おはようございます" regardless of familiarity. Neighborly relations in Japan are important!

APARTMENT BUILDINGS:
Brief "おはようございます" with a slight bow when passing neighbors in hallways.

STORES/RESTAURANTS (as a customer):
Staff will greet YOU with "いらっしゃいませ" (irasshaimase - welcome).
You can respond with "おはようございます" in the morning or just a nod.

STORES/RESTAURANTS (as staff):
Always use "おはようございます" with colleagues, and "いらっしゃいませ" with customers.

COMMON MISTAKES FOREIGNERS MAKE:

❌ Using "おはよう" with teachers or bosses
✓ Always use "おはようございます" with superiors

❌ Forgetting to bow while greeting
✓ Greeting + bow = complete social interaction

❌ Saying "おはようございます" at 3 PM (in normal situations)
✓ Switch to "こんにちは" after morning hours (except workplace first greeting)

❌ Greeting too loudly in quiet morning trains
✓ Match the volume to the environment—soft morning greetings on transit

PRACTICE SCENARIOS:

Imagine these situations and practice out loud:

1. You enter your classroom at 8 AM and see your teacher.
   Say: "せんせい、おはようございます" + bow

2. Your friend texts you at 7 AM asking if you're awake.
   Reply: "おはよう!"

3. You arrive at your part-time job at a restaurant at 5 PM.
   Say to coworkers: "おはようございます" + bow

4. You pass your neighbor in the morning.
   Say: "おはようございます" + slight bow

5. You join a Zoom call with classmates at 9 AM.
   Say: "おはよう、みんな!" (Good morning, everyone!)

THE POWER OF CONSISTENCY:

Japanese people notice if you:
✓ Greet consistently every day (reliable, respectful)
✓ Use appropriate formality levels (socially aware)
✓ Combine greeting with proper bow (culturally integrated)
✗ Skip greetings (standoffish, rude)
✗ Use wrong formality (socially tone-deaf)

Mastering this one simple greeting opens doors and builds relationships in Japanese society!''',
          vocabulary: [
            'あさ (asa) - morning, the period from sunrise to late morning',
            'あいさつ (aisatsu) - greeting, social courtesy, acknowledgment',
            'ていねい (teinei) - polite, courteous, refined in manner',
            'はやい (hayai) - early, fast, quick in time',
            'おじぎ (ojigi) - bow, the act of bending at the waist in greeting',
            'けいご (keigo) - honorific language, polite speech forms',
            'せんぱい (senpai) - senior, person of higher status or experience',
            'こうはい (kōhai) - junior, person of lower status or less experience'
          ],
          examples: [
            ExampleItem(
                japanese: 'おはよう',
                romaji: 'Ohayō',
                english:
                    'Good morning (casual) - "Hey, morning!" to your roommate'),
            ExampleItem(
                japanese: 'おはようございます',
                romaji: 'Ohayō gozaimasu',
                english:
                    'Good morning (polite) - "Good morning, Professor" entering class'),
            ExampleItem(
                japanese: 'おはよう、たろうくん',
                romaji: 'Ohayō, Tarō-kun',
                english:
                    'Morning, Taro! - casual greeting with name suffix for male friend'),
            ExampleItem(
                japanese: 'せんせい、おはようございます',
                romaji: 'Sensei, ohayō gozaimasu',
                english:
                    'Good morning, teacher - title before greeting shows extra respect'),
            ExampleItem(
                japanese: 'みなさん、おはようございます',
                romaji: 'Minasan, ohayō gozaimasu',
                english:
                    'Good morning, everyone - polite group greeting for a class or meeting'),
          ],
          practice: [
            PracticeItem(
              question:
                  'You arrive at your part-time job at a café at 5 PM. What should you say to your coworkers?',
              options: [
                'おはようございます',
                'こんにちは',
                'こんばんは',
                'No greeting needed since it\'s late'
              ],
              correctAnswer: 0,
              explanation:
                  'In workplace settings, especially in service industries like cafés, restaurants, and hotels, "おはようございます" is used for the FIRST greeting of the day, regardless of the actual time! This custom originated in the entertainment industry where work might start at any hour. It emphasizes team unity and "starting the workday together." Your coworkers will expect this greeting even at 5 PM!',
            ),
            PracticeItem(
              question:
                  'Your teacher greets you with "おはようございます." How should you respond?',
              options: [
                'おはよう (casual)',
                'おはようございます (polite)',
                'はい (just "yes")',
                'A smile and nod without speaking'
              ],
              correctAnswer: 1,
              explanation:
                  'Always match or ELEVATE the formality level when responding to someone of higher status. Your teacher used the polite form "おはようございます," so you must respond with the same level of politeness. Using the casual "おはよう" to a teacher would be disrespectful and show poor understanding of Japanese social hierarchy. The response should be: "おはようございます" + appropriate bow (about 30 degrees).',
            ),
            PracticeItem(
              question:
                  'At what time should you generally stop saying "ohayō gozaimasu" and switch to "konnichiwa"?',
              options: [
                'Around 10:00-11:00 AM',
                'Exactly at 9:00 AM',
                'At noon precisely',
                'Never switch, use it all day'
              ],
              correctAnswer: 0,
              explanation:
                  'The transition from "おはようございます" to "こんにちは" typically happens around 10:00-11:00 AM, though there\'s some flexibility. In formal situations, you might switch earlier; in casual contexts, later. However, remember the workplace exception: if it\'s your first meeting with coworkers that day, use "おはようございます" regardless of the time. Context and relationship matter more than exact clock time!',
            ),
          ],
        ),
        ContentSection(
          id: 'daily_greetings',
          title: 'Daily Greetings - Throughout the Day',
          content:
              '''Japanese greetings change throughout the day, each with specific timing, usage, and cultural significance. Understanding when and how to use each greeting shows cultural awareness and social intelligence.

こんにちは (KONNICHIWA) - GOOD AFTERNOON/HELLO

LITERAL MEANING:
Comes from "今日は" (kyō wa) meaning "as for today..." It's actually the beginning of a longer historical phrase: "今日はご機嫌いかがですか" (How are you feeling today?). Over time, it was shortened to just "konnichiwa."

TIMING:
- Use from: Late morning (around 10:00-11:00 AM)
- Until: Sunset or around 5:00-6:00 PM
- Peak usage: Noon to 3:00 PM

FORMALITY LEVEL:
こんにちは is NEUTRAL-POLITE:
- Polite enough for strangers and formal situations
- Not too casual for business
- Not overly formal for everyday life
- One-size-fits-most greeting!

WHO TO USE IT WITH:
✓ Strangers on the street
✓ Shop staff when entering a store
✓ Teachers (during afternoon hours)
✓ Coworkers (after morning greetings)
✓ Friends' parents
✓ Anyone in a public setting

UNIQUE CHARACTERISTICS:
1. NO CASUAL FORM: Unlike "ohayō," there's no "super casual" version of konnichiwa. It's already at the right level.

2. UNIVERSAL APPLICATION: When in doubt about what greeting to use, "konnichiwa" is your safest bet during afternoon hours.

3. TONE MATTERS: 
   - Friendly: "こんにち↗は" (rising intonation)
   - Formal: "こんにち→は" (flat intonation)
   - Casual: "こんにちは!" (with energy)

COMMON SITUATIONS:

SCENARIO 1 - ENTERING A STORE:
You say: "こんにちは"
Staff responds: "いらっしゃいませ" (welcome)
(Staff don't typically respond with "konnichiwa" - they use their professional greeting)

SCENARIO 2 - PASSING NEIGHBORS:
Both say: "こんにちは" + slight bow
(Brief, acknowledging each other politely)

SCENARIO 3 - MEETING FRIEND'S PARENTS:
You say: "こんにちは" + polite bow (30 degrees)
Add: "はじめまして" if first meeting (nice to meet you)

こんばんは (KONBANWA) - GOOD EVENING

LITERAL MEANING:
From "今晩は" (konban wa) meaning "as for this evening..." Similar to konnichiwa, it's a shortened greeting phrase.

TIMING:
- Use from: Sunset or around 5:00-6:00 PM
- Until: Bedtime or late night
- Peak usage: 6:00 PM to 9:00 PM

FORMALITY LEVEL:
こんばんは is POLITE-FORMAL:
- More formal feeling than "konnichiwa"
- Appropriate for all evening situations
- Shows respect for evening time

CULTURAL CONTEXT:
Evening greetings in Japan carry more weight because:
1. You're acknowledging someone's evening time
2. Evening is traditionally family time
3. It's more intimate than afternoon public hours

PRONUNCIATION NOTE:
Written: こんばんは (konbanwa)
BUT pronounced: "konban-WA" (wa sound, not ha)
This is because は as a particle is pronounced "wa"

COMMON EVENING SITUATIONS:

SCENARIO 1 - EVENING CLASS:
Entering at 7 PM: "せんせい、こんばんは"
Teacher responds: "こんばんは"

SCENARIO 2 - VISITING SOMEONE'S HOME:
At the door: "こんばんは、おじゃまします"
(Good evening, excuse me for intruding)

SCENARIO 3 - EVENING PART-TIME JOB:
First meeting colleagues: "おはようございます"
Greeting customers: Use こんばんは if you speak first

はじめまして (HAJIMEMASHITE) - NICE TO MEET YOU (FIRST TIME)

LITERAL MEANING:
From the verb 始める (hajimeru - to begin)
Full meaning: "We are beginning [our relationship]"

WHEN TO USE:
✓ First time meeting someone
✓ Introductions (professional or personal)
✓ Meeting friend's family/friends
✓ First day at new school/job
✓ Any "first encounter" situation

FORMALITY:
はじめまして is POLITE-FORMAL
- Appropriate for all first meetings
- Shows respect and eagerness to build relationship
- No casual equivalent (first meetings are always polite!)

THE STANDARD INTRODUCTION PATTERN:

STEP 1: Greeting
"はじめまして"

STEP 2: Name
"[Your name]です" or "わたしは[name]です"

STEP 3: Information (optional)
"[School/Company]から来ました" (I'm from...)
"[Nationality]人です" (I'm [nationality])

STEP 4: Closing
"どうぞよろしくおねがいします"
(Please treat me kindly/Let's have a good relationship)

EXAMPLE FULL INTRODUCTION:
"はじめまして。田中花子です。大学生です。フィリピンから来ました。どうぞよろしくおねがいします。"

(Nice to meet you. I'm Hanako Tanaka. I'm a university student. I'm from the Philippines. Please treat me kindly.)

CULTURAL INSIGHT - THE MEISHI KŌKAN (名刺交換):

In business settings, first meetings involve a ritualized business card exchange:

1. APPROACH: Hold your card with both hands, text facing the other person
2. BOW: Slight bow while saying "はじめまして"
3. PRESENT: Extend card, keeping it below the other person's card if they're senior
4. NAME: Say your full name and company
5. RECEIVE: Take their card with both hands
6. ACKNOWLEDGE: Look at the card briefly, comment on it politely
7. RESPECT: Never put the card away immediately or write on it in front of them
8. TABLE PLACEMENT: During meetings, place cards on table in front of you as reference

よろしくおねがいします (YOROSHIKU ONEGAISHIMASU) - PLEASE TREAT ME WELL

This phrase is incredibly versatile and important!

LITERAL MEANING:
よろしく = well, favorably, kindly
おねがいします = please (polite request)

USAGE CONTEXTS:

1. AFTER INTRODUCTIONS:
"Nice to meet you, please treat me kindly"

2. ASKING FAVORS:
"I'm asking for your help, please!"

3. STARTING PROJECTS:
"Let's work well together"

4. EMAIL CLOSINGS:
"Thank you for your consideration"

5. GENERAL GOODWILL:
"I'm counting on you"

FORMALITY LEVELS:
- よろしく (casual - friends)
- よろしくおねがいします (standard polite)
- よろしくおねがいいたします (very formal)
- どうぞよろしくおねがいします (emphatic polite)

THE GREETING TIMELINE - A TYPICAL DAY:

6:00 AM - Wake up, see roommate: "おはよう"
8:00 AM - Arrive at school, see teacher: "おはようございます"
12:00 PM - Pass classmate in hallway: "こんにちは"  
3:00 PM - Enter store: "こんにちは"
6:00 PM - Evening class: "こんばんは"
11:00 PM - See roommate before bed: "おやすみ(なさい)"

COMMON MISTAKES TO AVOID:

❌ Using "konnichiwa" before 10 AM
✓ Use "ohayō gozaimasu" until late morning

❌ Saying "hajimemashite" to someone you've met before
✓ Only use for first-time meetings

❌ Forgetting "yoroshiku onegaishimasu" after introductions
✓ Always complete the introduction ritual

❌ Using evening greetings too early
✓ Wait until around sunset for "konbanwa"

PRACTICE SCENARIO:

Imagine you're meeting your Japanese roommate's parents for the first time at 2 PM:

1. Initial greeting: "こんにちは" + bow
2. Introduction: "はじめまして"
3. Name: "わたしは[Your name]です"
4. Info: "フィリピンから来ました。大学生です"
5. Closing: "どうぞよろしくおねがいします" + deeper bow

The parents respond similarly, and you've made a great first impression!

THE SOCIAL GLUE:

These greetings are more than words—they're acknowledgments of:
- Time of day (showing awareness)
- Relationships (showing respect)
- Context (showing appropriateness)
- Culture (showing integration)

Master these, and you've mastered the basics of Japanese social interaction!''',
          vocabulary: [
            'ひる (hiru) - daytime, afternoon, the middle of the day',
            'ばん (ban) - evening, night, the period after sunset',
            'いつでも (itsudemo) - anytime, whenever, at any time',
            'はじめて (hajimete) - for the first time, first experience',
            'しょうかい (shōkai) - introduction, presentation of people',
            'めいし (meishi) - business card, name card',
            'こうかん (kōkan) - exchange, swap, reciprocal giving'
          ],
          examples: [
            ExampleItem(
                japanese: 'こんにちは',
                romaji: 'Konnichiwa',
                english: 'Hello/Good afternoon - entering a shop at 2 PM'),
            ExampleItem(
                japanese: 'こんばんは',
                romaji: 'Konbanwa',
                english: 'Good evening - meeting someone at 7 PM'),
            ExampleItem(
                japanese: 'はじめまして',
                romaji: 'Hajimemashite',
                english:
                    'Nice to meet you - first time meeting your roommate\'s friend'),
            ExampleItem(
                japanese: 'どうぞよろしくおねがいします',
                romaji: 'Dōzo yoroshiku onegaishimasu',
                english:
                    'Please treat me kindly - completing your self-introduction'),
            ExampleItem(
                japanese: 'こんにちは、げんきですか',
                romaji: 'Konnichiwa, genki desu ka',
                english: 'Hello, how are you? - greeting + wellbeing inquiry'),
          ],
          practice: [
            PracticeItem(
              question:
                  'What greeting would you use when entering a restaurant at 3 PM?',
              options: ['おはよう', 'こんにちは', 'こんばんは', 'おやすみ'],
              correctAnswer: 1,
              explanation:
                  'こんにちは (konnichiwa) is the correct greeting for afternoon hours, roughly from 10-11 AM until sunset (around 5-6 PM). At 3 PM, you\'re in the heart of the afternoon period. You would say "こんにちは" upon entering, and the staff would likely respond with "いらっしゃいませ" (welcome - their professional greeting).',
            ),
            PracticeItem(
              question:
                  'You\'re meeting your classmate\'s mother for the first time. After saying "konnichiwa," what should you say next?',
              options: ['はじめまして', 'ありがとうございます', 'さようなら', 'Just your name'],
              correctAnswer: 0,
              explanation:
                  'はじめまして (hajimemashite - nice to meet you) is essential for first-time meetings! The proper sequence is: 1) Time-appropriate greeting (こんにちは), 2) First meeting acknowledgment (はじめまして), 3) Your name (わたしは___です), 4) Additional info if appropriate, 5) Closing (どうぞよろしくおねがいします). This shows cultural competence and respect.',
            ),
          ],
        ),
        ContentSection(
          id: 'farewell_greetings',
          title: 'Farewells - Parting Ways Gracefully',
          content:
              '''Japanese farewells are nuanced, reflecting the nature of your relationship and when you expect to meet again. Choosing the right farewell shows cultural understanding and social awareness.

さようなら (SAYŌNARA) - GOODBYE (FORMAL/FINAL)

LITERAL MEANING:
From "左様ならば" (sayō naraba) meaning "if that is the case..."
Originally part of a longer phrase: "If that is so, then I must take my leave"

WHEN TO USE:
⚠️ さようなら is MORE FORMAL and FINAL than English "goodbye"!

APPROPRIATE SITUATIONS:
✓ Leaving a job (last day)
✓ Graduating and may not see classmates again
✓ Formal farewells to teachers at year-end
✓ Parting with someone you may not see for a long time
✓ Formal events and ceremonies

INAPPROPRIATE SITUATIONS:
❌ Daily farewell to friends (too formal!)
❌ Leaving work for the day (too final!)
❌ Saying bye to family in the morning (implies you won't return!)
❌ Casual situations with people you'll see soon

CULTURAL CONTEXT:
Using "sayōnara" casually can sound overly dramatic or create awkwardness because it implies a significant parting. Many Japanese people rarely use this word in daily life!

FOREIGNERS' MISTAKE:
Many learners use "sayōnara" for everything because it's the first goodbye they learn. This sounds odd to native speakers—like saying "Farewell!" instead of "See ya!" in English.

じゃあまた (JĀ MATA) - SEE YOU LATER (CASUAL)

LITERAL MEANING:
じゃあ = well then
また = again
Together: "Well then, [see you] again"

FORMALITY: CASUAL
Use with: Friends, close classmates, siblings, casual acquaintances

VARIATIONS BY SPECIFICITY:

1. じゃあまた (jā mata)
   "See you later" - non-specific

2. じゃあまたあした (jā mata ashita)
   "See you tomorrow" - more specific

3. じゃあまたね (jā mata ne)
   "See ya!" - adds casual particle ね for friendliness

4. じゃあね (jā ne)
   "Bye!" - even more casual, shortened form

5. またね (mata ne)
   "Later!" - ultra-casual, very friendly

APPROPRIATE SITUATIONS:
✓ Leaving friend's house
✓ Ending a phone call with classmate
✓ Parting after hanging out
✓ Leaving study group
✓ Daily school farewells

TONE AND DELIVERY:
- Say it with a smile
- Often with a casual wave
- Relaxed, friendly energy
- Sometimes drawn out: "じゃあ↗また↘ね↗"

またあした (MATA ASHITA) - SEE YOU TOMORROW

LITERAL MEANING:
また = again
あした = tomorrow
Direct: "Again tomorrow" or "See you tomorrow"

FORMALITY: NEUTRAL
Can be used in both casual and semi-polite contexts

WHO TO USE IT WITH:
✓ Classmates leaving school
✓ Coworkers leaving the office
✓ Club members after practice
✓ Regular customers at your part-time job
✓ Anyone you'll definitely see tomorrow

VARIATIONS:

CASUAL:
"またあした↗ね"
"またあした!"  
"あした↗ね"

POLITE:
"またあした、おねがいします"
(See you tomorrow, [looking forward to working together])

WITH SPECIFIC TIME:
"またあしたの9じに"
(See you tomorrow at 9 o'clock)

CULTURAL NOTE:
Japanese people like SPECIFIC farewells. Saying exactly when you'll meet again shows commitment to the relationship and plan.

おつかれさまでした (OTSUKARE-SAMA DESHITA) - THANK YOU FOR YOUR HARD WORK

LITERAL MEANING:
おつかれ = tired, fatigued
さま = respectful suffix
でした = past tense of です

Full meaning: "You have become tired [from working hard]"

This is a CRUCIAL workplace farewell that doesn't translate directly to English!

WHEN TO USE:
✓ Leaving work/office
✓ Finishing a group project
✓ After club practice/activities
✓ Ending a study session
✓ Acknowledging someone's effort

WHO SAYS IT:
Everyone to everyone in workplace contexts!
- Boss to employees
- Employees to boss
- Coworkers to each other

THE RITUAL:

LEAVING WORK:
You: "おさきにしつれいします" (Excuse me for leaving first)
Others: "おつかれさまでした" (Thank you for your hard work)
You: "おつかれさまでした" (You too!)

VARIATIONS:

SUPER CASUAL (close colleagues):
"おつかれ〜" (Otsukare~)

STANDARD POLITE:
"おつかれさまでした"

TO SUPERIORS:
"おつかれさまでした" + deeper bow

ABBREVIATED:
"おつかれ" (casual, among friends after activities)

CULTURAL SIGNIFICANCE:
This phrase embodies Japanese work culture's emphasis on:
1. Acknowledging effort (not just results)
2. Mutual respect (everyone works hard)
3. Group harmony (we're all in this together)
4. Consideration (recognizing others' fatigue)

いってきます / いってらっしゃい (ITTE KIMASU / ITTE RASSHAI)

These are HOUSEHOLD-SPECIFIC farewells unique to Japanese culture!

いってきます (ITTE KIMASU) - I'M LEAVING (AND WILL RETURN)

LITERAL MEANING:
行って = going
きます = come (will return)
Together: "I'm going and coming back"

WHO SAYS IT:
The person LEAVING the house

WHEN:
- Leaving home in the morning
- Going out during the day
- Any time you leave but plan to return

EXAMPLE:
Student leaving for school: "いってきます!"
Employee leaving for work: "いってきます"
Child going to friend's house: "いってきます"

いってらっしゃい (ITTE RASSHAI) - GO AND COME BACK SAFELY

LITERAL MEANING:
行って = going
らっしゃい = please go (polite command)
Together: "Please go and come back"

WHO SAYS IT:
The person STAYING at home

RESPONSE TO:
Someone saying "itte kimasu"

EXAMPLE:
Parent responding: "いってらっしゃい"
Roommate responding: "いってらっしゃい"
Spouse responding: "いってらっしゃい、きをつけて" (Go safely, be careful)

THE EXCHANGE:

AT THE DOOR:
Person leaving: "いってきます!"
Person staying: "いってらっしゃい!"

CULTURAL IMPORTANCE:
1. Reinforces family bonds
2. Shows care and consideration
3. Acknowledges the home as the center
4. Implies "come back safely"

VARIATIONS:
- いってきます! (energetic, child leaving)
- いってきます... (tired, adult leaving for work)
- いってらっしゃい! (cheerful send-off)
- いってらっしゃいませ (very polite, traditional)

ただいま / おかえり (TADAIMA / OKAERI) - I'M HOME / WELCOME BACK

These are the RETURN greetings, completing the cycle!

ただいま (TADAIMA) - I'M HOME

LITERAL MEANING:
From "ただいま帰りました" (tada ima kaerimashita)
"I have just now returned"

WHO SAYS IT:
The person RETURNING home

WHEN:
Every single time you return home!

CULTURAL RULE:
Always announce your return, even if you think no one is home. It's showing respect to the house itself!

おかえり / おかえりなさい (OKAERI / OKAERI NASAI) - WELCOME HOME

LITERAL MEANING:
おかえり = return (welcome back)
なさい = polite command suffix

WHO SAYS IT:
The person AT home

RESPONSE TO:
Someone saying "tadaima"

FORMALITY:
- おかえり (casual, to family/close friends)
- おかえりなさい (polite, to guests or showing more respect)

THE COMPLETE CYCLE:

MORNING:
Person: "いってきます!" (I'm leaving!)
Family: "いってらっしゃい!" (Have a safe day!)

EVENING:
Person: "ただいま!" (I'm home!)
Family: "おかえり!" (Welcome back!)

LIVING ALONE:
Even if you live alone, many Japanese people say:
- "いってきます" when leaving (to the house)
- "ただいま" when returning (acknowledging home)

It's considered warm and respectful to the space!

THE FAREWELL DECISION TREE:

QUESTION 1: What's your relationship?
- Formal/Superior → さようなら or おつかれさまでした
- Casual/Friend → じゃあまた系

QUESTION 2: When will you meet again?
- Tomorrow → またあした
- Soon but uncertain → またね / じゃあね
- Long time / uncertain → さようなら

QUESTION 3: What's the context?
- Leaving work → おつかれさまでした
- Leaving home → いってきます
- Returning home → ただいま
- Social situation → Context-appropriate casual farewell

QUESTION 4: How final is this?
- Very final → さようなら
- Casual parting → じゃあまた
- Regular routine → またあした

COMMON MISTAKES:

❌ Using さようなら daily with friends
✓ Use じゃあまた or またね

❌ Forgetting to say ただいま when coming home
✓ Always announce your return

❌ Not saying いってきます when leaving home
✓ Always acknowledge your departure

❌ Using casual farewells with superiors
✓ Use おつかれさまでした in work contexts

❌ Not specifying when you'll meet again
✓ Be specific: またあした, またらいしゅう (see you next week)

PRACTICE SCENARIOS:

SCENARIO 1: Leaving friend's house after study session
You: "じゃあまた、ありがとう!" (See ya, thanks!)
Friend: "またね!" (Later!)

SCENARIO 2: Leaving work at 6 PM
You: "おさきにしつれいします" (Excuse me for leaving first)
Coworker: "おつかれさまでした" (Thank you for your hard work)
You: "おつかれさまでした" (You too!)

SCENARIO 3: Leaving home in morning
You: "いってきます!"
Parent: "いってらっしゃい、きをつけてね" (Have a good day, be careful!)

SCENARIO 4: Ending phone call with classmate
You: "じゃあ、またあしたね" (Okay, see you tomorrow!)
Friend: "うん、またあした!" (Yeah, see you tomorrow!)

SCENARIO 5: Graduating from school
You: "せんせい、さようなら。ありがとうございました" (Teacher, goodbye. Thank you for everything.)
Teacher: "さようなら。がんばってね" (Goodbye. Do your best!)

THE EMOTIONAL WEIGHT:

Japanese farewells carry different emotional weights:

さようなら: Heavy, final, sometimes sad
おつかれさまでした: Respectful, acknowledging, bonding
じゃあまた: Light, friendly, casual
またあした: Anticipatory, connected, reliable
いってきます/ただいま: Warm, familial, homely

Choosing the right farewell is like choosing the right instrument in an orchestra—each creates a different emotional tone!

ADVANCED TIP:

Pay attention to what native speakers say in different contexts. You'll notice:
- Office workers almost never say さようなら to each other
- Friends rarely use formal goodbyes
- Family has ritualized home-based greetings
- The specificity of the farewell shows relationship depth

Master these farewells, and you'll sound natural in any Japanese social situation!''',
          vocabulary: [
            'わかれ (wakare) - farewell, parting, separation',
            'また (mata) - again, once more, another time',
            'あした (ashita) - tomorrow, the next day',
            'さようなら (sayōnara) - goodbye (formal/final)',
            'いってきます (itte kimasu) - I\'m leaving (will return)',
            'いってらっしゃい (itte rasshai) - go and come back safely',
            'ただいま (tadaima) - I\'m home, I\'ve returned',
            'おかえり (okaeri) - welcome home, welcome back'
          ],
          examples: [
            ExampleItem(
                japanese: 'さようなら',
                romaji: 'Sayōnara',
                english:
                    'Goodbye (formal) - last day of school before moving to another city'),
            ExampleItem(
                japanese: 'じゃあまた',
                romaji: 'Jā mata',
                english:
                    'See you later - leaving friend\'s house, casual and friendly'),
            ExampleItem(
                japanese: 'またあしたね',
                romaji: 'Mata ashita ne',
                english:
                    'See you tomorrow! - parting with classmates after school'),
            ExampleItem(
                japanese: 'おつかれさまでした',
                romaji: 'Otsukare-sama deshita',
                english:
                    'Thank you for your hard work - leaving the office at end of day'),
            ExampleItem(
                japanese: 'いってきます',
                romaji: 'Itte kimasu',
                english:
                    'I\'m leaving (and will return) - heading out the door in the morning'),
            ExampleItem(
                japanese: 'ただいま',
                romaji: 'Tadaima',
                english:
                    'I\'m home - announcing your return when opening the front door'),
          ],
          practice: [
            PracticeItem(
              question:
                  'You\'re leaving your friend\'s house after hanging out. What\'s the most appropriate farewell?',
              options: ['さようなら', 'じゃあまたね', 'おつかれさまでした', 'いってきます'],
              correctAnswer: 1,
              explanation:
                  'じゃあまたね (jā mata ne) is perfect for casual farewells with friends! It means "see you later" and is friendly and relaxed. さようなら would be too formal and final (like you\'re never seeing them again!). おつかれさまでした is for work contexts. いってきます is only for leaving your own home. With friends, you want casual and warm farewells that imply you\'ll see each other again soon!',
            ),
            PracticeItem(
              question:
                  'You\'re heading out from home to go to school. What should you say?',
              options: ['ただいま', 'さようなら', 'いってきます', 'じゃあね'],
              correctAnswer: 2,
              explanation:
                  'いってきます (itte kimasu) is the special phrase for leaving home! It literally means "I\'m going and coming back," implying you\'ll return. Your family responds with "いってらっしゃい" (go and come back safely). This ritual happens EVERY time you leave home, even if people are sleeping or you think no one is there. It shows respect for your home and family. ただいま is for returning, not leaving. さようなら would sound like you\'re never coming back! じゃあね is for friends, not family home-leaving.',
            ),
            PracticeItem(
              question:
                  'Which farewell implies you might not see the person for a long time or ever again?',
              options: ['じゃあまた', 'またあした', 'さようなら', 'おつかれさま'],
              correctAnswer: 2,
              explanation:
                  'さようなら (sayōnara) is the most formal and FINAL farewell in Japanese. It carries weight and emotion, often used for significant partings like graduation, moving away, or last days at work. Many Japanese people rarely use this word in daily life because it feels too heavy! They prefer specific, casual farewells like "またね" (see ya) or "またあした" (see you tomorrow) which imply connection and future meetings. Using さようなら casually can sound overly dramatic!',
            ),
          ],
        ),
      ],
    );
  }

  // TOPIC 3: NUMBERS - Complete Enhancement
  static TopicContent _getNumbersTopic() {
    return TopicContent(
      id: 'numbers',
      title: 'Numbers',
      description: 'Master Japanese counting systems and their applications',
      color: Colors.orange,
      icon: Icons.calculate,
      sections: [
        ContentSection(
          id: 'basic_numbers',
          title: 'Numbers 1-10 - The Foundation of All Counting',
          content:
              '''Japanese numbers form a logical and elegant system once you understand the patterns. Unlike English where number words seem arbitrary (one, two, three have no connection), Japanese numbers are built systematically.

THE BASIC NUMBERS 1-10:

1 - いち (ichi)
2 - に (ni)
3 - さん (san)
4 - し/よん (shi/yon) ⚠️
5 - ご (go)
6 - ろく (roku)
7 - しち/なな (shichi/nana) ⚠️
8 - はち (hachi)
9 - きゅう/く (kyū/ku) ⚠️
10 - じゅう (jū)

THE SUPERSTITION NUMBERS:

Notice that 4, 7, and 9 have TWO ways to say them. This isn't random—it's deeply cultural!

FOUR (4):
- し (shi) - sounds like 死 (shi - death)
- よん (yon) - alternative, no negative association

Because "shi" sounds like "death," it's often avoided in:
- Hospital room numbers (no Room 4)
- Building floors (no 4th floor in some buildings)
- Gift-giving (never give 4 of something!)
- Phone numbers (people pay extra to avoid 4)

When counting: Usually よん
When saying phone numbers: Usually よん
Exceptions: Some compounds use し (四月 - shigatsu - April)

SEVEN (7):
- しち (shichi) - standard
- なな (nana) - alternative, clearer pronunciation

"Shichi" can sound similar to "ichi" (1), causing confusion:
- Phone numbers: Often なな for clarity
- Counting: Both are acceptable
- Compounds: Usually しち (七月 - shichigatsu - July)

NINE (9):
- きゅう (kyū) - standard, recommended
- く (ku) - sounds like 苦 (ku - suffering)

Similar to 4, "ku" sounds like "suffering," so:
- Usually say きゅう in most contexts
- Hospitals avoid room numbers with 9
- Some compounds use く (九月 - kugatsu - September)

PRONUNCIATION TIPS:

1. LONG vs SHORT VOWELS:
- きゅう (kyū) - LONG vowel, stretch it out
- く (ku) - SHORT vowel, quick and crisp

2. DOUBLE CONSONANTS:
- はち (hachi) - the "ch" is soft, like "cheese"
- ろく (roku) - roll the "r" slightly (more like a soft "d")

3. THE "JŪ" SOUND:
- じゅう (jū) - like "joo" in English, but shorter
- This is the foundation for all double-digit numbers!

THE POWER OF PATTERNS:

Here's why learning 1-10 thoroughly is crucial:

11 = じゅういち (10 + 1)
12 = じゅうに (10 + 2)
20 = にじゅう (2 × 10)
30 = さんじゅう (3 × 10)
25 = にじゅうご (2 × 10 + 5)

See the pattern? Master 1-10, and you unlock ALL numbers!

READING NUMBERS IN COMPOUNDS:

Numbers in compounds often undergo sound changes (called "euphonic changes"):

1 (いち):
- いっぱい (ippai - one [cup/glass]) - "ichi" becomes "ip"
- いっこ (ikko - one [item]) - "ichi" becomes "ik"

8 (はち):
- はっぷん (happun - 8 minutes) - "hachi" becomes "hap"
- はっぴき (happiki - 8 small animals) - "hachi" becomes "hap"

10 (じゅう):
- じゅっぷん (juppun - 10 minutes) - alternative pronunciation
- じっぷん (jippun - 10 minutes) - another alternative

These changes make pronunciation smoother and more natural.

CULTURAL INSIGHT - LUCKY NUMBERS:

LUCKY NUMBERS:
- 7 (しち/なな) - Lucky! Associated with good fortune
- 8 (はち) - Very lucky! Represents prosperity, infinity (∞ shape)
- 3 (さん) - Lucky in some contexts, particularly religion

UNLUCKY NUMBERS:
- 4 (し) - Death sound
- 9 (く) - Suffering sound
- 13 - Western influence, now also considered unlucky in Japan

SPECIAL OCCASION NUMBERS:
- Weddings: Give money in amounts like 30,000 or 50,000 yen
- Funerals: Give odd amounts, never 4,000 or 9,000 yen
- Business deals: Avoid contracts on dates with 4

PRACTICAL APPLICATIONS:

PHONE NUMBERS:
090-1234-5678
ぜろきゅうぜろ の いち に さん よん の ご ろく なな はち

PRICES:
¥1,500 = せんごひゃくえん (sen go-hyaku en)

ADDRESSES:
3-2-1 = さん の に の いち (san no ni no ichi)

AGE:
24 years old = にじゅうよんさい (nijū yon-sai)

MEMORY TECHNIQUES:

CREATE STORIES:
1-2-3: "Itchy knee, Sun!" (ichi, ni, san)
4-5-6: "Yo! Go rock!" (yo(n), go, roku)
7-8-9: "Nana hachi, cue!" (nana, hachi, kyū)

VISUAL ASSOCIATIONS:
- いち (1): The kanji 一 is one horizontal line
- に (2): The kanji 二 is two horizontal lines
- さん (3): The kanji 三 is three horizontal lines

RHYTHM METHOD:
Chant them rhythmically like a song:
"ichi-ni-san-yon-go-roku-shichi-hachi-kyū-jū!"

HAND COUNTING:

Japanese people count on their hands differently:

JAPANESE METHOD:
- Start with open palm
- Fold fingers DOWN starting with thumb
- 1 = thumb folded, 2 = thumb+index folded, etc.
- 5 = all fingers folded (fist)
- 6 = start opening fingers again

WESTERN METHOD:
- Start with fist
- Raise fingers UP starting with index
- Different from Japanese!

When in Japan, use the Japanese method to avoid confusion!

PRACTICE EXERCISES:

1. COUNT OBJECTS: Count items around you in Japanese
2. PHONE DRILL: Practice saying phone numbers
3. PRICE READING: Look at Japanese websites, read prices
4. FLASH CARDS: Random number recognition
5. SPEED DRILL: How fast can you count 1-10? Aim for under 3 seconds!

COMMON MISTAKES:

❌ Using し (shi) for 4 in all contexts
✓ Prefer よん (yon) to avoid death association

❌ Confusing しち (7) and いち (1) on the phone
✓ Use なな (nana) for 7 when clarity is needed

❌ Pronouncing きゅう (9) with a short vowel
✓ Stretch the "ū" sound: "kyūūū"

❌ Forgetting the special compounds (いっこ, はっぷん)
✓ Learn common combinations and their sound changes

THE FOUNDATION IS EVERYTHING:

These ten numbers are the BUILDING BLOCKS of all Japanese counting. Spend time mastering them—their pronunciation, their kanji, their compounds, their cultural significance.

Once they're automatic, everything else in Japanese numbers becomes easy!

DAILY PRACTICE ROUTINE:

Week 1: Count 1-10 twenty times per day
Week 2: Count backwards 10-1 twenty times per day
Week 3: Say random numbers quickly (flash card drill)
Week 4: Apply in real situations (prices, phone numbers, addresses)

By Week 4, these numbers should feel as natural as breathing!''',
          vocabulary: [
            'かず (kazu) - number, numerical value, quantity',
            'かぞえる (kazoeru) - to count, to enumerate',
            'ばんごう (bangō) - number, numeral (like phone numbers)',
            'すうじ (sūji) - numeral, digit, figure',
            'いち (ichi) - one, the number 1',
            'じゅう (jū) - ten, the number 10',
            'しあわせ (shiawase) - happiness (lucky numbers bring)',
            'ふきつ (fukitsu) - ominous, unlucky (associated with 4 and 9)'
          ],
          examples: [
            ExampleItem(
                japanese: 'いち',
                romaji: 'ichi',
                english: '1 - Start of all counting, the beginning'),
            ExampleItem(
                japanese: 'に',
                romaji: 'ni',
                english: '2 - Pair, couple, twice'),
            ExampleItem(
                japanese: 'さん',
                romaji: 'san',
                english: '3 - Trinity, three times lucky in some contexts'),
            ExampleItem(
                japanese: 'よん',
                romaji: 'yon',
                english: '4 - Preferred over し (shi) to avoid "death" sound'),
            ExampleItem(
                japanese: 'ご',
                romaji: 'go',
                english: '5 - Middle number, halfway to 10'),
            ExampleItem(
                japanese: 'ろく',
                romaji: 'roku',
                english: '6 - Roll the "r" sound softly'),
            ExampleItem(
                japanese: 'なな',
                romaji: 'nana',
                english: '7 - Preferred for clarity over しち (shichi)'),
            ExampleItem(
                japanese: 'はち',
                romaji: 'hachi',
                english:
                    '8 - Lucky number! Represents prosperity and infinity'),
            ExampleItem(
                japanese: 'きゅう',
                romaji: 'kyū',
                english: '9 - Long "ū" sound, stretch it out'),
            ExampleItem(
                japanese: 'じゅう',
                romaji: 'jū',
                english: '10 - Foundation for all higher numbers'),
          ],
          practice: [
            PracticeItem(
              question:
                  'Why is よん (yon) preferred over し (shi) when saying the number 4?',
              options: [
                'し sounds like "death" (死) and is considered unlucky',
                'よん is easier to pronounce',
                'し is old-fashioned',
                'There is no real reason'
              ],
              correctAnswer: 0,
              explanation:
                  'し (shi) sounds exactly like 死 (shi), which means "death" in Japanese. This homophone makes it deeply unlucky in Japanese culture. Hospitals skip room 4, buildings skip the 4th floor, and people avoid giving gifts in sets of 4. よん (yon) is the preferred alternative that avoids this negative association. This is similar to how some Western buildings skip the 13th floor. Cultural superstitions around numbers are taken seriously in Japan!',
            ),
            PracticeItem(
              question: 'When counting in Japanese, how do you say "5"?',
              options: ['ご', 'こ', 'ぐ', 'ごう'],
              correctAnswer: 0,
              explanation:
                  'ご (go) is the correct pronunciation for 5 in Japanese. Notice it\'s a simple, short sound. Don\'t confuse it with こ (ko) which is different, or add extra sounds like ぐ (gu) or ごう (gō). The number 5 is straightforward—just "go"! It\'s one of the easiest numbers to remember and pronounce.',
            ),
            PracticeItem(
              question:
                  'Which number is considered especially LUCKY in Japanese culture?',
              options: ['4', '8', '9', '13'],
              correctAnswer: 1,
              explanation:
                  '8 (はち - hachi) is considered very lucky in Japanese culture! It represents prosperity and good fortune. The kanji 八 spreads outward like expanding wealth, and when written horizontally, it resembles the infinity symbol (∞), suggesting endless prosperity. This is why you\'ll see the number 8 used frequently in business names, phone numbers (people pay extra for 8s!), and special occasions. In contrast, 4 and 9 are unlucky, and 13 is Western-influenced bad luck.',
            ),
          ],
        ),
        ContentSection(
          id: 'larger_numbers',
          title: 'Numbers 11-100 and Beyond - Building the System',
          content:
              '''Once you master 1-10, larger numbers follow beautiful logical patterns. Japanese numbers are actually MORE systematic than English!

THE SYSTEM EXPLAINED:

TENS (11-19):
The pattern is simple: じゅう (10) + [number]

11 = じゅういち (jū + ichi) = 10 + 1
12 = じゅうに (jū + ni) = 10 + 2
13 = じゅうさん (jū + san) = 10 + 3
14 = じゅうよん (jū + yon) = 10 + 4
15 = じゅうご (jū + go) = 10 + 5
16 = じゅうろく (jū + roku) = 10 + 6
17 = じゅうなな (jū + nana) = 10 + 7
18 = じゅうはち (jū + hachi) = 10 + 8
19 = じゅうきゅう (jū + kyū) = 10 + 9

Notice: It's LITERALLY "ten-one, ten-two, ten-three"!

MULTIPLES OF TEN (20-90):
Pattern: [number] + じゅう (×10)

20 = にじゅう (ni + jū) = 2 × 10
30 = さんじゅう (san + jū) = 3 × 10
40 = よんじゅう (yon + jū) = 4 × 10
50 = ごじゅう (go + jū) = 5 × 10
60 = ろくじゅう (roku + jū) = 6 × 10
70 = ななじゅう (nana + jū) = 7 × 10
80 = はちじゅう (hachi + jū) = 8 × 10
90 = きゅうじゅう (kyū + jū) = 9 × 10

ANY NUMBER (21-99):
Pattern: [tens] + [ones]

25 = にじゅうご (nijū-go) = 20 + 5 = "two-tens-five"
37 = さんじゅうなな (sanjū-nana) = 30 + 7 = "three-tens-seven"
48 = よんじゅうはち (yonjū-hachi) = 40 + 8 = "four-tens-eight"
56 = ごじゅうろく (gojū-roku) = 50 + 6 = "five-tens-six"
69 = ろくじゅうきゅう (rokujū-kyū) = 60 + 9 = "six-tens-nine"
73 = ななじゅうさん (nanajū-san) = 70 + 3 = "seven-tens-three"
84 = はちじゅうよん (hachijū-yon) = 80 + 4 = "eight-tens-four"
91 = きゅうじゅういち (kyūjū-ichi) = 90 + 1 = "nine-tens-one"

THE HUNDREDS:

100 = ひゃく (hyaku)
200 = にひゃく (ni-hyaku)
300 = さんびゃく (san-byaku) ⚠️ Notice: "byaku" not "hyaku"!
400 = よんひゃく (yon-hyaku)
500 = ごひゃく (go-hyaku)
600 = ろっぴゃく (roppyaku) ⚠️ Double consonant + sound change!
700 = ななひゃく (nana-hyaku)
800 = はっぴゃく (happyaku) ⚠️ Double consonant + sound change!
900 = きゅうひゃく (kyū-hyaku)

SOUND CHANGES (EUPHONIC CHANGES):

These changes make pronunciation flow more naturally:

300: さんひゃく → さんびゃく (h → b)
600: ろくひゃく → ろっぴゃく (ku → p, h → py)
800: はちひゃく → はっぴゃく (chi → p, h → py)

WHY? Japanese phonetics avoid certain harsh sound combinations. The changes make words easier and more pleasant to say.

THE THOUSANDS:

1,000 = せん (sen)
2,000 = にせん (ni-sen)
3,000 = さんぜん (san-zen) ⚠️ "zen" not "sen"!
4,000 = よんせん (yon-sen)
5,000 = ごせん (go-sen)
6,000 = ろくせん (roku-sen)
7,000 = ななせん (nana-sen)
8,000 = はっせん (hassen) ⚠️ Double consonant!
9,000 = きゅうせん (kyū-sen)
10,000 = いちまん (ichi-man) ⚠️ NEW WORD!

SOUND CHANGES IN THOUSANDS:

3,000: さんせん → さんぜん (s → z)
8,000: はちせん → はっせん (chi → s doubled)

THE TEN-THOUSAND SYSTEM:

Here's where Japanese differs from English! Instead of grouping by thousands, Japanese groups by TEN-THOUSANDS (万 - man):

10,000 = いちまん (ichi-man) = 1 × 10,000
20,000 = にまん (ni-man) = 2 × 10,000
30,000 = さんまん (san-man) = 3 × 10,000
100,000 = じゅうまん (jū-man) = 10 × 10,000
500,000 = ごじゅうまん (gojū-man) = 50 × 10,000
1,000,000 = ひゃくまん (hyaku-man) = 100 × 10,000

EXAMPLES OF COMPLEX NUMBERS:

1,234 = せんにひゃくさんじゅうよん
(sen ni-hyaku san-jū yon)
= 1,000 + 200 + 30 + 4

5,678 = ごせんろっぴゃくななじゅうはち
(go-sen roppyaku nana-jū hachi)
= 5,000 + 600 + 70 + 8

12,345 = いちまんにせんさんびゃくよんじゅうご
(ichi-man ni-sen san-byaku yon-jū go)
= 1 × 10,000 + 2,000 + 300 + 40 + 5

READING LARGE NUMBERS:

ENGLISH: 25,000 = "twenty-five thousand"
JAPANESE: 25,000 = にまんごせん (ni-man go-sen) = "2 × 10,000 + 5,000"

See the difference? English thinks in thousands, Japanese in ten-thousands!

PRACTICAL APPLICATIONS:

PRICES:
¥350 = さんびゃくごじゅうえん (350 yen)
¥1,500 = せんごひゃくえん (1,500 yen)
¥12,000 = いちまんにせんえん (12,000 yen)

DATES:
2024年 = にせんにじゅうよねん (year 2024)
1995年 = せんきゅうひゃくきゅうじゅうごねん (year 1995)

ADDRESSES:
3-25-8 = さんのにじゅうごのはち

PHONE NUMBERS:
Don't use the tens/hundreds system—say each digit:
080-1234-5678 = ぜろはちぜろ の いちにさんよん の ごろくななはち

AGE:
25歳 = にじゅうごさい (25 years old)
100歳 = ひゃくさい (100 years old)

MEMORY TECHNIQUES:

PATTERN RECOGNITION:
Instead of memorizing each number individually, remember the PATTERN:
- Teens: じゅう + number
- Tens: number + じゅう
- Any number: combine tens + ones

PRACTICE SEQUENCE:
1. Master 1-10 thoroughly
2. Practice 11-20 (easy pattern)
3. Practice multiples of 10 (20, 30, 40...)
4. Combine into random numbers (23, 47, 89...)
5. Add hundreds and thousands

CHUNKING METHOD:
Break large numbers into manageable chunks:
1,234 → 1,000 (せん) + 234 (にひゃくさんじゅうよん)
5,678 → 5,000 (ごせん) + 678 (ろっぴゃくななじゅうはち)

THE POWER OF ZERO:

0 = ぜろ (zero) or れい (rei)

Use ぜろ for:
- Phone numbers: 090 = ぜろきゅうぜろ
- Scores: 3-0 = さんたいぜろ
- Temperature: 0度 = ぜろど

Use れい for:
- Mathematics: 0.5 = れいてんご
- Formal contexts
- Counting from zero: れい、いち、に...

COMMON MISTAKES:

❌ Saying "じゅうご" for 50
✓ Correct: ごじゅう (5 × 10, not 10 + 5)

❌ Forgetting sound changes: さんひゃく for 300
✓ Correct: さんびゃく (san-byaku)

❌ Using the wrong alternative (し vs よん)
✓ Usually prefer よん for 4, なな for 7, きゅう for 9

❌ Saying phone numbers in hundreds/thousands
✓ Say each digit individually

PRACTICE EXERCISES:

1. COUNTING DRILL: Count by 10s from 10 to 100
2. RANDOM NUMBERS: Have someone call out numbers, you translate
3. PRICE READING: Look at Japanese shopping sites, read prices
4. BACKWARD COUNTING: Count backward from 100 to 1
5. SPEED CHALLENGE: How fast can you count to 100?

REAL-WORLD APPLICATION:

SHOPPING:
"いくらですか？" (How much is it?)
"さんぜんごひゃくえんです" (It's 3,500 yen)

ASKING AGE:
"おいくつですか？" (How old are you? - polite)
"にじゅうさんさいです" (I'm 23 years old)

TELLING TIME:
"いま なんじですか？" (What time is it now?)
"ごじはんです" (It's 5:30)

ADVANCED TIP - NUMBERS IN COMPOUNDS:

Numbers change in some set phrases:
- 一人 (one person) = ひとり (hitori) - NOT "ichinin"
- 二人 (two people) = ふたり (futari) - NOT "ninin"  
- 一つ (one thing) = ひとつ (hitotsu) - NOT "ichi-tsu"

These irregular readings are remnants of ancient Japanese counting (yamato kotoba) mixed with Chinese-based numbers (sino-Japanese).

THE BOTTOM LINE:

Japanese numbers are incredibly logical once you understand the patterns. Unlike English where "eleven" and "twelve" seem random, Japanese builds everything systematically from 1-10.

Master the patterns + memorize the sound changes = You can say ANY number in Japanese!

Daily practice for 2-3 weeks will make this second nature.''',
          vocabulary: [
            'じゅう (jū) - ten, the base for building larger numbers',
            'ひゃく (hyaku) - hundred, one of the major counting units',
            'せん (sen) - thousand, another major counting unit',
            'まん (man) - ten thousand, the key Japanese grouping unit',
            'ばんごう (bangō) - number (like ID number, phone number)',
            'ねだん (nedan) - price, cost, the value of something',
            'ねんれい (nenrei) - age in years',
            'おくりがな (okurigana) - kana suffix attached to kanji'
          ],
          examples: [
            ExampleItem(
                japanese: 'じゅういち',
                romaji: 'jūichi',
                english: '11 - Simply "ten-one", following the pattern'),
            ExampleItem(
                japanese: 'にじゅう',
                romaji: 'nijū',
                english: '20 - "Two tens", or 2 × 10'),
            ExampleItem(
                japanese: 'さんじゅうご',
                romaji: 'sanjūgo',
                english: '35 - "Three tens five", or 30 + 5'),
            ExampleItem(
                japanese: 'ろくじゅうはち',
                romaji: 'rokujūhachi',
                english: '68 - "Six tens eight", or 60 + 8'),
            ExampleItem(
                japanese: 'きゅうじゅうきゅう',
                romaji: 'kyūjūkyū',
                english: '99 - "Nine tens nine", the highest two-digit number'),
            ExampleItem(
                japanese: 'ひゃく',
                romaji: 'hyaku',
                english: '100 - The beginning of hundreds'),
            ExampleItem(
                japanese: 'さんびゃく',
                romaji: 'sanbyaku',
                english: '300 - Notice the sound change: "byaku" not "hyaku"'),
            ExampleItem(
                japanese: 'せん', romaji: 'sen', english: '1,000 - One thousand'),
            ExampleItem(
                japanese: 'いちまん',
                romaji: 'ichiman',
                english: '10,000 - The key Japanese grouping: "man"'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "25" in Japanese?',
              options: ['にじゅうご', 'ごじゅうに', 'にごじゅう', 'じゅうにご'],
              correctAnswer: 0,
              explanation:
                  'にじゅうご (nijūgo) is correct! Break it down: に (2) + じゅう (10) + ご (5) = "two-tens-five" = 25. The pattern is [tens place] + じゅう + [ones place]. So 25 is literally saying "2 tens and 5 ones." This pattern works for all numbers from 21-99. The logic is beautiful once you see it!',
            ),
            PracticeItem(
              question: 'What sound change occurs in the number 300 (さんひゃく)?',
              options: [
                'It becomes さんびゃく (sanbyaku)',
                'It stays さんひゃく (sanhyaku)',
                'It becomes さんぴゃく (sanpyaku)',
                'It becomes さんぎゃく (sangyaku)'
              ],
              correctAnswer: 0,
              explanation:
                  'The correct answer is さんびゃく (sanbyaku)! In Japanese, certain number combinations undergo euphonic changes to make pronunciation smoother. For 300, the "h" sound in ひゃく (hyaku) changes to a "b" sound after さん (san), creating さんびゃく. This is one of several sound changes you need to memorize: 300 (sanbyaku), 600 (roppyaku with double p), and 800 (happyaku with double p). These changes aren\'t random—they follow phonetic rules that make the words flow better!',
            ),
            PracticeItem(
              question: 'In Japanese, how is the number 10,000 expressed?',
              options: [
                'いちまん (ichiman) - one unit of "man" (万)',
                'じゅうせん (jūsen) - ten thousands',
                'じゅっぴゃく (juppyaku) - ten hundreds',
                'とおせん (tōsen) - ten thousands'
              ],
              correctAnswer: 0,
              explanation:
                  'The answer is いちまん (ichiman)! This reveals a key difference between Japanese and English number systems. English groups by thousands (1,000, 2,000, 3,000...), but Japanese groups by TEN-THOUSANDS using まん (man/万). So 10,000 is "one man," 20,000 is "two man" (にまん), and 100,000 is "ten man" (じゅうまん). This system is actually shared with Chinese and Korean. When reading large numbers in Japanese, you need to think in 10,000s, not 1,000s. For example, 25,000 = にまんごせん (2 man + 5,000) = "two ten-thousands plus five thousand." Understanding this grouping is crucial for reading prices, populations, and statistics in Japanese!',
            ),
          ],
        ),
        ContentSection(
          id: 'counters',
          title: 'Counters - The Art of Specific Counting',
          content:
              '''Japanese has one of the most complex counter systems in the world. While English uses "one, two, three" for everything, Japanese uses different counters based on what you're counting. This specificity reflects Japanese culture's attention to detail and categorization.

WHAT ARE COUNTERS?

Counters (助数詞 - josūshi) are suffixes attached to numbers that specify what you're counting. Think of it like:
- English: "three" (ambiguous)
- Japanese: "three flat things" or "three cylindrical things" or "three small animals"

The counter changes based on the SHAPE, SIZE, and TYPE of object!

THE GENERAL COUNTER: つ (TSU)

Before diving into specific counters, learn the GENERAL counter for objects:

1 - ひとつ (hitotsu)
2 - ふたつ (futatsu)
3 - みっつ (mittsu)
4 - よっつ (yottsu)
5 - いつつ (itsutsu)
6 - むっつ (muttsu)
7 - ななつ (nanatsu)
8 - やっつ (yattsu)
9 - ここのつ (kokonotsu)
10 - とお (tō)

IMPORTANT NOTES:
- These are NATIVE JAPANESE numbers (yamato kotoba), different from Chinese-based numbers
- Only go up to 10
- Used for: small objects, abstract things, age (young children)
- For 11+, use specific counters

USAGE:
"りんごを三つください" (Ringo wo mittsu kudasai)
"Please give me three apples"

THE PEOPLE COUNTER: 人 (NIN/JIN)

Counting people has special rules:

1 person - ひとり (hitori) ⚠️ Irregular!
2 people - ふたり (futari) ⚠️ Irregular!
3 people - さんにん (san-nin)
4 people - よにん (yo-nin)
5 people - ごにん (go-nin)
6 people - ろくにん (roku-nin)
7 people - ななにん/しちにん (nana-nin/shichi-nin)
8 people - はちにん (hachi-nin)
9 people - きゅうにん (kyū-nin)
10 people - じゅうにん (jū-nin)

SOUND CHANGES:
Notice: 1 and 2 are completely irregular!
Notice: The counter sometimes sounds like "nin," sometimes "jin"
- After さん, it's にん (san-nin)
- After なん, it's にん (nan-nin)

USAGE:
"がくせいが五人います" (Gakusei ga go-nin imasu)
"There are five students"

THE ANIMAL COUNTER: 匹 (HIKI/PIKI/BIKI)

For small-to-medium animals, use 匹:

1 animal - いっぴき (ippiki)
2 animals - にひき (ni-hiki)
3 animals - さんびき (san-biki) ⚠️ Sound change!
4 animals - よんひき (yon-hiki)
5 animals - ごひき (go-hiki)
6 animals - ろっぴき (roppiki) ⚠️ Sound change!
7 animals - ななひき (nana-hiki)
8 animals - はっぴき (happiki) ⚠️ Sound change!
9 animals - きゅうひき (kyū-hiki)
10 animals - じゅっぴき/じっぴき (juppiki/jippiki)

SOUND CHANGE PATTERNS:
- After いち → いっぴき (h→p, double consonant)
- After さん → さんびき (h→b)
- After ろく → ろっぴき (h→p, double consonant)
- After はち → はっぴき (h→p, double consonant)
- After じゅう → じゅっぴき (h→p, double consonant)

USAGE:
"猫が三匹います" (Neko ga san-biki imasu)
"There are three cats"

WHAT COUNTS AS 匹:
✓ Cats, dogs, rabbits (small-medium animals)
✓ Fish, insects, reptiles
✓ Birds (small ones)

LARGE ANIMALS: 頭 (TŌ)
For large animals, use 頭:
- Horses, cows, elephants, lions
- Example: 馬が二頭 (uma ga ni-tō) - two horses

THE FLAT THINGS COUNTER: 枚 (MAI)

For flat, thin objects:

1 - いちまい (ichi-mai)
2 - にまい (ni-mai)
3 - さんまい (san-mai)
4 - よんまい (yon-mai)
5 - ごまい (go-mai)

WHAT COUNTS AS 枚:
✓ Paper, sheets, cards
✓ Photos, stamps, tickets
✓ Pizza slices (flat!)
✓ Shirts, pants (thin, flat when folded)
✓ Towels, blankets

USAGE:
"写真を五枚ください" (Shashin wo go-mai kudasai)
"Please give me five photos"

THE CYLINDRICAL THINGS COUNTER: 本 (HON/PON/BON)

For long, cylindrical objects:

1 - いっぽん (ippon)
2 - にほん (ni-hon)
3 - さんぼん (san-bon)
4 - よんほん (yon-hon)
5 - ごほん (go-hon)
6 - ろっぽん (roppon)
7 - ななほん (nana-hon)
8 - はっぽん (happon) / はちほん (hachi-hon)
9 - きゅうほん (kyū-hon)
10 - じゅっぽん (juppon) / じっぽん (jippon)

SOUND CHANGE PATTERNS:
- After いち, ろく, はち, じゅう → double p
- After さん → bon

WHAT COUNTS AS 本:
✓ Pens, pencils, crayons
✓ Bottles, cans (cylindrical containers)
✓ Umbrellas, baseball bats
✓ Trees, flowers (stems)
✓ Videos, movies (metaphorical "rolls")
✓ Phone calls ("lines")
✓ Train/bus routes ("lines")

USAGE:
"ペンを三本ください" (Pen wo san-bon kudasai)
"Please give me three pens"

THE BOUND OBJECTS COUNTER: 冊 (SATSU)

For books and bound materials:

1 - いっさつ (issatsu)
2 - にさつ (ni-satsu)
3 - さんさつ (san-satsu)
4 - よんさつ (yon-satsu)
5 - ごさつ (go-satsu)

WHAT COUNTS AS 冊:
✓ Books, textbooks, notebooks
✓ Magazines, catalogs
✓ Dictionaries
✓ Photo albums
✓ Bound documents

USAGE:
"この本を二冊買いました" (Kono hon wo ni-satsu kaimashita)
"I bought two of these books"

THE MACHINES/VEHICLES COUNTER: 台 (DAI)

For machines and vehicles:

1 - いちだい (ichi-dai)
2 - にだい (ni-dai)
3 - さんだい (san-dai)

WHAT COUNTS AS 台:
✓ Cars, bicycles, motorcycles
✓ Computers, phones, TVs
✓ Appliances (refrigerators, washing machines)
✓ Musical instruments (pianos, guitars)
✓ Furniture with mechanical aspects

USAGE:
"車を一台持っています" (Kuruma wo ichi-dai motte imasu)
"I own one car"

THE SMALL OBJECTS COUNTER: 個 (KO)

For small, compact objects:

1 - いっこ (ikko)
2 - にこ (ni-ko)
3 - さんこ (san-ko)
4 - よんこ (yon-ko)
5 - ごこ (go-ko)

WHAT COUNTS AS 個:
✓ Fruits, vegetables (apples, oranges)
✓ Eggs, candies
✓ Boxes, packages
✓ Small items that don't fit other categories

USAGE:
"りんごを五個ください" (Ringo wo go-ko kudasai)
"Please give me five apples"

THE FLOORS COUNTER: 階 (KAI)

For building floors:

1階 - いっかい (ikkai) - 1st floor
2階 - にかい (ni-kai) - 2nd floor
3階 - さんがい (san-gai) - 3rd floor ⚠️ Sound change!
4階 - よんかい (yon-kai) - 4th floor
5階 - ごかい (go-kai) - 5th floor

CULTURAL NOTE:
Japanese "1階" (ikkai) = English "ground floor"
Japanese "2階" (nikai) = English "2nd floor" (or "first floor" in UK)

THE TIMES/OCCURRENCES COUNTER: 回 (KAI)

For counting occurrences:

1回 - いっかい (ikkai) - once
2回 - にかい (ni-kai) - twice
3回 - さんかい (san-kai) - three times

USAGE:
"一週間に三回" (isshūkan ni san-kai)
"Three times per week"

THE AGE COUNTER: 歳/才 (SAI)

For counting age:

1歳 - いっさい (issai) - 1 year old
2歳 - にさい (ni-sai) - 2 years old
10歳 - じゅっさい (jussai) - 10 years old
20歳 - はたち (hatachi) ⚠️ Special word for 20!

ASKING AGE:
"おいくつですか？" (polite)
"何歳ですか？" (direct)

HOURS COUNTER: 時間 (JIKAN)

For duration in hours:

1時間 - いちじかん (ichi-jikan)
2時間 - にじかん (ni-jikan)
3時間 - さんじかん (san-jikan)

CUPS/GLASSES COUNTER: 杯 (HAI/PAI/BAI)

1杯 - いっぱい (ippai)
2杯 - にはい (ni-hai)
3杯 - さんばい (san-bai)

USAGE:
"コーヒーを二杯ください" (Kōhī wo ni-hai kudasai)
"Two cups of coffee, please"

CHOOSING THE RIGHT COUNTER - DECISION TREE:

STEP 1: Is it a person?
→ YES: Use 人 (nin)

STEP 2: Is it an animal?
→ Small/medium: Use 匹 (hiki)
→ Large: Use 頭 (tō)

STEP 3: What's the shape?
→ Flat/thin: Use 枚 (mai)
→ Long/cylindrical: Use 本 (hon)
→ Small/compact: Use 個 (ko)

STEP 4: Is it a specific category?
→ Books: Use 冊 (satsu)
→ Machines: Use 台 (dai)
→ Liquid in container: Use 杯 (hai)

STEP 5: When unsure, use つ (tsu)!
The general counter is your safety net.

COMMON MISTAKES:

❌ Using つ for everything (only goes to 10!)
✓ Learn specific counters for common items

❌ Forgetting sound changes (さんひき → さんびき)
✓ Memorize the sound change patterns

❌ Using wrong counter for category
✓ Think about shape/type before choosing

MEMORY TECHNIQUES:

VISUAL ASSOCIATIONS:
- 匹 (hiki): Looks like an animal with legs
- 枚 (mai): Flat character for flat things
- 本 (hon): Looks like a tree trunk (cylindrical!)

SOUND PATTERNS:
Group counters by their sound changes:
- P-group: 匹, 本, 杯 (all change to p after certain numbers)
- K-group: 個, 回, 階 (mostly stay k)

PRACTICE ROUTINE:

Week 1: Master つ (general counter)
Week 2: People (人), animals (匹)
Week 3: Shapes (枚 flat, 本 cylindrical, 個 small)
Week 4: Specialized (冊 books, 台 machines, 杯 cups)

PRACTICAL APPLICATION:

SHOPPING:
"これを三つください" (Three of these, please)
"写真を五枚" (Five photos)

RESTAURANT:
"ビールを二杯ください" (Two beers, please)
"水を三本" (Three bottles of water)

DESCRIBING:
"友達が四人います" (I have four friends)
"猫が二匹います" (I have two cats)

ADVANCED TIP:

Native speakers sometimes use the wrong counter in casual conversation, especially for items that could fit multiple categories. Don't stress about being perfect—communication matters most! The general つ counter is always acceptable when you're unsure.

THE BOTTOM LINE:

Counters are challenging, but they make Japanese incredibly precise. Instead of memorizing all at once, learn them gradually as you encounter items in real life:

- See a pen? Practice 本
- Count people? Practice 人
- Buy apples? Practice 個

Within a few months of active practice, counters will become second nature!

Remember: When in doubt, use the つ counter for objects 1-10, and add the noun without a counter for larger numbers. Native speakers will understand, and you'll gradually absorb the correct counters through exposure!''',
          vocabulary: [
            'つ (tsu) - general counter for objects (1-10)',
            'にん (nin) - counter for people, with sound variations',
            'ひき (hiki) - counter for small to medium animals',
            'まい (mai) - counter for flat, thin objects',
            'ほん (hon) - counter for long, cylindrical objects',
            'さつ (satsu) - counter for bound books',
            'だい (dai) - counter for machines and vehicles',
            'こ (ko) - counter for small objects',
            'かい (kai) - counter for floors, times, occurrences',
            'じょすうし (josūshi) - counter words, classifiers'
          ],
          examples: [
            ExampleItem(
                japanese: 'ひとつ',
                romaji: 'hitotsu',
                english: 'One (thing) - using the general counter'),
            ExampleItem(
                japanese: 'ふたり',
                romaji: 'futari',
                english: 'Two people - irregular form, not "ninin"'),
            ExampleItem(
                japanese: 'さんびき',
                romaji: 'sanbiki',
                english:
                    'Three (small animals) - note the sound change to "biki"'),
            ExampleItem(
                japanese: 'よんまい',
                romaji: 'yonmai',
                english: 'Four (flat things) - like four sheets of paper'),
            ExampleItem(
                japanese: 'ごほん',
                romaji: 'gohon',
                english: 'Five (long things) - like five pens'),
            ExampleItem(
                japanese: 'ろくにん',
                romaji: 'rokunin',
                english: 'Six people - regular pattern starting from 3'),
            ExampleItem(
                japanese: 'りんごを三個ください',
                romaji: 'Ringo wo sanko kudasai',
                english: 'Please give me three apples - using the 個 counter'),
          ],
          practice: [
            PracticeItem(
              question: 'How would you count three cats in Japanese?',
              options: ['さんつ', 'さんにん', 'さんびき', 'さんまい'],
              correctAnswer: 2,
              explanation:
                  'さんびき (sanbiki) is correct! Cats are small animals, so they use the 匹 (hiki) counter. But notice the sound change: after さん (san), the counter ひき becomes びき. This euphonic change makes the word easier to pronounce. The full phrase would be: "猫が三匹います" (Neko ga sanbiki imasu - There are three cats). Other animals like dogs, rabbits, fish, and insects also use this counter!',
            ),
            PracticeItem(
              question: 'What counter would you use for three sheets of paper?',
              options: ['さんぼん', 'さんまい', 'さんこ', 'さんにん'],
              correctAnswer: 1,
              explanation:
                  'さんまい (sanmai) is correct! 枚 (mai) is the counter for flat, thin objects. Paper, photos, tickets, shirts, and even pizza slices all use 枚 because they\'re flat. The counter stays as まい regardless of the number, making it one of the simpler counters (no sound changes!). You\'d say: "紙を三枚ください" (Kami wo sanmai kudasai - Please give me three sheets of paper).',
            ),
            PracticeItem(
              question:
                  'Which counter is irregular for "one person" and "two people"?',
              options: ['いちにん、ににん', 'ひとり、ふたり', 'ひとつ、ふたつ', 'いっこ、にこ'],
              correctAnswer: 1,
              explanation:
                  'ひとり (hitori) and ふたり (futari) are the correct irregular forms for one and two people! These don\'t follow the regular pattern that starts from three people: さんにん (san-nin), よにん (yo-nin), ごにん (go-nin). The irregularity comes from ancient Japanese native numbers (yamato kotoba) being preserved for 1 and 2, while Chinese-based numbers (sino-Japanese) are used from 3 onwards. This is one of the most important counter irregularities to memorize!',
            ),
          ],
        ),
      ],
    );
  }

  // TOPIC 4: BASIC GRAMMAR
  static TopicContent _getBasicGrammarTopic() {
    return TopicContent(
      id: 'basic_grammar',
      title: 'Basic Grammar',
      description: 'Understand fundamental Japanese sentence structure',
      color: Colors.purple,
      icon: Icons.school,
      sections: [
        ContentSection(
          id: 'sentence_structure',
          title: 'Japanese Sentence Structure - SOV Word Order',
          content:
              '''Japanese sentence structure is fundamentally different from English, and understanding this difference is crucial for thinking in Japanese rather than just translating.

THE FUNDAMENTAL DIFFERENCE:

ENGLISH (SVO - Subject-Verb-Object):
"I eat sushi"
Subject → Verb → Object

JAPANESE (SOV - Subject-Object-Verb):
"わたしは すしを たべます"
Subject → Object → Verb
(I → sushi → eat)

THE VERB ALWAYS COMES LAST!

This is the single most important rule in Japanese grammar. No matter how complex the sentence becomes, the verb stays at the end:

Simple: "I eat" → "食べます"
Medium: "I eat sushi" → "すしを食べます"
Complex: "I eat sushi at a restaurant" → "レストランですしを食べます"

WHY DOES THIS MATTER?

In Japanese, you must listen/read to the very end of a sentence to understand the action! This creates:
1. Suspense in storytelling
2. Politeness (you can't interrupt before knowing the point)
3. Flexibility (you can add details before the verb)

THE COMPLETE BASIC SENTENCE PATTERN:

[TOPIC]は [SUBJECT]が [OBJECT]を [VERB]

わたしは すしを たべます
(As for me, sushi, eat)
"I eat sushi"

THE BEAUTY OF JAPANESE WORD ORDER:

Unlike English where word order is rigid, Japanese uses PARTICLES to show relationships. This means:

"すしをわたしはたべます" (Sushi, as for me, eat)
"たべますすしをわたしは" ← This doesn't work (verb must be last!)

As long as the verb is last and particles are correct, order is flexible!

BUILDING BLOCKS:

MINIMAL SENTENCE:
Just a verb! (Subject is implied)
"たべます" (Eat / I eat / Will eat)

ADD OBJECT:
"すしをたべます" (Eat sushi)

ADD SUBJECT/TOPIC:
"わたしはすしをたべます" (I eat sushi)

ADD LOCATION:
"わたしはレストランですしをたべます"
(I eat sushi at a restaurant)

ADD TIME:
"わたしはきょうレストランですしをたべます"
(I eat sushi at a restaurant today)

Notice: Everything comes BEFORE the verb!

PRACTICE PATTERN:

Start with verb: たべます (eat)
Add object: すしをたべます (eat sushi)
Add subject: わたしはすしをたべます (I eat sushi)
Add details: いつも、レストランで (always, at restaurant)

Full: わたしはいつもレストランですしをたべます
(I always eat sushi at restaurants)

COMMON MISTAKES:

❌ English word order: "わたしはたべますすしを"
✓ Japanese word order: "わたしはすしをたべます"

❌ Verb in middle: "わたしはたべますレストランで"
✓ Verb at end: "わたしはレストランでたべます"

The verb is the ANCHOR—everything else floats before it!''',
          vocabulary: [
            'ぶんぽう (bunpō) - grammar, the rules of language structure',
            'しゅご (shugo) - subject, the doer of the action',
            'どうし (dōshi) - verb, the action word',
            'もくてきご (mokutekigo) - object, the receiver of action',
            'じゅんじょ (junjo) - order, sequence, arrangement',
            'ぶんけい (bunkei) - sentence pattern, grammatical structure'
          ],
          examples: [
            ExampleItem(
                japanese: 'わたしは りんごを たべます',
                romaji: 'Watashi wa ringo wo tabemasu',
                english: 'I eat an apple - basic SOV pattern'),
            ExampleItem(
                japanese: 'がくせいは ほんを よみます',
                romaji: 'Gakusei wa hon wo yomimasu',
                english: 'The student reads a book - notice verb at end'),
            ExampleItem(
                japanese: 'ねこは さかなが すきです',
                romaji: 'Neko wa sakana ga suki desu',
                english: 'Cats like fish - が marks what is liked'),
          ],
          practice: [
            PracticeItem(
              question:
                  'In Japanese sentence structure, where does the verb always go?',
              options: ['Beginning', 'Middle', 'End', 'Anywhere is fine'],
              correctAnswer: 2,
              explanation:
                  'The verb ALWAYS comes at the END of Japanese sentences! This is the fundamental difference from English. In Japanese, you build up information—topic, subject, object, location, time—and then finally reveal the action at the end. This creates natural suspense and allows for maximum flexibility in adding details. Even in complex sentences with multiple clauses, each clause\'s verb comes at its end. Master this pattern and you\'ve mastered basic Japanese sentence structure!',
            ),
          ],
        ),
        ContentSection(
          id: 'particles',
          title: 'Particles - The Glue of Japanese Grammar',
          content:
              '''Particles (助詞 - joshi) are small words that show the grammatical relationship between words in a sentence. They're like road signs that tell you the function of each word. Mastering particles is mastering Japanese grammar!

は (WA) - THE TOPIC MARKER:

"As for..." / "Speaking of..."

わたしは がくせいです
(Watashi wa gakusei desu)
"As for me, (I) am a student"

FUNCTION:
- Marks what the sentence is ABOUT
- Sets the stage for what follows
- Often (but not always) the grammatical subject

PRONUNCIATION:
Written as は but pronounced WA (not ha)!

KEY CONCEPT:
は establishes the TOPIC (what we're discussing)
This topic then stays active until changed

CONVERSATION EXAMPLE:
A: "田中さんは学生ですか" (Is Tanaka a student?)
B: "はい、学生です" (Yes, (he) is a student)
← No need to repeat 田中さんは because it's the established topic!

が (GA) - THE SUBJECT MARKER:

"(someone/something) does..."

いぬが います
(Inu ga imasu)
"There is a dog" / "A dog exists"

FUNCTION:
- Marks the grammatical SUBJECT
- Often indicates NEW information
- Shows who/what performs the action

は VS が - THE ETERNAL QUESTION:

This is one of the hardest distinctions in Japanese!

GENERAL RULE:
は = Known information, topic
が = New information, subject

EXAMPLES:

1. INTRODUCING SOMETHING NEW:
"猫がいます" (Neko ga imasu)
"There is a cat" ← NEW information

2. TALKING ABOUT ESTABLISHED TOPIC:
"猫は黒いです" (Neko wa kuroi desu)
"The cat is black" ← KNOWN cat, new info about it

3. QUESTION WORDS:
Always use が with question words:
"だれが来ますか" (Dare ga kimasu ka)
"Who will come?"

を (WO/O) - THE OBJECT MARKER:

"(doing something to)..."

みずを のみます
(Mizu wo nomimasu)
"(I) drink water"

FUNCTION:
- Marks the DIRECT OBJECT
- Shows what receives the action
- Always used with action verbs

PRONUNCIATION:
Written as を but pronounced O (not wo)!

VERB TYPES:
Transitive verbs (need を):
- 食べる (eat) → すしを食べる (eat sushi)
- 読む (read) → 本を読む (read a book)
- 見る (see) → 映画を見る (see a movie)

Intransitive verbs (no を):
- 行く (go) → 学校に行く (go to school) ← uses に!
- 寝る (sleep) → 寝る (just sleep, no object)

に (NI) - THE DIRECTION/TIME MARKER:

Multiple functions!

1. DIRECTION/DESTINATION:
"学校に行きます" (Gakkō ni ikimasu)
"(I) go to school"

2. TIME:
"3時に会いましょう" (Sanji ni aimashō)
"Let's meet at 3 o'clock"

3. INDIRECT OBJECT:
"友達に手紙を書きます"
(Tomodachi ni tegami wo kakimasu)
"(I) write a letter to a friend"

4. EXISTENCE LOCATION:
"東京にいます" (Tōkyō ni imasu)
"(I) am in Tokyo"

で (DE) - THE LOCATION/MEANS MARKER:

1. LOCATION OF ACTION:
"レストランで食べます"
(Resutoran de tabemasu)
"(I) eat at a restaurant"

2. MEANS/METHOD:
"バスで行きます" (Basu de ikimasu)
"(I) go by bus"

"日本語で話します"
(Nihongo de hanashimasu)
"(I) speak in Japanese"

に VS で FOR LOCATION:

This is crucial!

に = Static location (existence, destination)
"東京にいます" (I AM IN Tokyo) ← state of being

で = Active location (where action happens)
"東京で働きます" (I WORK IN Tokyo) ← doing something

VERB DETERMINES WHICH:
- います/あります (exist) → に
- 働く/食べる/勉強する (work/eat/study) → で

と (TO) - THE "AND" / "WITH" MARKER:

1. CONNECTING NOUNS:
"りんごとバナナ" (Ringo to banana)
"Apples and bananas"

2. "WITH" (together with):
"友達と行きます"
(Tomodachi to ikimasu)
"(I) go with a friend"

Note: Limited to 2-3 items for "and"
For longer lists, use や (ya) or comma

の (NO) - THE POSSESSIVE/MODIFIER:

1. POSSESSION:
"わたしの本" (Watashi no hon)
"My book"

2. MODIFICATION:
"日本の車" (Nihon no kuruma)
"Japanese car" / "Car of Japan"

3. NOMINALIZATION:
"食べるのが好きです"
(Taberu no ga suki desu)
"(I) like eating" ← turns verb into noun

や (YA) - THE INCOMPLETE LIST MARKER:

"りんごやバナナ(など)"
(Ringo ya banana (nado))
"Apples, bananas, and so on..."

Implies there are more items not mentioned

も (MO) - THE "ALSO/TOO" MARKER:

Replaces は, が, を

"わたしも学生です"
(Watashi mo gakusei desu)
"I am also a student"

"水も飲みます"
(Mizu mo nomimasu)
"(I) also drink water"

か (KA) - THE QUESTION MARKER:

Turns statements into questions!

"学生です" (Statement: I am a student)
"学生ですか" (Question: Are you a student?)

No intonation change needed—か does all the work!

ね (NE) - THE CONFIRMATION MARKER:

Seeks agreement, like "right?" or "isn't it?"

"きれいですね" (Kirei desu ne)
"It's beautiful, isn't it?"

よ (YO) - THE EMPHASIS MARKER:

Asserts information, like "I tell you!"

"おいしいですよ" (Oishii desu yo)
"It's delicious, I tell you!"

PARTICLE STACKING:

Particles can combine:

では (de wa) = で + は
"学校では" → "At school (topic)"

には (ni wa) = に + は
"3時には" → "By 3 o'clock (topic)"

からは (kara wa) = から + は
"明日からは" → "From tomorrow (topic)"

PARTICLE ORDER:

は, が, を generally DON'T stack
Other particles CAN come before は

でも (demo) = で + も = "even at..."
にも (nimo) = に + も = "also to/at..."

COMMON MISTAKES:

❌ Using は for objects: "すしはたべます"
✓ Use を for objects: "すしをたべます"

❌ Mixing に and で: "レストランに食べます"
✓ Action location uses で: "レストランで食べます"

❌ Forgetting particles entirely
✓ Particles are REQUIRED (except in very casual speech)

PARTICLE DECISION TREE:

Topic/Theme? → は
Subject of intransitive verb? → が
Object of action? → を
Destination/Time? → に
Location of action? → で
Together with? → と
Possession? → の
Question? → か

PRACTICE METHOD:

1. Start with simple sentences
2. Identify each word's function
3. Choose appropriate particle
4. Check if verb comes last!

Example building:
わたし (I) → は (topic)
+ すし (sushi) → を (object)
+ たべます (eat) → verb at end!
= わたしはすしをたべます

MEMORIZATION TIP:

Create a "particle song" or mnemonic:
"は for topics, を for objects,
に for time and destination,
で for location of action!"

ADVANCED INSIGHT:

Native speakers can "feel" which particle sounds right through exposure. As a learner, study the rules, but also READ and LISTEN extensively. Particle usage will gradually become intuitive!

THE BOTTOM LINE:

Particles are the skeleton of Japanese grammar. While English relies on word order, Japanese relies on particles. Master particles, and you can arrange words flexibly while still being grammatically correct!

Daily practice: Take any English sentence and try to mark each word with the appropriate Japanese particle. This mental exercise builds particle intuition!''',
          vocabulary: [
            'じょし (joshi) - particle, grammatical markers',
            'しゅだい (shudai) - topic, the main subject of discussion',
            'もくてきご (mokutekigo) - object, receiver of action',
            'ばしょ (basho) - place, location where something happens',
            'ほうこう (hōkō) - direction, where something is headed',
            'しゅだん (shudan) - means, method, way of doing something'
          ],
          examples: [
            ExampleItem(
                japanese: 'これは ペンです',
                romaji: 'Kore wa pen desu',
                english: 'This (TOPIC) is a pen'),
            ExampleItem(
                japanese: 'いぬが います',
                romaji: 'Inu ga imasu',
                english: 'There is a dog (SUBJECT exists)'),
            ExampleItem(
                japanese: 'みずを のみます',
                romaji: 'Mizu wo nomimasu',
                english: 'Drink water (OBJECT)'),
            ExampleItem(
                japanese: 'がっこうに いきます',
                romaji: 'Gakkō ni ikimasu',
                english: 'Go to school (DESTINATION)'),
            ExampleItem(
                japanese: 'こうえんで あそびます',
                romaji: 'Kōen de asobimasu',
                english: 'Play in the park (ACTION LOCATION)'),
          ],
          practice: [
            PracticeItem(
              question: 'Which particle marks the direct object in a sentence?',
              options: ['は', 'が', 'を', 'に'],
              correctAnswer: 2,
              explanation:
                  'を (wo/o) marks the direct object—the thing that receives the action of the verb! Example: "すしを食べます" (eat sushi) - sushi is what gets eaten. Remember: を is written as "wo" but pronounced "o". This particle only works with transitive verbs (verbs that take objects). Intransitive verbs like "go" or "sleep" don\'t use を because there\'s no direct object receiving the action.',
            ),
          ],
        ),
      ],
    );
  }

  // TOPIC 5: FAMILY - Complete Enhancement
  static TopicContent _getFamilyTopic() {
    return TopicContent(
      id: 'family',
      title: 'Family',
      description: 'Learn family terms with humble and respectful forms',
      color: Colors.pink,
      icon: Icons.family_restroom,
      sections: [
        ContentSection(
          id: 'family_system',
          title: 'The Japanese Family System - Understanding Social Structure',
          content:
              '''Japanese family terminology reflects deep cultural values of hierarchy, respect, and social positioning. Unlike English where you simply say "father" or "brother," Japanese has different words depending on whether you're talking about YOUR family or SOMEONE ELSE'S family.

THE TWO-TIER SYSTEM:

HUMBLE FORMS (謙譲語 - kenjōgo):
Used when talking about YOUR OWN family to outsiders. These forms show humility and respect toward the listener.

RESPECTFUL FORMS (尊敬語 - sonkeigo):
Used when talking about SOMEONE ELSE'S family. These forms show respect to the other person's family members.

WHY THIS MATTERS:

In Japanese culture, you elevate others while lowering yourself. This linguistic system embodies that principle. Using the wrong form can sound:
- Arrogant (using respectful forms for your own family)
- Disrespectful (using humble forms for others' families)
- Socially tone-deaf (not understanding the context)

EXAMPLE CONVERSATION:

Japanese person: "お父さんは何をしていますか" (What does your father do?)
Your response: "父は医者です" (My father is a doctor) ← Use 父 (chichi), NOT お父さん

Asking about them: "お父さんは？" (What about your father?)
Their response: "父は教師です" (My father is a teacher) ← They use 父 too

THE GOLDEN RULE:

TALKING ABOUT YOUR FAMILY TO OUTSIDERS = Use humble forms
TALKING ABOUT SOMEONE ELSE'S FAMILY = Use respectful forms
TALKING TO YOUR FAMILY DIRECTLY = Use respectful forms (お父さん when addressing your father)

INSIDE THE HOME vs OUTSIDE THE HOME:

INSIDE: "お母さん、ご飯できた？" (Mom, is dinner ready?)
OUTSIDE: "母は料理が上手です" (My mother is good at cooking)

See the difference? At home, you call your mother お母さん (okāsan) directly. But when talking ABOUT her to others, you say 母 (haha).

THE STRUCTURE:

Most family terms follow this pattern:
- Humble: Single character or simple word
- Respectful: お (o-) or ご (go-) prefix + more formal word

Examples:
父 (chichi) → お父さん (otōsan)
母 (haha) → お母さん (okāsan)
兄 (ani) → お兄さん (onīsan)

AGE AND HIERARCHY:

Japanese family terms distinguish:
1. OLDER vs YOUNGER siblings
2. GENDER (brother vs sister)
3. BIRTH ORDER (eldest, middle, youngest)

English "brother" = 4+ different Japanese words depending on:
- Is he older or younger than you?
- Are you talking about YOUR brother or SOMEONE ELSE'S?

CULTURAL INSIGHT:

This system reflects:
- 内/外 (uchi/soto) - insider/outsider distinction
- 上下関係 (jōge kankei) - hierarchical relationships
- 謙虚さ (kenkyosa) - the virtue of humility

THE IN-GROUP PRINCIPLE:

Your family is part of your "in-group" (内). When speaking to outsiders (外), you show humility about your in-group and respect toward others. This is why you "lower" your family when speaking to others!

COMMON MISTAKES FOREIGNERS MAKE:

❌ Saying お父さんは医者です about your own father to a stranger
✓ Say 父は医者です

❌ Saying 父 when asking about someone else's father
✓ Say お父さん

❌ Using 兄 (ani) when addressing your older brother directly
✓ Say お兄さん or お兄ちゃん

THE EXCEPTIONS:

When writing letters or formal documents about your family TO your family, you might use respectful forms. The rule is about THE AUDIENCE, not the subject!

MODERN TRENDS:

Some young Japanese people are becoming more casual and might use お父さん even when talking about their father to outsiders. However, in formal, business, or polite situations, the traditional system is still expected.

PRACTICE MINDSET:

Think of it like this:
- MY family = humble (because I'm humble about myself and my in-group)
- YOUR family = respectful (because I respect you and your in-group)

This system takes time to internalize, but it's one of the most important aspects of socially appropriate Japanese!''',
          vocabulary: [
            'かぞく (kazoku) - family, one\'s household members',
            'しんせき (shinseki) - relatives, extended family',
            'けんじょうご (kenjōgo) - humble language, self-deprecating forms',
            'そんけいご (sonkeigo) - respectful language, honorific forms',
            'うちそと (uchi-soto) - inside-outside, in-group/out-group distinction',
          ],
          examples: [
            ExampleItem(
                japanese: 'ちち (my father - humble)',
                romaji: 'chichi',
                english: 'My father (when talking to outsiders)'),
            ExampleItem(
                japanese: 'おとうさん (your father - respectful)',
                romaji: 'otōsan',
                english: 'Your father / addressing my father directly'),
            ExampleItem(
                japanese: 'ちちはかいしゃいんです',
                romaji: 'Chichi wa kaishain desu',
                english:
                    'My father is a company employee (humble, to outsider)'),
            ExampleItem(
                japanese: 'おとうさんはなにをしていますか',
                romaji: 'Otōsan wa nani wo shite imasu ka',
                english:
                    'What does your father do? (respectful, asking someone)'),
          ],
          practice: [
            PracticeItem(
              question:
                  'You\'re introducing your family to your Japanese teacher. How do you refer to your father?',
              options: ['おとうさん', 'ちち', 'パパ', 'おやじ'],
              correctAnswer: 1,
              explanation:
                  'ちち (chichi) is correct! When talking ABOUT your father to someone outside your family, use the humble form. おとうさん (otōsan) would be used when: 1) Talking about someone ELSE\'S father, or 2) Addressing your OWN father directly at home. パパ (papa) is very casual family language. おやじ (oyaji) is rough/casual for "old man/dad."',
            ),
            PracticeItem(
              question:
                  'Your friend asks about your mother\'s hobby. Which form do you use?',
              options: ['おかあさん', 'はは', 'ママ', 'Both A and B are correct'],
              correctAnswer: 1,
              explanation:
                  'はは (haha) is correct! This is the humble form used when discussing YOUR mother with people outside your family. The rule is simple: talking about YOUR family to OUTSIDERS = humble forms (ちち, はは, あに, あね, etc.). おかあさん (okāsan) is respectful and would be used for: 1) Someone ELSE\'S mother, or 2) Addressing your own mother directly ("Mom, where are you?"). This distinction is fundamental to Japanese social etiquette.',
            ),
          ],
        ),
        ContentSection(
          id: 'immediate_family',
          title: 'Immediate Family - Parents and Siblings',
          content:
              '''The immediate family (核家族 - kakukazoku) consists of parents and siblings. Mastering these terms is your foundation for all family vocabulary.

PARENTS - 両親 (RYŌSHIN):

FATHER:
Humble: 父 (chichi)
Respectful: お父さん (otōsan)
Very casual: パパ (papa), 親父 (oyaji)

MOTHER:
Humble: 母 (haha)
Respectful: お母さん (okāsan)
Very casual: ママ (mama)

PRONUNCIATION NOTES:
- ちち (chichi): Short "chi" sound, repeat twice
- はは (haha): Like laughing "ha ha" but shorter
- お父さん: The と is pronounced "TO" not "CHI" (o-tō-san)
- お母さん: The か is pronounced "KA" not (o-kā-san)

USAGE EXAMPLES:

SCENARIO 1 - At school, talking to your teacher:
"父は銀行員です。母は看護師です"
(Chichi wa ginkōin desu. Haha wa kangoshi desu)
"My father is a banker. My mother is a nurse."

SCENARIO 2 - Asking your classmate:
"お父さんは何をしていますか"
(Otōsan wa nani wo shite imasu ka)
"What does your father do?"

SCENARIO 3 - At home, calling to your parents:
"お父さん、お母さん、ただいま！"
(Otōsan, okāsan, tadaima!)
"Dad, Mom, I'm home!"

SIBLINGS - THE AGE HIERARCHY:

Japanese makes crucial distinctions in sibling terms based on AGE. There's no single word for "brother" or "sister" - you must specify older or younger!

OLDER BROTHER:
Humble: 兄 (ani)
Respectful: お兄さん (onīsan)
Affectionate: お兄ちゃん (onīchan)

OLDER SISTER:
Humble: 姉 (ane)
Respectful: お姉さん (onēsan)
Affectionate: お姉ちゃん (onēchan)

YOUNGER BROTHER:
Standard: 弟 (otōto)
No separate humble/respectful forms needed!

YOUNGER SISTER:
Standard: 妹 (imōto)
No separate humble/respectful forms needed!

THE YOUNGER SIBLING EXCEPTION:

Notice something interesting? Younger siblings don't have humble/respectful pairs!

WHY? In Japanese hierarchy, you don't need to show extra respect for younger siblings when talking to outsiders. The words 弟 (otōto) and 妹 (imōto) work in all contexts.

However, when ADDRESSING them directly, you might use their name + ちゃん (chan) or just their name.

AGE-BASED VOCABULARY PATTERNS:

OLDER siblings: Need different forms (humble vs respectful)
YOUNGER siblings: Same word for all contexts

This reflects the Confucian-influenced hierarchy where older family members receive linguistic respect markers.

SIBLING USAGE EXAMPLES:

SCENARIO 1 - Introducing your siblings to a teacher:
"兄は大学生です。妹は高校生です"
(Ani wa daigakusei desu. Imōto wa kōkōsei desu)
"My older brother is a university student. My younger sister is a high school student."

SCENARIO 2 - Asking about someone's siblings:
"お兄さんはいますか"
(Onīsan wa imasu ka)
"Do you have an older brother?"

SCENARIO 3 - At home, calling your older sister:
"お姉ちゃん、これ見て！"
(Onēchan, kore mite!)
"Sis, look at this!"

SCENARIO 4 - Talking about your younger brother:
"弟はサッカーが好きです"
(Otōto wa sakkā ga suki desu)
"My younger brother likes soccer"
(Same form whether talking to family or outsiders!)

THE ちゃん (CHAN) SUFFIX:

お兄ちゃん (onīchan) and お姉ちゃん (onēchan) are affectionate versions:
- Used by younger siblings addressing older siblings
- Used by parents talking to/about children
- Creates warm, family-intimate feeling
- Generally not used in formal situations

Example: A young child might say "お兄ちゃん、遊ぼう！" (Onīchan, asobō! - Big brother, let's play!)

MULTIPLE SIBLINGS:

ELDEST: 長男 (chōnan - eldest son), 長女 (chōjo - eldest daughter)
SECOND: 次男 (jinan - second son), 次女 (jijo - second daughter)
THIRD: 三男 (sannan - third son), 三女 (sanjo - third daughter)

These are more formal terms used in official documents or when specifying birth order clearly.

PRACTICAL PATTERNS:

When describing your family structure:
"私は三人兄弟です"
(Watashi wa san-nin kyōdai desu)
"There are three siblings in my family" / "I'm one of three siblings"

"兄が一人、妹が二人います"
(Ani ga hitori, imōto ga futari imasu)
"I have one older brother and two younger sisters"

THE "ONLY CHILD" EXPRESSION:
"一人っ子です" (hitorikko desu) - "I'm an only child"

ADDRESSING SIBLINGS BY NAME:

In modern Japanese families, siblings often call each other by name + さん or ちゃん rather than using 兄/姉:

"太郎さん、ご飯だよ" (Tarō-san, gohan da yo - Taro, dinner's ready)
"花子ちゃん、行くよ" (Hanako-chan, iku yo - Hanako, I'm leaving)

However, when TALKING ABOUT siblings to outsiders, you still use the proper humble/respectful forms!

STEPFAMILY TERMS:

STEPFATHER: 義理の父 (giri no chichi), 継父 (mama-chichi)
STEPMOTHER: 義理の母 (giri no haha), 継母 (mama-haha)
STEPSIBLINGS: 義理の兄弟 (giri no kyōdai)

義理 (giri) means "in-law" or "step-" and indicates non-blood relations.

COMMON MISTAKES:

❌ Using あに (ani) when addressing your older brother
✓ Use お兄さん or お兄ちゃん when speaking TO him

❌ Saying お兄さんは学生です about your own brother to a teacher
✓ Say 兄は学生です

❌ Using humble forms for other people's siblings
✓ お兄さんは何歳ですか (How old is your older brother?)

❌ Forgetting to distinguish older/younger
✓ Always specify: 兄 (older) or 弟 (younger), not just "brother"

CULTURAL INSIGHT:

Birth order and age hierarchy are DEEPLY important in Japanese culture:
- Older siblings have authority and responsibility
- Younger siblings owe respect and deference
- This extends beyond family to school, workplace, social groups
- The language reflects these social structures

Understanding and using these terms correctly shows cultural competence and social awareness - both highly valued in Japanese society!''',
          vocabulary: [
            'りょうしん (ryōshin) - parents, both father and mother',
            'きょうだい (kyōdai) - siblings, brothers and sisters',
            'あに (ani) - older brother (humble)',
            'あね (ane) - older sister (humble)',
            'おとうと (otōto) - younger brother',
            'いもうと (imōto) - younger sister',
            'ちょうなん (chōnan) - eldest son, firstborn male',
            'ちょうじょ (chōjo) - eldest daughter, firstborn female',
          ],
          examples: [
            ExampleItem(
                japanese: 'あには だいがくせいです',
                romaji: 'Ani wa daigakusei desu',
                english: 'My older brother is a university student (humble)'),
            ExampleItem(
                japanese: 'おにいさんは なんさいですか',
                romaji: 'Onīsan wa nansai desu ka',
                english: 'How old is your older brother? (respectful)'),
            ExampleItem(
                japanese: 'いもうとは こうこうせいです',
                romaji: 'Imōto wa kōkōsei desu',
                english: 'My younger sister is a high school student'),
            ExampleItem(
                japanese: 'おねえちゃん、これ みて',
                romaji: 'Onēchan, kore mite',
                english:
                    'Big sis, look at this (affectionate, direct address)'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you ask someone if they have an older sister?',
              options: ['あねは いますか', 'おねえさんは いますか', 'いもうとは いますか', 'きょうだいは いますか'],
              correctAnswer: 1,
              explanation:
                  'おねえさんは いますか (Onēsan wa imasu ka) is correct! You use the RESPECTFUL form お姉さん when asking about someone ELSE\'S older sister. あね (ane) is humble and only used for YOUR OWN older sister when talking to outsiders. いもうと is "younger sister," and きょうだい is "siblings" (general). The pattern: asking about THEIR family = respectful forms (お父さん, お母さん, お兄さん, お姉さん).',
            ),
            PracticeItem(
              question:
                  'Which term would you use when talking about your younger brother to your teacher?',
              options: ['おとうと', 'おとうとさん', 'Both are correct', 'いもうと'],
              correctAnswer: 0,
              explanation:
                  'おとうと (otōto) is correct! Younger siblings don\'t have separate humble/respectful forms - they use the same word in all contexts. You would say "弟は中学生です" (Otōto wa chūgakusei desu - My younger brother is a middle school student) whether talking to family or outsiders. There is NO おとうとさん form in standard Japanese. いもうと means "younger sister," not brother.',
            ),
          ],
        ),
        ContentSection(
          id: 'extended_family',
          title: 'Extended Family - Grandparents, Aunts, Uncles, and Cousins',
          content:
              '''Extended family (親戚 - shinseki) terms follow the same humble/respectful pattern as immediate family, with some interesting variations.

GRANDPARENTS - 祖父母 (SOFUBO):

GRANDFATHER:
Humble: 祖父 (sofu)
Respectful: おじいさん (ojīsan)
Very affectionate: おじいちゃん (ojīchan)

GRANDMOTHER:
Humble: 祖母 (sobo)
Respectful: おばあさん (obāsan)
Very affectionate: おばあちゃん (obāchan)

PRONUNCIATION CARE - THE DOUBLE VOWEL TRAP:

おじいさん (ojīsan) = grandfather
おじさん (ojisan) = uncle/middle-aged man

おばあさん (obāsan) = grandmother
おばさん (obasan) = aunt/middle-aged woman

The difference? The long vowel (indicated by い or あ)!

おじいさん vs おじさん - ONE EXTRA SYLLABLE, COMPLETELY DIFFERENT MEANING!

In writing:
- Grandfather: おじいさん (o-ji-i-san) - 4 mora
- Uncle: おじさん (o-ji-san) - 3 mora

Practice saying both slowly, then faster:
"O-JI-I-SAN" (grandfather)
"O-JI-SAN" (uncle)

MNEMONIC: Grandparents are older, so their names are LONGER (extra い/あ sound)!

USAGE EXAMPLES - GRANDPARENTS:

SCENARIO 1 - Describing your grandfather to a teacher:
"祖父は退職しました"
(Sofu wa taishoku shimashita)
"My grandfather retired"

SCENARIO 2 - Asking about someone's grandmother:
"おばあさんはお元気ですか"
(Obāsan wa o-genki desu ka)
"Is your grandmother well?"

SCENARIO 3 - At a family gathering:
"おじいちゃん、おばあちゃん、こんにちは！"
(Ojīchan, obāchan, konnichiwa!)
"Grandpa, Grandma, hello!"

AUNTS AND UNCLES - THE TRICKY ONES:

UNCLE:
Humble: 伯父 (oji) - father's older brother / 叔父 (oji) - father's younger brother
Respectful: おじさん (ojisan)

AUNT:
Humble: 伯母 (oba) - father's older sister / 叔母 (oba) - father's younger sister
Respectful: おばさん (obasan)

THE KANJI DISTINCTION (FOR ADVANCED LEARNERS):

In writing, there are FOUR different kanji for uncle/aunt:

伯父 (haku-fu): Father's OLDER brother (父の兄)
叔父 (shuku-fu): Father's YOUNGER brother (父の弟)
伯母 (haku-bo): Father's OLDER sister (父の姉)
叔母 (shuku-bo): Father's YOUNGER sister (父の妹)

In speech, though, they all sound the same: おじ (oji) or おば (oba) when humble!

WHY THE COMPLEXITY?

Traditional Japanese society tracked lineage carefully. Birth order determined inheritance, family authority, and social position. The language preserves these distinctions, even though modern Japanese people rarely use them.

PRACTICAL REALITY:

Most Japanese people just say:
- おじさん (ojisan) for any uncle
- おばさん (obasan) for any aunt

Unless in very formal documents or explaining specific family relationships, the 伯/叔 distinction is rarely used.

USAGE EXAMPLES - AUNTS/UNCLES:

SCENARIO 1 - Talking about your uncle:
"叔父は医者です"
(Oji wa isha desu)
"My uncle is a doctor"

SCENARIO 2 - Asking about someone's aunt:
"おばさんは何をしていますか"
(Obasan wa nani wo shite imasu ka)
"What does your aunt do?"

SCENARIO 3 - Meeting your aunt:
"おばさん、お久しぶりです"
(Obasan, o-hisashiburi desu)
"Aunt, long time no see"

COUSINS - いとこ (ITOKO):

Great news! いとこ (itoko) is the SAME for:
âœ" Your cousins or others' cousins
âœ" Male or female cousins
âœ" Older or younger cousins
âœ" All contexts (humble, respectful, direct)

FINALLY, an easy one!

However, if you need to be specific:
- いとこの男性 (itoko no dansei) - male cousin
- いとこの女性 (itoko no josei) - female cousin

In family discussions:
"いとこが三人います"
(Itoko ga san-nin imasu)
"I have three cousins"

"いとこは大学生です"
(Itoko wa daigakusei desu)
"My cousin is a university student"

GENERATIONAL TERMS:

GREAT-GRANDPARENTS:
曾祖父 (sōsofu) - great-grandfather
曾祖母 (sōsobo) - great-grandmother

GRANDCHILDREN (from grandparent's perspective):
孫 (mago) - grandchild
孫息子 (mago musuko) - grandson
孫娘 (mago musume) - granddaughter

IN-LAWS - THE 義理 (GIRI) SYSTEM:

When you marry, your spouse's family becomes your 義理の family:

義理の父 (giri no chichi) - father-in-law
義理の母 (giri no haha) - mother-in-law
義理の兄 (giri no ani) - brother-in-law (husband's older brother)
義理の姉 (giri no ane) - sister-in-law (husband's older sister)

THE 義理 CONCEPT:

義理 (giri) means "duty," "obligation," or "in-law relationship." It indicates:
- Non-blood relations
- Social obligations
- Formal family connections
- Step-relations

ADDRESSING IN-LAWS:

Despite using humble forms when talking ABOUT your in-laws to outsiders, when ADDRESSING them directly, use respectful forms:

To your father-in-law: "お父さん" (Otōsan)
To your mother-in-law: "お母さん" (Okāsan)

Or sometimes: "お義父さん" (Otōsan) / "お義母さん" (Okāsan) with the 義 visible in writing to clarify the relationship.

REFERRING TO YOUR SPOUSE'S FAMILY:

FORMAL CONTEXT (to outsiders):
"義理の父は会社員です"
(Giri no chichi wa kaishain desu)
"My father-in-law is a company employee"

WITHIN FAMILY CONTEXT:
Just use the regular forms as if they were your own parents

CULTURAL DYNAMICS:

Japanese daughter-in-law (嫁 - yome) traditionally joins her husband's family. This creates interesting linguistic dynamics:
- She calls her husband's parents お父さん and お母さん
- Her own parents might become less linguistically prominent
- Traditional (changing in modern times!)

NIECES AND NEPHEWS:

姪 (mei) - niece
甥 (oi) - nephew

"姪は小学生です"
(Mei wa shōgakusei desu)
"My niece is an elementary school student"

"甥はサッカーが好きです"
(Oi wa sakkā ga suki desu)
"My nephew likes soccer"

DESCRIBING FAMILY RELATIONSHIPS:

父方の祖母 (chichikata no sobo) - paternal grandmother (father's side)
母方の祖父 (hahakata no sofu) - maternal grandfather (mother's side)

This clarifies which side of the family:
"父方の祖父は東京に住んでいます"
(Chichikata no sofu wa Tōkyō ni sunde imasu)
"My paternal grandfather lives in Tokyo"

COMMON MISTAKES:

❌ Saying おじいさん when talking about YOUR grandfather to outsiders
✓ Say 祖父

❌ Confusing おじさん (uncle) with おじいさん (grandfather)
✓ Pay attention to the long vowel: o-JI-I-san vs o-JI-san

❌ Using 伯父/叔父 distinctions in casual conversation
✓ Just use おじ (humble) or おじさん (respectful) - simpler and standard

❌ Trying to specify older/younger for cousins (like siblings)
✓ いとこ works for all cousins - no age distinction needed!

THE COMPLETE FAMILY TREE:

Talking to outsiders about YOUR family:
祖父 → 父 → 私 → 息子/娘
(sofu → chichi → watashi → musuko/musume)
Grandfather → Father → Me → Son/Daughter

祖母 → 母 → 私 → 息子/娘
(sobo → haha → watashi → musuko/musume)
Grandmother → Mother → Me → Son/Daughter

兄 / 姉 (older siblings)
私 (me)
弟 / 妹 (younger siblings)

Asking about SOMEONE ELSE'S family:
おじいさん → お父さん → あなた → 息子さん/娘さん

PRACTICE CONVERSATIONS:

CONVERSATION 1:
A: "ご家族は何人ですか"
(Go-kazoku wa nan-nin desu ka)
"How many people are in your family?"

B: "五人です。祖父、祖母、父、母、それから私です"
(Go-nin desu. Sofu, sobo, chichi, haha, sorekara watashi desu)
"Five people. My grandfather, grandmother, father, mother, and me."

CONVERSATION 2:
A: "おじいさんはどこに住んでいますか"
(Ojīsan wa doko ni sunde imasu ka)
"Where does your grandfather live?"

B: "祖父は京都に住んでいます"
(Sofu wa Kyōto ni sunde imasu)
"My grandfather lives in Kyoto."

THE TAKEAWAY:

Extended family terms follow the same humble/respectful principle:
- YOUR family to outsiders = humble forms (祖父, 祖母, 叔父, 叔母)
- OTHERS' family = respectful forms (おじいさん, おばあさん, おじさん, おばさん)
- DIRECT ADDRESS = respectful forms (even for your own family)

Master this pattern, and you've mastered Japanese family terminology!''',
          vocabulary: [
            'そふ (sofu) - grandfather (humble)',
            'そぼ (sobo) - grandmother (humble)',
            'おじいさん (ojīsan) - grandfather (respectful)',
            'おばあさん (obāsan) - grandmother (respectful)',
            'おじ (oji) - uncle (humble)',
            'おば (oba) - aunt (humble)',
            'いとこ (itoko) - cousin (universal)',
            'ぎりの (giri no) - in-law, step- (prefix for non-blood relations)',
          ],
          examples: [
            ExampleItem(
                japanese: 'そふは きょうと に すんでいます',
                romaji: 'Sofu wa Kyōto ni sunde imasu',
                english: 'My grandfather lives in Kyoto (humble)'),
            ExampleItem(
                japanese: 'おじいさんは おげんきですか',
                romaji: 'Ojīsan wa o-genki desu ka',
                english: 'Is your grandfather well? (respectful)'),
            ExampleItem(
                japanese: 'おばは かんごし です',
                romaji: 'Oba wa kangoshi desu',
                english: 'My aunt is a nurse'),
            ExampleItem(
                japanese: 'いとこが さんにん います',
                romaji: 'Itoko ga san-nin imasu',
                english: 'I have three cousins'),
          ],
          practice: [
            PracticeItem(
              question: 'What\'s the difference between おじさん and おじいさん?',
              options: [
                'おじさん is uncle, おじいさん is grandfather',
                'おじさん is humble, おじいさん is respectful',
                'They mean the same thing',
                'おじさん is formal, おじいさん is casual'
              ],
              correctAnswer: 0,
              explanation:
                  'おじさん (ojisan) means "uncle" or "middle-aged man" while おじいさん (ojīsan) means "grandfather" or "elderly man." The critical difference is the LONG VOWEL: o-ji-i-san (4 mora) vs o-ji-san (3 mora). This is one of the most important pronunciation distinctions in Japanese family vocabulary. Calling your grandfather おじさん would be like calling him "uncle" - awkward! The same applies to おばさん (aunt) vs おばあさん (grandmother). Practice the long vowel carefully!',
            ),
            PracticeItem(
              question:
                  'How do you say "my uncle is a teacher" to your Japanese friend?',
              options: [
                'おじさんは せんせい です',
                'おじは せんせい です',
                'ぎりのちちは せんせい です',
                'そふは せんせい です'
              ],
              correctAnswer: 1,
              explanation:
                  'おじは せんせい です (Oji wa sensei desu) is correct! When talking about YOUR uncle to others, use the humble form おじ (oji), not the respectful おじさん. The respectful おじさん would be used when: 1) Asking about SOMEONE ELSE\'S uncle, or 2) Addressing your own uncle directly. ぎりのちち means "father-in-law," and そふ means "grandfather" - both wrong here. Remember the pattern: YOUR family to outsiders = humble forms!',
            ),
          ],
        ),
        ContentSection(
          id: 'family_descriptions',
          title: 'Describing Your Family - Characteristics and Occupations',
          content:
              '''Once you know family terms, the next step is describing them! This section covers how to talk about family members' characteristics, occupations, ages, and personalities.

BASIC DESCRIPTION PATTERN:

[Family Member] は [Description] です

Examples:
父は医者です (Chichi wa isha desu) - My father is a doctor
母は優しいです (Haha wa yasashii desu) - My mother is kind
兄は背が高いです (Ani wa se ga takai desu) - My older brother is tall

OCCUPATIONS - 職業 (SHOKUGYŌ):

COMMON OCCUPATIONS:
会社員 (kaishain) - company employee
医者 (isha) - doctor
看護師 (kangoshi) - nurse
教師 (kyōshi) - teacher
弁護士 (bengoshi) - lawyer
エンジニア (enjinia) - engineer
学生 (gakusei) - student
主婦 (shufu) - housewife
公務員 (kōmuin) - civil servant
自営業 (jieigyō) - self-employed

ASKING ABOUT OCCUPATIONS:

お父さんは何をしていますか
(Otōsan wa nani wo shite imasu ka)
"What does your father do?"

お仕事は何ですか
(O-shigoto wa nan desu ka)
"What is your work?" (more direct)

RESPONDING:
父は[occupation]です
父は会社で働いています (Chichi wa kaisha de hataraite imasu) - My father works at a company

AGE - 年齢 (NENREI):

ASKING AGE (polite):
おいくつですか (O-ikutsu desu ka) - How old are you? (very polite)
何歳ですか (Nansai desu ka) - How old are you? (standard)

For children:
何歳？ (Nansai?) - How old? (casual)

STATING AGE:
[Number] + 歳 (sai)

Examples:
父は五十歳です (Chichi wa gojussai desu) - My father is 50 years old
妹は十五歳です (Imōto wa jūgo-sai desu) - My younger sister is 15 years old

SPECIAL AGE TERMS:
二十歳 (hatachi) - 20 years old (special pronunciation!)
Not "nijussai" but "hatachi"

PERSONALITY TRAITS - 性格 (SEIKAKU):

POSITIVE TRAITS:
優しい (yasashii) - kind, gentle
明るい (akarui) - cheerful, bright
面白い (omoshiroi) - interesting, funny
真面目 (majime) - serious, earnest
元気 (genki) - energetic, healthy
頭がいい (atama ga ii) - smart, intelligent

NEUTRAL/DESCRIPTIVE:
静か (shizuka) - quiet
活発 (kappatsu) - active, lively
おとなしい (otonashii) - gentle, mild-mannered
厳しい (kibishii) - strict

DESCRIBING PERSONALITY:

母はとても優しいです
(Haha wa totemo yasashii desu)
"My mother is very kind"

兄は面白い人です
(Ani wa omoshiroi hito desu)
"My older brother is a funny person"

父は真面目な人です
(Chichi wa majime na hito desu)
"My father is a serious person"

PHYSICAL DESCRIPTIONS:

HEIGHT:
背が高い (se ga takai) - tall
背が低い (se ga hikui) - short

兄は背が高いです
(Ani wa se ga takai desu)
"My older brother is tall"

APPEARANCE:
きれい (kirei) - beautiful, pretty
かわいい (kawaii) - cute
かっこいい (kakkoii) - cool, handsome
若い (wakai) - young
年を取っている (toshi wo totte iru) - elderly

姉はきれいです
(Ane wa kirei desu)
"My older sister is beautiful"

HAIR:
髪が長い (kami ga nagai) - long hair
髪が短い (kami ga mijikai) - short hair
黒い髪 (kuroi kami) - black hair

母は髪が長いです
(Haha wa kami ga nagai desu)
"My mother has long hair"

HOBBIES AND INTERESTS - 趣味 (SHUMI):

[Person]は[activity]が好きです
(Someone likes something)

父はゴルフが好きです
(Chichi wa gorufu ga suki desu)
"My father likes golf"

母は料理が好きです
(Haha wa ryōri ga suki desu)
"My mother likes cooking"

COMMON HOBBIES:
読書 (dokusho) - reading
音楽 (ongaku) - music
スポーツ (supōtsu) - sports
映画 (eiga) - movies
旅行 (ryokō) - travel
料理 (ryōri) - cooking
ゲーム (gēmu) - games

ABILITIES AND SKILLS:

[Person]は[skill]が上手です
(Someone is good at something)

母は料理が上手です
(Haha wa ryōri ga jōzu desu)
"My mother is good at cooking"

兄はピアノが上手です
(Ani wa piano ga jōzu desu)
"My older brother is good at piano"

父は英語が話せます
(Chichi wa eigo ga hanasemasu)
"My father can speak English"

COMPREHENSIVE FAMILY DESCRIPTION:

Let's put it all together in a full family description:

私の家族を紹介します。
(Watashi no kazoku wo shōkai shimasu)
"Let me introduce my family."

父は会社員です。五十歳です。背が高くて、真面目な人です。ゴルフが好きです。
(Chichi wa kaishain desu. Gojussai desu. Se ga takakute, majime na hito desu. Gorufu ga suki desu)
"My father is a company employee. He's 50 years old. He's tall and a serious person. He likes golf."

母は看護師です。四十五歳です。優しくて、料理が上手です。
(Haha wa kangoshi desu. Yonjūgo-sai desu. Yasashikute, ryōri ga jōzu desu)
"My mother is a nurse. She's 45 years old. She's kind and good at cooking."

兄は大学生です。二十二歳です。背が高くて、スポーツが好きです。
(Ani wa daigakusei desu. Nijūni-sai desu. Se ga takakute, supōtsu ga suki desu)
"My older brother is a university student. He's 22 years old. He's tall and likes sports."

妹は高校生です。十六歳です。明るくて、音楽が好きです。
(Imōto wa kōkōsei desu. Jūroku-sai desu. Akarukute, ongaku ga suki desu)
"My younger sister is a high school student. She's 16 years old. She's cheerful and likes music."

CONNECTING DESCRIPTIONS WITH て-FORM:

Notice the て (te) form to connect multiple descriptions:

優しくて、料理が上手です
(yasashikute, ryōri ga jōzu desu)
"Kind AND good at cooking"

背が高くて、スポーツが好きです
(se ga takakute, supōtsu ga suki desu)
"Tall AND likes sports"

This is more natural than repeating です after each description.

ASKING ABOUT SOMEONE'S FAMILY:

ご家族は何人ですか
(Go-kazoku wa nan-nin desu ka)
"How many people are in your family?"

お父さんは何をしていますか
(Otōsan wa nani wo shite imasu ka)
"What does your father do?"

お母さんはどんな人ですか
(Okāsan wa donna hito desu ka)
"What kind of person is your mother?"

ご兄弟はいますか
(Go-kyōdai wa imasu ka)
"Do you have siblings?"

THE ご (GO) PREFIX:

Notice ご家族 (go-kazoku) and ご兄弟 (go-kyōdai)?

The ご (go-) prefix is added when asking about SOMEONE ELSE'S family to show respect. It's similar to お (o-) but used with Sino-Japanese words.

YOUR family: 家族 (kazoku), 兄弟 (kyōdai)
THEIR family: ご家族 (go-kazoku), ご兄弟 (go-kyōdai)

FAMILY SIZE EXPRESSIONS:

一人っ子です (hitorikko desu) - I'm an only child
二人兄弟です (futari kyōdai desu) - There are two siblings
三人家族です (san-nin kazoku desu) - Family of three

RESIDENCE:

父は東京に住んでいます
(Chichi wa Tōkyō ni sunde imasu)
"My father lives in Tokyo"

祖父母は京都に住んでいます
(Sofubo wa Kyōto ni sunde imasu)
"My grandparents live in Kyoto"

一緒に住んでいます (issho ni sunde imasu) - live together
別々に住んでいます (betsubetsu ni sunde imasu) - live separately

MARITAL STATUS:

結婚しています (kekkon shite imasu) - married
独身です (dokushin desu) - single
離婚しています (rikon shite imasu) - divorced

兄は結婚しています
(Ani wa kekkon shite imasu)
"My older brother is married"

TALKING ABOUT DECEASED FAMILY MEMBERS:

In Japanese culture, discussing deceased family requires sensitivity:

亡くなった (nakunatta) - passed away (polite)

父は五年前に亡くなりました
(Chichi wa go-nen mae ni nakunarimashita)
"My father passed away five years ago"

COMPARING FAMILY MEMBERS:

兄は父より背が高いです
(Ani wa chichi yori se ga takai desu)
"My older brother is taller than my father"

母は料理が一番上手です
(Haha wa ryōri ga ichiban jōzu desu)
"My mother is the best at cooking"

PRACTICE DIALOGUES:

DIALOGUE 1:
A: ご家族は何人ですか
B: 四人です。父、母、姉、それから私です
A: お姉さんは何をしていますか
B: 姉は会社員です。東京で働いています

DIALOGUE 2:
A: お父さんはどんな人ですか
B: 父は真面目で、優しい人です
A: お仕事は？
B: 医者です。病院で働いています

COMMON MISTAKES:

❌ Using です after each adjective: 優しいです、明るいです
✓ Connect with て-form: 優しくて明るいです

❌ Forgetting humble forms: お父さんは医者です
✓ Use humble forms to outsiders: 父は医者です

❌ Omitting が in "好き" phrases: サッカー好きです
✓ Include particle: サッカーが好きです

❌ Wrong age marker: 二十さい
✓ Correct: 二十歳 (hatachi for 20, otherwise number + さい)

CULTURAL NOTES:

In Japanese culture:
- Family descriptions are common icebreakers
- Showing interest in others' families demonstrates social warmth
- Being able to describe your family shows language competence
- Occupation is often one of the first things discussed
- Family harmony (家族の和 - kazoku no wa) is highly valued

VOCABULARY EXPANSION:

FAMILY ACTIVITIES:
家族旅行 (kazoku ryokō) - family trip
家族写真 (kazoku shashin) - family photo
家族団らん (kazoku danran) - family gathering/quality time

FAMILY RELATIONSHIPS:
仲が良い (naka ga yoi/ii) - get along well
似ている (nite iru) - resemble, look alike

兄とは仲が良いです
(Ani to wa naka ga ii desu)
"I get along well with my older brother"

母に似ています
(Haha ni nite imasu)
"I resemble my mother"

With these patterns, you can create rich, detailed descriptions of your family that sound natural and culturally appropriate in Japanese!''',
          vocabulary: [
            'しょくぎょう (shokugyō) - occupation, profession, career',
            'せいかく (seikaku) - personality, character, nature',
            'しゅみ (shumi) - hobby, interest, pastime',
            'じょうず (jōzu) - skilled, good at, proficient',
            'やさしい (yasashii) - kind, gentle, tender',
            'まじめ (majime) - serious, earnest, diligent',
            'あかるい (akarui) - cheerful, bright, positive',
            'げんき (genki) - energetic, healthy, lively',
          ],
          examples: [
            ExampleItem(
                japanese: 'ちちは かいしゃいん です',
                romaji: 'Chichi wa kaishain desu',
                english: 'My father is a company employee'),
            ExampleItem(
                japanese: 'ははは やさしくて、りょうりが じょうず です',
                romaji: 'Haha wa yasashikute, ryōri ga jōzu desu',
                english: 'My mother is kind and good at cooking'),
            ExampleItem(
                japanese: 'あには せが たかいです',
                romaji: 'Ani wa se ga takai desu',
                english: 'My older brother is tall'),
            ExampleItem(
                japanese: 'いもうとは おんがくが すき です',
                romaji: 'Imōto wa ongaku ga suki desu',
                english: 'My younger sister likes music'),
          ],
          practice: [
            PracticeItem(
              question:
                  'How do you say "My mother is kind and good at cooking"?',
              options: [
                'おかあさんは やさしくて、りょうりが じょうず です',
                'ははは やさしいです、りょうりが じょうず です',
                'ははは やさしくて、りょうりが じょうず です',
                'ははは やさしい、りょうりが じょうずな ひと です'
              ],
              correctAnswer: 2,
              explanation:
                  'ははは やさしくて、りょうりが じょうず です (Haha wa yasashikute, ryōri ga jōzu desu) is correct! Three key points: 1) Use humble form 母 (haha) when talking about YOUR mother to outsiders. 2) Use the て-form (yasashikute) to connect multiple descriptions naturally - more fluent than repeating です. 3) The particle が is needed with 好き and 上手. This pattern makes your descriptions sound natural and grammatically correct!',
            ),
            PracticeItem(
              question: 'What particle connects "good at cooking" in Japanese?',
              options: ['を', 'が', 'は', 'に'],
              correctAnswer: 1,
              explanation:
                  'が is correct! When expressing ability or preference (上手, 好き, 得意, できる), use が to mark what you\'re good at or like: "料理が上手です" (good at cooking), "スポーツが好きです" (like sports), "ピアノができます" (can play piano). This is different from を which marks direct objects of action verbs. Remember: 上手/好き/得意 + が pattern is fixed in Japanese grammar!',
            ),
          ],
        ),
      ],
    );
  }

// TOPIC 6: COLORS AND SHAPES - Complete Enhancement
  static TopicContent _getColorsAndShapesTopic() {
    return TopicContent(
      id: 'colors_shapes',
      title: 'Colors & Shapes',
      description: 'Master color adjectives and shape vocabulary',
      color: Colors.red,
      icon: Icons.palette,
      sections: [
        ContentSection(
          id: 'color_system',
          title: 'Japanese Color System - Adjectives vs Nouns',
          content:
              '''Japanese colors work differently from English. Understanding the adjective/noun distinction is crucial for proper usage.

THE DUAL NATURE OF COLORS:

Most Japanese colors exist in TWO forms:

1. ADJECTIVE FORM (I-ADJECTIVE)
Ends in い (i) and directly modifies nouns
Example: 赤い車 (akai kuruma - red car)

2. NOUN FORM
Standalone color name
Example: 赤 (aka - the color red)

WHY TWO FORMS?

Japanese evolved with native colors (yamato kotoba) that were adjectives: 赤い (akai), 青い (aoi), 黒い (kuroi), 白い (shiroi). These have both forms because they're fundamental to the language.

Newer or borrowed colors often only have noun forms and need の (no) to modify nouns: オレンジの車 (orenji no kuruma - orange car).

THE FOUR CORE COLORS - NATIVE JAPANESE:

These four colors are the ORIGINAL Japanese colors with full adjective forms:

RED - 赤 (AKA):
Noun: 赤 (aka)
Adjective: 赤い (akai)
Usage: 赤いバラ (akai bara - red rose)

BLUE/GREEN - 青 (AO):
Noun: 青 (ao)
Adjective: 青い (aoi)
Usage: 青い空 (aoi sora - blue sky)

BLACK - 黒 (KURO):
Noun: 黒 (kuro)
Adjective: 黒い (kuroi)
Usage: 黒い猫 (kuroi neko - black cat)

WHITE - 白 (SHIRO):
Noun: 白 (shiro)
Adjective: 白い (shiroi)
Usage: 白い雪 (shiroi yuki - white snow)

THE 青 (AO) MYSTERY:

青い (aoi) means BOTH blue and green in traditional Japanese!

Historical context:
Ancient Japanese had four basic colors corresponding to light/dark and warm/cool:
- 赤 (red/bright)
- 青 (blue/green/fresh)
- 黒 (black/dark)
- 白 (white/light)

Modern usage:
青い usually means BLUE: 青い空 (blue sky), 青いペン (blue pen)

But in some contexts, it means GREEN:
- 青信号 (ao shingō) - GREEN traffic light (not blue!)
- 青りんご (ao ringo) - green apple
- 青野菜 (ao yasai) - green vegetables

Why? Because 青 originally covered all "cool" colors including what we now distinguish as blue and green.

MODERN GREEN - 緑 (MIDORI):

To avoid confusion, Japanese now has 緑 (midori) specifically for green:

Noun: 緑 (midori)
Adjective form: 緑の (midori no) - uses の, not an i-adjective!

Usage:
緑の葉 (midori no ha - green leaf)
緑のシャツ (midori no shatsu - green shirt)

Note: 緑い (midoroi) does NOT exist! Always use 緑の (midori no).

YELLOW - 黄色 (KIIRO):

Noun: 黄色 (kiiro) or 黄 (ki)
Adjective: 黄色い (kiiroi)

Usage:
黄色いバナナ (kiiroi banana - yellow banana)
黄色の花 (kiiro no hana - yellow flower) - noun form with の

BROWN - 茶色 (CHAIRO):

Noun: 茶色 (chairo)
Adjective: 茶色い (chairoi) - less common

Usage:
茶色の靴 (chairo no kutsu - brown shoes)
茶色い目 (chairoi me - brown eyes) - natural for eye color

茶 (cha) means "tea," so 茶色 literally means "tea color"!

COLOR GRAMMAR PATTERNS:

PATTERN 1: I-ADJECTIVE + NOUN
赤い + 車 = 赤い車 (akai kuruma - red car)
白い + 猫 = 白い猫 (shiroi neko - white cat)

PATTERN 2: NOUN COLOR + の + NOUN
緑 + の + 葉 = 緑の葉 (midori no ha - green leaf)
ピンク + の + 花 = ピンクの花 (pinku no hana - pink flower)

PATTERN 3: COLOR + です (stating color)
これは赤です (Kore wa aka desu - This is red)
空は青いです (Sora wa aoi desu - The sky is blue)

ASKING ABOUT COLORS:

何色ですか (Nani-iro desu ka) - What color is it?

Response examples:
赤です (Aka desu) - It's red
赤いです (Akai desu) - It's red (using adjective form)
赤い色です (Akai iro desu) - It's a red color

DESCRIBING OBJECTS BY COLOR:

この赤いバッグはいくらですか
(Kono akai baggu wa ikura desu ka)
"How much is this red bag?"

緑のシャツを探しています
(Midori no shatsu wo sagashite imasu)
"I'm looking for a green shirt"

青いペンがありますか
(Aoi pen ga arimasu ka)
"Do you have a blue pen?"

COMPOUND COLORS:

LIGHT: 薄い (usui) + color
薄い青 (usui ao) - light blue
薄いピンク (usui pinku) - light pink

DARK: 濃い (koi) + color
濃い青 (koi ao) - dark/deep blue
濃い緑 (koi midori) - dark green

BRIGHT: 明るい (akarui) + color
明るい赤 (akarui aka) - bright red

PALE: 淡い (awai) + color
淡い色 (awai iro) - pale color

BORROWED COLOR NAMES:

Many modern colors come from English or other languages and use katakana:

ピンク (pinku) - pink
オレンジ (orenji) - orange
グレー (gurē) - gray
パープル (pāpuru) - purple
ブルー (burū) - blue (in addition to 青)
グリーン (gurīn) - green (in addition to 緑)
ブラウン (buraun) - brown (in addition to 茶色)

These ONLY use の (no) to modify nouns:
ピンクの服 (pinku no fuku - pink clothes)
オレンジのジュース (orenji no jūsu - orange juice)

NATIVE JAPANESE ALTERNATIVES:

Some colors have both native and borrowed terms:

PURPLE:
Native: 紫 (murasaki) - traditional
Borrowed: パープル (pāpuru) - modern

GRAY:
Native: 灰色 (haiiro) - literally "ash color"
Borrowed: グレー (gurē) - modern

Usage choice depends on context:
- Traditional contexts: use native terms
- Modern/casual: either works
- Fashion/design: borrowed terms common

COLOR CULTURAL MEANINGS:

RED (赤):
- Life, vitality, celebration
- 赤ちゃん (akachan) - baby (red baby!)
- Used in shrine architecture

WHITE (白):
- Purity, cleanliness, death/mourning
- Wedding kimonos are white
- Funeral garments include white

BLACK (黒):
- Formality, elegance
- 黒字 (kuroji) - in the black (profit)

BLUE/GREEN (青):
- Youth, freshness, inexperience
- 青春 (seishun) - springtime of life/youth
- 青二才 (aonisai) - greenhorn/novice

PRACTICAL COLOR PHRASES:

お気に入りの色は何ですか
(O-ki ni iri no iro wa nan desu ka)
"What's your favorite color?"

私の好きな色は青です
(Watashi no suki na iro wa ao desu)
"My favorite color is blue"

この色が好きです
(Kono iro ga suki desu)
"I like this color"

別の色はありますか
(Betsu no iro wa arimasu ka)
"Do you have another color?"

COMMON MISTAKES:

❌ 緑い (midoroi) - doesn't exist!
✓ 緑の (midori no)

❌ ピンクい (pinkui) - borrowed words don't become i-adjectives!
✓ ピンクの (pinku no)

❌ 青信号 (ao shingō) thinking it's blue
✓ It's actually the GREEN traffic light!

❌ これは赤いです when asked 何色ですか
✓ Better: これは赤です (simpler noun answer)

THE DECISION TREE:

Is it one of the four core colors (赤、青、黒、白)?
→ YES: Can use i-adjective form: 赤い車

Is it 黄色 or 茶色?
→ Can use i-adjective, but の form also common

Is it 緑 (midori)?
→ MUST use の: 緑の葉

Is it a katakana borrowed color?
→ MUST use の: ピンクの花

This system takes practice, but once you internalize the patterns, color descriptions become second nature!''',
          vocabulary: [
            'いろ (iro) - color, hue, shade',
            'あか (aka) - red (noun)',
            'あかい (akai) - red (adjective)',
            'あお (ao) - blue/green (noun)',
            'あおい (aoi) - blue/green (adjective)',
            'みどり (midori) - green (noun)',
            'きいろ (kiiro) - yellow',
            'ちゃいろ (chairo) - brown',
          ],
          examples: [
            ExampleItem(
                japanese: 'あかい くるま',
                romaji: 'akai kuruma',
                english: 'red car (adjective + noun)'),
            ExampleItem(
                japanese: 'みどりの は',
                romaji: 'midori no ha',
                english: 'green leaf (noun + の + noun)'),
            ExampleItem(
                japanese: 'そらは あおいです',
                romaji: 'Sora wa aoi desu',
                english: 'The sky is blue'),
            ExampleItem(
                japanese: 'ピンクの はな',
                romaji: 'pinku no hana',
                english: 'pink flower (katakana color + の)'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "green shirt" in Japanese?',
              options: ['あおい シャツ', 'みどりい シャツ', 'みどりの シャツ', 'みどり シャツ'],
              correctAnswer: 2,
              explanation:
                  'みどりの シャツ (midori no shatsu) is correct! 緑 (midori) is NOT an i-adjective, so you cannot say 緑い (midoroi). You must use the noun form with the particle の: 緑の. This is different from the core four colors (赤、青、黒、白) which can be i-adjectives. Remember: midori + の + noun for anything green. The particle の connects the color noun to the item noun.',
            ),
            PracticeItem(
              question:
                  'What color is a Japanese traffic "GO" light referred to as?',
              options: [
                'みどり (midori)',
                'あお (ao)',
                'きいろ (kiiro)',
                'グリーン (green)'
              ],
              correctAnswer: 1,
              explanation:
                  'あお (ao) is correct! The green traffic light is called 青信号 (ao shingō) in Japanese, even though it\'s actually green in color! This reflects the historical use of 青 to cover both blue and green. Another example: green apples are 青りんご (ao ringo), not 緑りんご. However, for most modern "green" things, Japanese uses 緑 (midori). This is one of the quirks you just have to memorize: traffic lights = 青, even though they look 緑!',
            ),
          ],
        ),
        ContentSection(
          id: 'more_colors',
          title: 'Extended Color Palette - Beyond the Basics',
          content:
              '''Once you master the basic colors, expanding your color vocabulary allows for richer descriptions and more nuanced communication.

BORROWED COLOR TERMS (KATAKANA):

Modern Japanese incorporates many color terms from English and other languages, typically written in katakana:

PINK - ピンク (PINKU):
No traditional native Japanese word!
Usage: ピンクの花 (pinku no hana - pink flower)

Note: There is a poetic term 桃色 (momoiro - "peach color") for pink, but ピンク is far more common in modern speech.

ORANGE - オレンジ (ORENJI):
Also borrowed, though 橙色 (daidaiiro - "bitter orange color") exists
Usage: オレンジのシャツ (orenji no shatsu - orange shirt)

PURPLE - パープル (PĀPURU) vs 紫 (MURASAKI):
Two options with different nuances!

パープル (pāpuru):
- Modern, borrowed from English
- Used in fashion, design contexts
- Sounds contemporary
- Always uses の: パープルの服

紫 (murasaki):
- Traditional Japanese purple
- Historical significance (imperial color!)
- Cultural weight
- More poetic, classical
- Uses の: 紫の着物 (murasaki no kimono - purple kimono)

Cultural note: Purple dye was extremely expensive in ancient Japan, reserved for nobility. Even today, 紫 carries connotations of elegance and high status.

GRAY - グレー (GURĒ) vs 灰色 (HAIIRO):

グレー (gurē):
- Modern, neutral gray
- Fashion and design
- グレーのスーツ (gurē no sūtsu - gray suit)

灰色 (haiiro):
- Literally "ash color"
- More traditional
- Often describes natural grays
- 灰色の空 (haiiro no sora - gray sky)

BROWN - ブラウン (BURAUN) vs 茶色 (CHAIRO):

ブラウン (buraun):
- English borrowing
- Modern contexts
- ブラウンの靴 (buraun no kutsu - brown shoes)

茶色 (chairo):
- Traditional "tea color"
- More commonly used
- Natural, earthy brown
- 茶色い目 (chairoi me - brown eyes)

Interesting: 茶色 comes from the color of tea (お茶 - ocha), showing how beverage culture influenced color vocabulary!

ADVANCED COLOR VOCABULARY:

LIGHT/PALE COLORS - 薄い (USUI):
薄い青 (usui ao) - light blue
薄いピンク (usui pinku) - light pink
薄緑 (usumiodri) - light green

DARK/DEEP COLORS - 濃い (KOI):
濃い青 (koi ao) - dark/deep blue
濃い緑 (koi midori) - dark green
濃い茶色 (koi chairo) - dark brown

BRIGHT COLORS - 明るい (AKARUI):
明るい赤 (akarui aka) - bright red
明るい色 (akarui iro) - bright color

DIM/DULL COLORS - 暗い (KURAI):
暗い色 (kurai iro) - dark/dim color

VIVID/INTENSE - 鮮やか (AZAYAKA):
鮮やかな赤 (azayaka na aka) - vivid red
鮮やかな色 (azayaka na iro) - vibrant color

Note: 鮮やか uses な (na), not の, making it a na-adjective!

SHADES AND TINTS:

NAVY BLUE - 紺色 (KON'IRO) / 紺 (KON):
深い青、軍服に使われる色
紺色の制服 (kon'iro no seifuku - navy blue uniform)

SKY BLUE - 水色 (MIZUIRO):
Literally "water color"
水色のシャツ (mizuiro no shatsu - light blue shirt)
Lighter than 青い!

CRIMSON/DEEP RED - 深紅 (SHINKU):
深紅のバラ (shinku no bara - crimson rose)
More intense than 赤い

EMERALD GREEN - エメラルドグリーン (EMERARUDO GURĪN):
エメラルドグリーンの海 (emerarudo gurīn no umi - emerald green ocean)

BEIGE - ベージュ (BĒJU):
ベージュのコート (bēju no kōto - beige coat)

GOLD - 金色 (KIN'IRO):
金色の指輪 (kin'iro no yubiwa - gold ring)

SILVER - 銀色 (GIN'IRO):
銀色の車 (gin'iro no kuruma - silver car)

COLOR PATTERNS AND COMBINATIONS:

STRIPED - 縞模様 (SHIMA MOYŌ) / しま (SHIMA):
縞のシャツ (shima no shatsu - striped shirt)

POLKA DOTS - 水玉模様 (MIZUTAMA MOYŌ):
水玉のワンピース (mizutama no wanpīsu - polka dot dress)

CHECKED/PLAID - チェック (CHEKKU):
チェックのスカート (chekku no sukāto - checked skirt)

SOLID COLOR - 無地 (MUJI):
無地のセーター (muji no sētā - solid color sweater)

DESCRIBING COLOR INTENSITY:

THICK/STRONG COLOR - 濃い:
色が濃い (iro ga koi) - the color is strong/intense

THIN/WEAK COLOR - 薄い:
色が薄い (iro ga usui) - the color is light/pale

CULTURAL COLOR MEANINGS:

GOLD (金色 - KIN'IRO):
- Wealth, prosperity
- Buddhist temples use gold
- New Year decorations

SILVER (銀色 - GIN'IRO):
- Modernity, coolness
- Often paired with gold

INDIGO (藍色 - AI'IRO):
- Traditional Japanese blue
- Used in kimono dyeing
- 藍染め (aizome) - indigo dyeing technique

VERMILLION (朱色 - SHUIRO):
- Sacred color
- Used in shrines and temples
- 鳥居 (torii gates) are vermillion

COLOR COMPARISON PATTERNS:

LIGHTER THAN:
Aより明るい (A yori akarui) - lighter than A
この青はあの青より明るいです
(Kono ao wa ano ao yori akarui desu)
"This blue is lighter than that blue"

DARKER THAN:
Aより暗い (A yori kurai) - darker than A

SAME COLOR AS:
Aと同じ色 (A to onaji iro) - same color as A

ASKING ABOUT COLORS:

何色が好きですか (Nani-iro ga suki desu ka)
"What color do you like?"

お気に入りの色は何ですか
(O-ki ni iri no iro wa nan desu ka)
"What's your favorite color?"

この色とその色、どちらが好きですか
(Kono iro to sono iro, dochira ga suki desu ka)
"Which do you prefer, this color or that color?"

別の色はありますか
(Betsu no iro wa arimasu ka)
"Do you have another color?"

PRACTICAL COLOR PHRASES:

この色が似合いますか
(Kono iro ga niaimasu ka)
"Does this color suit me?"

もっと明るい色がいいです
(Motto akarui iro ga ii desu)
"I want a brighter color"

派手な色は好きじゃありません
(Hade na iro wa suki ja arimasen)
"I don't like flashy colors"

地味な色の方が好きです
(Jimi na iro no hō ga suki desu)
"I prefer subdued colors"

COLOR IN EXPRESSIONS:

青二才 (aonisai) - greenhorn/novice (literally "blue two years old")
腹黒い (haraguroi) - scheming (literally "black belly")
赤字 (akaji) - deficit/in the red
黒字 (kuroji) - surplus/in the black
白黒をつける (shirokuro wo tsukeru) - settle a matter clearly

These idioms show how colors permeate Japanese thought and expression!''',
          vocabulary: [
            'むらさき (murasaki) - purple (traditional)',
            'はいいろ (haiiro) - gray (ash color)',
            'ちゃいろ (chairo) - brown (tea color)',
            'うすい (usui) - light, pale, thin',
            'こい (koi) - dark, deep, thick',
            'あざやか (azayaka) - vivid, brilliant',
            'もよう (moyō) - pattern, design',
            'むじ (muji) - plain, solid color',
          ],
          examples: [
            ExampleItem(
                japanese: 'むらさきのきもの',
                romaji: 'murasaki no kimono',
                english: 'purple kimono (traditional purple)'),
            ExampleItem(
                japanese: 'うすいあお', romaji: 'usui ao', english: 'light blue'),
            ExampleItem(
                japanese: 'こいちゃいろ',
                romaji: 'koi chairo',
                english: 'dark brown'),
            ExampleItem(
                japanese: 'あざやかなあか',
                romaji: 'azayaka na aka',
                english: 'vivid red (uses な!)'),
            ExampleItem(
                japanese: 'みずたまもようのワンピース',
                romaji: 'mizutama moyō no wanpīsu',
                english: 'polka dot dress'),
          ],
          practice: [
            PracticeItem(
              question: 'Which adjective describes a "bright, vivid" color?',
              options: ['うすい', 'こい', 'あざやか', 'くらい'],
              correctAnswer: 2,
              explanation:
                  'あざやか (azayaka) means vivid, brilliant, or striking. It describes colors that are bright and eye-catching. Remember: it\'s a な-adjective, so you say "あざやかな色" not "あざやかの色". うすい means light/pale, こい means dark/deep, and くらい means dark/dim.',
            ),
            PracticeItem(
              question: 'How do you say "light blue" in Japanese?',
              options: ['あおい', 'うすいあお', 'こいあお', 'みずいろ'],
              correctAnswer: 3,
              explanation:
                  'While うすいあお (usui ao) technically means "light blue," the most common and natural term is みずいろ (mizuiro - literally "water color"). This is the standard word for sky blue or light blue in Japanese. みずいろ is what you\'d hear in everyday conversation, stores, and descriptions. Both are correct, but みずいろ is more idiomatic!',
            ),
          ],
        ),
        ContentSection(
          id: 'shapes_basic',
          title: 'Basic Shapes - The Building Blocks of Description',
          content:
              '''Shape vocabulary is essential for describing objects, giving directions, and understanding the world around you. Japanese shape names often reveal logical, descriptive origins.

THE FUNDAMENTAL SHAPES:

CIRCLE - 円 (EN) / 丸 (MARU):
Two words, different nuances!

円 (en):
- Mathematical, precise circle
- Used in geometry, technical contexts
- Also means "yen" (currency)!
- 円を描く (en wo egaku - draw a circle)

丸 (maru):
- Everyday, general "round shape"
- More casual, descriptive
- 丸いテーブル (marui tēburu - round table)
- 丸い顔 (marui kao - round face)

As adjective: 丸い (marui) - round
丸い月 (marui tsuki - round moon)

SQUARE - 四角 (SHIKAKU):
Literally "four corners"!

四角い (shikakui) - square (adjective)
四角い箱 (shikakui hako - square box)

正方形 (seihōkei) - perfect square (geometric term)
Used in mathematics, technical contexts

RECTANGLE - 長方形 (CHŌHŌKEI):
Literally "long square shape"!

長方形のテーブル (chōhōkei no tēburu - rectangular table)

Note the logic:
正方形 (seihōkei) = 正 (correct/equal) + 方形 (square shape)
長方形 (chōhōkei) = 長 (long) + 方形 (square shape)

TRIANGLE - 三角 (SANKAKU):
Literally "three corners"!

三角い (sankakui) - triangular (adjective)
三角形 (sankakkei) - triangle (geometric term)

三角のおにぎり (sankaku no onigiri - triangular rice ball)
三角定規 (sankaku jōgi - set square/triangle ruler)

Cultural note: おにぎり (rice balls) are often triangular, making 三角 a familiar shape in daily life!

THE PATTERN:
Notice the counting pattern in shapes:
円 (en) - circle (1 continuous line)
三角 (sankaku) - triangle (3 corners)
四角 (shikaku) - square (4 corners)

This logical system extends to other polygons!

ADVANCED GEOMETRIC SHAPES:

OVAL/ELLIPSE - 楕円 (DAEN):
楕円形 (daenkei) - elliptical shape
楕円のテーブル (daen no tēburu - oval table)

PENTAGON - 五角形 (GOKAKKEI):
五 (5) + 角 (corner) + 形 (shape)

HEXAGON - 六角形 (ROKKAKKEI):
六 (6) + 角 (corner) + 形 (shape)
六角形のボルト (rokkakkei no boruto - hexagonal bolt)

OCTAGON - 八角形 (HAKKAKEI):
八 (8) + 角 (corner) + 形 (shape)
八角形の鏡 (hakkakei no kagami - octagonal mirror)

SPHERE - 球 (KYŪ):
球体 (kyūtai) - spherical object
地球 (chikyū) - Earth (literally "land ball"!)
野球 (yakyū) - baseball (literally "field ball")

CUBE - 立方体 (RIPPŌTAI):
立方体の箱 (rippōtai no hako - cubic box)

CYLINDER - 円柱 (ENCHŪ):
円 (circle) + 柱 (pillar)
円柱形 (enchūkei) - cylindrical shape

CONE - 円錐 (ENSUI):
円 (circle) + 錐 (cone/taper)
円錐形 (ensuikei) - conical shape

PYRAMID - ピラミッド (PIRAMIDDO) / 角錐 (KAKUSUI):
エジプトのピラミッド (Ejiputo no piramiddo - Egyptian pyramid)
四角錐 (shikakusui) - square pyramid (geometric term)

SHAPE CHARACTERISTICS:

ROUND - 丸い (MARUI):
丸い形 (marui katachi - round shape)
丸くする (maruku suru - make round)

SQUARE-SHAPED - 四角い (SHIKAKUI):
四角い部屋 (shikakui heya - square room)

POINTED/SHARP - 尖った (TOGATTA):
尖った先 (togatta saki - pointed tip)
尖った形 (togatta katachi - sharp shape)

FLAT - 平らな (TAIRA NA):
平らな面 (taira na men - flat surface)
Note: な-adjective!

CURVED - 曲がった (MAGATTA):
曲がった線 (magatta sen - curved line)

STRAIGHT - 真っ直ぐな (MASSUGU NA):
真っ直ぐな線 (massugu na sen - straight line)

ANGULAR - 角ばった (KAKUBATTA):
角ばった形 (kakubatta katachi - angular shape)
角ばった顔 (kakubatta kao - angular face)

SYMMETRICAL - 対称的な (TAISHŌTEKI NA):
対称的な形 (taishōteki na katachi - symmetrical shape)

DESCRIBING 3D VS 2D:

FLAT SHAPE (2D) - 平面図形 (HEIMEN ZUKEI):
平面 (heimen) = flat surface
図形 (zukei) = figure/shape

SOLID SHAPE (3D) - 立体図形 (RITTAI ZUKEI):
立体 (rittai) = solid/3D object
図形 (zukei) = figure/shape

SHAPE IN EVERYDAY OBJECTS:

STAR SHAPE - 星形 (HOSHIGATA):
星形のクッキー (hoshigata no kukkī - star-shaped cookie)

HEART SHAPE - ハート型 (HĀTOGATA) / 心臓形 (SHINZŌKEI):
ハート型のチョコレート (hātogata no chokorēto - heart-shaped chocolate)

CRESCENT SHAPE - 三日月形 (MIKADZUKIGATA):
三日月 (mikazuki) = crescent moon
三日月形のパン (mikadzukigata no pan - crescent-shaped bread/croissant)

The word クロワッサン (kurowassan - croissant) exists, but 三日月形のパン shows the descriptive nature of Japanese!

ASKING ABOUT SHAPES:

どんな形ですか (Donna katachi desu ka)
"What shape is it?"

丸いですか、四角いですか
(Marui desu ka, shikakui desu ka)
"Is it round or square?"

これは何の形ですか
(Kore wa nan no katachi desu ka)
"What shape is this?"

SHAPE COMPARISONS:

Aの形 (A no katachi) - shape of A
Aに似た形 (A ni nita katachi) - shape similar to A

円に近い形 (en ni chikai katachi)
"shape close to a circle"

SHAPE TRANSFORMATIONS:

丸くする (maruku suru) - make round
四角くする (shikakuku suru) - make square
三角に切る (sankaku ni kiru) - cut into triangles

形を変える (katachi wo kaeru) - change the shape
形を作る (katachi wo tsukuru) - make/create a shape

PRACTICAL SHAPE PHRASES:

丸い形が好きです
(Marui katachi ga suki desu)
"I like round shapes"

この箱は四角いですね
(Kono hako wa shikakui desu ne)
"This box is square, isn't it"

星形に切ってください
(Hoshigata ni kitte kudasai)
"Please cut it into star shapes"

どんな形にしますか
(Donna katachi ni shimasu ka)
"What shape shall we make it?"

CULTURAL REFERENCES:

In Japanese design and art:
円 (circle) - represents harmony, completeness (Zen circles, 円相)
四角 (square) - represents earth, stability
三角 (triangle) - represents fire, aspiration

Traditional patterns (和文様 - wa moyō) often use geometric shapes:
麻の葉 (asa no ha) - hemp leaf pattern (hexagons)
市松模様 (ichimatsu moyō) - checkered pattern (squares)
青海波 (seigaiha) - wave pattern (overlapping circles)

Understanding shapes helps you appreciate Japanese design and architecture!''',
          vocabulary: [
            'まる (maru) - circle, round (casual)',
            'えん (en) - circle (technical/math)',
            'しかく (shikaku) - square (four corners)',
            'さんかく (sankaku) - triangle (three corners)',
            'だえん (daen) - oval, ellipse',
            'きゅう (kyū) - sphere, ball',
            'かたち (katachi) - shape, form',
            'ずけい (zukei) - figure, diagram',
          ],
          examples: [
            ExampleItem(
                japanese: 'まるいつき',
                romaji: 'marui tsuki',
                english: 'round moon'),
            ExampleItem(
                japanese: 'しかくいはこ',
                romaji: 'shikakui hako',
                english: 'square box'),
            ExampleItem(
                japanese: 'さんかくのおにぎり',
                romaji: 'sankaku no onigiri',
                english: 'triangular rice ball'),
            ExampleItem(
                japanese: 'ちょうほうけいのテーブル',
                romaji: 'chōhōkei no tēburu',
                english: 'rectangular table'),
            ExampleItem(
                japanese: 'ほしがたのクッキー',
                romaji: 'hoshigata no kukkī',
                english: 'star-shaped cookie'),
          ],
          practice: [
            PracticeItem(
              question: 'What does しかく (shikaku) literally mean?',
              options: [
                'Four circles',
                'Four corners',
                'Four sides',
                'Four points'
              ],
              correctAnswer: 1,
              explanation:
                  'しかく (shikaku) literally means "four corners" - combining 四 (shi - four) and 角 (kaku - corner/angle). This logical naming system extends to other shapes: 三角 (sankaku - triangle = three corners), 五角形 (gokakkei - pentagon = five corners), etc. Understanding this pattern helps you remember and even predict shape names in Japanese!',
            ),
            PracticeItem(
              question: 'Which is the casual/everyday word for "round"?',
              options: ['えん', 'まる', 'まるい', 'きゅう'],
              correctAnswer: 2,
              explanation:
                  'まるい (marui) is the adjective meaning "round" used in everyday speech - like "round face" (まるい顔) or "round table" (まるいテーブル). まる (maru) is the noun for round shape/circle. えん (en) is more technical/mathematical and also means "yen" (currency). きゅう (kyū) means sphere/ball. For daily descriptions of round things, まるい is your go-to word!',
            ),
          ],
        ),
      ],
    );
  }

// TOPIC 7: TIME & DATE - Complete Enhancement
  static TopicContent _getTimeDateTopic() {
    return TopicContent(
      id: 'time_date',
      title: 'Time & Date',
      description: 'Master telling time and dates in Japanese',
      color: Colors.indigo,
      icon: Icons.access_time,
      sections: [
        ContentSection(
          id: 'telling_time_basics',
          title: 'Telling Time - The Foundation of Scheduling',
          content:
              '''Time in Japanese follows a logical system that becomes intuitive once you understand the patterns. Unlike English where we say "o'clock" or use 12-hour formats, Japanese uses a straightforward 24-hour system with consistent counters.

THE HOUR SYSTEM - 時 (JI):

Hours are expressed using numbers 1-12 (or 1-24 for 24-hour format) followed by 時 (ji), meaning "hour" or "o'clock."

BASIC HOURS (1-12):
1時 - いちじ (ichiji) - 1 o'clock
2時 - にじ (niji) - 2 o'clock
3時 - さんじ (sanji) - 3 o'clock
4時 - よじ (yoji) - 4 o'clock ⚠️ NOT "しじ"!
5時 - ごじ (goji) - 5 o'clock
6時 - ろくじ (rokuji) - 6 o'clock
7時 - しちじ (shichiji) - 7 o'clock
8時 - はちじ (hachiji) - 8 o'clock
9時 - くじ (kuji) - 9 o'clock ⚠️ NOT "きゅうじ"!
10時 - じゅうじ (jūji) - 10 o'clock
11時 - じゅういちじ (jūichiji) - 11 o'clock
12時 - じゅうにじ (jūniji) - 12 o'clock

PRONUNCIATION IRREGULARITIES:

Notice the special pronunciations:
- 4時 = よじ (yoji), NOT しじ (shiji)
- 9時 = くじ (kuji), NOT きゅうじ (kyūji)

Why? These are the most natural-sounding pronunciations. Japanese phonetics avoids certain harsh combinations. Over time, these became standardized.

24-HOUR FORMAT:
Japanese commonly uses 24-hour time in formal contexts:
13時 - じゅうさんじ (jūsanji) - 13:00 (1 PM)
18時 - じゅうはちじ (jūhachiji) - 18:00 (6 PM)
23時 - にじゅうさんじ (nijūsanji) - 23:00 (11 PM)

THE MINUTE SYSTEM - 分 (FUN/PUN):

Minutes are trickier because the counter 分 changes pronunciation based on the number before it! This is one of the most challenging aspects for learners.

THE PRONUNCIATION PATTERN:

1分 - いっぷん (ippun) ⚠️ Double "p"!
2分 - にふん (nifun)
3分 - さんぷん (sanpun) ⚠️ Changes to "pun"!
4分 - よんぷん (yonpun)
5分 - ごふん (gofun)
6分 - ろっぷん (roppun) ⚠️ Double "p"!
7分 - ななふん (nanafun)
8分 - はっぷん (happun) ⚠️ Double "p"!
9分 - きゅうふん (kyūfun)
10分 - じゅっぷん (juppun) or じっぷん (jippun) ⚠️ Double "p"!

15分 - じゅうごふん (jūgofun)
20分 - にじゅっぷん (nijuppun) ⚠️
30分 - さんじゅっぷん (sanjuppun) ⚠️
40分 - よんじゅっぷん (yonjuppun) ⚠️
50分 - ごじゅっぷん (gojuppun) ⚠️

THE EUPHONIC CHANGES - UNDERSTANDING THE PATTERN:

Why do some minutes use "pun" and others use "fun"? It's about smooth pronunciation:

FUN (ふん) is used after:
- 2, 5, 7, 9 - sounds ending in open vowels
- にふん, ごふん, ななふん, きゅうふん

PUN (ぷん) is used after:
- 3, 4 - because it sounds smoother
- さんぷん, よんぷん

DOUBLE P + PUN (っぷん) is used after:
- 1, 6, 8, 10 - this creates a pause before the sound
- いっぷん, ろっぷん, はっぷん, じゅっぷん

This double consonant (促音 - sokuon) makes pronunciation more rhythmic!

MNEMONIC DEVICE:

Think of it this way:
- If the number ends in a short/clipped sound → double p
- If the number is 3 or 4 → p
- Everything else → f

HALF PAST - 半 (HAN):

半 (han) means "half" and is used for 30 minutes:

3:30 - さんじはん (sanji han) - 3 o'clock half = 3:30
7:30 - しちじはん (shichiji han) - 7 o'clock half = 7:30

You can also say:
3:30 - さんじさんじゅっぷん (sanji sanjuppun) - 3 o'clock 30 minutes

Both are correct, but はん (han) is more common and natural.

COMPLETE TIME EXPRESSIONS:

PATTERN: [Hour]時[Minute]分
Example: 3:15 → さんじじゅうごふん (sanji jūgofun)

Let's practice some common times:

1:05 - いちじごふん (ichiji gofun)
2:10 - にじじゅっぷん (niji juppun)
3:15 - さんじじゅうごふん (sanji jūgofun)
4:20 - よじにじゅっぷん (yoji nijuppun)
5:25 - ごじにじゅうごふん (goji nijūgofun)
6:30 - ろくじはん (rokuji han)
7:35 - しちじさんじゅうごふん (shichiji sanjūgofun)
8:40 - はちじよんじゅっぷん (hachiji yonjuppun)
9:45 - くじよんじゅうごふん (kuji yonjūgofun)
10:50 - じゅうじごじゅっぷん (jūji gojuppun)
11:55 - じゅういちじごじゅうごふん (jūichiji gojūgofun)
12:00 - じゅうにじ (jūniji) - No minutes needed!

ASKING ABOUT TIME:

いまなんじですか (Ima nanji desu ka)
"What time is it now?"

Breaking it down:
いま (ima) = now
なんじ (nanji) = what time (なん = what, じ = hour)
ですか (desu ka) = is it? (polite question)

Response: いま[time]です
Example: いまさんじじゅうごふんです
(Ima sanji jūgofun desu - It's 3:15 now)

ASKING ABOUT SCHEDULED TIME:

なんじにはじまりますか (Nanji ni hajimarimasu ka)
"What time does it start?"

なんじにおわりますか (Nanji ni owarimasu ka)
"What time does it end?"

The particle に (ni) marks the specific time!

Response pattern:
[time]にはじまります ([time] ni hajimarimasu)
"It starts at [time]"

Example:
くじにはじまります (Kuji ni hajimarimasu)
"It starts at 9 o'clock"

EXPRESSING DURATION:

For "how long," use 時間 (jikan) meaning "hour(s)" or 分間 (funkan) meaning "minute(s)":

1時間 - いちじかん (ichi-jikan) - 1 hour
2時間 - にじかん (ni-jikan) - 2 hours
30分間 - さんじゅっぷんかん (sanjuppunkan) - 30 minutes

Example:
にじかんべんきょうします (Ni-jikan benkyō shimasu)
"I study for 2 hours"

SPECIAL TIME VOCABULARY:

ちょうど (chōdo) - exactly
Example: ちょうどさんじです (Chōdo sanji desu - It's exactly 3 o'clock)

ごろ (goro) - about/around
Example: さんじごろ (sanji goro - around 3 o'clock)

すぎ (sugi) - past
Example: さんじごふんすぎ (sanji gofun sugi - 5 past 3)

まえ (mae) - before/to
Example: さんじごふんまえ (sanji gofun mae - 5 to 3 / 2:55)

CULTURAL CONTEXT - PUNCTUALITY:

Japan is famous for punctuality! Understanding time expressions is crucial because:

1. TRAINS: Run on precise schedules to the minute
Example: 8:47発 (hachi-ji yonjū-nana-fun hatsu - Departing at 8:47)

2. MEETINGS: Start exactly on time
Being even 5 minutes late requires apology

3. BUSINESS: Time is respected as a valuable resource
「時は金なり」(toki wa kane nari - time is money)

4. APPOINTMENTS: Specify exact times
Never say "around 3" for formal meetings - say exactly 3:00 or 3:15

COMMON TIME EXPRESSIONS IN DAILY LIFE:

ASKING FOR THE TIME (CASUAL):
なんじ? (Nanji?) - What time?

ASKING FOR THE TIME (POLITE):
すみません、いまなんじですか (Sumimasen, ima nanji desu ka)
"Excuse me, what time is it now?"

TELLING SOMEONE THE TIME:
いまさんじです (Ima sanji desu - It's 3 o'clock now)

SAYING WHEN YOU'LL DO SOMETHING:
よじにいきます (Yoji ni ikimasu - I'll go at 4 o'clock)
ごじにかえります (Goji ni kaerimasu - I'll return at 5 o'clock)

PRACTICE SCENARIOS:

SCENARIO 1 - At the station:
A: すみません、つぎのでんしゃはなんじですか
   (Sumimasen, tsugi no densha wa nanji desu ka)
   "Excuse me, what time is the next train?"

B: くじにじゅっぷんです
   (Kuji nijuppun desu)
   "9:20"

SCENARIO 2 - Making plans with friends:
A: えいがはなんじにはじまりますか
   (Eiga wa nanji ni hajimarimasu ka)
   "What time does the movie start?"

B: ごじじゅうごふんにはじまります
   (Goji jūgofun ni hajimarimasu)
   "It starts at 5:15"

A: じゃ、ごじにえきであいましょう
   (Ja, goji ni eki de aimashō)
   "Then let's meet at the station at 5 o'clock"

SCENARIO 3 - At work:
A: かいぎはなんじからですか
   (Kaigi wa nanji kara desu ka)
   "What time is the meeting from?"

B: じゅうじからじゅういちじまでです
   (Jūji kara jūichiji made desu)
   "From 10 o'clock to 11 o'clock"

COMMON MISTAKES TO AVOID:

❌ しじ (shiji) for 4 o'clock
✓ よじ (yoji)

❌ きゅうじ (kyūji) for 9 o'clock
✓ くじ (kuji)

❌ Forgetting double consonants: いちふん
✓ いっぷん (ippun)

❌ Using wrong particle: さんじ**を**いきます
✓ さんじ**に**いきます (Use に for time!)

❌ Saying exact minute for :30: さんじゅっぷん
✓ はん (han) is more natural!

MEMORY TECHNIQUES:

1. HOUR PRACTICE: Count hours like a clock, saying each time out loud
2. MINUTE DRILL: Practice the euphonic changes pattern repeatedly
3. DAILY ROUTINE: Describe your schedule using Japanese time
4. ALARM PRACTICE: Set alarms with Japanese time expressions
5. TIME CHECKING: Every time you check the clock, say the time in Japanese

ADVANCED TIP - RELATIVE TIME EXPRESSIONS:

そろそろ (sorosoro) - soon, it's about time
もうすぐ (mōsugu) - very soon, before long

Example:
そろそろさんじです (Sorosoro sanji desu)
"It's about 3 o'clock now"

もうすぐかいぎがはじまります
(Mōsugu kaigi ga hajimarimasu)
"The meeting will start very soon"

THE BOTTOM LINE:

Mastering time expressions requires:
1. Memorizing the hour system (straightforward)
2. Learning the minute euphonic changes (practice needed)
3. Understanding particles (に for specific time)
4. Cultural context (punctuality matters!)

Practice daily by saying times you see throughout your day, and within weeks, telling time in Japanese will become automatic!''',
          vocabulary: [
            'じかん (jikan) - time, hours',
            'じ (ji) - o\'clock, hour marker',
            'ふん/ぷん (fun/pun) - minute marker',
            'はん (han) - half, 30 minutes',
            'ごろ (goro) - about, around (time)',
            'すぎ (sugi) - past (time)',
            'まえ (mae) - before, to (time)',
            'ちょうど (chōdo) - exactly',
          ],
          examples: [
            ExampleItem(
                japanese: 'いまなんじですか',
                romaji: 'Ima nanji desu ka',
                english: 'What time is it now?'),
            ExampleItem(
                japanese: 'さんじはんです',
                romaji: 'Sanji han desu',
                english: 'It\'s 3:30'),
            ExampleItem(
                japanese: 'くじにがっこうにいきます',
                romaji: 'Kuji ni gakkō ni ikimasu',
                english: 'I go to school at 9 o\'clock'),
            ExampleItem(
                japanese: 'じゅうじごじゅっぷんにおわります',
                romaji: 'Jūji gojuppun ni owarimasu',
                english: 'It ends at 10:50'),
            ExampleItem(
                japanese: 'にじかんべんきょうしました',
                romaji: 'Ni-jikan benkyō shimashita',
                english: 'I studied for 2 hours'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "4 o\'clock" in Japanese?',
              options: ['しじ', 'よじ', 'よんじ', 'しちじ'],
              correctAnswer: 1,
              explanation:
                  'よじ (yoji) is the correct pronunciation for 4 o\'clock! NOT しじ (shiji), which would sound like death (死). This is one of the two irregular hour pronunciations you must memorize. The other is 9 o\'clock = くじ (kuji), not きゅうじ.',
            ),
            PracticeItem(
              question: 'Which is the correct pronunciation for "1 minute"?',
              options: ['いちふん', 'いっぷん', 'いちぷん', 'いっふん'],
              correctAnswer: 1,
              explanation:
                  'いっぷん (ippun) is correct! Notice the double consonant (っ) before ぷん. This is one of the euphonic changes in Japanese minute counting. The pattern: 1, 6, 8, 10 minutes all use double consonants (いっぷん, ろっぷん, はっぷん, じゅっぷん). This little っ creates a brief pause that makes pronunciation more rhythmic and natural!',
            ),
            PracticeItem(
              question: 'How do you say "3:30" naturally in Japanese?',
              options: [
                'さんじさんじゅっぷん',
                'さんじはん',
                'Both are correct',
                'さんじさんじゅうふん'
              ],
              correctAnswer: 2,
              explanation:
                  'Both are technically correct! さんじはん (sanji han) uses 半 meaning "half" and is more natural and common in conversation - like saying "half past three" in English. さんじさんじゅっぷん (sanji sanjuppun) is also correct, meaning "3 o\'clock 30 minutes," but it\'s longer and less commonly used. For :30, はん (han) is definitely preferred by native speakers!',
            ),
          ],
        ),
        ContentSection(
          id: 'days_of_week',
          title: 'Days of the Week - The Celestial Calendar',
          content:
              '''The Japanese days of the week follow an ancient East Asian tradition based on celestial bodies and elements. Understanding their origins makes them much easier to remember!

THE SEVEN-DAY SYSTEM - 曜日 (YŌBI):

Each day ends with 曜日 (yōbi), which literally means "day of the week." The first character represents the celestial body or element:

日曜日 - にちようび (nichiyōbi) - SUNDAY
Literal: 日 (sun) + 曜日 (day of week) = "Sun Day"
The character 日 means both "sun" and "day"

月曜日 - げつようび (getsuyōbi) - MONDAY
Literal: 月 (moon) + 曜日 = "Moon Day"
The character 月 means both "moon" and "month"

火曜日 - かようび (kayōbi) - TUESDAY
Literal: 火 (fire) + 曜日 = "Fire Day"
The element of fire - representing Mars in astronomy

水曜日 - すいようび (suiyōbi) - WEDNESDAY
Literal: 水 (water) + 曜日 = "Water Day"
The element of water - representing Mercury

木曜日 - もくようび (mokuyōbi) - THURSDAY
Literal: 木 (wood/tree) + 曜日 = "Wood Day"
The element of wood - representing Jupiter

金曜日 - きんようび (kin'yōbi) - FRIDAY
Literal: 金 (gold/metal) + 曜日 = "Metal Day"
The element of metal - representing Venus

土曜日 - どようび (doyōbi) - SATURDAY
Literal: 土 (earth/soil) + 曜日 = "Earth Day"
The element of earth - representing Saturn

THE FIVE ELEMENT SYSTEM (五行 - GOGYŌ):

The days Tuesday through Saturday follow the Chinese five-element philosophy:
- 火 (Fire)
- 水 (Water)
- 木 (Wood)
- 金 (Metal)
- 土 (Earth)

This system dates back thousands of years and is shared across East Asian cultures!

PRONUNCIATION PATTERNS:

Notice the patterns:
- Days ending in long vowels: にちよう-, げつよう-, かよう-
- Days with compound consonants: すいよう-, もくよう-, きんよう-, どよう-

The よう (yō) part is consistent across all days, making them easy to recognize!

MEMORY TECHNIQUES:

METHOD 1 - THE CELESTIAL MNEMONIC:
Sunday: Sun shines (日 - sun)
Monday: Moon comes out (月 - moon)
Tuesday: Fire burns (火 - fire)
Wednesday: Water flows (水 - water)
Thursday: Wood grows (木 - tree)
Friday: Gold/Metal shines (金 - gold)
Saturday: Earth rests (土 - soil)

METHOD 2 - THE KANJI VISUALIZATION:
Learn the kanji characters as they're simple and pictographic:
日 - looks like a sun
月 - looks like a crescent moon
火 - flames rising
水 - water flowing
木 - a tree
金 - gold/metal treasures
土 - earth with a plant growing

METHOD 3 - THE RHYTHM METHOD:
Practice saying them rhythmically as a chant:
"にち-げつ-か-すい-もく-きん-ど"
Say it like a song daily until automatic!

ASKING ABOUT DAYS:

きょうはなんようびですか (Kyō wa nan'yōbi desu ka)
"What day of the week is it today?"

Breaking it down:
きょう (kyō) = today
は (wa) = topic marker
なんようび (nan'yōbi) = what day (なん = what, ようび = day of week)
ですか (desu ka) = is it?

RESPONSE PATTERN:
きょうは[day]です
Example: きょうはげつようびです (Kyō wa getsuyōbi desu - Today is Monday)

OTHER TIME REFERENCE QUESTIONS:

あしたはなんようびですか (Ashita wa nan'yōbi desu ka)
"What day is tomorrow?"

きのうはなんようびでしたか (Kinō wa nan'yōbi deshita ka)
"What day was yesterday?"

TIME REFERENCES WITH DAYS:

きょう (kyō) - today
あした (ashita) - tomorrow
あさって (asatte) - day after tomorrow
きのう (kinō) - yesterday
おととい (ototoi) - day before yesterday
まいにち (mainichi) - every day

SPECIFYING ACTIVITIES BY DAY:

PATTERN: [Day]に[Verb]
The particle に (ni) marks the specific day!

Examples:

げつようびにがっこうにいきます
(Getsuyōbi ni gakkō ni ikimasu)
"I go to school on Monday"

きんようびにえいがをみます
(Kin'yōbi ni eiga wo mimasu)
"I watch a movie on Friday"

どようびにかいものをします
(Doyōbi ni kaimono wo shimasu)
"I shop on Saturday"

にちようびにやすみます
(Nichiyōbi ni yasumimasu)
"I rest on Sunday"

DESCRIBING YOUR WEEKLY SCHEDULE:

げつようびからきんようびまでしごとです
(Getsuyōbi kara kin'yōbi made shigoto desu)
"I work from Monday to Friday"

どようびとにちようびはやすみです
(Doyōbi to nichiyōbi wa yasumi desu)
"Saturday and Sunday are days off"

THE WEEKEND - 週末 (SHŪMATSU):

しゅうまつ (shūmatsu) means "weekend" - combining 週 (week) + 末 (end)

しゅうまつになにをしますか
(Shūmatsu ni nani wo shimasu ka)
"What do you do on the weekend?"

しゅうまつはともだちとあそびます
(Shūmatsu wa tomodachi to asobimasu)
"I hang out with friends on the weekend"

WEEKDAY - 平日 (HEIJITSU):

へいじつ (heijitsu) means "weekday" - literally "flat/ordinary day"

へいじつははたらきます
(Heijitsu wa hatarakimasu)
"I work on weekdays"

JAPANESE WORK/SCHOOL WEEK:

Understanding the Japanese week structure:

MONDAY-FRIDAY (げつようび～きんようび):
- Standard work week (仕事 - shigoto)
- School days (学校 - gakkō)
- Most businesses open
- Rush hour on trains!

SATURDAY (どようび):
- Half-day for some companies
- Schools may have activities
- Popular shopping day
- "Premium Friday" initiative (leave work early on last Friday of month)

SUNDAY (にちようび):
- Traditional day off
- Family time (家族サービス - kazoku sābisu)
- Many shops/restaurants open (unlike some Western countries)
- Some traditional establishments closed

CULTURAL CONTEXT:

週休二日制 (shūkyū futsuka-sei) - "two-day weekend system"
This became standard in Japan only in the 1990s! Before that, many worked 6-day weeks.

土曜日 used to be 半ドン (han-don) - half-day work on Saturday
Now most companies give full weekends off.

EXPRESSING FREQUENCY WITH DAYS:

まい~ (mai-) prefix means "every":

まいにち (mainichi) - every day
まいしゅう (maishū) - every week
まいつき (maitsuki) - every month
まいとし (maitoshi) - every year

Examples:

まいにちにほんごをべんきょうします
(Mainichi nihongo wo benkyō shimasu)
"I study Japanese every day"

まいしゅうげつようびにかいぎがあります
(Maishū getsuyōbi ni kaigi ga arimasu)
"There's a meeting every Monday"

DAYS + SPECIFIC TIMES:

You can combine days with times:

げつようびのあさ (getsuyōbi no asa) - Monday morning
すいようびのよる (suiyōbi no yoru) - Wednesday night
きんようびのごご (kin'yōbi no gogo) - Friday afternoon

Example:
きんようびのよるにえいがをみます
(Kin'yōbi no yoru ni eiga wo mimasu)
"I watch a movie on Friday night"

PRACTICE CONVERSATIONS:

CONVERSATION 1 - Making plans:
A: しゅうまつはひまですか
   (Shūmatsu wa hima desu ka)
   "Are you free this weekend?"

B: はい、ひまです
   (Hai, hima desu)
   "Yes, I'm free"

A: どようびにいっしょにえいがをみませんか
   (Doyōbi ni issho ni eiga wo mimasen ka)
   "Shall we watch a movie together on Saturday?"

B: いいですね。なんじにあいましょうか
   (Ii desu ne. Nanji ni aimashō ka)
   "Sounds good! What time shall we meet?"

CONVERSATION 2 - Asking about schedule:
A: なんようびがべんりですか
   (Nan'yōbi ga benri desu ka)
   "What day is convenient for you?"

B: すいようびかもくようびがいいです
   (Suiyōbi ka mokuyōbi ga ii desu)
   "Wednesday or Thursday is good"

A: じゃ、すいようびにしましょう
   (Ja, suiyōbi ni shimashō)
   "Then let's make it Wednesday"

CONVERSATION 3 - Describing routine:
A: まいにちなにをしますか
   (Mainichi nani wo shimasu ka)
   "What do you do every day?"

B: げつようびからきんようびまでがっこうにいきます。
   どようびはアルバイトをします。
   にちようびはやすみます。
   (Getsuyōbi kara kin'yōbi made gakkō ni ikimasu. 
   Doyōbi wa arubaito wo shimasu. 
   Nichiyōbi wa yasumimasu.)
   "I go to school Monday through Friday. 
   I work part-time on Saturday. 
   I rest on Sunday."

COMMON MISTAKES:

❌ Forgetting よう in the middle: げつび (getsu-bi)
✓ げつようび (getsuyōbi) - always include ようび!

❌ Wrong pronunciation: げつよび (getsuyobi - short yo)
✓ げつようび (getsuyōbi - long yō)

❌ Using wrong particle: げつようび**を**いきます
✓ げつようび**に**いきます (Use に for specific day!)

❌ Mixing up か (ka - fire/Tuesday) and すい (sui - water/Wednesday)
✓ Remember: か=火=Fire comes before すい=水=Water

ABBREVIATIONS (CASUAL/WRITTEN):

In casual writing or calendars, days are abbreviated to just the element:

日 (nichi) - Sun
月 (getsu) - Mon
火 (ka) - Tue
水 (sui) - Wed
木 (moku) - Thu
金 (kin) - Fri
土 (do) - Sat

You'll see these on calendars, schedules, and train timetables!

SPECIAL DAYS VOCABULARY:

しゅくじつ (shukujitsu) - national holiday
きゅうじつ (kyūjitsu) - day off, holiday
へいじつ (heijitsu) - weekday
しゅうまつ (shūmatsu) - weekend

Example:
あしたはしゅくじつです
(Ashita wa shukujitsu desu)
"Tomorrow is a national holiday"

JAPANESE CALENDAR SYSTEM:

Japan uses both:
1. Gregorian calendar (西暦 - seireki) - international standard
2. Japanese era system (年号 - nengō) - based on emperor's reign

For days of the week, the system is universal!

THE BOTTOM LINE:

Learning days of the week:
1. Memorize the celestial/element pattern (Sun, Moon, Fire, Water, Wood, Metal, Earth)
2. Practice the rhythm: にち-げつ-か-すい-もく-きん-ど
3. Learn the kanji characters (they're logical!)
4. Use に particle when specifying which day
5. Practice describing your weekly routine

Within a week of daily practice, these will become automatic. The logical pattern makes Japanese days of the week actually EASIER than English once you understand the system!''',
          vocabulary: [
            'ようび (yōbi) - day of the week',
            'にちようび (nichiyōbi) - Sunday',
            'げつようび (getsuyōbi) - Monday',
            'かようび (kayōbi) - Tuesday',
            'すいようび (suiyōbi) - Wednesday',
            'もくようび (mokuyōbi) - Thursday',
            'きんようび (kin\'yōbi) - Friday',
            'どようび (doyōbi) - Saturday',
            'しゅうまつ (shūmatsu) - weekend',
            'へいじつ (heijitsu) - weekday',
            'きょう (kyō) - today',
            'あした (ashita) - tomorrow',
            'きのう (kinō) - yesterday',
          ],
          examples: [
            ExampleItem(
                japanese: 'きょうはなんようびですか',
                romaji: 'Kyō wa nan\'yōbi desu ka',
                english: 'What day of the week is it today?'),
            ExampleItem(
                japanese: 'きょうはげつようびです',
                romaji: 'Kyō wa getsuyōbi desu',
                english: 'Today is Monday'),
            ExampleItem(
                japanese: 'きんようびにえいがをみます',
                romaji: 'Kin\'yōbi ni eiga wo mimasu',
                english: 'I watch a movie on Friday'),
            ExampleItem(
                japanese: 'しゅうまつになにをしますか',
                romaji: 'Shūmatsu ni nani wo shimasu ka',
                english: 'What do you do on the weekend?'),
            ExampleItem(
                japanese: 'まいにちにほんごをべんきょうします',
                romaji: 'Mainichi nihongo wo benkyō shimasu',
                english: 'I study Japanese every day'),
          ],
          practice: [
            PracticeItem(
              question: 'Which day is 水曜日 (suiyōbi)?',
              options: ['Monday', 'Tuesday', 'Wednesday', 'Thursday'],
              correctAnswer: 2,
              explanation:
                  '水曜日 (suiyōbi) is Wednesday! The character 水 means "water," following the five-element system. The days Tuesday through Saturday follow the pattern: Fire (火), Water (水), Wood (木), Metal (金), Earth (土). Remember: すい (sui) = 水 = water = Wednesday!',
            ),
            PracticeItem(
              question:
                  'What particle is used with days of the week to indicate when something happens?',
              options: ['を', 'が', 'に', 'で'],
              correctAnswer: 2,
              explanation:
                  'に (ni) is the correct particle! When specifying a particular day for an action, use に. Example: げつようびにがっこうにいきます (I go to school on Monday). Think of に as pinpointing a specific time or day. This is different from で which marks location of action.',
            ),
            PracticeItem(
              question: 'How do you say "weekend" in Japanese?',
              options: ['しゅうまつ', 'へいじつ', 'まいにち', 'しゅくじつ'],
              correctAnswer: 0,
              explanation:
                  'しゅうまつ (shūmatsu) means "weekend"! It combines 週 (shū - week) + 末 (matsu - end) = "week\'s end." へいじつ (heijitsu) means "weekday," まいにち (mainichi) means "every day," and しゅくじつ (shukujitsu) means "national holiday." Weekend is a crucial word for making social plans!',
            ),
          ],
        ),
        ContentSection(
          id: 'months_dates',
          title: 'Months and Dates - The Calendar System',
          content:
              '''Japanese months and dates follow a beautifully simple system: months are just numbers, and dates use special readings. Once you understand the patterns, you can express any date!

THE MONTH SYSTEM - 月 (GATSU):

Japanese months are incredibly straightforward - just add 月 (gatsu) to the number!

THE TWELVE MONTHS:

1月 - いちがつ (ichigatsu) - January (literally "month 1")
2月 - にがつ (nigatsu) - February (literally "month 2")
3月 - さんがつ (sangatsu) - March (literally "month 3")
4月 - しがつ (shigatsu) - April ⚠️ Uses し not よん!
5月 - ごがつ (gogatsu) - May (literally "month 5")
6月 - ろくがつ (rokugatsu) - June (literally "month 6")
7月 - しちがつ (shichigatsu) - July ⚠️ Uses しち!
8月 - はちがつ (hachigatsu) - August (literally "month 8")
9月 - くがつ (kugatsu) - September ⚠️ Uses く not きゅう!
10月 - じゅうがつ (jūgatsu) - October (literally "month 10")
11月 - じゅういちがつ (jūichigatsu) - November (literally "month 11")
12月 - じゅうにがつ (jūnigatsu) - December (literally "month 12")

MONTH PRONUNCIATION RULES:

Notice the pattern:
- 4月 = しがつ (shigatsu) - NOT よんがつ
- 7月 = しちがつ (shichigatsu) - NOT なながつ
- 9月 = くがつ (kugatsu) - NOT きゅうがつ

These use the alternative number readings for smoother pronunciation!

ASKING ABOUT MONTHS:

なんがつですか (Nangatsu desu ka)
"What month is it?"

Response: [number]がつです
Example: さんがつです (Sangatsu desu - It's March)

いまなんがつですか (Ima nangatsu desu ka)
"What month is it now?"

THE DATE SYSTEM - 日 (NICHI):

Here's where it gets interesting! Dates have IRREGULAR readings for days 1-10, then become more regular after that.

THE FIRST TEN DAYS (IRREGULAR):

1日 - ついたち (tsuitachi) - 1st ⚠️ Completely irregular!
2日 - ふつか (futsuka) - 2nd
3日 - みっか (mikka) - 3rd
4日 - よっか (yokka) - 4th
5日 - いつか (itsuka) - 5th
6日 - むいか (muika) - 6th
7日 - なのか (nanoka) - 7th
8日 - ようか (yōka) - 8th
9日 - ここのか (kokonoka) - 9th
10日 - とおか (tōka) - 10th

MEMORY TECHNIQUE FOR 1-10:

These come from ancient Japanese counting (native Japanese numbers):
ひと-つ (one thing) → ついたち (1st day)
ふた-つ (two things) → ふつか (2nd day)
みっ-つ (three things) → みっか (3rd day)
よっ-つ (four things) → よっか (4th day)
いつ-つ (five things) → いつか (5th day)

See the pattern? They're related to the native counter つ!

DAYS 11-31 (MORE REGULAR):

11日 - じゅういちにち (jūichinichi) - 11th
12日 - じゅうににち (jūninichi) - 12th
13日 - じゅうさんにち (jūsannichi) - 13th
14日 - じゅうよっか (jūyokka) - 14th ⚠️ Exception!
15日 - じゅうごにち (jūgonichi) - 15th
16日 - じゅうろくにち (jūrokunichi) - 16th
17日 - じゅうしちにち (jūshichinichi) - 17th
18日 - じゅうはちにち (jūhachinichi) - 18th
19日 - じゅうくにち (jūkunichi) - 19th
20日 - はつか (hatsuka) - 20th ⚠️ Irregular!
21日 - にじゅういちにち (nijūichinichi) - 21st
24日 - にじゅうよっか (nijūyokka) - 24th ⚠️ Exception!
25日 - にじゅうごにち (nijūgonichi) - 25th
30日 - さんじゅうにち (sanjūnichi) - 30th
31日 - さんじゅういちにち (sanjūichinichi) - 31st

KEY EXCEPTIONS TO MEMORIZE:

1日 - ついたち (tsuitachi) - NOT いちにち!
14日 - じゅうよっか (jūyokka) - NOT じゅうよにち!
20日 - はつか (hatsuka) - NOT にじゅうにち!
24日 - にじゅうよっか (nijūyokka) - NOT にじゅうよにち!

For days ending in 4 (14th, 24th), use よっか pattern!

COMPLETE DATE EXPRESSIONS:

PATTERN: [Year]年[Month]月[Day]日

Example: 2024年3月15日
にせんにじゅうよねん さんがつ じゅうごにち
(Nisen nijū yo-nen sangatsu jūgonichi)
"March 15, 2024"

ASKING ABOUT DATES:

きょうはなんにちですか (Kyō wa nannichi desu ka)
"What day of the month is it today?"

Response: きょうは[date]です
Example: きょうはじゅうごにちです (Kyō wa jūgonichi desu - Today is the 15th)

たんじょうびはいつですか (Tanjōbi wa itsu desu ka)
"When is your birthday?"

Response: [month]月[day]日です
Example: さんがつじゅうごにちです (Sangatsu jūgonichi desu - March 15th)

THE YEAR SYSTEM - 年 (NEN):

Years are read as individual numbers followed by ねん (nen):

2024年 - にせんにじゅうよねん (nisen nijū yo-nen)
Break it down: 2000 (にせん) + 20 (にじゅう) + 4 (よ) + 年 (nen)

1995年 - せんきゅうひゃくきゅうじゅうごねん
(sen kyū-hyaku kyūjū go-nen)

JAPANESE ERA SYSTEM (年号 - NENGŌ):

Japan also uses an era system based on the emperor's reign:

令和 (Reiwa) - Current era (2019-present)
平成 (Heisei) - Previous era (1989-2019)
昭和 (Shōwa) - Era before (1926-1989)

Example: 令和6年 (Reiwa roku-nen) = 2024

This system is used in official documents, but international dates (西暦 - seireki) are also common!

COMPLETE DATE FORMAT:

FORMAL WRITTEN DATE:
2024年3月15日
にせんにじゅうよねん さんがつ じゅうごにち

CASUAL SPOKEN:
3月15日 (さんがつじゅうごにち)
Often just say month and day in conversation

SEASON REFERENCES:

Understanding months helps with seasons (季節 - kisetsu):

春 (はる - haru) - Spring: 3月、4月、5月
夏 (なつ - natsu) - Summer: 6月、7月、8月
秋 (あき - aki) - Fall: 9月、10月、11月
冬 (ふゆ - fuyu) - Winter: 12月、1月、2月

Example:
はるがすきです。さんがつからごがつまでです。
(Haru ga suki desu. Sangatsu kara gogatsu made desu.)
"I like spring. It's from March to May."

TIME EXPRESSIONS WITH DATES:

ASKING WHEN:
いつですか (Itsu desu ka) - "When is it?"

RESPONSES:
せんげつ (sengetsu) - last month
こんげつ (kongetsu) - this month
らいげつ (raigetsu) - next month

きょねん (kyonen) - last year
ことし (kotoshi) - this year
らいねん (rainen) - next year

Examples:

たんじょうびはらいげつです
(Tanjōbi wa raigetsu desu)
"My birthday is next month"

しけんはさんがつです
(Shiken wa sangatsu desu)
"The exam is in March"

COMBINING DATES WITH DAYS:

You can specify both the date AND day of the week:

3月15日（金曜日）
さんがつじゅうごにち（きんようび）
"March 15th (Friday)"

The day in parentheses is common in written schedules!

PRACTICE CONVERSATIONS:

CONVERSATION 1 - Birthday:
A: たんじょうびはいつですか
   (Tanjōbi wa itsu desu ka)
   "When is your birthday?"

B: しがつとおかです
   (Shigatsu tōka desu)
   "April 10th"

A: わたしもしがつです！しがつみっかです
   (Watashi mo shigatsu desu! Shigatsu mikka desu)
   "Mine is also in April! It's April 3rd"

CONVERSATION 2 - Making appointment:
A: つぎのかいぎはいつですか
   (Tsugi no kaigi wa itsu desu ka)
   "When is the next meeting?"

B: さんがつじゅうごにちのごご2じです
   (Sangatsu jūgonichi no gogo ni-ji desu)
   "March 15th at 2 PM"

A: わかりました
   (Wakarimashita)
   "Understood"

CONVERSATION 3 - Planning trip:
A: りょこうはいつからいつまでですか
   (Ryokō wa itsu kara itsu made desu ka)
   "When is the trip from and until?"

B: はちがつついたちからはちがつとおかまでです
   (Hachigatsu tsuitachi kara hachigatsu tōka made desu)
   "From August 1st to August 10th"

IMPORTANT DATES IN JAPAN:

1月1日 (いちがつついたち) - お正月 (Oshōgatsu) - New Year's Day
2月14日 (にがつじゅうよっか) - バレンタインデー (Valentine's Day)
3月3日 (さんがつみっか) - ひなまつり (Hinamatsuri) - Girls' Day
5月5日 (ごがついつか) - こどもの日 (Kodomo no Hi) - Children's Day
7月7日 (しちがつなのか) - たなばた (Tanabata) - Star Festival
12月25日 (じゅうにがつにじゅうごにち) - クリスマス (Christmas)
12月31日 (じゅうにがつさんじゅういちにち) - 大晦日 (Ōmisoka) - New Year's Eve

COMMON MISTAKES:

❌ いちにち for 1st of month
✓ ついたち (tsuitachi) - completely irregular!

❌ にじゅうにち for 20th
✓ はつか (hatsuka) - irregular exception!

❌ よんがつ for April
✓ しがつ (shigatsu) - use し not よん!

❌ きゅうがつ for September
✓ くがつ (kugatsu) - use く not きゅう!

❌ Forgetting particle with dates: さんがつ**を**いきます
✓ さんがつ**に**いきます (Use に!)

WRITING DATES:

JAPANESE FORMAT: Year/Month/Day
2024年3月15日 (2024/03/15)

WESTERN FORMAT: Month/Day/Year
March 15, 2024 (03/15/2024)

Japan uses Year/Month/Day format, which is actually more logical (largest to smallest unit)!

MEMORY TECHNIQUES:

1. FLASHCARD DRILL: Create cards with dates 1-31, practice daily
2. BIRTHDAY PRACTICE: Say everyone's birthday you know in Japanese
3. CALENDAR READING: Look at Japanese calendars, read dates out loud
4. HISTORICAL DATES: Practice saying important dates in your life
5. DAILY HABIT: Say today's date in Japanese every morning

ADVANCED DATE EXPRESSIONS:

まいつき (maitsuki) - every month
まいとし (maitoshi) - every year
まいしゅう (maishū) - every week

Example:
まいつきついたちにレポートをだします
(Maitsuki tsuitachi ni repōto wo dashimasu)
"I submit a report on the 1st of every month"

DURATION WITH DATES:

~から (kara) - from
~まで (made) - until
~ぐらい (gurai) - about

Example:
さんがつからごがつぐらいまではるです
(Sangatsu kara gogatsu gurai made haru desu)
"Spring is from about March to May"

THE BOTTOM LINE:

Mastering dates requires:
1. Memorizing months 1-12 (easy - just number + がつ!)
2. Learning irregular dates 1-10 (especially ついたち and はつか)
3. Understanding the pattern for 11-31 (mostly regular with にち)
4. Remembering exceptions (14th and 24th use よっか)
5. Practicing with real dates (birthdays, appointments, holidays)

With daily practice, reading and saying dates becomes automatic within 2-3 weeks!''',
          vocabulary: [
            'がつ (gatsu) - month counter',
            'にち (nichi) - day/date counter',
            'ねん (nen) - year counter',
            'ついたち (tsuitachi) - 1st day of month',
            'はつか (hatsuka) - 20th day of month',
            'たんじょうび (tanjōbi) - birthday',
            'せんげつ (sengetsu) - last month',
            'こんげつ (kongetsu) - this month',
            'らいげつ (raigetsu) - next month',
            'きょねん (kyonen) - last year',
            'ことし (kotoshi) - this year',
            'らいねん (rainen) - next year',
            'いつ (itsu) - when',
          ],
          examples: [
            ExampleItem(
                japanese: 'きょうはなんがつなんにちですか',
                romaji: 'Kyō wa nangatsu nannichi desu ka',
                english: 'What is the date today?'),
            ExampleItem(
                japanese: 'きょうはさんがつじゅうごにちです',
                romaji: 'Kyō wa sangatsu jūgonichi desu',
                english: 'Today is March 15th'),
            ExampleItem(
                japanese: 'たんじょうびはしがつとおかです',
                romaji: 'Tanjōbi wa shigatsu tōka desu',
                english: 'My birthday is April 10th'),
            ExampleItem(
                japanese: 'しけんはらいげつです',
                romaji: 'Shiken wa raigetsu desu',
                english: 'The exam is next month'),
            ExampleItem(
                japanese: 'にせんにじゅうよねんいちがつついたち',
                romaji: 'Nisen nijū yo-nen ichigatsu tsuitachi',
                english: 'January 1st, 2024'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "the 1st day of the month"?',
              options: ['いちにち', 'ついたち', 'ひとつか', 'いちがつ'],
              correctAnswer: 1,
              explanation:
                  'ついたち (tsuitachi) is the special word for the 1st of any month! This is completely irregular and must be memorized. DO NOT say いちにち (ichinichi) which means "one day" or "whole day." The 1st of the month is always ついたち - one of the most important date words to know!',
            ),
            PracticeItem(
              question: 'What is the correct pronunciation for 4月 (April)?',
              options: ['よんがつ', 'しがつ', 'よっかつ', 'しちがつ'],
              correctAnswer: 1,
              explanation:
                  'しがつ (shigatsu) is correct! April uses the し (shi) reading, NOT よん (yon). This is one of three months with special readings: 4月 = しがつ (not よんがつ), 7月 = しちがつ (not なながつ), 9月 = くがつ (not きゅうがつ). These pronunciations are standardized and sound more natural to Japanese speakers.',
            ),
            PracticeItem(
              question: 'How do you say "the 20th"?',
              options: ['にじゅうにち', 'はつか', 'にじゅっか', 'ふたとおか'],
              correctAnswer: 1,
              explanation:
                  'はつか (hatsuka) is the correct answer! The 20th is another irregular date that must be memorized, just like ついたち (1st). Do NOT say にじゅうにち. The two most important irregular dates are: 1日 = ついたち and 20日 = はつか. All other irregulars are in days 1-10!',
            ),
          ],
        ),
        ContentSection(
          id: 'time_expressions',
          title: 'Time of Day Expressions - Dividing the 24 Hours',
          content:
              '''Japanese divides the day into specific time periods with precise vocabulary. Understanding these expressions helps you describe when events happen and schedule activities naturally.

THE DAILY TIME DIVISIONS:

あさ (ASA) - MORNING:
Time range: Sunrise to roughly 10-11 AM
Characteristics: Breakfast time, morning activities, fresh start

Usage examples:
あさごはん (asa-gohan) - breakfast
あさねぼう (asa-nebō) - sleeping in late (morning sleepyhead)
あさのさんぽ (asa no sanpo) - morning walk

Example sentence:
あさしちじにおきます
(Asa shichi-ji ni okimasu)
"I wake up at 7 AM"

まいあさコーヒーをのみます
(Mai-asa kōhī wo nomimasu)
"I drink coffee every morning"

ひる (HIRU) - DAYTIME/NOON:
Time range: Late morning through early afternoon (11 AM - 3 PM)
Characteristics: Peak activity, lunch time, midday

Usage examples:
ひるごはん (hiru-gohan) - lunch
ひるま (hiruma) - daytime (as opposed to nighttime)
ひるやすみ (hiru-yasumi) - lunch break

Example sentence:
ひるじゅうにじにひるごはんをたべます
(Hiru jūni-ji ni hiru-gohan wo tabemasu)
"I eat lunch at 12 noon"

ひるまははたらきます
(Hiruma wa hatarakimasu)
"I work during the daytime"

ごご (GOGO) - AFTERNOON:
Time range: After noon until evening (12 PM - 6 PM)
Characteristics: Post-lunch activities, afternoon classes/work

Usage examples:
ごごのじゅぎょう (gogo no jugyō) - afternoon class
ごごのおちゃ (gogo no ocha) - afternoon tea
ごごのかいぎ (gogo no kaigi) - afternoon meeting

Example sentence:
ごごさんじにあいましょう
(Gogo san-ji ni aimashō)
"Let's meet at 3 PM"

ごごはべんきょうします
(Gogo wa benkyō shimasu)
"I study in the afternoon"

ゆうがた (YŪGATA) - EVENING/DUSK:
Time range: Late afternoon to early evening (4 PM - 6 PM)
Characteristics: Sunset time, transitional period, day winding down

Usage examples:
ゆうがたのそら (yūgata no sora) - evening sky
ゆうがたのさんぽ (yūgata no sanpo) - evening stroll

Example sentence:
ゆうがたにかえります
(Yūgata ni kaerimasu)
"I return home in the evening"

ゆうがたのそらがきれいです
(Yūgata no sora ga kirei desu)
"The evening sky is beautiful"

よる (YORU) - NIGHT:
Time range: After sunset to bedtime (6 PM - midnight)
Characteristics: Dinner time, evening activities, relaxation

Usage examples:
よるごはん/ばんごはん (yoru-gohan/ban-gohan) - dinner
よるおそく (yoru osoku) - late at night
よるのまち (yoru no machi) - nighttime city

Example sentence:
よるはちじにばんごはんをたべます
(Yoru hachi-ji ni ban-gohan wo tabemasu)
"I eat dinner at 8 PM"

まいばんほんをよみます
(Mai-ban hon wo yomimasu)
"I read books every night"

よなか (YONAKA) - MIDNIGHT/LATE NIGHT:
Time range: Midnight to early morning (12 AM - 4 AM)
Characteristics: Deep night, sleeping hours, quiet time

Usage examples:
よなかにおきる (yonaka ni okiru) - wake up at midnight
よなかのさんじ (yonaka no san-ji) - 3 o'clock in the middle of the night

Example sentence:
よなかまでべんきょうしました
(Yonaka made benkyō shimashita)
"I studied until midnight"

あけがた (AKEGATA) - DAWN:
Time range: Just before sunrise (4 AM - 6 AM)
Characteristics: First light, very early morning

Usage examples:
あけがたにおきる (akegata ni okiru) - wake at dawn

Example sentence:
あけがたのそらはうつくしいです
(Akegata no sora wa utsukushii desu)
"The dawn sky is beautiful"

FORMAL TIME DIVISIONS:

ごぜん (GOZEN) - AM (ANTE MERIDIEM):
Literally: 午前 (before noon)
Time: Midnight to 11:59 AM

Usage: Formal contexts, schedules, announcements

Example:
ごぜんくじ (gozen ku-ji) - 9 AM
ごぜんちゅう (gozen-chū) - during the morning (AM period)

ごご (GOGO) - PM (POST MERIDIEM):
Literally: 午後 (after noon)
Time: 12:00 PM to 11:59 PM

Usage: Formal contexts, schedules, announcements

Example:
ごごさんじ (gogo san-ji) - 3 PM
ごごちゅう (gogo-chū) - during the afternoon (PM period)

COMBINING TIME EXPRESSIONS WITH ACTIVITIES:

PATTERN: [Time of day]に[Activity]

あさにジョギングします
(Asa ni jogingu shimasu)
"I jog in the morning"

よるにテレビをみます
(Yoru ni terebi wo mimasu)
"I watch TV at night"

ゆうがたにかいものにいきます
(Yūgata ni kaimono ni ikimasu)
"I go shopping in the evening"

FREQUENCY + TIME OF DAY:

まい~ (mai-) = every

まいあさ (mai-asa) - every morning
まいばん (mai-ban) - every night
まいにち (mainichi) - every day

Examples:

まいあさコーヒーをのみます
(Mai-asa kōhī wo nomimasu)
"I drink coffee every morning"

まいばんにほんごをべんきょうします
(Mai-ban nihongo wo benkyō shimasu)
"I study Japanese every night"

DESCRIBING DAILY ROUTINE:

あさ、ろくじにおきます。
あさごはんをたべます。
ひる、がっこうにいきます。
ごご、べんきょうします。
よる、うちにかえります。
よるくじにねます。

(Asa, roku-ji ni okimasu.
Asa-gohan wo tabemasu.
Hiru, gakkō ni ikimasu.
Gogo, benkyō shimasu.
Yoru, uchi ni kaerimasu.
Yoru ku-ji ni nemasu.)

"In the morning, I wake up at 6.
I eat breakfast.
At noon, I go to school.
In the afternoon, I study.
At night, I return home.
I sleep at 9 PM."

SPECIAL TIME EXPRESSIONS:

ちょうど (CHŌDO) - EXACTLY:
ちょうどあさ (chōdo asa) - exactly morning
ちょうどよなか (chōdo yonaka) - exactly midnight

Example:
ちょうどよなかにめがさめました
(Chōdo yonaka ni me ga samemashita)
"I woke up exactly at midnight"

~ごろ (GORO) - AROUND/ABOUT:
あさごろ (asa goro) - around morning
よるごろ (yoru goro) - around night

Example:
よるはちじごろにかえります
(Yoru hachi-ji goro ni kaerimasu)
"I return home around 8 PM"

~ぐらい (GURAI) - APPROXIMATELY:
あさろくじぐらい (asa roku-ji gurai) - around 6 AM
よるじゅういちじぐらい (yoru jūichi-ji gurai) - around 11 PM

はやい (HAYAI) - EARLY:
はやいあさ (hayai asa) - early morning
はやくおきる (hayaku okiru) - wake up early

Example:
はやいあさにさんぽします
(Hayai asa ni sanpo shimasu)
"I take a walk early in the morning"

おそい (OSOI) - LATE:
おそいよる (osoi yoru) - late night
おそくねる (osoku neru) - sleep late

Example:
きのうはおそくまではたらきました
(Kinō wa osoku made hatarakimashita)
"Yesterday I worked until late"

TIME-RELATED ADJECTIVES:

あかるい (akarui) - bright
Used for: あさ (morning), ひる (daytime)

くらい (kurai) - dark
Used for: よる (night), よなか (midnight)

すずしい (suzushii) - cool
Used for: あさ (morning), ゆうがた (evening)

CULTURAL CONTEXT:

TYPICAL JAPANESE DAILY SCHEDULE:

あさ (6-7 AM): Wake up, breakfast
ごぜんちゅう (9 AM-12 PM): Work/school
ひる (12-1 PM): Lunch break
ごご (1-5 PM): Work/school continues
ゆうがた (5-6 PM): Commute home
よる (7-8 PM): Dinner with family
よる (9-11 PM): Bath, relaxation, TV
よなか (11 PM): Bedtime

Japanese culture values:
- はやおき (early rising) - waking up early is virtuous
- きそく正しい生活 (kisoku tadashii seikatsu) - regular lifestyle
- Time discipline and routine

MEALS BY TIME OF DAY:

あさごはん (asa-gohan) - breakfast
Literally: "morning rice/meal"
Typical time: 6-8 AM

ひるごはん (hiru-gohan) - lunch
Literally: "noon rice/meal"
Typical time: 12-1 PM

ばんごはん (ban-gohan) / よるごはん (yoru-gohan) - dinner
Literally: "evening rice/meal"
Typical time: 6-8 PM

やしょく (yashoku) - late night snack
Typical time: After 9 PM

GREETINGS BY TIME OF DAY:

おはようございます (ohayō gozaimasu) - Good morning
Used until: Around 10-11 AM

こんにちは (konnichiwa) - Hello/Good afternoon
Used from: 10-11 AM until sunset

こんばんは (konbanwa) - Good evening
Used from: Sunset onwards

PRACTICE CONVERSATIONS:

CONVERSATION 1 - Daily routine:
A: まいあさなんじにおきますか
   (Mai-asa nan-ji ni okimasu ka)
   "What time do you wake up every morning?"

B: ろくじにおきます。あなたは？
   (Roku-ji ni okimasu. Anata wa?)
   "I wake up at 6. How about you?"

A: わたしはしちじごろにおきます
   (Watashi wa shichi-ji goro ni okimasu)
   "I wake up around 7"

CONVERSATION 2 - Making plans:
A: いつひまですか
   (Itsu hima desu ka)
   "When are you free?"

B: あしたのごごはひまです
   (Ashita no gogo wa hima desu)
   "I'm free tomorrow afternoon"

A: じゃ、ごごにじにあいましょう
   (Ja, gogo ni-ji ni aimashō)
   "Then let's meet at 2 PM"

CONVERSATION 3 - Describing habits:
A: よくなにをしますか
   (Yoku nani wo shimasu ka)
   "What do you often do?"

B: まいあさジョギングします。
   ごごはべんきょうします。
   よるはえいがをみます。
   (Mai-asa jogingu shimasu.
   Gogo wa benkyō shimasu.
   Yoru wa eiga wo mimasu.)
   "I jog every morning.
   I study in the afternoon.
   I watch movies at night."

COMMON MISTAKES:

❌ Using あさ for late morning: あさじゅういちじ
✓ Use ごぜん or ひる: ごぜんじゅういちじ / ひる

❌ Confusing ひる (noon) with ひるま (daytime):
ひる = specific noon time
ひるま = whole daytime period

❌ Using wrong particle: あさ**を**おきます
✓ あさ**に**おきます (Use に!)

❌ Saying ごごのあさ (afternoon morning) - contradiction!
✓ Be consistent with time references

ADVANCED EXPRESSIONS:

あさいち (asa-ichi) - first thing in the morning
Example: あさいちでメールをチェックします
(Asa-ichi de mēru wo chekku shimasu)
"I check email first thing in the morning"

よあけ (yoake) - daybreak, dawn
Example: よあけまでねられませんでした
(Yoake made neraremasen deshita)
"I couldn't sleep until dawn"

ひぐれ (higure) - sunset, nightfall
Example: ひぐれまでにかえります
(Higure made ni kaerimasu)
"I'll return by sunset"

THE BOTTOM LINE:

Mastering time of day expressions requires:
1. Learning the main divisions (あさ, ひる, ごご, ゆうがた, よる, よなか)
2. Understanding formal AM/PM (ごぜん/ごご)
3. Practicing daily routine descriptions
4. Using correct particles (に for time)
5. Combining with activities naturally

These expressions are used constantly in daily conversation. Practice describing your own schedule using these terms, and they'll become automatic within weeks!''',
          vocabulary: [
            'あさ (asa) - morning',
            'ひる (hiru) - noon, daytime',
            'ごご (gogo) - afternoon, PM',
            'ゆうがた (yūgata) - evening',
            'よる (yoru) - night',
            'よなか (yonaka) - midnight',
            'あけがた (akegata) - dawn',
            'ごぜん (gozen) - AM, before noon',
            'まいあさ (mai-asa) - every morning',
            'まいばん (mai-ban) - every night',
            'はやい (hayai) - early',
            'おそい (osoi) - late',
          ],
          examples: [
            ExampleItem(
                japanese: 'まいあさろくじにおきます',
                romaji: 'Mai-asa roku-ji ni okimasu',
                english: 'I wake up at 6 every morning'),
            ExampleItem(
                japanese: 'ごごべんきょうします',
                romaji: 'Gogo benkyō shimasu',
                english: 'I study in the afternoon'),
            ExampleItem(
                japanese: 'よるはちじにばんごはんをたべます',
                romaji: 'Yoru hachi-ji ni ban-gohan wo tabemasu',
                english: 'I eat dinner at 8 PM'),
            ExampleItem(
                japanese: 'ゆうがたにさんぽします',
                romaji: 'Yūgata ni sanpo shimasu',
                english: 'I take a walk in the evening'),
            ExampleItem(
                japanese: 'ごぜんくじにかいぎがあります',
                romaji: 'Gozen ku-ji ni kaigi ga arimasu',
                english: 'There is a meeting at 9 AM'),
          ],
          practice: [
            PracticeItem(
              question: 'Which word means "afternoon" in Japanese?',
              options: ['あさ', 'ひる', 'ごご', 'よる'],
              correctAnswer: 2,
              explanation:
                  'ごご (gogo) means "afternoon" or "PM"! It literally means "after noon" (午後). This is different from ひる (hiru) which specifically means "noon" or "daytime." ごご is used for the time period from noon until evening, typically 12 PM - 6 PM. In formal contexts, it\'s also used as "PM" for telling time.',
            ),
            PracticeItem(
              question: 'How do you say "every morning"?',
              options: ['まいにち', 'まいあさ', 'まいばん', 'まいしゅう'],
              correctAnswer: 1,
              explanation:
                  'まいあさ (mai-asa) means "every morning"! The prefix まい (mai) means "every," and あさ means "morning." This pattern works for other time periods too: まいばん (every night), まいにち (every day), まいしゅう (every week). These expressions are commonly used to describe daily routines and habits.',
            ),
            PracticeItem(
              question: 'What is the formal way to say "9 AM"?',
              options: ['あさくじ', 'ごぜんくじ', 'ひるくじ', 'ごごくじ'],
              correctAnswer: 1,
              explanation:
                  'ごぜんくじ (gozen ku-ji) is the formal way to say "9 AM"! ごぜん (gozen) means "before noon" and is used like "AM" in English. For afternoon/evening times, use ごご (gogo) meaning "after noon" or "PM." While あさくじ (asa ku-ji - "morning 9 o\'clock") is understandable, ごぜん is more precise and formal, commonly used in schedules, announcements, and business contexts.',
            ),
          ],
        ),
      ],
    );
  }

// TOPIC 8: FOOD & DRINK - Complete Enhancement
  static TopicContent _getFoodDrinkTopic() {
    return TopicContent(
      id: 'food_drink',
      title: 'Food & Drink',
      description: 'Essential vocabulary for dining and Japanese cuisine',
      color: Colors.amber,
      icon: Icons.restaurant,
      sections: [
        ContentSection(
          id: 'japanese_staples',
          title: 'Japanese Staple Foods - The Foundation of Every Meal',
          content:
              '''Japanese cuisine centers around rice, which is so fundamental that the word ご飯 (gohan) means both "rice" and "meal." Understanding staple foods is essential for navigating Japanese dining culture.

RICE - ご飯 (GOHAN) / 米 (KOME):

Rice is the cornerstone of Japanese meals, appearing at breakfast, lunch, and dinner. The cultural importance cannot be overstated!

TYPES OF RICE:
白米 (hakumai) - white rice
The standard, polished rice served with most meals
Fluffy, slightly sticky texture
Eaten plain or with toppings

玄米 (genmai) - brown rice
Whole grain rice, considered healthier
Nuttier flavor, chewier texture
Increasingly popular for health-conscious diners

もち米 (mochigome) - glutinous rice
Sticky rice used for making mochi
Not eaten as regular rice
Essential for Japanese sweets and New Year celebrations

RICE DISHES:
おにぎり (onigiri) - rice balls
Triangular or cylindrical rice balls wrapped in seaweed
Filled with salmon, tuna, pickled plum, or other ingredients
Perfect portable lunch or snack

丼 (donburi) - rice bowl dishes
Large bowl of rice topped with meat, fish, or vegetables
Examples: 牛丼 (gyÅ«don - beef bowl), 親子丼 (oyakodon - chicken and egg bowl)

チャーハン (chÄhan) - fried rice
Chinese-style fried rice, very popular in Japan
Usually contains egg, vegetables, and meat

CULTURAL SIGNIFICANCE:
In traditional Japanese culture, every grain of rice is precious. Children are taught:
- Eat every single grain (残さないで - nokosanaide)
- Say いただきます (itadakimasu) before eating to show gratitude
- Rice represents life and prosperity
- Wasting rice is disrespectful to farmers who worked hard

ASKING ABOUT RICE:
ご飯をもう一杯いかがですか
(Gohan wo mÅ« ippai ikaga desu ka)
"Would you like another bowl of rice?"

ご飯は柔らかいですか、硬いですか
(Gohan wa yawarakai desu ka, katai desu ka)
"Do you like your rice soft or firm?"

NOODLES - 麺 (MEN):

Japanese noodles are diverse, with distinct types for different dishes and seasons!

そば (SOBA) - BUCKWHEAT NOODLES:
Made from buckwheat flour (and sometimes wheat)
Thin, brownish-gray color
Earthy, nutty flavor
Served hot or cold

Popular dishes:
- ざるそば (zaru soba) - cold noodles on bamboo mat
- 天ぷらそば (tempura soba) - hot noodles with tempura
- 年越しそば (toshikoshi soba) - New Year's Eve tradition

うどん (UDON) - THICK WHEAT NOODLES:
Made from wheat flour
Thick, white, chewy texture
Mild flavor that absorbs broth well
Served hot or cold

Popular dishes:
- きつねうどん (kitsune udon) - with fried tofu
- カレーうどん (karÄ" udon) - curry udon
- 釜玉うどん (kamatama udon) - with raw egg

ラーメン (RAMEN) - CHINESE-STYLE NOODLES:
Wheat noodles in rich broth
Incredibly popular in Japan
Regional varieties throughout the country

Broth types:
- 醤油 (shÅyÅ«) - soy sauce base, clear brown
- 味噌 (miso) - fermented soybean paste base, rich and hearty
- 塩 (shio) - salt base, light and clear
- とんこつ (tonkotsu) - pork bone base, creamy white

そうめん (SÅŒMEN) - THIN WHEAT NOODLES:
Very thin, delicate wheat noodles
Traditionally eaten cold in summer
Served with dipping sauce (つゆ - tsuyu)
Refreshing and light

焼きそば (YAKISOBA) - FRIED NOODLES:
Stir-fried wheat noodles
Usually with vegetables, meat, and tangy sauce
Popular at festivals and casual restaurants
Not actually soba (buckwheat), despite the name!

NOODLE ETIQUETTE:
Slurping is NOT rude - it's expected!
- Shows you're enjoying the food
- Cools hot noodles
- Enhances aroma and flavor
- Silent eating is actually considered strange!

Practice phrase: 
美味しそう! *slurp* すみません、もう一度お願いします
(Oishisō! *slurp* Sumimasen, mÅ« ichido onegai shimasu)
"This looks delicious! *slurp* Excuse me, one more order please"

FISH - 魚 (SAKANA):

Japan is an island nation where fish has been the primary protein source for centuries!

RAW FISH:
刺身 (sashimi) - sliced raw fish
- No rice, just pure fish slices
- Served with wasabi and soy sauce
- Different cuts for different textures
- Usually the most expensive item on menu

寿司 (sushi) - vinegared rice with fish
- 握り寿司 (nigiri-zushi) - hand-pressed rice with fish on top
- 巻き寿司 (maki-zushi) - rolled sushi with seaweed
- 軍艦巻き (gunkan-maki) - "battleship" style with roe or other toppings

POPULAR FISH:
鮪 (maguro) - tuna
- とろ (toro) - fatty tuna belly, most prized and expensive
- 赤身 (akami) - lean red tuna meat

鮭 (sake/shake) - salmon
- Often eaten grilled for breakfast
- Popular in onigiri and bento
- Bright orange-pink color

鯖 (saba) - mackerel
- Rich, oily fish
- Often salt-grilled or pickled
- Strong flavor

COOKED FISH DISHES:
焼き魚 (yakizakana) - grilled fish
Traditional breakfast accompaniment
Usually salted and grilled whole
Served with grated daikon radish

煮魚 (nizakana) - simmered fish
Cooked in soy sauce, sake, sugar, and mirin
Sweet-savory flavor
Fish absorbs the rich broth

魚のフライ (sakana no furai) - fried fish
Breaded and deep-fried
Often white fish like cod or flounder
Served with tartar sauce or tonkatsu sauce

ORDERING FISH:
この魚は新鮮ですか
(Kono sakana wa shinsen desu ka)
"Is this fish fresh?"

Today's recommendation (today's catch):
本日のおすすめは何ですか
(Honjitsu no osusume wa nan desu ka)
"What's today's recommendation?"

SOY PRODUCTS - 大豆製品 (DAIZU SEIHIN):

Soybeans are transformed into multiple essential Japanese ingredients!

豆腐 (TŌ'FU) - TOFU:
Made from curdled soy milk
High protein, low calorie
Versatile ingredient

Types:
- 絹豆腐 (kinugoshi-dōfu) - silken tofu, soft and delicate
- 木綿豆腐 (momen-dōfu) - firm tofu, more texture
- 揚げ出し豆腐 (agedashi-dōfu) - deep-fried tofu in broth

味噌 (MISO) - FERMENTED SOYBEAN PASTE:
Essential seasoning and soup base
Rich umami flavor
Different colors indicate fermentation time and flavor:
- 白味噌 (shiro-miso) - white/light miso, sweet and mild
- 赤味噌 (aka-miso) - red miso, strong and salty

味噌汁 (miso-shiru) - miso soup
Served with almost every Japanese meal
Contains tofu, seaweed, and vegetables
Drink directly from the bowl (no spoon needed!)

醤油 (SHŌ'YU) - SOY SAUCE:
The most iconic Japanese condiment
Brewed from soybeans, wheat, salt, and koji
Different grades:
- 濃口醤油 (koikuchi-shōyÅ«) - dark soy sauce, standard
- 薄口醤油 (usukuchi-shōyÅ«) - light soy sauce, saltier

納豆 (NATTŌ') - FERMENTED SOYBEANS:
Sticky, stringy fermented soybeans
Strong smell, acquired taste for many
Traditional breakfast food
Rich in probiotics and vitamin K

Eating natto:
1. Mix vigorously (20-30 stirs creates sticky threads)
2. Add included sauce and mustard
3. Eat over hot rice
4. Some people love it, some can't stand it!

VEGETABLES - 野菜 (YASAI):

Japanese cuisine uses seasonal vegetables extensively!

COMMON VEGETABLES:
大根 (daikon) - white radish
- Grated as a condiment
- Used in simmered dishes
- Pickled for tsukemono

キャベツ (kyabetsu) - cabbage
- Shredded for tonkatsu
- Used in okonomiyaki
- Stir-fried dishes

きゅうり (kyÅ«ri) - cucumber
- Pickles and salads
- Sushi rolls
- Fresh and crunchy

なす (nasu) - eggplant/aubergine
- Grilled with miso
- Tempura
- Simmered dishes

ほうれん草 (hōrensō) - spinach
- Boiled and dressed with sesame
- Side dishes
- Soup ingredients

PICKLED VEGETABLES - 漬物 (TSUKEMONO):
Essential condiment with meals
Many regional varieties
Helps digestion
Adds color and crunch to meals

Types:
- 梅干し (umeboshi) - pickled plum, very sour and salty
- たくあん (takuan) - pickled daikon, yellow and crunchy  
- 浅漬け (asazuke) - lightly pickled vegetables, mild

SEASONAL EATING - 旬 (SHUN):

Japanese cuisine emphasizes eating foods in season!

春 (Spring):
- 筍 (takenoko) - bamboo shoots
- 山菜 (sansai) - mountain vegetables
- 蛍烏賊 (hotaru-ika) - firefly squid

夏 (Summer):
- 茄子 (nasu) - eggplant
- きゅうり (kyÅ«ri) - cucumber
- 鰻 (unagi) - eel (for stamina in heat)

秋 (Autumn):
- 松茸 (matsutake) - matsutake mushrooms (expensive delicacy)
- 栗 (kuri) - chestnuts
- 秋刀魚 (sanma) - Pacific saury

冬 (Winter):
- 白菜 (hakusai) - Chinese cabbage
- 蕪 (kabu) - turnips
- 牡蠣 (kaki) - oysters

ASKING ABOUT INGREDIENTS:
これは何が入っていますか
(Kore wa nani ga haitte imasu ka)
"What ingredients are in this?"

アレルギーがあります
(ArerugÄ« ga arimasu)
"I have allergies"

野菜だけのメニューはありますか
(Yasai dake no menyÅ« wa arimasu ka)
"Do you have a vegetarian menu?"

CULTURAL INSIGHT - FOOD AS ART:

Japanese cuisine values:
- 見た目 (mitame) - visual presentation
- 季節感 (kisetsukan) - seasonal awareness  
- 五色 (goshiki) - five colors (white, black, yellow, red, green)
- 五味 (gomi) - five flavors (sweet, sour, salty, bitter, umami)

The phrase "目で食べる" (me de taberu - "eat with your eyes") reflects how presentation is as important as taste!

COMMON MISTAKES:

✗ Mixing wasabi directly into soy sauce (some restaurants consider this rude)
✓ Place small amount of wasabi on fish, then dip lightly in soy sauce

✗ Rubbing disposable chopsticks together (implies restaurant's chopsticks are cheap/poor quality)
✓ If you must remove splinters, do so discreetly

✗ Pouring your own drink at formal dinners
✓ Pour for others, let them pour for you

✗ Finishing miso soup with spoon
✓ Drink directly from the bowl, use chopsticks for solid ingredients

DAILY MEALS:

朝ご飯 (asa-gohan) - Breakfast:
- Rice, miso soup, grilled fish
- Natto, egg, pickles
- Or Western breakfast (パン - pan, bread)

昼ご飯 (hiru-gohan) - Lunch:
- Bento box or noodles
- Quick and efficient
- Often eaten at desk (for workers)

晩ご飯 (ban-gohan) - Dinner:
- Most elaborate meal
- Multiple dishes
- Family time

PRACTICE CONVERSATIONS:

AT A RESTAURANT:
A: いらっしゃいませ。何名様ですか
   (Irasshaimase. Nan-mei-sama desu ka)
   "Welcome. How many people?"

B: 二人です
   (Futari desu)
   "Two people"

A: こちらへどうぞ。メニューです
   (Kochira e dōzo. MenyÅ« desu)
   "This way please. Here's the menu"

B: すみません、おすすめは何ですか
   (Sumimasen, osusume wa nan desu ka)
   "Excuse me, what do you recommend?"

ORDERING:
これをください
(Kore wo kudasai)
"I'll have this please"

天ぷら定食をお願いします
(Tempura-teishoku wo onegai shimasu)
"Tempura set meal please"

お水をもう一杯いただけますか
(O-mizu wo mÅ« ippai itadakemasu ka)
"Could I have another glass of water?"

THE BOTTOM LINE:

Understanding Japanese staple foods opens doors to:
1. Ordering confidently at restaurants
2. Understanding menu descriptions
3. Appreciating cultural significance of food
4. Making friends through shared meals
5. Showing respect for Japanese culinary traditions

Food in Japan is more than sustenance—it's an art form, a social bond, and a way of life. Master these basics, and you'll never go hungry in Japan!''',
          vocabulary: [
            'ごはん (gohan) - rice, meal',
            'めん (men) - noodles',
            'さかな (sakana) - fish',
            'やさい (yasai) - vegetables',
            'にく (niku) - meat',
            'だいず (daizu) - soybeans',
            'しゅん (shun) - season, in-season',
            'しんせん (shinsen) - fresh',
          ],
          examples: [
            ExampleItem(
                japanese: 'ごはんをおかわりください',
                romaji: 'Gohan wo okawari kudasai',
                english: 'Another serving of rice, please'),
            ExampleItem(
                japanese: 'このさかなはしんせんですか',
                romaji: 'Kono sakana wa shinsen desu ka',
                english: 'Is this fish fresh?'),
            ExampleItem(
                japanese: 'そばとうどん、どちらがすきですか',
                romaji: 'Soba to udon, dochira ga suki desu ka',
                english: 'Which do you prefer, soba or udon?'),
            ExampleItem(
                japanese: 'なっとうはたべられますか',
                romaji: 'Nattō wa taberaremasu ka',
                english: 'Can you eat natto?'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the cultural significance of rice in Japan?',
              options: [
                'It\'s just food, no special meaning',
                'Rice represents life and prosperity; wasting it is disrespectful',
                'Rice is only for special occasions',
                'Rice is less important than noodles'
              ],
              correctAnswer: 1,
              explanation:
                  'Rice (ご飯 - gohan) is so fundamental that the word means both "rice" and "meal." In traditional culture, every grain is precious, representing farmers\' hard work. Children learn to eat every grain and show gratitude with いただきます. Wasting rice is considered disrespectful to the effort involved in growing it.',
            ),
            PracticeItem(
              question: 'What\'s the proper way to eat miso soup?',
              options: [
                'Use a spoon to eat it',
                'Pour it into your rice bowl',
                'Drink directly from the bowl, use chopsticks for solids',
                'Let it cool completely first'
              ],
              correctAnswer: 2,
              explanation:
                  '味噌汁 (miso-shiru) is drunk directly from the bowl—no spoon needed! Use chopsticks to eat solid ingredients like tofu, seaweed, or vegetables. The bowl is designed to be held and sipped from. This is standard etiquette for Japanese soups.',
            ),
          ],
        ),
        ContentSection(
          id: 'beverages',
          title: 'Japanese Beverages - From Tea Ceremony to Modern Drinks',
          content:
              '''Beverages in Japan range from ancient traditions like tea ceremony to modern innovations like canned coffee. Understanding drink culture reveals deep aspects of Japanese society.

TEA - お茶 (OCHA):

Tea is not just a beverage in Japan—it's a cultural institution with centuries of tradition!

GREEN TEA VARIETIES:

煎茶 (SENCHA) - STANDARD GREEN TEA:
Most commonly drunk tea in Japan
Steamed green tea leaves
Fresh, slightly astringent flavor
Served at restaurants, homes, offices
Temperature: 70-80°C (not boiling!)

抹茶 (MATCHA) - POWDERED GREEN TEA:
Finely ground tea powder
Used in tea ceremony
Whisked with hot water until frothy
Bright green color, intense flavor
High in antioxidants and caffeine

玉露 (GYOKURO) - PREMIUM GREEN TEA:
Highest grade Japanese green tea
Shade-grown for sweetness
Low astringency, smooth taste
Expensive, special occasions
Rich umami flavor

ほうじ茶 (HŌJICHA) - ROASTED GREEN TEA:
Roasted brown tea
Nutty, toasted flavor
Lower caffeine
Served with meals
Easy on the stomach

玄米茶 (GENMAICHA) - GREEN TEA WITH ROASTED RICE:
Green tea mixed with roasted brown rice
Nutty, slightly sweet
Popcorn-like aroma
Very popular casual tea
Less caffeine than straight green tea

麦茶 (MUGICHA) - BARLEY TEA:
Made from roasted barley
No caffeine!
Served cold in summer
Refreshing, slightly sweet
Popular for children

TEA CEREMONY - 茶道 (SADŌ):

The Japanese tea ceremony is a choreographed ritual of preparing and serving matcha!

PRINCIPLES:
和 (wa) - harmony
敬 (kei) - respect
清 (sei) - purity
寂 (jaku) - tranquility

THE CEREMONY:
Host prepares tea with precise, graceful movements
Guests bow and express gratitude
Tea bowl is rotated before drinking
Every gesture has meaning
Can last several hours

KEY PHRASES:
お先に失礼します
(O-saki ni shitsurei shimasu)
"Excuse me for going first" - when drinking before others

お点前ちょうだいいたします
(O-temae chōdai itashimasu)
"I humbly receive your tea preparation"

結構なお手前でした
(Kekkō na o-temae deshita)
"That was an excellent preparation" - thanking host

TEA PREPARATION:
お茶を入れます (ocha wo iremasu) - make/brew tea
Process:
1. Warm the teapot
2. Add tea leaves
3. Pour hot water (not boiling for green tea!)
4. Wait 1-2 minutes
5. Pour in circular motion to distribute flavor evenly

CULTURAL CONTEXT:
- Tea is offered to guests immediately upon arrival
- Refusing tea can be seen as rude
- Slurping the last bit is polite (shows you enjoyed it)
- Green tea is free at most restaurants

COFFEE - コーヒー (KŌHĪ):

Japan has a sophisticated coffee culture that rivals any Western nation!

COFFEE SHOPS:

喫茶店 (KISSATEN) - TRADITIONAL COFFEE SHOP:
Retro, nostalgic atmosphere
Often owned by elderly couples
Thick, rich coffee served in china cups
Morning sets (モーニングセット): coffee + toast + egg
A place to relax, read, or meet friends
Smoking often allowed (changing with laws)

カフェ (KAFE) - MODERN CAFE:
Starbucks-style chains
Younger crowd
Laptops and studying common
Wi-Fi available
Trendy drinks and food

CANNED COFFEE:
Unique Japanese innovation!
Available in vending machines everywhere
Hot or cold options
Drunk on-the-go (drinking while walking used to be taboo)

Types:
- ブラック (burakku) - black coffee
- 微糖 (bitō) - lightly sweetened
- 加糖 (katō) - sweetened
- カフェオレ (kafe ore) - coffee with milk

ORDERING COFFEE:
ホットですか、アイスですか
(Hotto desu ka, aisu desu ka)
"Hot or iced?"

砂糖とミルクはいりますか
(Satō to miruku wa irimasu ka)
"Do you need sugar and milk?"

ブレンドコーヒーをください
(Burendo kōhī wo kudasai)
"Blend coffee please" (house blend)

アメリカン (amerikan) - weak/diluted coffee
エスプレッソ (esupuresso) - espresso
カプチーノ (kapuchīno) - cappuccino

ALCOHOL - お酒 (OSAKE):

Drinking culture is important in Japanese business and social life!

日本酒 (NIHONSHU) - SAKE:
Japanese rice wine
15-20% alcohol content
Served warm or cold depending on quality
Premium sake served cold, lower grades warmed

GRADES:
大吟醸 (daiginjō) - super premium, highly polished rice
吟醸 (ginjō) - premium
純米 (junmai) - pure rice (no added alcohol)
本醸造 (honjōzō) - standard

SERVING:
徳利 (tokkuri) - ceramic flask for serving
お猪口 (o-choko) - small sake cup
盃 (sakazuki) - flat ceremonial cup

DRINKING ETIQUETTE:
Never pour your own drink!
Always pour for others
Hold cup when someone pours for you
Say 乾杯 (kanpai - cheers!) before drinking
Empty cup signals you want more
Turn cup upside down when done

焼酎 (SHŌCHŪ) - DISTILLED SPIRITS:
Distilled liquor (25-35% alcohol)
Made from sweet potato, barley, rice, or buckwheat
Usually mixed with water or soda
Less prestigious than sake but very popular

ビール (BĪRU) - BEER:
Extremely popular in Japan
Major brands: Asahi, Kirin, Sapporo, Suntory
生ビール (nama-bīru) - draft beer
Very important in business entertainment

BEER PHRASES:
とりあえず、生で
(Toriaezu, nama de)
"Draft beer for now" - extremely common first order!

もう一杯いかがですか
(Mō ippai ikaga desu ka)
"How about another glass?"

ウイスキー (UISUKĪ) - WHISKY:
Japanese whisky is world-renowned
Yamazaki, Hibiki, Nikka brands
Served:
- ストレート (sutorēto) - straight
- 水割り (mizu-wari) - with water
- ロック (rokku) - on the rocks
- ハイボール (haibōru) - highball (whisky + soda)

ワイン (WAIN) - WINE:
Increasingly popular
Japanese wines improving in quality
Yamanashi prefecture famous for wine

SOFT DRINKS - ソフトドリンク:

Japan has an incredible variety of non-alcoholic beverages!

TRADITIONAL:

甘酒 (AMAZAKE) - SWEET SAKE:
Non-alcoholic (or very low alcohol)
Made from fermented rice
Sweet, creamy texture
Drunk hot in winter
Sold at shrines during New Year

ラムネ (RAMUNE) - MARBLE SODA:
Iconic Japanese soda
Glass bottle with marble stopper
Push marble down to open
Sweet, lemony flavor
Summer nostalgia drink

カルピス (KARUPISU) - CALPIS:
Cultured milk drink
Sweet and tangy
Diluted with water or carbonated water
Distinct flavor, popular since 1919

MODERN:

ポカリスエット (POKARI SUETTO) - POCARI SWEAT:
Sports drink, electrolyte beverage
Not actually sweaty!
Popular after exercise or illness
Light, refreshing taste

お〜いお茶 (OI OCHA):
Bottled green tea
Ubiquitous in vending machines
Unsweetened, authentic tea taste
Perfect with meals

午後の紅茶 (GOGO NO KŌCHA) - AFTERNOON TEA:
Bottled black tea
Sweetened or unsweetened versions
Milk tea very popular

ORDERING DRINKS:

AT A RESTAURANT:
お飲み物は何にしますか
(O-nomimono wa nani ni shimasu ka)
"What would you like to drink?"

お水をください
(O-mizu wo kudasai)
"Water please"

生ビール、お願いします
(Nama-bīru, onegai shimasu)
"Draft beer please"

AT A CONVENIENCE STORE:
これ、冷たいのはありますか
(Kore, tsumetai no wa arimasu ka)
"Do you have a cold version of this?"

温かいのをください
(Atatakai no wo kudasai)
"I'd like a hot one please"

VENDING MACHINES - 自動販売機 (JIDŌ HANBAIKI):

Japan has more vending machines per capita than any country!

FEATURES:
Hot and cold drinks in same machine
Red buttons = hot
Blue buttons = cold
Cash and IC card payment
Prices: usually ¥100-180
Available 24/7 everywhere

DRINKS AVAILABLE:
- Coffee (hot and cold)
- Tea (green, black, oolong)
- Sports drinks
- Juice
- Soda
- Even soup in winter!

DRINKING CUSTOMS:

POURING ETIQUETTE:
Both hands when pouring for superiors
One hand on bottle, other supporting
Never let someone's glass stay empty
Watch others' glasses at parties

TABLE POSITIONS:
上座 (kamiza) - seat of honor (furthest from door)
下座 (shimoza) - lower seat (nearest door)
Seniors sit in kamiza
Juniors sit in shimoza and pour drinks

飲み会 (NOMIKAI) - DRINKING PARTY:

Essential social bonding in Japan!

TYPES:
歓迎会 (kangeikai) - welcome party for new members
送別会 (sōbetsukai) - farewell party
忘年会 (bōnenkai) - year-end party
新年会 (shinnenkai) - New Year party
花見 (hanami) - cherry blossom viewing party (with drinks!)

PHRASES:
今日は飲みに行きませんか
(Kyō wa nomi ni ikimasen ka)
"Shall we go drinking today?"

一次会、二次会、三次会
(ichi-jikai, ni-jikai, san-jikai)
First bar, second bar, third bar (party hopping)

お疲れ様でした
(Otsukaresama deshita)
"Thanks for your hard work" - common drinking toast

HEALTH PHRASES:

お酒は飲めません
(O-sake wa nomemasen)
"I can't drink alcohol"

お茶をください
(Ocha wo kudasai)
"Tea please" (polite way to decline alcohol)

ウーロン茶で
(Ūron-cha de)
"Oolong tea" (code for declining alcohol at business functions)

アレルギーがあります
(Arerugī ga arimasu)
"I have allergies"

下戸です
(Geko desu)
"I can't hold my liquor" (genetic alcohol intolerance)

DRINKING GAMES:

一気 (IKKI) - CHUG:
Dangerous drinking game
Peer pressure to chug drinks
Say "やめましょう" (yamemashō - let's stop) if uncomfortable

王様ゲーム (ŌSAMA GĒMU) - KING GAME:
Draw sticks, one is "king"
King gives orders to number holders
Popular at parties

SEASONAL DRINKS:

春 (SPRING):
桜茶 (sakura-cha) - cherry blossom tea
花見酒 (hanami-zake) - sake during cherry blossom viewing

夏 (SUMMER):
麦茶 (mugicha) - cold barley tea
ラムネ (ramune) - marble soda
生ビール (nama-bīru) - draft beer

秋 (AUTUMN):
ホット烏龍茶 (hotto ūron-cha) - hot oolong
新米の日本酒 (shinmai no nihonshu) - new harvest sake

冬 (WINTER):
甘酒 (amazake) - sweet sake
熱燗 (atsukan) - hot sake
ココア (kokoa) - hot cocoa

COMMON MISTAKES:

✗ Pouring your own drink at business dinners
✓ Pour for others, let them pour for you

✗ Refusing the first drink offer
✓ Accept the first drink, then decline if you don't want more

✗ Drinking alone without toasting
✓ Wait for 乾杯 (kanpai) before drinking

✗ Leaving alcohol in your glass when leaving
✓ Finish your drink or politely explain you're done

✗ Drinking on trains/walking (used to be rude, now more accepted)
✓ Drink at your destination or designated areas

PRACTICAL CONVERSATIONS:

AT A BAR:
A: 何を飲みますか
   (Nani wo nomimasu ka)
   "What will you drink?"

B: ビールをお願いします
   (Bīru wo onegai shimasu)
   "Beer please"

A: 生でいいですか
   (Nama de ii desu ka)
   "Draft okay?"

B: はい、お願いします
   (Hai, onegai shimasu)
   "Yes, please"

ORDERING AT IZAKAYA:
とりあえず生を二つください
(Toriaezu nama wo futatsu kudasai)
"Two draft beers for now please"

枝豆もお願いします
(Edamame mo onegai shimasu)
"And edamame please"

お冷ください
(O-hiya kudasai)
"Cold water please"

THE BOTTOM LINE:

Japanese beverage culture encompasses:
1. Ancient traditions (tea ceremony)
2. Modern innovations (canned coffee, vending machines)
3. Social bonding (nomikai, business drinking)
4. Seasonal awareness (hot drinks in winter, cold in summer)
5. Respect and etiquette (pouring for others, toasting)

Understanding drinks isn't just about what to order—it's about navigating social situations, showing respect, and participating in Japanese culture. Whether declining alcohol politely or pouring sake for your boss, beverage knowledge is social knowledge!''',
          vocabulary: [
            'おちゃ (ocha) - tea',
            'コーヒー (kōhī) - coffee',
            'おさけ (osake) - alcohol, sake',
            'みず (mizu) - water',
            'ビール (bīru) - beer',
            'のみもの (nomimono) - beverage, drink',
            'かんぱい (kanpai) - cheers, toast',
            'あつかん (atsukan) - hot sake',
            'なまビール (nama-bīru) - draft beer',
            'じどうはんばいき (jidō-hanbaiki) - vending machine',
          ],
          examples: [
            ExampleItem(
                japanese: 'おちゃをいれましょうか',
                romaji: 'Ocha wo iremashō ka',
                english: 'Shall I make some tea?'),
            ExampleItem(
                japanese: 'とりあえず、なまで',
                romaji: 'Toriaezu, nama de',
                english: 'Draft beer for now (common first order)'),
            ExampleItem(
                japanese: 'おさけはのめません',
                romaji: 'Osake wa nomemasen',
                english: 'I can\'t drink alcohol'),
            ExampleItem(
                japanese: 'かんぱい!', romaji: 'Kanpai!', english: 'Cheers!'),
            ExampleItem(
                japanese: 'もういっぱいいかがですか',
                romaji: 'Mō ippai ikaga desu ka',
                english: 'How about another glass?'),
          ],
          practice: [
            PracticeItem(
              question:
                  'What should you do when someone pours you a drink at a business dinner?',
              options: [
                'Hold your glass and say nothing',
                'Pour your own drink instead',
                'Hold your cup with both hands and say thank you',
                'Wait until everyone is served'
              ],
              correctAnswer: 2,
              explanation:
                  'Proper etiquette is to hold your cup/glass (preferably with both hands for formality) while someone pours for you, and express thanks. Never pour your own drink at business or formal gatherings—this is a key social rule. Pouring for others shows respect and maintains group harmony.',
            ),
            PracticeItem(
              question: 'What does とりあえず、生で (toriaezu, nama de) mean?',
              options: [
                'I don\'t want beer',
                'Draft beer for now (common first order)',
                'One beer only',
                'Beer without ice'
              ],
              correctAnswer: 1,
              explanation:
                  'とりあえず、生で (toriaezu, nama de) is one of the most common phrases in Japanese drinking culture! It means "draft beer for now" and is typically the first thing ordered at izakaya or drinking parties. 生 (nama) means "draft," and とりあえず means "for now/to start with." This phrase is so common it\'s almost automatic!',
            ),
          ],
        ),
        ContentSection(
          id: 'dining_etiquette',
          title:
              'Dining Phrases and Restaurant Etiquette - Navigating Japanese Meals',
          content:
              '''Dining in Japan involves specific phrases, customs, and etiquette that differ significantly from Western practices. Mastering these shows cultural awareness and respect.

ENTERING A RESTAURANT:

THE GREETING:
いらっしゃいませ!
(Irasshaimase!)
"Welcome!"

Staff will greet you loudly as you enter. You don't need to respond—just smile or nod. This is their professional greeting, not a question requiring an answer!

PARTY SIZE:
何名様ですか
(Nan-mei-sama desu ka)
"How many people?"

Responses:
一人です (hitori desu) - one person
二人です (futari desu) - two people  
三人です (san-nin desu) - three people
四人です (yo-nin desu) - four people

Note: Use ひとり (hitori) and ふたり (futari) for 1 and 2, then regular numbers + にん (nin).

SEATING PREFERENCES:
禁煙席でお願いします
(Kin'en-seki de onegai shimasu)
"Non-smoking section please"

喫煙席
(Kitsuen-seki)
"Smoking section" (still common in some restaurants)

カウンター席でもいいですか
(Kauntā-seki demo ii desu ka)
"Is counter seating okay?"

個室はありますか
(Koshitsu wa arimasu ka)
"Do you have a private room?"

BEING SEATED:

The staff will say:
こちらへどうぞ
(Kochira e dōzo)
"This way, please"

Follow them to your table. They might say:
お席へどうぞ
(O-seki e dōzo)
"Please have a seat"

SHOES:
Some restaurants require removing shoes:
- 座敷 (zashiki) - tatami mat rooms
- Traditional restaurants
- Some private rooms

When removing shoes:
1. Step up to the raised area
2. Remove shoes facing forward
3. Turn them around facing the exit
4. Place them neatly in the shoe locker if provided

Never step on the tatami with shoes or slippers!

RECEIVING THE MENU:

メニューでございます
(Menyū de gozaimasu)
"Here is the menu"

Or more casually:
メニューです
(Menyū desu)

You might also receive:
- おしぼり (o-shibori) - wet towel for cleaning hands
- お冷 (o-hiya) - cold water (usually free and unlimited)
- お茶 (o-cha) - tea (also free at many places)

USING OSHIBORI:
The hot/cold towel is for your HANDS only:
✓ Wipe hands thoroughly
✓ Fold neatly and place aside
✗ Don't wipe your face (though many Japanese do this casually)
✗ Don't wipe the table
✗ Don't leave it crumpled

READING THE MENU:

MENU SECTIONS:
前菜 (zensai) - appetizers
刺身 (sashimi) - raw fish
焼き物 (yakimono) - grilled items
揚げ物 (agemono) - fried items
煮物 (nimono) - simmered dishes
ご飯物 (gohan-mono) - rice dishes
麺類 (menrui) - noodles
デザート (dezāto) - dessert
飲み物 (nomimono) - beverages

ASKING FOR HELP:
すみません、これは何ですか
(Sumimasen, kore wa nan desu ka)
"Excuse me, what is this?"

おすすめは何ですか
(Osusume wa nan desu ka)
"What do you recommend?"

人気メニューは何ですか
(Ninki-menyū wa nan desu ka)
"What's the popular menu item?"

これは辛いですか
(Kore wa karai desu ka)
"Is this spicy?"

PICTURES:
Most Japanese restaurants have:
- 写真付きメニュー (shashin-tsuki menyū) - photo menu
- 食品サンプル (shokuhin-sanpuru) - plastic food models in window
- You can point and say これをください (kore wo kudasai - I'll have this)

CALLING THE STAFF:

すみません!
(Sumimasen!)
"Excuse me!"

This is the universal phrase to get staff attention. Say it clearly and they'll come to you.

Alternative:
あの、すみません
(Ano, sumimasen)
"Um, excuse me" - slightly softer

NEVER:
✗ Snap fingers
✗ Wave excessively
✗ Say ちょっと (chotto - hey) rudely
✗ Touch the staff

ORDERING:

STANDARD PATTERN:
すみません、注文をお願いします
(Sumimasen, chūmon wo onegai shimasu)
"Excuse me, I'd like to order please"

Then:
これをください
(Kore wo kudasai)
"I'll have this please"

Or more formally:
これをお願いします
(Kore wo onegai shimasu)
"This please"

QUANTITY:
これを二つください
(Kore wo futatsu kudasai)
"Two of these please"

CONFIRMING THE ORDER:
Staff will repeat:
〜ですね
(~desu ne)
"~, right?"

You respond:
はい、お願いします
(Hai, onegai shimasu)
"Yes, please"

Or:
はい、それでお願いします
(Hai, sore de onegai shimasu)
"Yes, that's it please"

SET MEALS - 定食 (TEISHOKU):

Set meals are excellent value and include:
- Main dish
- Rice (ご飯 - gohan)
- Miso soup (味噌汁 - miso-shiru)
- Pickles (漬物 - tsukemono)
- Sometimes small side dishes

ORDERING A SET:
〜定食をお願いします
(~teishoku wo onegai shimasu)
"~set meal please"

Examples:
- 焼き魚定食 (yakizakana-teishoku) - grilled fish set
- 天ぷら定食 (tempura-teishoku) - tempura set
- 生姜焼き定食 (shōgayaki-teishoku) - ginger pork set

RICE SIZE:
ご飯の量は
(Gohan no ryō wa)
"For the rice amount..."

Options:
- 大盛り (ōmori) - large serving
- 普通 (futsū) - regular
- 少なめ (sukuname) - small amount

BEFORE EATING:

THE ESSENTIAL PHRASE:
いただきます
(Itadakimasu)
"I humbly receive [this meal]"

Say this with hands together in a light prayer gesture before eating. It expresses:
- Gratitude for the food
- Respect for those who prepared it
- Awareness of the life given (plants/animals)
- Appreciation for the meal

WAITING FOR OTHERS:
If eating with others, wait until everyone is served, then one person says:
じゃ、いただきます
(Ja, itadakimasu)
"Well then, let's eat"

Everyone responds:
いただきます
(Itadakimasu)

Then start eating together!

DURING THE MEAL:

REFILLS:
おかわりください
(Okawari kudasai)
"Another serving please" (usually for rice, miso soup)

お水をください
(O-mizu wo kudasai)
"Water please"

COMPLIMENTS:
おいしいです
(Oishii desu)
"It's delicious"

おいしかったです
(Oishikatta desu)
"It was delicious" (past tense)

とてもおいしいです
(Totemo oishii desu)
"It's very delicious"

ASKING FOR ITEMS:
お箸をください
(O-hashi wo kudasai)
"Chopsticks please"

スプーンはありますか
(Supūn wa arimasu ka)
"Do you have a spoon?"

小皿をください
(Ko-zara wo kudasai)
"Small plate please"

CONDIMENTS:
醤油をください
(Shōyu wo kudasai)
"Soy sauce please"

塩はありますか
(Shio wa arimasu ka)
"Do you have salt?"

わさび抜きで
(Wasabi-nuki de)
"Without wasabi please"

ISSUES:

IF SOMETHING'S WRONG:
すみません、これは注文していません
(Sumimasen, kore wa chūmon shite imasen)
"Excuse me, I didn't order this"

もう少し待ちます
(Mō sukoshi machimasu)
"I'll wait a bit more" (if food is late)

ALLERGIES:
アレルギーがあります
(Arerugī ga arimasu)
"I have allergies"

〜が食べられません
(~ga taberaremasen)
"I can't eat ~"

Examples:
- 卵 (tamago) - eggs
- 乳製品 (nyūseihin) - dairy
- 小麦 (komugi) - wheat
- ナッツ (nattsu) - nuts
- 海老 (ebi) - shrimp

DIETARY RESTRICTIONS:
ベジタリアンです
(Bejitarian desu)
"I'm vegetarian"

ビーガンです
(Bīgan desu)
"I'm vegan"

豚肉は食べられません
(Butaniku wa taberaremasen)
"I can't eat pork"

ハラールフードはありますか
(Harāru fūdo wa arimasu ka)
"Do you have halal food?"

FINISHING THE MEAL:

THE GRATITUDE PHRASE:
ごちそうさまでした
(Gochisōsama deshita)
"Thank you for the meal"

Say this:
- With hands together (light prayer gesture)
- When completely finished eating
- Before leaving the table
- To the staff when leaving

Literally means "it was a feast," expressing deep gratitude for the meal.

FULL VERSION:
おいしかったです。ごちそうさまでした
(Oishikatta desu. Gochisōsama deshita)
"It was delicious. Thank you for the meal"

PAYING THE BILL:

ASKING FOR THE CHECK:
お会計お願いします
(O-kaikei onegai shimasu)
"Check please"

お勘定お願いします
(O-kanjō onegai shimasu)
"Bill please" (alternative)

IMPORTANT DIFFERENCES FROM WESTERN RESTAURANTS:

1. PAY AT THE REGISTER:
Most Japanese restaurants don't bring the bill to your table!
- Take the receipt to the front register
- Pay there when leaving
- Don't wait at your table for the bill

2. NO TIPPING:
Tipping is NOT done in Japan!
- Can be seen as insulting
- Service is included
- Simply pay the exact amount
- Say ありがとうございました (thank you) when leaving

AT THE REGISTER:
Hand your receipt and say:
これでお願いします
(Kore de onegai shimasu)
"This please"

Or simply hand it without saying anything.

PAYMENT METHODS:
現金で
(Genkin de)
"Cash"

カードで
(Kādo de)
"By card"

ペイペイで
(Peipei de)
"By PayPay" (popular mobile payment)

SPLITTING THE BILL:
別々でお願いします
(Betsubetsu de onegai shimasu)
"Separately please"

割り勘で
(Warikan de)
"Split the bill" (Dutch treat)

Note: Many restaurants don't easily split bills, so often one person pays and friends settle up outside.

RECEIVING CHANGE:
Staff will count out your change on a small tray:
〜円のお返しです
(~en no o-kaeshi desu)
"~yen is your change"

Take it from the tray (don't hand money directly hand-to-hand).

LEAVING THE RESTAURANT:

STAFF WILL SAY:
ありがとうございました
(Arigatō gozaimashita)
"Thank you very much"

またお越しください
(Mata o-koshi kudasai)
"Please come again"

YOU CAN RESPOND:
ごちそうさまでした
(Gochisōsama deshita)
"Thank you for the meal"

おいしかったです
(Oishikatta desu)
"It was delicious"

Or simply:
ありがとうございました
(Arigatō gozaimashita)
"Thank you very much"

COMMON RESTAURANT MISTAKES:

✗ Tipping (not done!)
✓ Pay exact amount, no tip

✗ Waiting at table for bill
✓ Take receipt to front register

✗ Calling waiter loudly or rudely
✓ Say すみません politely

✗ Sticking chopsticks upright in rice
✓ Place on chopstick rest or parallel on bowl

✗ Passing food chopstick-to-chopstick
✓ Place on plate for others to pick up

✗ Pouring soy sauce on rice
✓ Use for dipping sashimi/sushi only

✗ Speaking loudly in restaurants
✓ Keep voice moderate, quiet conversations

SPECIAL RESTAURANT TYPES:

回転寿司 (KAITEN-ZUSHI) - CONVEYOR BELT SUSHI:
- Plates travel on a belt
- Take what you want
- Count plates at end for bill
- Different plate colors = different prices
- Order from tablet if available

ファミレス (FAMIRESU) - FAMILY RESTAURANT:
- Denny's, Gusto, Saizeriya style
- Push button to call staff
- Drink bar (soft drink buffet)
- Photo menus
- Very casual

居酒屋 (IZAKAYA) - JAPANESE PUB:
- Order drinks first
- Order food gradually throughout meal
- Sharing style (small plates)
- Otōshi (お通し) - small appetizer automatically brought (charged on bill)
- Lively, social atmosphere

焼肉 (YAKINIKU) - JAPANESE BBQ:
- Cook meat yourself at table
- Don't burn it!
- Dip in sauce
- Order by number of pieces
- Draft beer popular here

CHOPSTICK ETIQUETTE:

PROPER USE:
✓ Rest on chopstick rest (箸置き - hashioki)
✓ Pick up food cleanly
✓ Bring food to mouth, don't lean down
✓ Use serving chopsticks for shared dishes (取り箸 - torihashi)

TABOOS (箸のタブー - HASHI NO TABŪ):
✗ 刺し箸 (sashi-bashi) - stabbing food
✗ 寄せ箸 (yose-bashi) - pulling dish with chopsticks
✗ 迷い箸 (mayoi-bashi) - hovering over dishes indecisively
✗ 渡し箸 (watashi-bashi) - laying chopsticks across bowl
✗ 仏箸 (hotoke-bashi) - sticking upright in rice (funeral ritual!)
✗ 拾い箸 (hiroi-bashi) - passing food chopstick-to-chopstick (funeral ritual!)

These last two are especially serious taboos as they mimic funeral rituals!

SOUP ETIQUETTE:

MISO SOUP:
- Lift bowl to mouth
- Drink directly from bowl
- Use chopsticks for solid ingredients
- Slurp slightly is okay
- Finish completely (shows you enjoyed it)

RICE BOWL:
- Hold bowl in left hand
- Eat with chopsticks in right hand
- Bring bowl close to mouth
- Never leave rice on table and lean down to eat

PRACTICAL PHRASES SUMMARY:

ENTERING:
- (Staff says) いらっしゃいませ
- 二人です (Futari desu - Two people)
- 禁煙席でお願いします (Kin'en-seki de onegai shimasu - Non-smoking please)

ORDERING:
- すみません、注文をお願いします (Order please)
- これをください (I'll have this)
- おすすめは何ですか (What do you recommend?)

DURING MEAL:
- いただきます (Before eating)
- おいしいです (It's delicious)
- お水をください (Water please)
- おかわりください (Another serving please)

FINISHING:
- ごちそうさまでした (Thank you for the meal)
- お会計お願いします (Check please)
- (Pay at register, no tipping!)

LEAVING:
- ありがとうございました (Thank you very much)

PRACTICE CONVERSATIONS:

CONVERSATION 1 - Arriving:
Staff: いらっしゃいませ。何名様ですか
       (Irasshaimase. Nan-mei-sama desu ka)
       "Welcome. How many people?"

You: 二人です
     (Futari desu)
     "Two people"

Staff: 禁煙席でよろしいですか
       (Kin'en-seki de yoroshii desu ka)
       "Is non-smoking okay?"

You: はい、お願いします
     (Hai, onegai shimasu)
     "Yes, please"

CONVERSATION 2 - Ordering:
You: すみません
     (Sumimasen)
     "Excuse me"

Staff: はい、ご注文をどうぞ
       (Hai, go-chūmon wo dōzo)
       "Yes, please order"

You: このてんぷら定食をお願いします
     (Kono tempura-teishoku wo onegai shimasu)
     "This tempura set meal please"

Staff: ご飯の量は大盛りになさいますか
       (Gohan no ryō wa ōmori ni nasaimasu ka)
       "Would you like a large serving of rice?"

You: いいえ、普通でお願いします
     (Iie, futsū de onegai shimasu)
     "No, regular please"

Staff: かしこまりました
       (Kashikomarimashita)
       "Certainly"

CONVERSATION 3 - During meal:
You: すみません、お水をください
     (Sumimasen, o-mizu wo kudasai)
     "Excuse me, water please"

Staff: はい、少々お待ちください
       (Hai, shōshō o-machi kudasai)
       "Yes, please wait a moment"

[Later]
You: おいしかったです
     (Oishikatta desu)
     "It was delicious"

Staff: ありがとうございます
       (Arigatō gozaimasu)
       "Thank you very much"

CONVERSATION 4 - Paying:
You: すみません、お会計お願いします
     (Sumimasen, o-kaikei onegai shimasu)
     "Excuse me, check please"

Staff: はい、こちらレジでお願いします
       (Hai, kochira reji de onegai shimasu)
       "Yes, please pay at the register"

[At register]
Staff: 2,500円になります
       (Ni-sen go-hyaku-en ni narimasu)
       "That will be 2,500 yen"

You: カードでお願いします
     (Kādo de onegai shimasu)
     "By card please"

Staff: ありがとうございました。またお越しください
       (Arigatō gozaimashita. Mata o-koshi kudasai)
       "Thank you very much. Please come again"

You: ごちそうさまでした
     (Gochisōsama deshita)
     "Thank you for the meal"

THE BOTTOM LINE:

Japanese dining etiquette emphasizes:
1. Gratitude (いただきます and ごちそうさまでした)
2. Cleanliness (using o-shibori, not mixing foods carelessly)
3. Respect (proper chopstick use, quiet conversation)
4. Awareness (watching staff signals, appropriate phrases)
5. Simplicity (no tipping, straightforward payment)

Mastering these phrases and customs shows cultural respect and makes dining experiences smooth and enjoyable. Japanese people appreciate when foreigners make the effort to follow proper etiquette—even if you make mistakes, the attempt is valued!

Remember: When in doubt, observe others and follow their lead. Japanese dining culture has developed over centuries to create harmony and show mutual respect!''',
          vocabulary: [
            'いただきます (itadakimasu) - phrase before eating',
            'ごちそうさまでした (gochisōsama deshita) - phrase after eating',
            'ちゅうもん (chūmon) - order',
            'かいけい (kaikei) - bill, check',
            'おしぼり (o-shibori) - wet towel',
            'おすすめ (osusume) - recommendation',
            'ていしょく (teishoku) - set meal',
            'おかわり (okawari) - second serving, refill',
            'わりかん (warikan) - splitting the bill',
            'おはし (o-hashi) - chopsticks',
          ],
          examples: [
            ExampleItem(
                japanese: 'すみません、ちゅうもんをおねがいします',
                romaji: 'Sumimasen, chūmon wo onegai shimasu',
                english: 'Excuse me, I\'d like to order please'),
            ExampleItem(
                japanese: 'おすすめはなんですか',
                romaji: 'Osusume wa nan desu ka',
                english: 'What do you recommend?'),
            ExampleItem(
                japanese: 'おかいけいおねがいします',
                romaji: 'O-kaikei onegai shimasu',
                english: 'Check please'),
            ExampleItem(
                japanese: 'べつべつでおねがいします',
                romaji: 'Betsubetsu de onegai shimasu',
                english: 'Separately please (split bill)'),
            ExampleItem(
                japanese: 'これはからいですか',
                romaji: 'Kore wa karai desu ka',
                english: 'Is this spicy?'),
          ],
          practice: [
            PracticeItem(
              question: 'What should you say BEFORE starting to eat?',
              options: ['ごちそうさまでした', 'いただきます', 'おいしいです', 'すみません'],
              correctAnswer: 1,
              explanation:
                  'いただきます (itadakimasu) is said BEFORE eating to express gratitude for the meal. It shows appreciation for the food, those who prepared it, and the life given. Say it with hands together in a light prayer gesture. ごちそうさまでした is said AFTER eating.',
            ),
            PracticeItem(
              question: 'How do you properly pay at most Japanese restaurants?',
              options: [
                'Leave money on the table with tip',
                'Wait for staff to bring bill to table and pay there',
                'Take receipt to front register and pay there (no tip)',
                'Pay the waiter directly when they bring the check'
              ],
              correctAnswer: 2,
              explanation:
                  'In most Japanese restaurants, you take your receipt (伝票 - denpyō) to the front register and pay there. Don\'t wait at your table for the bill to be brought to you! Also, NEVER tip—tipping is not part of Japanese culture and can be seen as insulting. Service is included in the price.',
            ),
            PracticeItem(
              question:
                  'Why should you NEVER stick chopsticks upright in rice?',
              options: [
                'It makes the rice taste bad',
                'It\'s bad luck',
                'It resembles a funeral ritual and is highly disrespectful',
                'It\'s just old-fashioned advice'
              ],
              correctAnswer: 2,
              explanation:
                  'Sticking chopsticks upright in rice (仏箸 - hotoke-bashi) mimics a funeral ritual where rice is offered to the deceased. This is one of the most serious chopstick taboos! Similarly, passing food chopstick-to-chopstick resembles passing bones at cremation ceremonies. Both are deeply disrespectful in dining contexts.',
            ),
          ],
        ),
        ContentSection(
          id: 'popular_dishes',
          title: 'Popular Japanese Dishes - From Street Food to Fine Dining',
          content:
              '''Japanese cuisine offers incredible variety, from casual street food to elaborate kaiseki meals. Understanding popular dishes helps you order confidently and appreciate Japanese culinary culture.

RICE DISHES - ご飯物 (GOHAN-MONO):

丼物 (DONBURI-MONO) - RICE BOWL DISHES:
Large bowl of rice with toppings, eaten with chopsticks

牛丼 (GYŪ'DON) - BEEF BOWL:
- Thinly sliced beef and onions
- Simmered in sweet-salty sauce
- Served over rice
- Fast food staple (Yoshinoya, Sukiya, Matsuya)
- Quick, cheap, filling
- Popular with salarymen

親子丼 (OYAKODON) - "PARENT-CHILD BOWL":
- Chicken and egg over rice
- Name: parent (chicken) and child (egg)
- Fluffy scrambled egg texture
- Sweet soy-based sauce
- Comfort food

天丼 (TENDON) - TEMPURA BOWL:
- Shrimp and vegetable tempura
- Sweet-savory sauce
- Served over rice
- Crispy and satisfying

カツ丼 (KATSUDON) - PORK CUTLET BOWL:
- Breaded deep-fried pork cutlet
- Cooked with egg and onions
- Sweet sauce
- Very filling
- Popular before exams (勝つ katsu = "to win")

うな丼 (UNADON) - EEL BOWL:
- Grilled freshwater eel
- Sweet kabayaki sauce
- Expensive delicacy
- Eaten for stamina in summer
- Traditionally on "Day of the Ox"

CURRY - カレー (KARĒ):

日本式カレー (NIHON-SHIKI KARĒ) - JAPANESE CURRY:
Very different from Indian curry!

Characteristics:
- Thick, gravy-like consistency
- Mild, slightly sweet
- Served over rice
- Often with fukujinzuke (pickled vegetables)

Types:
カレーライス (karē-raisu) - standard curry rice
カツカレー (katsu-karē) - with pork cutlet
チキンカレー (chikin-karē) - with chicken
野菜カレー (yasai-karē) - vegetable curry
シーフードカレー (shīfūdo-karē) - seafood curry

Spice levels:
甘口 (amakuchi) - mild/sweet
中辛 (chūkara) - medium spicy
辛口 (karakuchi) - spicy/hot

Popular chains: CoCo Ichibanya, Go! Go! Curry

FRIED FOODS - 揚げ物 (AGEMONO):

天ぷら (TEMPURA):
- Light batter-fried seafood and vegetables
- Served with tentsuyu dipping sauce
- Grated daikon radish
- High-quality restaurants use sesame oil
- Eat immediately while crispy!

Common items:
- 海老 (ebi) - shrimp
- かぼちゃ (kabocha) - pumpkin
- なす (nasu) - eggplant
- さつまいも (satsumaimo) - sweet potato
- 獅子唐 (shishitō) - small green peppers

とんかつ (TONKATSU) - PORK CUTLET:
- Thick pork loin, breaded and deep-fried
- Crispy outside, juicy inside
- Served with:
  - Shredded cabbage
  - Tonkatsu sauce (thick, sweet-savory)
  - Rice and miso soup

Quality grades:
- ロース (rōsu) - loin, leaner
- ヒレ (hire) - tenderloin, most tender

唐揚げ (KARA-AGE) - FRIED CHICKEN:
- Bite-sized chicken pieces
- Marinated in soy sauce, ginger, garlic
- Light flour coating
- Crispy and juicy
- Popular izakaya dish
- Often served with lemon

コロッケ (KOROKKE) - CROQUETTE:
- Mashed potato filled, breaded and fried
- Sometimes contains meat or vegetables
- Street food snack
- Eat walking around (though walking while eating is changing social norms)

NOODLE DISHES - 麺類 (MENRUI):

ラーメン (RAMEN):
Regional varieties throughout Japan!

東京ラーメン (TŌKYŌ RAMEN):
- Soy sauce base (醤油 - shōyÅ«)
- Clear brown broth
- Thin noodles
- Toppings: chashu pork, menma (bamboo), nori, egg

札幌ラーメン (SAPPORO RAMEN):
- Miso base (味噌)
- Rich, hearty broth
- Thick noodles
- Butter and corn toppings
- Developed for cold Hokkaido winters

博多ラーメン (HAKATA RAMEN):
- Tonkotsu base (pork bone - とんこつ)
- Creamy white broth
- Thin, straight noodles
- Simple toppings
- Noodles firmness: バリカタ (barikata - very firm)

つけ麺 (TSUKEMEN) - DIPPING NOODLES:
- Cold noodles served separately
- Hot concentrated broth for dipping
- Slurp noodles from broth
- Very popular in summer

焼きそば (YAKISOBA):
- Stir-fried wheat noodles
- Vegetables and meat
- Tangy-sweet sauce
- Festival food
- Sometimes served in a hot dog bun (焼きそばパン)!

HOTPOT - 鍋物 (NABEMONO):

すき焼き (SUKIYAKI):
- Thinly sliced beef
- Vegetables, tofu, noodles
- Sweet soy-based broth
- Dip in raw beaten egg before eating
- Eaten from shared pot
- Winter comfort food

しゃぶしゃぶ (SHABU-SHABU):
- Name mimics swishing sound
- Thinly sliced beef or pork
- Quick-cook in boiling broth
- Dip in ponzu (citrus) or sesame sauce
- Lighter than sukiyaki
- Vegetables added too

ちゃんこ鍋 (CHANKO-NABE):
- Sumo wrestler stew!
- Chicken, fish, vegetables, tofu
- Protein-rich
- Group meal
- Various broth types

もつ鍋 (MOTSU-NABE):
- Beef or pork offal/intestines
- Cabbage and chives
- Rich, garlicky broth
- Fukuoka specialty
- Finish with noodles in remaining broth

GRILLED DISHES - 焼き物 (YAKIMONO):

焼き鳥 (YAKITORI) - GRILLED CHICKEN SKEWERS:
Popular izakaya dish!

Parts:
- もも (momo) - thigh, juicy
- むね (mune) - breast, lean
- ねぎま (negima) - chicken and leek
- つくね (tsukune) - chicken meatball
- かわ (kawa) - skin, crispy
- レバー (rebā) - liver
- ハツ (hatsu) - heart
- 軟骨 (nankotsu) - cartilage, crunchy

Flavors:
- 塩 (shio) - salt
- たれ (tare) - sweet soy glaze

お好み焼き (OKONOMIYAKI) - SAVORY PANCAKE:
Literal meaning: "how you like it"

Osaka style:
- Mixed batter with ingredients
- Cabbage base
- Your choice of meat/seafood
- Topped with:
  - Okonomiyaki sauce
  - Mayonnaise (drizzled)
  - Aonori (green seaweed flakes)
  - Katsuobushi (bonito flakes that "dance")

Hiroshima style:
- Layered, not mixed
- Noodles included
- More complex preparation

たこ焼き (TAKOYAKI) - OCTOPUS BALLS:
- Wheat flour batter
- Octopus piece inside
- Spherical shape
- Cooked in special pan
- Topped with sauce, mayo, bonito flakes
- Osaka street food icon

SEAFOOD - 魚介類 (GYOKAIRUI):

寿司 (SUSHI):
Already covered in basics, but popular types:

握り寿司 (NIGIRI-ZUSHI):
Most common sushi restaurant style
- まぐろ (maguro) - tuna
- サーモン (sāmon) - salmon
- はまち (hamachi) - yellowtail
- いか (ika) - squid
- たこ (tako) - octopus
- えび (ebi) - shrimp
- うに (uni) - sea urchin (expensive!)
- いくら (ikura) - salmon roe

巻き寿司 (MAKI-ZUSHI):
Rolled sushi
- 鉄火巻き (tekka-maki) - tuna roll
- かっぱ巻き (kappa-maki) - cucumber roll
- カリフォルニアロール - California roll (reverse inside-out)

刺身 (SASHIMI):
Pure sliced raw fish, no rice
- Often served as appetizer
- Eat with wasabi and soy sauce
- Garnished with daikon radish
- Shiso leaf for freshness

鰻 (UNAGI) - FRESHWATER EEL:
- Grilled with sweet kabayaki sauce
- うな重 (una-jū) - eel over rice in lacquer box
- Expensive delicacy
- Believed to provide stamina

STREET FOOD - 屋台 (YATAI):

たい焼き (TAIYAKI):
- Fish-shaped cake
- Filled with sweet red bean paste
- Sometimes custard or chocolate
- Crispy outside, soft inside
- Popular winter snack

大判焼き (ŌBANYAKI) / 今川焼き (IMAGAWAYAKI):
- Round griddle cake
- Red bean filling
- Similar to taiyaki but round
- Regional names vary

焼き芋 (YAKI-IMO) - ROASTED SWEET POTATO:
- Roasted whole
- Sweet, caramelized
- Sold from trucks with distinctive call
- Autumn/winter treat
- Very sweet, almost honey-like

たこせん (TAKOSEN):
- Takoyaki on rice cracker
- Pressed together
- Festival food
- Crunchy and savory

FAST FOOD - ファーストフード:

牛丼 (GYŪDON) CHAINS:
- Yoshinoya (吉野家)
- Sukiya (すき家)
- Matsuya (松屋)
Fast, cheap, filling beef bowls

うどん/そば STANDS:
- Standing only
- Quick meals
- Train stations
- Very affordable

おにぎり (ONIGIRI) - RICE BALLS:
Convenience store staple!

Popular fillings:
- 鮭 (sake) - salmon
- ツナマヨ (tsuna-mayo) - tuna mayonnaise
- 明太子 (mentaiko) - spicy cod roe
- 梅 (ume) - pickled plum
- 昆布 (konbu) - kelp
- おかか (okaka) - bonito flakes

How to open:
1. Read numbers on wrapper (usually 1, 2, 3)
2. Pull tab 1 down
3. Pull tabs 2 and 3 sideways
4. Seaweed wraps around rice
5. Perfect portable meal!

弁当 (BENTŌ) - BOXED MEALS:
Compartmentalized lunch boxes

Types:
- 幕の内弁当 (makunouchi-bentō) - traditional variety
- 海苔弁 (nori-ben) - seaweed and fried fish
- 唐揚げ弁当 (kara-age-bentō) - fried chicken
- サンドイッチ (sandoitchi) - Japanese sandwiches (edges cut off, very soft bread)

SWEETS - 和菓子 & 洋菓子:

和菓子 (WAGASHI) - TRADITIONAL SWEETS:

どら焼き (DORAYAKI):
- Two pancakes
- Red bean paste filling
- Doraemon's favorite!

大福 (DAIFUKU):
- Mochi (rice cake)
- Sweet filling inside
- Soft and chewy
- いちご大福 (ichigo-daifuku) - with strawberry

団子 (DANGO):
- Rice flour dumplings on stick
- 花見団子 (hanami-dango) - three colored for spring
- みたらし団子 (mitarashi-dango) - sweet soy glaze

羊羹 (YŌKAN):
- Thick red bean paste jelly
- Dense, sweet
- Often given as gifts
- Cut into slices

洋菓子 (YŌGASHI) - WESTERN-STYLE SWEETS:

ショートケーキ (SHŌTO-KĒKI):
- Strawberry sponge cake
- Japanese-style
- Christmas cake tradition!

メロンパン (MERON-PAN):
- Sweet bread
- Cookie-like top
- Melon pattern (not melon flavor usually!)

クレープ (KURĒPU):
- Japanese-style crepes
- Folded into cone
- Multiple toppings and fillings
- Harajuku specialty

SEASONAL FOODS - 季節の食べ物:

春 (SPRING):
- 桜餅 (sakura-mochi) - cherry blossom rice cake
- 筍 (takenoko) - bamboo shoots
- イチゴ (ichigo) - strawberries

夏 (SUMMER):
- 冷やし中華 (hiyashi-chūka) - cold ramen
- かき氷 (kaki-gōri) - shaved ice
- 鰻 (unagi) - eel for stamina
- そうめん (sōmen) - cold thin noodles

秋 (AUTUMN):
- 栗 (kuri) - chestnuts
- 秋刀魚 (sanma) - Pacific saury fish
- 松茸 (matsutake) - expensive mushrooms

冬 (WINTER):
- おでん (oden) - winter stew
- 鍋物 (nabemono) - hotpots
- 肉まん (nikuman) - steamed pork buns
- 焼き芋 (yaki-imo) - roasted sweet potato

ORDERING TIPS:

SET PHRASES:
これは何ですか
(Kore wa nan desu ka)
"What is this?"

おすすめは何ですか
(Osusume wa nan desu ka)
"What do you recommend?"

人気メニューをください
(Ninki-menyū wo kudasai)
"Popular menu item please"

FOOD DESCRIPTIONS:
辛い (karai) - spicy
甘い (amai) - sweet
しょっぱい (shoppai) - salty
酸っぱい (suppai) - sour
苦い (nigai) - bitter

柔らかい (yawarakai) - soft, tender
硬い (katai) - hard, tough
熱い (atsui) - hot (temperature)
冷たい (tsumetai) - cold

PORTION SIZES:
大盛り (ōmori) - large
普通 (futsū) - regular
小 (shō) - small
特盛り (tokumori) - extra large

THE BOTTOM LINE:

Japanese cuisine offers incredible diversity:
1. Regional specialties (ramen variations, local dishes)
2. Seasonal awareness (旬 - shun)
3. Multiple preparation methods (grilled, fried, raw, simmered)
4. Street food to fine dining
5. Traditional and modern fusion

Understanding popular dishes helps you:
- Order confidently at restaurants
- Appreciate regional variations
- Engage in food conversations
- Show cultural interest and respect
- Enjoy the full range of Japanese culinary culture

Food is central to Japanese culture—knowing what to order and how to talk about it opens doors to deeper cultural understanding and meaningful social connections!''',
          vocabulary: [
            'どんぶり (donburi) - rice bowl dish',
            'てんぷら (tempura) - battered and fried',
            'ラーメン (rāmen) - Chinese-style noodles',
            'なべもの (nabemono) - hotpot dishes',
            'やきとり (yakitori) - grilled chicken skewers',
            'すし (sushi) - vinegared rice with fish',
            'さしみ (sashimi) - sliced raw fish',
            'おこのみやき (okonomiyaki) - savory pancake',
            'べんとう (bentō) - boxed meal',
            'わがし (wagashi) - traditional Japanese sweets',
          ],
          examples: [
            ExampleItem(
                japanese: 'ぎゅうどんをおねがいします',
                romaji: 'Gyūdon wo onegai shimasu',
                english: 'Beef bowl please'),
            ExampleItem(
                japanese: 'ラーメンのおすすめはなんですか',
                romaji: 'Rāmen no osusume wa nan desu ka',
                english: 'What ramen do you recommend?'),
            ExampleItem(
                japanese: 'これはからいですか',
                romaji: 'Kore wa karai desu ka',
                english: 'Is this spicy?'),
            ExampleItem(
                japanese: 'おおもりでおねがいします',
                romaji: 'Ōmori de onegai shimasu',
                english: 'Large size please'),
            ExampleItem(
                japanese: 'しおとたれ、どちらがいいですか',
                romaji: 'Shio to tare, dochira ga ii desu ka',
                english: 'Salt or sauce, which is better?'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the proper way to eat tempura?',
              options: [
                'Let it cool completely before eating',
                'Eat it immediately while hot and crispy',
                'Soak it in sauce for 5 minutes',
                'Eat it with a fork and knife'
              ],
              correctAnswer: 1,
              explanation:
                  'Tempura (天ぷら) should be eaten immediately while hot and crispy! The light batter loses its crispiness quickly. Dip lightly in tentsuyu (dipping sauce) with grated daikon radish. High-quality tempura restaurants serve items one at a time so each piece is fresh and crispy.',
            ),
            PracticeItem(
              question:
                  'What does 親子丼 (oyakodon) literally mean, and what is it?',
              options: [
                'Parent-child bowl: chicken and egg over rice',
                'Friend bowl: mixed vegetables',
                'Family bowl: various meats',
                'Love bowl: heart-shaped ingredients'
              ],
              correctAnswer: 0,
              explanation:
                  '親子丼 (oyakodon) literally means "parent-child bowl"—親 (oya) is parent, 子 (ko) is child! It\'s chicken (parent) and egg (child) cooked together over rice. The name is a play on this relationship. It\'s a popular comfort food with fluffy scrambled eggs in a sweet soy-based sauce.',
            ),
            PracticeItem(
              question:
                  'Why is katsudon (カツ丼) traditionally eaten before exams?',
              options: [
                'It\'s the cheapest option',
                'The word "katsu" (勝つ) means "to win"',
                'It has special brain-boosting ingredients',
                'It\'s the fastest meal to eat'
              ],
              correctAnswer: 1,
              explanation:
                  'カツ丼 (katsudon) is eaten before exams because カツ (katsu) is a homophone for 勝つ (katsu), which means "to win" or "to be victorious." Students eat it hoping for good luck and success. It\'s a breaded pork cutlet bowl with egg—filling and delicious, but the main reason is the lucky wordplay!',
            ),
          ],
        ),
      ],
    );
  }

// TOPIC 9: DIRECTIONS - Complete Enhancement
  static TopicContent _getDirectionsTopic() {
    return TopicContent(
      id: 'directions',
      title: 'Directions',
      description: 'Navigate Japanese cities with confidence',
      color: Colors.teal,
      icon: Icons.navigation,
      sections: [
        ContentSection(
          id: 'basic_directions',
          title: 'Basic Directions - The Foundation of Navigation',
          content:
              '''Understanding directions in Japanese is essential for navigating cities, finding locations, and asking for help. The Japanese direction system is logical and based on clear spatial relationships.

THE FOUR CARDINAL DIRECTIONS - 方位 (HŌI):

Japanese uses the same four cardinal directions as English, with characters derived from Chinese:

北 (KITA) - NORTH:
The character shows two people sitting back-to-back
In ancient times, north was associated with cold and retreat
Used in place names: 北海道 (Hokkaidō - Northern Sea Circuit)

PRONUNCIATION:
きた (kita) - standard reading
ほく (hoku) - in compounds like 北口 (hoku-guchi - north exit)

南 (MINAMI) - SOUTH:
Character shows a plant growing in a greenhouse
Associated with warmth and abundance
Used in place names: 南大阪 (Minami-Ōsaka - South Osaka)

PRONUNCIATION:
みなみ (minami) - standard reading
なん (nan) - in compounds like 南口 (nan-guchi - south exit)

東 (HIGASHI) - EAST:
Character shows sun rising behind a tree
Direction of sunrise
Used in place names: 東京 (Tōkyō - Eastern Capital)

PRONUNCIATION:
ひがし (higashi) - standard reading
とう (tō) - in compounds like 東口 (tō-guchi - east exit)

西 (NISHI) - WEST:
Character originally showed a bird settling in its nest (evening)
Direction of sunset
Used in place names: 西日本 (Nishi-Nihon - West Japan)

PRONUNCIATION:
にし (nishi) - standard reading
せい (sei) - in compounds like 西口 (sei-guchi - west exit)

CULTURAL CONTEXT - CARDINAL DIRECTIONS IN DAILY LIFE:

Japanese people have strong directional awareness!
- Train station exits are named by direction: 北口、南口、東口、西口
- Addresses often reference cardinal directions
- Real estate descriptions emphasize direction (南向き - minami-muki - south-facing is premium)
- Feng shui (風水 - fūsui) influences building orientation

THE COMPOUND DIRECTIONS:

NORTHEAST - 北東 (HOKUTŌ):
Literally: "north-east"
きたひがし (kita-higashi) or ほくとう (hokutō)
The "demon gate" (鬼門 - kimon) direction in traditional belief
Generally considered unlucky

NORTHWEST - 北西 (HOKUSEI):
Literally: "north-west"
きたにし (kita-nishi) or ほくせい (hokusei)

SOUTHEAST - 南東 (NANTŌ):
Literally: "south-east"
みなみひがし (minami-higashi) or なんとう (nantō)

SOUTHWEST - 南西 (NANSEI):
Literally: "south-west"
みなみにし (minami-nishi) or なんせい (nansei)

ASKING ABOUT CARDINAL DIRECTIONS:

どちらの方角ですか
(Dochira no hōgaku desu ka)
"Which direction is it?"

北の方です
(Kita no hō desu)
"It's in the north direction"

駅は南にあります
(Eki wa minami ni arimasu)
"The station is to the south"

RELATIVE DIRECTIONS - 位置 (ICHI):

RIGHT AND LEFT:

右 (MIGI) - RIGHT:
みぎ (migi)
The character shows a hand reaching for mouth (eating with right hand)
Remember: Japanese traditionally wrote right-to-left!

左 (HIDARI) - LEFT:
ひだり (hidari)
The character shows a hand holding a carpenter's square

COMMON CONFUSIONS:
Many learners mix up 右 and 左!

MEMORY TRICK:
右 (migi/right) has 5 strokes
左 (hidari/left) has 5 strokes but with the extra element on the LEFT side

USAGE IN DIRECTIONS:

右に曲がる (migi ni magaru) - turn right
左に曲がる (hidari ni magaru) - turn left
右側 (migi-gawa) - right side
左側 (hidari-gawa) - left side

FRONT AND BACK:

前 (MAE) - FRONT/AHEAD:
まえ (mae)
"In front of" or "ahead"

前に進む (mae ni susumu) - go forward/advance
駅の前 (eki no mae) - in front of the station
まっすぐ前 (massugu mae) - straight ahead

後ろ (USHIRO) - BACK/BEHIND:
うしろ (ushiro)
"Behind" or "in back"

後ろに下がる (ushiro ni sagaru) - step back
建物の後ろ (tatemono no ushiro) - behind the building

ORDERING MATTERS:
In Japanese, you typically describe from the reference point's perspective:
駅の前 (eki no mae) - in front of the station (from station's perspective)
私の前 (watashi no mae) - in front of me

UP AND DOWN:

上 (UE) - ABOVE/UP:
うえ (ue)
Physical position above

上に行く (ue ni iku) - go up
階段を上がる (kaidan wo agaru) - go up the stairs
上の階 (ue no kai) - upper floor

下 (SHITA) - BELOW/DOWN:
した (shita)
Physical position below

下に行く (shita ni iku) - go down
階段を下りる (kaidan wo oriru) - go down the stairs
下の階 (shita no kai) - lower floor

VERTICAL MOVEMENT VERBS:
上がる (agaru) - go up, rise
下りる (oriru) - go down, descend
登る (noboru) - climb (mountains, stairs)

INSIDE AND OUTSIDE:

中 (NAKA) - INSIDE:
なか (naka)
"Inside" or "in"

中に入る (naka ni hairu) - enter, go inside
部屋の中 (heya no naka) - inside the room
建物の中 (tatemono no naka) - inside the building

外 (SOTO) - OUTSIDE:
そと (soto)
"Outside"

外に出る (soto ni deru) - go outside
建物の外 (tatemono no soto) - outside the building

NEAR AND FAR:

近く (CHIKAKU) - NEAR/NEARBY:
ちかく (chikaku)
"Near" or "nearby area"

駅の近く (eki no chikaku) - near the station
ここの近く (koko no chikaku) - near here
近くにあります (chikaku ni arimasu) - it's nearby

遠く (TŌKU) - FAR:
とおく (tōku)
"Far" or "far away"

駅から遠い (eki kara tōi) - far from the station
遠くにあります (tōku ni arimasu) - it's far away

隣 (TONARI) - NEXT TO/BESIDE:
となり (tonari)
"Next to" or "neighboring"

郵便局の隣 (yūbinkyoku no tonari) - next to the post office
隣の建物 (tonari no tatemono) - the building next door

間 (AIDA) - BETWEEN:
あいだ (aida)
"Between" or "among"

銀行と病院の間 (ginkō to byōin no aida) - between the bank and hospital
木の間 (ki no aida) - between the trees

ORDINAL POSITION WORDS:

最初 (SAISHO) - FIRST:
さいしょ (saisho)
"First" or "beginning"

最初の角 (saisho no kado) - first corner
最初の信号 (saisho no shingō) - first traffic light

二番目 (NIBANME) - SECOND:
にばんめ (nibanme)
"Second"

二番目の角を曲がる (nibanme no kado wo magaru) - turn at the second corner

三番目 (SANBANME) - THIRD:
さんばんめ (sanbanme)

四番目 (YONBANME) - FOURTH:
よんばんめ (yonbanme)

Pattern: [Number] + 番目 (banme)

最後 (SAIGO) - LAST:
さいご (saigo)
"Last" or "final"

最後の角 (saigo no kado) - last corner

DISTANCE EXPRESSIONS:

すぐ (SUGU) - IMMEDIATELY/RIGHT AWAY:
Very close, just there

すぐそこです (sugu soko desu) - it's right there
すぐ近く (sugu chikaku) - very close

ちょっと (CHOTTO) - A LITTLE:
Short distance

ちょっと先 (chotto saki) - a little further ahead
ちょっと歩きます (chotto arukimasu) - walk a little

少し (SUKOSHI) - A BIT:
Similar to ちょっと but slightly more formal

少し遠い (sukoshi tōi) - a bit far
少し歩く (sukoshi aruku) - walk a bit

だいぶ (DAIBU) - QUITE/CONSIDERABLY:
Longer distance

だいぶ遠い (daibu tōi) - quite far
だいぶ歩く (daibu aruku) - walk quite a bit

かなり (KANARI) - FAIRLY/CONSIDERABLY:
Even longer distance

かなり遠い (kanari tōi) - fairly far
かなり時間がかかる (kanari jikan ga kakaru) - takes quite a bit of time

TIME-DISTANCE EXPRESSIONS:

徒歩 (TOHO) - ON FOOT:
とほ (toho)
Walking distance measurement

徒歩5分 (toho go-fun) - 5 minutes on foot
徒歩10分くらい (toho juppun kurai) - about 10 minutes on foot

車で (KURUMA DE) - BY CAR:
くるまで (kuruma de)

車で20分 (kuruma de nijuppun) - 20 minutes by car

電車で (DENSHA DE) - BY TRAIN:
でんしゃで (densha de)

電車で30分 (densha de sanjuppun) - 30 minutes by train

COMBINING DIRECTIONS:

Japanese builds complex directions by combining these elements:

まっすぐ行って、二番目の角を右に曲がる
(Massugu itte, nibanme no kado wo migi ni magaru)
"Go straight, and turn right at the second corner"

信号を左に曲がって、少し歩くと左側にあります
(Shingō wo hidari ni magatte, sukoshi aruku to hidari-gawa ni arimasu)
"Turn left at the traffic light, walk a bit, and it's on the left side"

LANDMARK-BASED NAVIGATION:

Japanese directions often use landmarks rather than street names!

コンビニの角 (konbini no kado) - corner with the convenience store
マクドナルドの前 (Makudonarudo no mae) - in front of McDonald's
大きい交差点 (ōkii kōsaten) - the big intersection

COMMON LANDMARKS:
コンビニ (konbini) - convenience store
郵便局 (yūbinkyoku) - post office
銀行 (ginkō) - bank
信号 (shingō) - traffic light
橋 (hashi) - bridge
公園 (kōen) - park
交番 (kōban) - police box

PRACTICE PATTERN:

To internalize directions, practice describing routes:

1. From your home to the station
2. From the station to a restaurant
3. Around your neighborhood

Say them aloud:
家から駅まで、まっすぐ行って、三番目の角を右に曲がります
(Ie kara eki made, massugu itte, sanbanme no kado wo migi ni magarimasu)
"From home to the station, go straight and turn right at the third corner"

COMMON MISTAKES:

✗ 右と左 confused
✓ Practice: 右手 (migite - right hand), 左手 (hidarite - left hand)

✗ 上 (ue) and 下 (shita) in wrong context
✓ Remember: physical position only, not status

✗ Using street names (rare in Japan!)
✓ Use landmarks and block numbers

✗ Forgetting particles: 駅前 (station front)
✓ Correct: 駅の前 (eki no mae - in front of station)

THE BOTTOM LINE:

Japanese direction vocabulary is:
1. Logical and systematic
2. Landmark-based rather than street-name based
3. Relative (from reference point's perspective)
4. Essential for daily navigation
5. Combined with specific distance/time measurements

Master these basics, and you can navigate any Japanese city confidently!''',
          vocabulary: [
            'きた (kita) - north',
            'みなみ (minami) - south',
            'ひがし (higashi) - east',
            'にし (nishi) - west',
            'みぎ (migi) - right',
            'ひだり (hidari) - left',
            'まえ (mae) - front, ahead',
            'うしろ (ushiro) - behind, back',
            'うえ (ue) - above, up',
            'した (shita) - below, down',
            'なか (naka) - inside',
            'そと (soto) - outside',
            'ちかく (chikaku) - near, nearby',
            'とおい (tōi) - far',
          ],
          examples: [
            ExampleItem(
                japanese: 'えきは きたに あります',
                romaji: 'Eki wa kita ni arimasu',
                english: 'The station is to the north'),
            ExampleItem(
                japanese: 'つぎの かどを みぎに まがって ください',
                romaji: 'Tsugi no kado wo migi ni magatte kudasai',
                english: 'Please turn right at the next corner'),
            ExampleItem(
                japanese: 'ぎんこうの となりに あります',
                romaji: 'Ginkō no tonari ni arimasu',
                english: 'It\'s next to the bank'),
            ExampleItem(
                japanese: 'まっすぐ いって、ひだりがわに あります',
                romaji: 'Massugu itte, hidari-gawa ni arimasu',
                english: 'Go straight, and it\'s on the left side'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "turn right" in Japanese?',
              options: ['ひだりに まがる', 'みぎに まがる', 'まっすぐ いく', 'もどる'],
              correctAnswer: 1,
              explanation:
                  'みぎに まがる (migi ni magaru) means "turn right." The particle に (ni) indicates direction, and 曲がる (magaru) means "to turn." Remember: 右 (migi) = right, 左 (hidari) = left. Many learners confuse these two, so practice them together!',
            ),
            PracticeItem(
              question: 'What does 駅の前 (eki no mae) mean?',
              options: [
                'Behind the station',
                'Inside the station',
                'In front of the station',
                'Far from the station'
              ],
              correctAnswer: 2,
              explanation:
                  '駅の前 (eki no mae) means "in front of the station." The particle の (no) shows possession/relationship, and 前 (mae) means "front" or "ahead." This is different from 駅の中 (eki no naka - inside the station) or 駅の後ろ (eki no ushiro - behind the station).',
            ),
          ],
        ),
        ContentSection(
          id: 'giving_directions',
          title: 'Giving and Following Directions - Complete Navigation',
          content:
              '''Being able to give and understand directions is crucial for navigating Japan. This section covers the verbs, phrases, and patterns used in real-world navigation scenarios.

MOVEMENT VERBS - ESSENTIAL FOR DIRECTIONS:

行く (IKU) - TO GO:
いく (iku)
General movement toward a location

まっすぐ行く (massugu iku) - go straight
駅に行く (eki ni iku) - go to the station
ここから行く (koko kara iku) - go from here

来る (KURU) - TO COME:
くる (kuru)
Movement toward the speaker

こっちに来る (kocchi ni kuru) - come this way
駅から来る (eki kara kuru) - come from the station

曲がる (MAGARU) - TO TURN:
まがる (magaru)
Changing direction

右に曲がる (migi ni magaru) - turn right
左に曲がる (hidari ni magaru) - turn left
角を曲がる (kado wo magaru) - turn at the corner

進む (SUSUMU) - TO ADVANCE/PROCEED:
すすむ (susumu)
Moving forward

まっすぐ進む (massugu susumu) - proceed straight
前に進む (mae ni susumu) - advance forward

渡る (WATARU) - TO CROSS:
わたる (wataru)
Crossing over something

橋を渡る (hashi wo wataru) - cross the bridge
道を渡る (michi wo wataru) - cross the street
交差点を渡る (kōsaten wo wataru) - cross the intersection

通る (TŌRU) - TO PASS THROUGH:
とおる (tōru)
Going through or past

トンネルを通る (tonneru wo tōru) - pass through the tunnel
公園を通る (kōen wo tōru) - pass through the park
ここを通る (koko wo tōru) - pass through here

歩く (ARUKU) - TO WALK:
あるく (aruku)
Walking movement

少し歩く (sukoshi aruku) - walk a little
5分歩く (go-fun aruku) - walk for 5 minutes
まっすぐ歩く (massugu aruku) - walk straight

上がる (AGARU) - TO GO UP:
あがる (agaru)
Ascending movement

階段を上がる (kaidan wo agaru) - go up the stairs
坂を上がる (saka wo agaru) - go up the hill
2階に上がる (ni-kai ni agaru) - go up to the 2nd floor

下りる (ORIRU) - TO GO DOWN:
おりる (oriru)
Descending movement

階段を下りる (kaidan wo oriru) - go down the stairs
坂を下りる (saka wo oriru) - go down the hill

降りる (ORIRU) - TO GET OFF:
おりる (oriru)
Same pronunciation, different kanji for vehicles

バスを降りる (basu wo oriru) - get off the bus
電車を降りる (densha wo oriru) - get off the train
次の駅で降りる (tsugi no eki de oriru) - get off at the next station

乗る (NORU) - TO RIDE/GET ON:
のる (noru)
Boarding transportation

電車に乗る (densha ni noru) - get on the train
バスに乗る (basu ni noru) - get on the bus
タクシーに乗る (takushī ni noru) - take a taxi

戻る (MODORU) - TO RETURN/GO BACK:
もどる (modoru)
Returning to previous location

駅に戻る (eki ni modoru) - go back to the station
ここに戻る (koko ni modoru) - come back here

出る (DERU) - TO EXIT/LEAVE:
でる (deru)
Exiting a space

北口から出る (kita-guchi kara deru) - exit from the north exit
建物を出る (tatemono wo deru) - exit the building

入る (HAIRU) - TO ENTER:
はいる (hairu)
Entering a space

建物に入る (tatemono ni hairu) - enter the building
店に入る (mise ni hairu) - enter the store

見える (MIERU) - TO BE VISIBLE:
みえる (mieru)
Something comes into view

右に見えます (migi ni miemasu) - you'll see it on the right
大きいビルが見えます (ōkii biru ga miemasu) - you'll see a big building

着く (TSUKU) - TO ARRIVE:
つく (tsuku)
Reaching destination

駅に着く (eki ni tsuku) - arrive at the station
10分で着きます (juppun de tsukimasu) - arrive in 10 minutes

THE GIVING DIRECTIONS PATTERN:

Basic structure uses て-form (te-form) to connect actions:

[Action 1] + て + [Action 2] + て + [Action 3]

EXAMPLE:
まっすぐ行って、信号を右に曲がって、少し歩いてください
(Massugu itte, shingō wo migi ni magatte, sukoshi aruite kudasai)
"Go straight, turn right at the light, and walk a bit please"

SIMPLE DIRECTION TEMPLATE:

1. Starting point
ここから (koko kara) - from here
駅から (eki kara) - from the station

2. Movement verb + て
行って (itte) - go and...
曲がって (magatte) - turn and...
渡って (watatte) - cross and...

3. Landmark/distance
二番目の角 (nibanme no kado) - second corner
信号 (shingō) - traffic light
少し (sukoshi) - a little

4. Final instruction + ください
右に曲がってください (migi ni magatte kudasai) - please turn right
そこにあります (soko ni arimasu) - it's there

POLITE DIRECTION-GIVING:

POLITE REQUEST FORMS:

~てください (te kudasai) - please do~
Standard polite request

まっすぐ行ってください
(Massugu itte kudasai)
"Please go straight"

右に曲がってください
(Migi ni magatte kudasai)
"Please turn right"

~ていただけますか (te itadakemasu ka) - could you please~?
Very polite request

まっすぐ行っていただけますか
(Massugu itte itadakemasu ka)
"Could you please go straight?"

SOFTENING EXPRESSIONS:

ちょっと (chotto) - a little/just
Makes directions feel less commanding

ちょっとまっすぐ行ってください
(Chotto massugu itte kudasai)
"Just go straight please"

SPECIFIC LANDMARKS IN DIRECTIONS:

信号 (SHINGŌ) - TRAFFIC LIGHT:
しんごう (shingō)
Major landmark in directions

信号を渡る (shingō wo wataru) - cross at the traffic light
二つ目の信号 (futatsu-me no shingō) - second traffic light
信号を右に曲がる (shingō wo migi ni magaru) - turn right at the light

角 (KADO) - CORNER:
かど (kado)
Intersection or corner

角を曲がる (kado wo magaru) - turn at the corner
次の角 (tsugi no kado) - next corner
三番目の角 (sanbanme no kado) - third corner

交差点 (KŌSATEN) - INTERSECTION:
こうさてん (kōsaten)
Larger crossing point

大きい交差点 (ōkii kōsaten) - big intersection
交差点を渡る (kōsaten wo wataru) - cross the intersection
交差点の手前 (kōsaten no temae) - just before the intersection

橋 (HASHI) - BRIDGE:
はし (hashi)

橋を渡る (hashi wo wataru) - cross the bridge
橋の手前 (hashi no temae) - just before the bridge
橋を渡って (hashi wo watatte) - after crossing the bridge

坂 (SAKA) - HILL/SLOPE:
さか (saka)

坂を上がる (saka wo agaru) - go up the hill
坂を下りる (saka wo oriru) - go down the hill

建物 (TATEMONO) - BUILDING:
たてもの (tatemono)

白い建物 (shiroi tatemono) - white building
大きい建物 (ōkii tatemono) - big building
建物の前 (tatemono no mae) - in front of the building

COUNTING BLOCKS/CORNERS:

Japanese uses counters for blocks and corners:

一つ目 (HITOTSU-ME) - FIRST:
ひとつめ (hitotsu-me)

一つ目の角 (hitotsu-me no kado) - first corner
一つ目の信号 (hitotsu-me no shingō) - first traffic light

二つ目 (FUTATSU-ME) - SECOND:
ふたつめ (futatsu-me)

三つ目 (MITTSU-ME) - THIRD:
みっつめ (mittsu-me)

Pattern: Native Japanese numbers + 目 (me - ordinal marker)

COMPLETE DIRECTION EXAMPLES:

EXAMPLE 1 - TO THE POST OFFICE:
この道をまっすぐ行って、二つ目の信号を左に曲がってください。
少し歩くと、右側にコンビニが見えます。
郵便局はそのコンビニの隣です。
(Kono michi wo massugu itte, futatsu-me no shingō wo hidari ni magatte kudasai.
Sukoshi aruku to, migi-gawa ni konbini ga miemasu.
Yūbinkyoku wa sono konbini no tonari desu.)

"Go straight on this street and turn left at the second traffic light.
Walk a bit and you'll see a convenience store on the right.
The post office is next to that convenience store."

EXAMPLE 2 - TO THE STATION:
駅までは徒歩10分くらいです。
この道をまっすぐ行って、大きい交差点を渡ってください。
マクドナルドが見えたら、その角を右に曲がります。
駅は左側にあります。
(Eki made wa toho juppun kurai desu.
Kono michi wo massugu itte, ōkii kōsaten wo watatte kudasai.
Makudonarudo ga mietara, sono kado wo migi ni magarimasu.
Eki wa hidari-gawa ni arimasu.)

"It's about 10 minutes on foot to the station.
Go straight on this street and cross the big intersection.
When you see McDonald's, turn right at that corner.
The station is on the left side."

EXAMPLE 3 - TO A RESTAURANT:
ここから5分くらいです。
この道をまっすぐ行って、橋を渡ってください。
渡ったら、すぐ左に曲がります。
レストランは右側の白い建物の2階にあります。
(Koko kara go-fun kurai desu.
Kono michi wo massugu itte, hashi wo watatte kudasai.
Watattara, sugu hidari ni magarimasu.
Resutoran wa migi-gawa no shiroi tatemono no ni-kai ni arimasu.)

"It's about 5 minutes from here.
Go straight on this street and cross the bridge.
After crossing, turn left immediately.
The restaurant is on the 2nd floor of the white building on the right."

UNDERSTANDING DIRECTIONS - KEY LISTENING PHRASES:

When receiving directions, listen for these key words:

まっすぐ (massugu) - straight → keep going straight
曲がる (magaru) - turn → change direction
渡る (wataru) - cross → cross over something
見える (mieru) - visible → you'll see it
右側/左側 (migi-gawa/hidari-gawa) - right/left side → which side

CONFIRMING UNDERSTANDING:

わかりました (wakarimashita) - I understood
もう一度お願いします (mō ichido onegai shimasu) - once more please
ゆっくり話してください (yukkuri hanashite kudasai) - please speak slowly

ASKING FOR REPETITION:

すみません、もう一度言ってください
(Sumimasen, mō ichido itte kudasai)
"Excuse me, please say it once more"

もう少しゆっくりお願いします
(Mō sukoshi yukkuri onegai shimasu)
"A little slower please"

書いていただけますか
(Kaite itadakemasu ka)
"Could you write it down?"

VISUAL AIDS:

Many Japanese people will:
- Draw a map on paper
- Show Google Maps on their phone
- Walk with you to the destination!

Don't hesitate to ask:
地図を書いていただけますか
(Chizu wo kaite itadakemasu ka)
"Could you draw a map?"

COMMON DIRECTION MISTAKES:

✗ Mixing up 右 (migi) and 左 (hidari)
✓ Repeat back: "右に曲がるんですか" (Turn right, correct?)

✗ Missing て-form connections
✓ Practice: 行って、曲がって、渡って (go, turn, cross)

✗ Using past tense mid-direction
✓ Use present/te-form until final destination

✗ Not clarifying distance
✓ Ask: どのくらいかかりますか (How long does it take?)

PRACTICE CONVERSATIONS:

CONVERSATION 1:
A: すみません、郵便局はどこですか
   (Sumimasen, yūbinkyoku wa doko desu ka)
   "Excuse me, where is the post office?"

B: ここからまっすぐ行って、二つ目の角を右に曲がってください
   (Koko kara massugu itte, futatsu-me no kado wo migi ni magatte kudasai)
   "Go straight from here and turn right at the second corner"

A: 二つ目の角を右ですね
   (Futatsu-me no kado wo migi desu ne)
   "The second corner to the right, correct?"

B: はい、そうです。左側に見えます
   (Hai, sō desu. Hidari-gawa ni miemasu)
   "Yes, that's right. You'll see it on the left side"

A: どのくらいかかりますか
   (Dono kurai kakarimasu ka)
   "How long does it take?"

B: 徒歩5分くらいです
   (Toho go-fun kurai desu)
   "About 5 minutes on foot"

A: ありがとうございます
   (Arigatō gozaimasu)
   "Thank you very much"

CONVERSATION 2:
A: すみません、銀行に行きたいんですが
   (Sumimasen, ginkō ni ikitain desu ga)
   "Excuse me, I want to go to the bank"

B: 銀行ですか。ちょっと遠いですよ
   (Ginkō desu ka. Chotto tōi desu yo)
   "The bank? It's a bit far"

A: どうやって行きますか
   (Dō yatte ikimasu ka)
   "How do I get there?"

B: バスに乗ったほうがいいです。3番のバスです
   (Basu ni notta hō ga ii desu. San-ban no basu desu)
   "You should take a bus. It's bus number 3"

A: バス停はどこですか
   (Basutei wa doko desu ka)
   "Where's the bus stop?"

B: あそこに見えます。駅の前です
   (Asoko ni miemasu. Eki no mae desu)
   "You can see it over there. In front of the station"

THE BOTTOM LINE:

Giving and following directions in Japanese requires:
1. Mastering movement verbs (行く、曲がる、渡る、etc.)
2. Using て-form to connect sequential actions
3. Incorporating landmarks (信号、角、橋)
4. Specifying distance and time (徒歩〜分)
5. Using polite request forms (〜てください)

Practice describing routes you take daily, and you'll build natural fluency in navigation Japanese!''',
        ),
        ContentSection(
          id: 'asking_for_directions',
          title: 'Asking for Directions - Getting Help When Lost',
          content:
              '''Knowing how to ask for directions politely and clearly is essential when navigating Japan. This section covers the essential phrases and strategies for getting help.

THE POLITE OPENER - 尋ね方 (TAZUNEKATA):

Starting with proper politeness is crucial!

すみません (SUMIMASEN):
すみません (sumimasen)
"Excuse me" - universal attention getter

This word is your best friend when asking for help:
- Gets attention politely
- Shows respect
- Softens the request

Usage:
すみません、ちょっといいですか
(Sumimasen, chotto ii desu ka)
"Excuse me, do you have a moment?"

すみません、道を教えていただけますか
(Sumimasen, michi wo oshiete itadakemasu ka)
"Excuse me, could you tell me the way?"

BASIC QUESTION PATTERNS:

WHERE IS ~? - 〜はどこですか:

[Location] + はどこですか
(~wa doko desu ka)
"Where is ~?"

Examples:
駅はどこですか
(Eki wa doko desu ka)
"Where is the station?"

郵便局はどこですか
(Yūbinkyoku wa doko desu ka)
"Where is the post office?"

トイレはどこですか
(Toire wa doko desu ka)
"Where is the toilet?"

この住所はどこですか
(Kono jūsho wa doko desu ka)
"Where is this address?"

HOW DO I GET TO ~? - 〜への行き方:

[Location] + へ(は)どう行きますか
(~e (wa) dō ikimasu ka)
"How do I get to ~?"

Examples:
駅へはどう行きますか
(Eki e wa dō ikimasu ka)
"How do I get to the station?"

東京タワーへの行き方を教えてください
(Tōkyō Tawā e no ikikata wo oshiete kudasai)
"Please tell me how to get to Tokyo Tower"

この住所への行き方がわかりません
(Kono jūsho e no ikikata ga wakarimasen)
"I don't know how to get to this address"

EXPRESSING DESIRE TO GO:

〜に行きたいんですが
(~ni ikitain desu ga)
"I want to go to ~, but..."

The が (ga) at the end softly implies "I need help"

Examples:
銀行に行きたいんですが
(Ginkō ni ikitain desu ga)
"I want to go to the bank (can you help?)"

渋谷駅に行きたいんですが
(Shibuya-eki ni ikitain desu ga)
"I want to go to Shibuya Station (how do I get there?)"

LOOKING FOR SOMETHING SPECIFIC:

〜を探しています
(~wo sagashite imasu)
"I'm looking for ~"

Examples:
コンビニを探しています
(Konbini wo sagashite imasu)
"I'm looking for a convenience store"

この住所を探しているんですが
(Kono jūsho wo sagashiteirun desu ga)
"I'm looking for this address"

SHOWING WRITTEN ADDRESSES:

Many visitors carry written addresses or maps!

この住所に行きたいです
(Kono jūsho ni ikitai desu)
"I want to go to this address"

[Show phone/paper]
ここに行きたいんですが
(Koko ni ikitain desu ga)
"I want to go here"

これはどこですか
(Kore wa doko desu ka)
"Where is this?"

IS IT FAR? - 距離を聞く:

ASKING ABOUT DISTANCE:

遠いですか
(Tōi desu ka)
"Is it far?"

近いですか
(Chikai desu ka)
"Is it near?"

どのくらいかかりますか
(Dono kurai kakarimasu ka)
"How long does it take?"

何分くらいかかりますか
(Nan-pun kurai kakarimasu ka)
"About how many minutes does it take?"

歩いて行けますか
(Aruite ikemasu ka)
"Can I walk there?"

RESPONSES YOU MIGHT HEAR:

近いです (chikai desu) - it's near
遠いです (tōi desu) - it's far
すぐそこです (sugu soko desu) - it's right there
ちょっと遠いです (chotto tōi desu) - it's a bit far
徒歩10分くらいです (toho juppun kurai desu) - about 10 minutes on foot
バスで行ったほうがいいです (basu de itta hō ga ii desu) - you should take a bus

ASKING ABOUT TRANSPORTATION:

どうやって行きますか
(Dō yatte ikimasu ka)
"How do I go?"

電車で行けますか
(Densha de ikemasu ka)
"Can I go by train?"

バスがありますか
(Basu ga arimasu ka)
"Is there a bus?"

タクシーで行ったほうがいいですか
(Takushī de itta hō ga ii desu ka)
"Should I take a taxi?"

何番線に乗りますか
(Nan-bansen ni norimasu ka)
"Which train line do I take?"

どこで乗り換えますか
(Doko de norikaemasu ka)
"Where do I transfer?"

CLARIFYING AND CONFIRMING:

WHEN YOU DON'T UNDERSTAND:

もう一度お願いします
(Mō ichido onegai shimasu)
"Once more please"

ゆっくり話してください
(Yukkuri hanashite kudasai)
"Please speak slowly"

わかりません
(Wakarimasen)
"I don't understand"

英語で言えますか
(Eigo de iemasu ka)
"Can you say it in English?"

書いていただけますか
(Kaite itadakemasu ka)
"Could you write it down?"

地図を書いてもらえますか
(Chizu wo kaite moraemasu ka)
"Could you draw a map?"

CONFIRMING WHAT YOU HEARD:

右に曲がるんですね
(Migi ni magarun desu ne)
"I turn right, correct?"

二つ目の角ですね
(Futatsu-me no kado desu ne)
"The second corner, right?"

信号を渡るんですか
(Shingō wo watarun desu ka)
"I cross at the traffic light?"

まっすぐ行けばいいですか
(Massugu ikeba ii desu ka)
"Should I just go straight?"

USEFUL PHRASES FOR LOST SITUATIONS:

道に迷いました
(Michi ni mayoimashita)
"I'm lost" / "I've lost my way"

今どこにいますか
(Ima doko ni imasu ka)
"Where am I now?"

ここはどこですか
(Koko wa doko desu ka)
"Where is this place?"

駅に戻りたいです
(Eki ni modoritai desu)
"I want to go back to the station"

地図で見せてもらえますか
(Chizu de misete moraemasu ka)
"Could you show me on a map?"

ASKING LOCALS VS ASKING STAFF:

WHEN ASKING PEOPLE ON THE STREET:

People may:
✓ Draw you a map
✓ Walk you there (especially in smaller towns!)
✓ Show you on their phone
✗ Not speak English

Be prepared with:
- Written address in Japanese
- Screenshot of destination on phone
- Google Maps open

WHEN ASKING STATION STAFF:

駅員さん、すみません
(Eki-in-san, sumimasen)
"Station staff, excuse me"

[Show ticket/phone]
この切符で行けますか
(Kono kippu de ikemasu ka)
"Can I go with this ticket?"

どのホームですか
(Dono hōmu desu ka)
"Which platform?"

WHEN ASKING IN STORES/SHOPS:

店員さん、すみません
(Ten'in-san, sumimasen)
"Shop staff, excuse me"

一番近いコンビニはどこですか
(Ichiban chikai konbini wa doko desu ka)
"Where's the nearest convenience store?"

ASKING AT KŌBAN (POLICE BOX):

Japanese police boxes (交番 - kōban) are excellent for directions!

すみません、道を教えてください
(Sumimasen, michi wo oshiete kudasai)
"Excuse me, please tell me the way"

Police officers:
- Have detailed local maps
- Are trained to give directions
- Are very helpful to tourists
- May speak some English

SPECIFIC LOCATION QUESTIONS:

BANKS (銀行 - GINKŌ):

一番近い銀行はどこですか
(Ichiban chikai ginkō wa doko desu ka)
"Where's the nearest bank?"

ATMはありますか
(ATM wa arimasu ka)
"Is there an ATM?"

CONVENIENCE STORES (コンビニ):

この近くにコンビニはありますか
(Kono chikaku ni konbini wa arimasu ka)
"Is there a convenience store nearby?"

RESTAURANTS (レストラン):

おすすめのレストランはどこですか
(Osusume no resutoran wa doko desu ka)
"Where's a recommended restaurant?"

この辺に食事できるところはありますか
(Kono hen ni shokuji dekiru tokoro wa arimasu ka)
"Is there a place to eat around here?"

TOILETS (トイレ):

トイレはどこですか
(Toire wa doko desu ka)
"Where's the toilet?"

公衆トイレはありますか
(Kōshū toire wa arimasu ka)
"Is there a public toilet?"

HOTELS (ホテル):

[Hotel name]はどこですか
([Hotel name] wa doko desu ka)
"Where is [Hotel name]?"

TOURIST ATTRACTIONS:

[Attraction]への行き方を教えてください
([Attraction] e no ikikata wo oshiete kudasai)
"Please tell me how to get to [Attraction]"

EMERGENCY SITUATIONS:

病院はどこですか
(Byōin wa doko desu ka)
"Where's the hospital?"

救急車を呼んでください
(Kyūkyūsha wo yonde kudasai)
"Please call an ambulance"

警察を呼んでください
(Keisatsu wo yonde kudasai)
"Please call the police"

助けてください
(Tasukete kudasai)
"Please help me"

EXPRESSING GRATITUDE:

After receiving directions:

ありがとうございます
(Arigatō gozaimasu)
"Thank you very much"

どうもありがとうございます
(Dōmo arigatō gozaimasu)
"Thank you very much indeed"

助かりました
(Tasukarimashita)
"You've saved me" / "That helps a lot"

親切にどうも
(Shinsetsu ni dōmo)
"Thank you for your kindness"

CULTURAL NOTES - JAPANESE HELPFULNESS:

Japanese people are generally very helpful with directions, but:

1. Language barrier: Many may not speak English
2. Time constraints: People rushing may not stop
3. Uncertainty: Japanese prefer not to give wrong information
4. Over-helpfulness: Some may walk you there even if it's far!

RESPECT THEIR TIME:
If someone says わかりません (I don't know), thank them and ask someone else
Don't insist or argue

MODERN TECHNOLOGY:

SMARTPHONE PHRASES:

スマホで見せてもいいですか
(Sumaho de misete mo ii desu ka)
"May I show you on my smartphone?"

グーグルマップで見てもらえますか
(Gūguru Mappu de mite moraemasu ka)
"Could you look at it on Google Maps?"

Wi-Fiはありますか
(Wi-Fi wa arimasu ka)
"Is there Wi-Fi?"

SCREENSHOT STRATEGY:
Before traveling, screenshot:
- Hotel address in Japanese
- Main destinations
- Emergency contacts
- Important phrases

PRACTICE SCENARIOS:

SCENARIO 1 - Lost near station:
You: すみません、道に迷いました。駅に戻りたいんですが
     (Sumimasen, michi ni mayoimashita. Eki ni modoritain desu ga)
     "Excuse me, I'm lost. I want to go back to the station"

Local: 駅ですか。ここからまっすぐ行けばいいですよ
       (Eki desu ka. Koko kara massugu ikeba ii desu yo)
       "The station? Just go straight from here"

You: どのくらいかかりますか
     (Dono kurai kakarimasu ka)
     "How long does it take?"

Local: 5分くらいです
       (Go-fun kurai desu)
       "About 5 minutes"

You: ありがとうございます
     (Arigatō gozaimasu)
     "Thank you very much"

SCENARIO 2 - Looking for restaurant:
You: すみません、この住所のレストランに行きたいんですが
     [Shows phone]
     (Sumimasen, kono jūsho no resutoran ni ikitain desu ga)
     "Excuse me, I want to go to the restaurant at this address"

Local: ああ、ちょっと遠いですね。バスに乗ったほうがいいです
       (Ā, chotto tōi desu ne. Basu ni notta hō ga ii desu)
       "Ah, it's a bit far. You should take a bus"

You: バス停はどこですか
     (Basutei wa doko desu ka)
     "Where's the bus stop?"

Local: あそこに見えます
       (Asoko ni miemasu)
       "You can see it over there"

COMMON MISTAKES:

✗ Being too shy to ask
✓ Japanese people want to help! Don't hesitate

✗ Not having address in Japanese
✓ Always carry written Japanese addresses

✗ Asking while walking
✓ Stop and approach politely with すみません

✗ Asking someone in a hurry
✓ Look for people who seem to have time

✗ Not confirming understanding
✓ Repeat back to confirm

THE BOTTOM LINE:

Asking for directions successfully requires:
1. Polite openers (すみません)
2. Clear questions (〜はどこですか)
3. Confirmation (〜ですね)
4. Gratitude (ありがとうございます)
5. Backup strategies (written addresses, maps, apps)

Don't be afraid to ask! Japanese people are generally very helpful, and your effort to speak Japanese will be appreciated even if it's not perfect!''',
          vocabulary: [
            'すみません (sumimasen) - excuse me',
            'どこ (doko) - where',
            'みち (michi) - road, way',
            'ちず (chizu) - map',
            'じゅうしょ (jūsho) - address',
            'とおい (tōi) - far',
            'ちかい (chikai) - near',
            'まよう (mayou) - to get lost',
            'もどる (modoru) - to return, go back',
            'おしえる (oshieru) - to teach, tell',
            'さがす (sagasu) - to search, look for',
          ],
          examples: [
            ExampleItem(
                japanese: 'すみません、えきはどこですか',
                romaji: 'Sumimasen, eki wa doko desu ka',
                english: 'Excuse me, where is the station?'),
            ExampleItem(
                japanese: 'みちに まよいました',
                romaji: 'Michi ni mayoimashita',
                english: 'I\'m lost (I lost my way)'),
            ExampleItem(
                japanese: 'とおいですか',
                romaji: 'Tōi desu ka',
                english: 'Is it far?'),
            ExampleItem(
                japanese: 'ちずを かいて もらえますか',
                romaji: 'Chizu wo kaite moraemasu ka',
                english: 'Could you draw a map?'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you politely ask "Where is the station?"',
              options: ['えきはどこ', 'すみません、えきはどこですか', 'えき！', 'えきがありますか'],
              correctAnswer: 1,
              explanation:
                  'すみません、えきはどこですか (Sumimasen, eki wa doko desu ka) is the polite, complete way to ask. Start with すみません (excuse me) to get attention politely, then ask your question. Never be abrupt when asking for help!',
            ),
            PracticeItem(
              question: 'What should you say if you\'re lost?',
              options: ['わすれました', 'みちに まよいました', 'しりません', 'ありません'],
              correctAnswer: 1,
              explanation:
                  'みちに まよいました (michi ni mayoimashita) means "I\'m lost" or literally "I lost my way." This phrase will immediately convey your situation and people will try to help. Follow up with where you want to go: 〜に もどりたいです (I want to go back to〜).',
            ),
          ],
        ),
      ],
    );
  }

// TOPIC 10: VERB CONJUGATION - Complete Enhancement
  static TopicContent _getVerbConjugationTopic() {
    return TopicContent(
      id: 'verb_conjugation',
      title: 'Verb Conjugation',
      description: 'Master Japanese verb forms and tenses',
      color: Colors.deepOrange,
      icon: Icons.translate,
      sections: [
        ContentSection(
          id: 'verb_groups',
          title: 'Verb Groups - The Foundation of Japanese Verbs',
          content:
              '''Japanese verbs are remarkably systematic once you understand their classification. Unlike English with its many irregular verbs, Japanese verbs follow predictable patterns based on three main groups.

THE THREE VERB GROUPS - 動詞の種類 (DŌSHI NO SHURUI):

Understanding verb groups is THE KEY to mastering Japanese conjugation. Every verb form, every tense, every mood stems from knowing which group a verb belongs to.

GROUP 1: 五段動詞 (GODAN DŌSHI) - U-VERBS:

五段 (godan) literally means "five steps," referring to the five vowel sounds these verbs move through when conjugating!

CHARACTERISTICS:
- Dictionary form ends in -u (う)
- The consonant before -u changes during conjugation
- Also called "consonant-stem verbs"
- Most common group (about 80% of verbs!)

THE NINE ENDINGS:
Group 1 verbs can end in these sounds:

-う (u): 買う (kau - to buy), 会う (au - to meet)
-く (ku): 書く (kaku - to write), 聞く (kiku - to listen)
-ぐ (gu): 泳ぐ (oyogu - to swim), 脱ぐ (nugu - to take off)
-す (su): 話す (hanasu - to speak), 返す (kaesu - to return)
-つ (tsu): 待つ (matsu - to wait), 持つ (motsu - to hold)
-ぬ (nu): 死ぬ (shinu - to die) - RARE! Only common ぬ verb!
-ぶ (bu): 遊ぶ (asobu - to play), 学ぶ (manabu - to learn)
-む (mu): 読む (yomu - to read), 飲む (nomu - to drink)
-る (ru): 帰る (kaeru - to return), 走る (hashiru - to run)

⚠️ CRITICAL: Not all -る verbs are Group 1!
This is the BIGGEST trap for learners!

HOW TO IDENTIFY GROUP 1 -る VERBS:

If a verb ends in -る, check what comes before る:
- If it's a consonant sound + る → GROUP 1
  Examples: 
  • 帰る (kaeru) = ka-e-ru (e is the vowel, so か + える = Group 1)
  • 走る (hashiru) = ha-shi-ru (i + ru = Group 1)
  • 作る (tsukuru) = tsu-ku-ru (u + ru = Group 1)

THE GODAN PATTERN:
When conjugating, these verbs change the final -u to other vowel sounds:

買う (kau - to buy):
- ka-u (dictionary)
- ka-i (ます stem)
- ka-a (ない negative)
- ka-e (potential/command)
- ka-o (volitional)

See how it moves through: u → i → a → e → o?
That's the "five steps" (五段)!

GROUP 2: 一段動詞 (ICHIDAN DŌSHI) - RU-VERBS:

一段 (ichidan) means "one step" because conjugation is simple!

CHARACTERISTICS:
- Dictionary form ends in -る (ru)
- The character before る is ALWAYS い or え (i or e)
- Simply drop る and add endings
- Also called "vowel-stem verbs"
- About 15% of verbs

IDENTIFICATION RULE:
If the sound before る is:
- い段 (i-column): きる, にる, みる, etc. → Check if GROUP 2
- え段 (e-column): ける, てる, ねる, etc. → Check if GROUP 2

COMMON GROUP 2 VERBS:

食べる (taberu - to eat) = ta-be-ru (e + ru = Group 2)
見る (miru - to see) = mi-ru (i + ru = Group 2)
寝る (neru - to sleep) = ne-ru (e + ru = Group 2)
起きる (okiru - to wake up) = o-ki-ru (i + ru = Group 2)
教える (oshieru - to teach) = o-shi-e-ru (e + ru = Group 2)
着る (kiru - to wear) = ki-ru (i + ru = Group 2)
いる (iru - to exist [animate]) = i-ru (i + ru = Group 2)
出る (deru - to exit) = de-ru (e + ru = Group 2)

THE ICHIDAN PATTERN:
Simply drop る!

食べる (taberu):
- 食べ + ます = 食べます (tabemasu)
- 食べ + ない = 食べない (tabenai)
- 食べ + られる = 食べられる (taberareru)

Much simpler than Group 1!

GROUP 3: 不規則動詞 (FUKISOKU DŌSHI) - IRREGULAR VERBS:

There are ONLY TWO truly irregular verbs in Japanese!

する (SURU) - TO DO:
The most versatile verb in Japanese!

Functions:
1. Action verb: "to do"
   何をしますか (nani wo shimasu ka - what will you do?)

2. Noun converter: turns nouns into verbs!
   勉強 (benkyō - study) + する = 勉強する (benkyō suru - to study)
   料理 (ryōri - cooking) + する = 料理する (ryōri suru - to cook)
   掃除 (sōji - cleaning) + する = 掃除する (sōji suru - to clean)

3. Creates compound verbs:
   Noun + する = verb!
   - 仕事する (shigoto suru - to work)
   - 電話する (denwa suru - to telephone)
   - 質問する (shitsumon suru - to question)

Conjugation (irregular!):
- する (dictionary)
- し (stem)
- します (polite present)
- しない (negative)
- した (past)
- して (te-form)

来る (KURU) - TO COME:
The other irregular verb.

Conjugation (irregular!):
- 来る (kuru - dictionary)
- 来 (ki - stem) 
- 来ます (kimasu - polite present)
- 来ない (konai - negative)
- 来た (kita - past)
- 来て (kite - te-form)

Notice: こ, き, く sounds change unpredictably!

THE IMPORTANCE OF IDENTIFICATION:

WHY IT MATTERS:
Each group conjugates differently. Misidentify the group → wrong conjugation → communication breakdown!

EXAMPLE OF THE DIFFERENCE:

帰る (kaeru - to return) - GROUP 1
返る (kaeru - to return/go back) - GROUP 1
But they sound the same in dictionary form!

Compare with:
変える (kaeru - to change) - GROUP 2

帰る conjugation (Group 1):
- 帰ります (kaerimasu)
- 帰らない (kaeranai)
- 帰った (kaetta)

変える conjugation (Group 2):
- 変えます (kaemasu)
- 変えない (kaenai)
- 変えた (kaeta)

See the difference? Group 1 inserts an extra あ/ら sound!

THE TRICKY -る VERBS:

Some -る verbs are Group 1 even though they LOOK like Group 2:

COMMON TRAPS:

走る (hashiru - to run) - GROUP 1!
- Not ha-shi + ru
- Actually hashi + ru (i-row + ru)
- Conjugates: 走ります (hashiri-masu) not 走ます

帰る (kaeru - to return) - GROUP 1!
- Conjugates: 帰ります (kaeri-masu)
- Negative: 帰らない (kaera-nai) - notice the ら!

入る (hairu - to enter) - GROUP 1!
- Conjugates: 入ります (hairi-masu)
- Negative: 入らない (haira-nai)

知る (shiru - to know) - GROUP 1!
- Conjugates: 知ります (shiri-masu)
- Negative: 知らない (shira-nai)

切る (kiru - to cut) - GROUP 1!
Not to be confused with:
着る (kiru - to wear) - GROUP 2!

Same pronunciation, different groups!

MEMORY TECHNIQUE:

GROUP 2 -る VERBS (ichidan):
Think of common ones and memorize them:
"Me, Te, Ne, I, De - Group 2"
- 見る (miru - see with your ME/eye)
- 出る (deru - DExit)
- 寝る (neru - NEru down to sleep)
- いる (iru - I aRe here)
- 食べる (taberu - TABEru/table eating)

Everything else ending in -る is probably Group 1!

COMPOUND VERBS WITH する:

Japanese creates countless verbs using する:

SINO-JAPANESE WORDS + する:
勉強する (benkyō suru) - to study
料理する (ryōri suru) - to cook  
運転する (unten suru) - to drive
説明する (setsumei suru) - to explain
心配する (shinpai suru) - to worry
準備する (junbi suru) - to prepare
結婚する (kekkon suru) - to marry
卒業する (sotsugyō suru) - to graduate
旅行する (ryokō suru) - to travel
散歩する (sanpo suru) - to stroll

These ALL conjugate like する (irregular)!

KATAKANA WORDS + する:
コピーする (kopī suru) - to copy
ドライブする (doraibu suru) - to drive
スタートする (sutāto suru) - to start
チェックする (chekku suru) - to check
サインする (sain suru) - to sign
キャンセルする (kyanseru suru) - to cancel

TESTING YOUR KNOWLEDGE:

Let's identify some verbs:

1. 飲む (nomu - to drink) = no-mu → む ending → GROUP 1
2. 見る (miru - to see) = mi-ru → い+る → GROUP 2
3. 開く (aku - to open) = a-ku → く ending → GROUP 1
4. 閉める (shimeru - to close) = shi-me-ru → え+る → GROUP 2
5. 話す (hanasu - to speak) = ha-na-su → す ending → GROUP 1
6. 寝る (neru - to sleep) = ne-ru → え+る → GROUP 2
7. 走る (hashiru - to run) = hashi-ru → consonant+る → GROUP 1 ⚠️
8. 着る (kiru - to wear) = ki-ru → い+る → GROUP 2
9. 切る (kiru - to cut) = ki-ru → consonant+る → GROUP 1 ⚠️
10. する (suru - to do) = irregular → GROUP 3
11. 来る (kuru - to come) = irregular → GROUP 3

PRACTICE PATTERN:

When you encounter a new verb:

STEP 1: Look at the ending
- Not -る? → Must be GROUP 1
- Ends in -る? → Continue to Step 2

STEP 2: Check the sound before る
- Vowel + る (い or え + る)? → Probably GROUP 2
- Consonant + る? → GROUP 1
- Is it する or 来る? → GROUP 3

STEP 3: Verify with conjugation
Try the ます-form:
- Does it become ~ります? Probably GROUP 1
- Does it become ~ます? Probably GROUP 2

COMMON MISTAKES:

✗ Thinking ALL -る verbs are Group 2
✓ Check what comes before る!

✗ Forgetting する compounds are irregular
✓ All ~する verbs follow する conjugation

✗ Confusing 切る (Group 1) and 着る (Group 2)
✓ Context and kanji distinguish them

✗ Not learning verb groups from the start
✓ Every verb you learn, note its group!

THE MASU-STEM - 連用形 (REN'YŌKEI):

Before conjugating, you need to find the verb stem!

GROUP 1 STEM:
Change -u ending to -i

書く (kaku) → 書き (kaki)
話す (hanasu) → 話し (hanashi)
飲む (nomu) → 飲み (nomi)
買う (kau) → 買い (kai)

GROUP 2 STEM:
Drop る

食べる (taberu) → 食べ (tabe)
見る (miru) → 見 (mi)
寝る (neru) → 寝 (ne)

GROUP 3 STEM:
Irregular!

する (suru) → し (shi)
来る (kuru) → 来 (ki)

This stem is used for:
- ます-form (polite present)
- たい-form (want to)
- ながら-form (while)
- やすい/にくい (easy/hard to)
- すぎる (too much)

THE DICTIONARY FORM - 辞書形 (JISHOKEI):

This is the "plain" or "casual" form:
- Found in dictionaries
- Used with friends/family
- Basis for other conjugations

Examples across groups:
GROUP 1: 書く (kaku), 話す (hanasu), 飲む (nomu)
GROUP 2: 食べる (taberu), 見る (miru)
GROUP 3: する (suru), 来る (kuru)

WHY GROUPS MATTER:

Different conjugation patterns for:
- Negative forms (ない)
- Past tense (た)
- Te-form (て)
- Potential (できる)
- Causative (させる)
- Passive (られる)
- Conditional (ば)
- Volitional (う)

Master the groups → Master all conjugations!

LEARNING STRATEGY:

WEEK 1: Memorize 20 common Group 2 verbs
These are the exception! Once you know these, everything else is likely Group 1.

WEEK 2: Practice identifying verb groups
Use flashcards with verbs on one side, group on the other.

WEEK 3: Learn one conjugation pattern across all groups
See how each group handles the same conjugation differently.

WEEK 4: Mix and match
Random verbs, random conjugations, build speed!

FREQUENCY IN DAILY LIFE:

Most common verbs by group:

GROUP 1 (80%):
行く (iku - go), 書く (kaku - write), 話す (hanasu - speak), 
飲む (nomu - drink), 読む (yomu - read), 聞く (kiku - listen)

GROUP 2 (15%):
食べる (taberu - eat), 見る (miru - see), 寝る (neru - sleep),
起きる (okiru - wake up), 教える (oshieru - teach)

GROUP 3 (5%):
する (suru - do), 来る (kuru - come) + compounds

THE BOTTOM LINE:

Japanese verb conjugation is logical and predictable once you:
1. Correctly identify the verb group
2. Learn the pattern for that group
3. Apply it consistently

Unlike English irregular verbs (go/went, eat/ate, see/saw), Japanese follows clear rules. Master the groups, master the verbs!

Every verb lesson from here builds on this foundation. Get this right, and everything else falls into place!''',
          vocabulary: [
            'どうし (dōshi) - verb',
            'ごだん (godan) - Group 1/u-verbs (five-step)',
            'いちだん (ichidan) - Group 2/ru-verbs (one-step)',
            'ふきそく (fukisoku) - irregular',
            'けいしき (keishiki) - form, conjugation',
            'かつよう (katsuyō) - conjugation, inflection',
            'じしょけい (jishokei) - dictionary form',
            'れんようけい (ren\'yōkei) - masu-stem',
          ],
          examples: [
            ExampleItem(
                japanese: 'かく',
                romaji: 'kaku',
                english: 'to write - GROUP 1 (ends in く)'),
            ExampleItem(
                japanese: 'たべる',
                romaji: 'taberu',
                english: 'to eat - GROUP 2 (え+る)'),
            ExampleItem(
                japanese: 'する',
                romaji: 'suru',
                english: 'to do - GROUP 3 (irregular)'),
            ExampleItem(
                japanese: 'くる',
                romaji: 'kuru',
                english: 'to come - GROUP 3 (irregular)'),
            ExampleItem(
                japanese: 'はしる',
                romaji: 'hashiru',
                english: 'to run - GROUP 1 (consonant+る) ⚠️'),
            ExampleItem(
                japanese: 'みる',
                romaji: 'miru',
                english: 'to see - GROUP 2 (い+る)'),
          ],
          practice: [
            PracticeItem(
              question: 'Which group is 食べる (taberu - to eat)?',
              options: ['Group 1', 'Group 2', 'Group 3', 'It depends'],
              correctAnswer: 1,
              explanation:
                  '食べる (taberu) is Group 2! The sound before る is え (e), making it ta-be-ru. Group 2 verbs have い or え before る. To conjugate: drop る and add endings. Example: 食べます (tabemasu), 食べない (tabenai).',
            ),
            PracticeItem(
              question: 'Why is 走る (hashiru - to run) Group 1, not Group 2?',
              options: [
                'It\'s an exception you must memorize',
                'The sound before る is a consonant (shi), not just い',
                'It\'s actually Group 2',
                'All -る verbs are Group 1'
              ],
              correctAnswer: 1,
              explanation:
                  '走る (hashiru) = ha-shi-ru. The し (shi) is a full syllable with a consonant, not just the vowel い. Group 2 requires ONLY い or え vowel sound + る. 走る conjugates like Group 1: 走ります (hashiri-masu), 走らない (hashira-nai) - notice the ら!',
            ),
            PracticeItem(
              question: 'How many truly irregular verbs are in Japanese?',
              options: ['None', 'Two', 'Five', 'Many'],
              correctAnswer: 1,
              explanation:
                  'Only TWO truly irregular verbs: する (suru - to do) and 来る (kuru - to come). Everything else follows predictable Group 1 or Group 2 patterns! This makes Japanese conjugation much more systematic than English. However, compound verbs with する (like 勉強する) also conjugate irregularly.',
            ),
          ],
        ),
        ContentSection(
          id: 'present_forms',
          title: 'Present Tense Forms - The Foundation of Time',
          content:
              '''The present tense in Japanese is incredibly versatile, expressing not just current actions but habitual actions, future intentions, and general truths. Mastering present forms is essential for all communication.

THE TWO PRESENT FORMS - 現在形 (GENZAIKEI):

Japanese present tense has two main forms: polite (です/ます) and plain (だ/dictionary form).

POLITE PRESENT - ます-FORM (MASU-KEI):

This is your default form for:
- Speaking with strangers
- Professional contexts
- Showing respect
- Formal situations
- Safe social interactions

FORMATION:

GROUP 1: Change -u to -i, add ます
書く (kaku) → 書きます (kakimasu) - write
話す (hanasu) → 話します (hanashimasu) - speak
飲む (nomu) → 飲みます (nomimasu) - drink
読む (yomu) → 読みます (yomimasu) - read
買う (kau) → 買います (kaimasu) - buy
待つ (matsu) → 待ちます (machimasu) - wait ⚠️ tsu→chi
遊ぶ (asobu) → 遊びます (asobimasu) - play
死ぬ (shinu) → 死にます (shinimasu) - die
帰る (kaeru) → 帰ります (kaerimasu) - return

GROUP 2: Drop る, add ます
食べる (taberu) → 食べます (tabemasu) - eat
見る (miru) → 見ます (mimasu) - see
寝る (neru) → 寝ます (nemasu) - sleep
起きる (okiru) → 起きます (okimasu) - wake up
教える (oshieru) → 教えます (oshiemasu) - teach
着る (kiru) → 着ます (kimasu) - wear

GROUP 3: Irregular
する (suru) → します (shimasu) - do
来る (kuru) → 来ます (kimasu) - come

SOUND CHANGES IN GROUP 1:

When -u changes to -i, some sounds transform:

つ (tsu) → ち (chi): 
待つ (matsu) → 待ちます (machimasu)
持つ (motsu) → 持ちます (mochimasu)

う (u) → い (i):
買う (kau) → 買います (kaimasu)
会う (au) → 会います (aimasu)

る (ru) → り (ri):
帰る (kaeru) → 帰ります (kaerimasu)
走る (hashiru) → 走ります (hashirimasu)

PRONUNCIATION TIPS:

います (imasu) vs. います (imasu)
Same writing, different meanings!
- いる (iru - to exist) → います (imasu)
- 要る (iru - to need) → 要ります (irimasu)

Context distinguishes them!

USES OF ます-FORM:

1. HABITUAL ACTIONS:
毎日学校に行きます
(Mainichi gakkō ni ikimasu)
"I go to school every day"

2. CURRENT STATE (with some verbs):
彼女は東京に住んでいます
(Kanojo wa Tōkyō ni sunde imasu)
"She lives in Tokyo"

3. FUTURE INTENTIONS:
明日映画を見ます
(Ashita eiga wo mimasu)
"I'll watch a movie tomorrow"

4. GENERAL TRUTHS:
太陽は東から上ります
(Taiyō wa higashi kara agarimasu)
"The sun rises from the east"

5. POLITE REQUESTS:
窓を開けます
(Mado wo akemasu)
"I'll open the window" (offering to do so)

NEGATIVE POLITE - ません (MASEN):

Simply replace ます with ません!

書きます (kakimasu) → 書きません (kakimasen) - don't write
食べます (tabemasu) → 食べません (tabemasen) - don't eat
します (shimasu) → しません (shimasen) - don't do
来ます (kimasu) → 来ません (kimasen) - don't come

USAGE:
今日は行きません
(Kyō wa ikimasen)
"I won't go today"

肉を食べません
(Niku wo tabemasen)
"I don't eat meat"

PLAIN PRESENT - DICTIONARY FORM:

Used with:
- Close friends
- Family members
- Children
- Casual situations
- Before certain grammar patterns
- In subordinate clauses

The dictionary form itself IS the plain present!

FORMATION:
Already done! It's the basic verb form:

GROUP 1: Ends in -u sound
書く (kaku), 話す (hanasu), 飲む (nomu)

GROUP 2: Ends in -る
食べる (taberu), 見る (miru), 寝る (neru)

GROUP 3: Irregular
する (suru), 来る (kuru)

USES OF PLAIN PRESENT:

1. CASUAL CONVERSATION:
明日何する?
(Ashita nani suru?)
"What are you doing tomorrow?"

映画見る
(Eiga miru)
"I'll watch a movie"

2. BEFORE だ/です IN NOUN PHRASES:
私は学生だ/です
(Watashi wa gakusei da/desu)
"I am a student"

3. BEFORE GRAMMAR PATTERNS:
帰る前に電話します
(Kaeru mae ni denwa shimasu)
"I'll call before I go home"

食べるのが好きです
(Taberu no ga suki desu)
"I like eating"

4. QUOTATIONS:
彼は来ると言いました
(Kare wa kuru to iimashita)
"He said he would come"

NEGATIVE PLAIN - ない-FORM:

This is more complex than the polite negative!

GROUP 1: Change -u to -anai

書く (kaku) → 書かない (kakanai)
話す (hanasu) → 話さない (hanasanai)
飲む (nomu) → 飲まない (nomanai)
読む (yomu) → 読まない (yomanai)
買う (kau) → 買わない (kawanai) ⚠️ Special!
待つ (matsu) → 待たない (matanai)
遊ぶ (asobu) → 遊ばない (asobanai)
死ぬ (shinu) → 死なない (shinanai)
帰る (kaeru) → 帰らない (kaeranai)

SPECIAL CASES FOR GROUP 1:

う (u) ending verbs:
買う (kau) → 買わない (kawanai)
会う (au) → 会わない (awanai)

The -u becomes -wa before ない!

ある (aru - to exist) EXCEPTION:
ある → ない (NOT あらない!)
This is the ONLY major exception.

GROUP 2: Drop る, add ない

食べる (taberu) → 食べない (tabenai)
見る (miru) → 見ない (minai)
寝る (neru) → 寝ない (nenai)
起きる (okiru) → 起きない (okinai)
着る (kiru) → 着ない (kinai)

GROUP 3: Irregular

する (suru) → しない (shinai)
来る (kuru) → 来ない (konai) ⚠️ Not くない!

USAGE OF NEGATIVE PLAIN:

今日は行かない
(Kyō wa ikanai)
"I'm not going today"

肉は食べない
(Niku wa tabenai)
"I don't eat meat"

分からない
(Wakaranai)
"I don't understand/know"

THE PATTERN SUMMARY:

POLITE AFFIRMATIVE:
[Stem] + ます
書きます、食べます、します、来ます

POLITE NEGATIVE:
[Stem] + ません
書きません、食べません、しません、来ません

PLAIN AFFIRMATIVE:
Dictionary form
書く、食べる、する、来る

PLAIN NEGATIVE:
Group 1: -u → -anai
Group 2: Drop る + ない
Group 3: Irregular
書かない、食べない、しない、来ない

PRESENT CONTINUOUS - ている-FORM:

For actions happening RIGHT NOW, use the て-form + いる/います:

食べている/食べています
(Tabete iru/tabete imasu)
"I am eating" (right now)

本を読んでいます
(Hon wo yonde imasu)
"I am reading a book"

VERSUS SIMPLE PRESENT:

本を読みます
(Hon wo yomimasu)
"I read books" (habitual) OR "I will read a book"

本を読んでいます
(Hon wo yonde imasu)
"I am reading a book" (right now)

CONTEXTUAL MEANINGS:

Present tense in Japanese depends heavily on context!

学校に行きます can mean:
1. "I go to school" (habitual)
2. "I will go to school" (future)
3. "I'm going to school" (progressive, with context)

Time words clarify:
毎日学校に行きます (mainichi - every day) = habitual
明日学校に行きます (ashita - tomorrow) = future
今学校に行きます (ima - now) = immediate future

EXPRESSING FUTURE WITH PRESENT:

Japanese doesn't have a separate future tense!
Present forms express future with context:

明日友達に会います
(Ashita tomodachi ni aimasu)
"I will meet my friend tomorrow"

来週旅行します
(Raishū ryokō shimasu)
"I will travel next week"

TIME MARKERS:

PRESENT/HABITUAL:
毎日 (mainichi) - every day
いつも (itsumo) - always
よく (yoku) - often
時々 (tokidoki) - sometimes

FUTURE:
明日 (ashita) - tomorrow
来週 (raishū) - next week
来月 (raigetsu) - next month
来年 (rainen) - next year

POLITE VS. PLAIN - WHEN TO USE:

POLITE (ます-form):
✓ Strangers
✓ Older people
✓ Teachers/bosses
✓ Customers
✓ Formal writing
✓ When in doubt!

PLAIN (dictionary form):
✓ Close friends
✓ Family
✓ Small children
✓ Casual writing (diary, notes)
✓ Before certain grammar (の、と、etc.)

MIXED USAGE:
In conversations, Japanese often mix:
- Polite endings (です/ます)
- Plain forms in subordinate clauses

Example:
私は昨日映画を見るつもりでしたが、時間がありませんでした
(Watashi wa kinō eiga wo miru tsumori deshita ga, jikan ga arimasen deshita)
"I intended to watch a movie yesterday, but I didn't have time"

Notice: 見る (plain) before つもり, but でした (polite ending)

COMMON MISTAKES:

✗ Using ます-form before の or other particles
✓ Use dictionary form: 食べるのが好き (NOT 食べますのが好き)

✗ Confusing habitual and progressive
✓ 本を読みます (I read books / I will read) vs. 本を読んでいます (I'm reading now)


✗ Forgetting ある → ない exception
✓ Remember: 時間がない (not あらない)

✗ Mixing politeness levels inappropriately
✓ Stay consistent: all polite or all plain in one conversation context

THE POWER OF CONTEXT:

Japanese relies heavily on context over explicit markers:

雨が降ります can mean:
- "It rains" (general fact)
- "It will rain" (weather forecast)
- "It's raining" (less common, usually use 降っています)

Surrounding words and situation clarify meaning!

PRACTICAL APPLICATIONS:

MAKING PLANS:
A: 明日何しますか? (Ashita nani shimasu ka?)
   "What will you do tomorrow?"
B: 友達と映画を見ます (Tomodachi to eiga wo mimasu)
   "I'll watch a movie with friends"

DESCRIBING HABITS:
毎朝コーヒーを飲みます
(Maiasa kōhī wo nomimasu)
"I drink coffee every morning"

STATING PREFERENCES:
寿司が好きです。よく食べます。
(Sushi ga suki desu. Yoku tabemasu.)
"I like sushi. I eat it often."

DECLINING INVITATIONS:
すみません、行きません
(Sumimasen, ikimasen)
"Sorry, I won't go" / "Sorry, I'm not going"

THE BOTTOM LINE:

Present tense forms are your foundation:
- Master polite ます-form for safe communication
- Learn plain forms for casual contexts and grammar
- Understand ない-form for all negatives
- Use context and time words to clarify meaning

Practice daily until these forms become automatic!''',
          vocabulary: [
            'げんざい (genzai) - present tense',
            'ていねい (teinei) - polite',
            'ふつう (futsuu) - plain, casual',
            'ひてい (hitei) - negative',
            'しゅうかん (shūkan) - habit',
            'みらい (mirai) - future',
            'じょうたい (jōtai) - state, condition',
          ],
          examples: [
            ExampleItem(
                japanese: '毎日日本語を勉強します',
                romaji: 'Mainichi nihongo wo benkyō shimasu',
                english: 'I study Japanese every day'),
            ExampleItem(
                japanese: '明日友達が来ます',
                romaji: 'Ashita tomodachi ga kimasu',
                english: 'My friend will come tomorrow'),
            ExampleItem(
                japanese: '今日は行きません',
                romaji: 'Kyō wa ikimasen',
                english: 'I won\'t go today'),
            ExampleItem(
                japanese: 'コーヒーは飲まない',
                romaji: 'Kōhī wa nomanai',
                english: 'I don\'t drink coffee (casual)'),
            ExampleItem(
                japanese: '本を読んでいます',
                romaji: 'Hon wo yonde imasu',
                english: 'I am reading a book (right now)'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the polite present form of 食べる (taberu)?',
              options: ['食べます', '食べる', '食べません', '食べました'],
              correctAnswer: 0,
              explanation:
                  '食べます (tabemasu) is correct! For Group 2 verbs, drop る and add ます. This is the polite present/future form used in formal situations. 食べる is the plain form, 食べません is negative, and 食べました is past tense.',
            ),
            PracticeItem(
              question: 'How do you say "I don\'t go" in polite Japanese?',
              options: ['行きます', '行きません', '行かない', '行きました'],
              correctAnswer: 1,
              explanation:
                  '行きません (ikimasen) is the polite negative present form. Replace ます with ません to make any polite verb negative. 行かない is the casual negative form, 行きます is affirmative, and 行きました is past tense.',
            ),
            PracticeItem(
              question: 'What is special about the negative form of ある (aru)?',
              options: [
                'It becomes あらない',
                'It becomes ない',
                'It becomes ありません only',
                'It has no negative form'
              ],
              correctAnswer: 1,
              explanation:
                  'ある → ない is an exception! This is the ONLY Group 1 verb that doesn\'t follow the regular pattern (which would be あらない). This exception exists because ない itself is the negative form. In polite speech, use ありません. Remember: 時間がない (I don\'t have time).',
            ),
          ],
        ),
        ContentSection(
          id: 'past_forms',
          title: 'Past Tense Forms - Expressing Completed Actions',
          content:
              '''The past tense in Japanese indicates completed actions, whether they happened yesterday or years ago. Unlike present tense which can express future, past tense is specifically for actions that have already occurred.

THE TWO PAST FORMS - 過去形 (KAKOKEI):

Just like present tense, past tense has polite and plain forms.

POLITE PAST - ました-FORM (MASHITA-KEI):

FORMATION:

Simply replace ます with ました!

GROUP 1:
書きます (kakimasu) → 書きました (kakimashita) - wrote
話します (hanashimasu) → 話しました (hanashimashita) - spoke
飲みます (nomimasu) → 飲みました (nomimashita) - drank
読みます (yomimasu) → 読みました (yomimashita) - read
待ちます (machimasu) → 待ちました (machimashita) - waited
帰ります (kaerimasu) → 帰りました (kaerimashita) - returned

GROUP 2:
食べます (tabemasu) → 食べました (tabemashita) - ate
見ます (mimasu) → 見ました (mimashita) - saw
寝ます (nemasu) → 寝ました (nemashita) - slept
起きます (okimasu) → 起きました (okimashita) - woke up
着ます (kimasu) → 着ました (kimashita) - wore

GROUP 3:
します (shimasu) → しました (shimashita) - did
来ます (kimasu) → 来ました (kimashita) - came

EASY RULE:
Know the ます-form? Just add した!

NEGATIVE POLITE PAST - ませんでした (MASEN DESHITA):

Replace ます with ませんでした!

書きます → 書きませんでした (kakimasen deshita) - didn't write
食べます → 食べませんでした (tabemasen deshita) - didn't eat
します → しませんでした (shimasen deshita) - didn't do
来ます → 来ませんでした (kimasen deshita) - didn't come

USAGE:
昨日は行きませんでした
(Kinō wa ikimasen deshita)
"I didn't go yesterday"

朝ごはんを食べませんでした
(Asa-gohan wo tabemasen deshita)
"I didn't eat breakfast"

PLAIN PAST - た-FORM (TA-KEI):

This is more complex! The ending changes based on verb group and final sound.

GROUP 1 た-FORM PATTERNS:

The final consonant determines the た-form ending:

PATTERN 1: う、つ、る → った
買う (kau) → 買った (katta) - bought
会う (au) → 会った (atta) - met
待つ (matsu) → 待った (matta) - waited
持つ (motsu) → 持った (motta) - held
帰る (kaeru) → 帰った (kaetta) - returned
走る (hashiru) → 走った (hashitta) - ran

PATTERN 2: む、ぶ、ぬ → んだ
飲む (nomu) → 飲んだ (nonda) - drank
読む (yomu) → 読んだ (yonda) - read
遊ぶ (asobu) → 遊んだ (asonda) - played
学ぶ (manabu) → 学んだ (mananda) - learned
死ぬ (shinu) → 死んだ (shinda) - died

PATTERN 3: く → いた
書く (kaku) → 書いた (kaita) - wrote
聞く (kiku) → 聞いた (kiita) - listened/heard
歩く (aruku) → 歩いた (aruita) - walked

⚠️ EXCEPTION: 行く (iku) → 行った (itta) NOT 行いた!

PATTERN 4: ぐ → いだ
泳ぐ (oyogu) → 泳いだ (oyoida) - swam
脱ぐ (nugu) → 脱いだ (nuida) - took off
急ぐ (isogu) → 急いだ (isoida) - hurried

PATTERN 5: す → した
話す (hanasu) → 話した (hanashita) - spoke
返す (kaesu) → 返した (kaeshita) - returned (something)
消す (kesu) → 消した (keshita) - turned off

MEMORY TRICK - "The うつる Song":
う、つ、る → った (think: "bought, got, shot")
む、ぶ、ぬ → んだ (think: "n-sound family")
く → いた (exception: 行く)
ぐ → いだ
す → した (easy! just add た)

GROUP 2 た-FORM:

Super simple! Drop る, add た

食べる (taberu) → 食べた (tabeta) - ate
見る (miru) → 見た (mita) - saw
寝る (neru) → 寝た (neta) - slept
起きる (okiru) → 起きた (okita) - woke up
教える (oshieru) → 教えた (oshieta) - taught
着る (kiru) → 着た (kita) - wore
出る (deru) → 出た (deta) - exited
いる (iru) → いた (ita) - existed

GROUP 3 た-FORM:

Irregular!

する (suru) → した (shita) - did
来る (kuru) → 来た (kita) - came

PLAIN NEGATIVE PAST - なかった (NAKATTA):

Take the ない-form and change ない to なかった!

書かない (kakanai) → 書かなかった (kakanakatta) - didn't write
食べない (tabenai) → 食べなかった (tabenakatta) - didn't eat
しない (shinai) → しなかった (shinakatta) - didn't do
来ない (konai) → 来なかった (konakatta) - didn't come

SPECIAL CASE:
ある → ない → なかった (didn't exist / there wasn't)

USAGE:
昨日は行かなかった
(Kinō wa ikanakatta)
"I didn't go yesterday" (casual)

時間がなかった
(Jikan ga nakatta)
"There was no time" / "I didn't have time"

THE COMPLETE PAST TENSE CHART:

POLITE AFFIRMATIVE PAST:
[Stem] + ました
書きました、食べました、しました、来ました

POLITE NEGATIVE PAST:
[Stem] + ませんでした
書きませんでした、食べませんでした、しませんでした、来ませんでした

PLAIN AFFIRMATIVE PAST:
た-form (depends on verb group)
書いた、食べた、した、来た

PLAIN NEGATIVE PAST:
ない-form + かった
書かなかった、食べなかった、しなかった、来なかった

USES OF PAST TENSE:

1. COMPLETED ACTIONS:
昨日映画を見ました
(Kinō eiga wo mimashita)
"I watched a movie yesterday"

2. PAST EXPERIENCES:
日本に行ったことがあります
(Nihon ni itta koto ga arimasu)
"I have been to Japan"

3. PAST STATES:
子供の時、東京に住んでいました
(Kodomo no toki, Tōkyō ni sunde imashita)
"When I was a child, I lived in Tokyo"

4. NARRATIVE (storytelling):
昔々、おじいさんとおばあさんが住んでいました
(Mukashi mukashi, ojiisan to obaasan ga sunde imashita)
"Once upon a time, an old man and old woman lived..."

5. REPORTING WHAT HAPPENED:
電車が遅れました
(Densha ga okuremashita)
"The train was delayed"

TIME EXPRESSIONS WITH PAST:

きのう (kinō) - yesterday
せんしゅう (senshū) - last week
せんげつ (sengetsu) - last month
きょねん (kyonen) - last year
さっき (sakki) - just now, a moment ago
さきほど (sakihodo) - a short while ago (formal)
この前 (kono mae) - the other day, recently
〜前 (~mae) - ~ ago
むかし (mukashi) - long ago, old times
子供の時 (kodomo no toki) - when I was a child

EXAMPLES IN CONTEXT:

DAILY REPORTS:
今朝7時に起きました。朝ごはんを食べて、学校に行きました。
(Kesa shichi-ji ni okimashita. Asa-gohan wo tabete, gakkō ni ikimashita.)
"I woke up at 7 this morning. I ate breakfast and went to school."

PAST EXPERIENCES:
去年、京都に行きました。とてもきれいでした。
(Kyonen, Kyōto ni ikimashita. Totemo kirei deshita.)
"I went to Kyoto last year. It was very beautiful."

NEGATIVE REPORTS:
昨日は雨が降りませんでした。
(Kinō wa ame ga furimasen deshita.)
"It didn't rain yesterday."

宿題をしなかった。
(Shukudai wo shinakatta.)
"I didn't do my homework." (casual)

COMBINING WITH OTHER GRAMMAR:

PAST + から (because):
遅くなったから、タクシーで帰りました
(Osoku natta kara, takushii de kaerimashita)
"Because it got late, I went home by taxi"

PAST + けど (but):
勉強したけど、試験は難しかった
(Benkyō shita kedo, shiken wa muzukashikatta)
"I studied, but the exam was difficult"

PAST + のに (despite):
早く起きたのに、遅刻しました
(Hayaku okita noni, chikoku shimashita)
"Despite waking up early, I was late"

COMMON MISTAKES:

✗ Using present tense for past actions
✓ Yesterday = past tense required!
昨日行きます ✗ → 昨日行きました ✓

✗ Forgetting 行く exception (行いた ✗)
✓ 行く → 行った (not 行いた)

✗ Mixing た-form patterns
✓ Learn the patterns by final consonant sound

✗ Using ました with plain forms
✓ Either 食べました (polite) OR 食べた (plain), not 食べるました

✗ Forgetting compound verb rules
✓ 勉強する → 勉強した (not 勉強しった)

PRACTICE DRILL:

Convert to past tense:

飲む → 飲んだ (nonda)
食べる → 食べた (tabeta)  
買う → 買った (katta)
見る → 見た (mita)
する → した (shita)
来る → 来た (kita)
行く → 行った (itta) ⚠️
話す → 話した (hanashita)
読む → 読んだ (yonda)
起きる → 起きた (okita)

THE PAST CONTINUOUS:

For actions that WERE happening:

食べていました (tabete imashita) - was eating
本を読んでいました (hon wo yonde imashita) - was reading

VS.

食べました (tabemashita) - ate (completed)
本を読みました (hon wo yomimashita) - read (completed)

The difference:
読んでいました = "I was reading" (ongoing in past)
読みました = "I read" (completed action)

MASTERY CHECKLIST:

✓ Polite past (ました): Master this first - it's easiest!
✓ た-form patterns: Practice until automatic
✓ Negative past (なかった): Remember to start from ない-form
✓ 行く exception: Never forget!
✓ Context usage: Know when past vs. present is appropriate

The past tense opens up storytelling, experiences, and natural conversation. With these forms, you can talk about your day, share memories, and connect with others through shared experiences!''',
          vocabulary: [
            'かこ (kako) - past',
            'かんりょう (kanryō) - completion',
            'けいけん (keiken) - experience',
            'おもいで (omoide) - memory, recollection',
            'ものがたり (monogatari) - story, tale',
            'できごと (dekigoto) - event, occurrence',
          ],
          examples: [
            ExampleItem(
                japanese: '昨日友達と映画を見ました',
                romaji: 'Kinō tomodachi to eiga wo mimashita',
                english: 'I watched a movie with my friend yesterday'),
            ExampleItem(
                japanese: '朝ごはんを食べなかった',
                romaji: 'Asa-gohan wo tabenakatta',
                english: 'I didn\'t eat breakfast (casual)'),
            ExampleItem(
                japanese: '去年日本に行きました',
                romaji: 'Kyonen Nihon ni ikimashita',
                english: 'I went to Japan last year'),
            ExampleItem(
                japanese: '宿題をしませんでした',
                romaji: 'Shukudai wo shimasen deshita',
                english: 'I didn\'t do my homework (polite)'),
            ExampleItem(
                japanese: '子供の時、ここに住んでいました',
                romaji: 'Kodomo no toki, koko ni sunde imashita',
                english: 'When I was a child, I lived here'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the plain past form of 飲む (nomu - to drink)?',
              options: ['飲みました', '飲んだ', '飲いた', '飲った'],
              correctAnswer: 1,
              explanation:
                  '飲んだ (nonda) is correct! む、ぶ、ぬ verbs become んだ in plain past. The pattern: consonant changes to ん, then add だ. 飲みました is polite past, 飲いた and 飲った don\'t exist.',
            ),
            PracticeItem(
              question: 'What is the exception for past tense formation?',
              options: [
                '食べる becomes 食べった',
                '来る becomes 来た',
                '行く becomes 行った (not 行いた)',
                'する becomes しった'
              ],
              correctAnswer: 2,
              explanation:
                  '行く → 行った is the major exception! Even though 行く ends in く (which normally becomes いた), 行く follows the う、つ、る pattern and becomes 行った. This is the most important exception to memorize for た-form conjugation.',
            ),
            PracticeItem(
              question: 'How do you say "I didn\'t eat" in polite Japanese?',
              options: ['食べました', '食べません', '食べませんでした', '食べなかった'],
              correctAnswer: 2,
              explanation:
                  '食べませんでした (tabemasen deshita) is the polite negative past form. Start with the masu-stem (食べ), add ませんでした. 食べました is affirmative past, 食べません is negative present, and 食べなかった is casual negative past.',
            ),
          ],
        ),
        ContentSection(
          id: 'te_form',
          title: 'Te-Form - The Connector and Command Form',
          content:
              '''The て-form (te-form) is one of the most versatile and essential verb forms in Japanese. It serves as a connector between clauses, forms commands, creates progressive tenses, and appears in countless grammar patterns. Mastering the て-form unlocks a huge portion of Japanese grammar.

WHAT IS THE て-FORM?

The て-form itself doesn't have a tense. It's a "conjunctive form" that:
- Connects multiple actions in sequence
- Forms the progressive (〜ている)
- Creates polite requests (〜てください)
- Appears in permission (〜てもいい), prohibition (〜てはいけない)
- Used for "try doing" (〜てみる), "finish doing" (〜てしまう)

Think of it as the "and" of verbs, plus much more!

FORMATION OF て-FORM:

The て-form follows the SAME patterns as た-form, but with て/で instead of た/だ!

GROUP 1 て-FORM PATTERNS:

PATTERN 1: う、つ、る → って
買う (kau) → 買って (katte)
会う (au) → 会って (atte)
待つ (matsu) → 待って (matte)
持つ (motsu) → 持って (motte)
帰る (kaeru) → 帰って (kaette)
走る (hashiru) → 走って (hashitte)

PATTERN 2: む、ぶ、ぬ → んで
飲む (nomu) → 飲んで (nonde)
読む (yomu) → 読んで (yonde)
遊ぶ (asobu) → 遊んで (asonde)
学ぶ (manabu) → 学んで (manande)
死ぬ (shinu) → 死んで (shinde)

PATTERN 3: く → いて
書く (kaku) → 書いて (kaite)
聞く (kiku) → 聞いて (kiite)
歩く (aruku) → 歩いて (aruite)

⚠️ EXCEPTION: 行く (iku) → 行って (itte) NOT 行いて!

PATTERN 4: ぐ → いで
泳ぐ (oyogu) → 泳いで (oyoide)
脱ぐ (nugu) → 脱いで (nuide)
急ぐ (isogu) → 急いで (isoide)

PATTERN 5: す → して
話す (hanasu) → 話して (hanashite)
返す (kaesu) → 返して (kaeshite)
消す (kesu) → 消して (keshite)

MEMORY TIP:
If you know た-form, just replace た with て and だ with で!
買った → 買って
飲んだ → 飲んで

GROUP 2 て-FORM:

Drop る, add て

食べる (taberu) → 食べて (tabete)
見る (miru) → 見て (mite)
寝る (neru) → 寝て (nete)
起きる (okiru) → 起きて (okite)
教える (oshieru) → 教えて (oshiete)
着る (kiru) → 着て (kite)
出る (deru) → 出て (dete)
いる (iru) → いて (ite)

GROUP 3 て-FORM:

Irregular!

する (suru) → して (shite)
来る (kuru) → 来て (kite)

Compound verbs:
勉強する → 勉強して (benkyō shite)
電話する → 電話して (denwa shite)

MAJOR USES OF て-FORM:

1. CONNECTING SEQUENTIAL ACTIONS:

Multiple actions in order:

朝起きて、顔を洗って、朝ごはんを食べました
(Asa okite, kao wo aratte, asa-gohan wo tabemashita)
"I woke up in the morning, washed my face, and ate breakfast"

The て-form shows: first this, then this, then this...
Only the FINAL verb shows tense!

家に帰って、宿題をして、寝ました
(Ie ni kaette, shukudai wo shite, nemashita)
"I went home, did homework, and went to bed"

2. POLITE REQUESTS - 〜てください:

Add ください after て-form = "please do..."

待ってください (matte kudasai) - please wait
見てください (mite kudasai) - please look
来てください (kite kudasai) - please come
教えてください (oshiete kudasai) - please teach me
静かにしてください (shizuka ni shite kudasai) - please be quiet

This is the STANDARD polite way to ask someone to do something!

ちょっと待ってください
(Chotto matte kudasai)
"Please wait a moment"

もう一度言ってください
(Mō ichido itte kudasai)
"Please say it one more time"

3. PROGRESSIVE TENSE - 〜ている/〜ています:

て-form + いる/います = "is doing" / "is in a state of"

FOR ONGOING ACTIONS:
今、食べています (ima, tabete imasu) - I'm eating now
本を読んでいます (hon wo yonde imasu) - I'm reading a book
友達と話しています (tomodachi to hanashite imasu) - I'm talking with a friend

FOR STATES/RESULTS:
結婚しています (kekkon shite imasu) - I'm married (state)
知っています (shitte imasu) - I know (state of knowledge)
住んでいます (sunde imasu) - I live (state of residing)
持っています (motte imasu) - I have (state of possession)

IMPORTANT DISTINCTION:

電話します (denwa shimasu) - I will call / I call
電話しています (denwa shite imasu) - I'm calling (right now)

行きます (ikimasu) - I will go / I go
行っています (itte imasu) - I'm going / I've gone (and am still there)

4. PERMISSION - 〜てもいい/〜てもいいです:

て-form + もいい = "may I..." / "it's okay to..."

入ってもいいですか (haitte mo ii desu ka) - May I come in?
食べてもいい (tabete mo ii) - You may eat / It's okay to eat
写真を撮ってもいいですか (shashin wo totte mo ii desu ka) - May I take a photo?

RESPONDING:
はい、いいですよ (hai, ii desu yo) - Yes, it's fine
いいえ、だめです (iie, dame desu) - No, you can't

5. PROHIBITION - 〜てはいけない/〜てはだめ:

て-form + はいけない = "must not..." / "you can't..."

ここに入ってはいけません
(Koko ni haitte wa ikemasen)
"You must not enter here"

嘘をついてはだめ
(Uso wo tsuite wa dame)
"You must not tell lies"

たばこを吸ってはいけない
(Tabako wo sutte wa ikenai)
"You must not smoke"

6. TRYING - 〜てみる/〜てみます:

て-form + みる = "try doing"

食べてみます (tabete mimasu) - I'll try eating it
やってみる (yatte miru) - I'll try doing it
聞いてみました (kiite mimashita) - I tried asking

この服を着てみてもいいですか
(Kono fuku wo kite mite mo ii desu ka)
"May I try on these clothes?"

7. COMPLETION/REGRET - 〜てしまう/〜ちゃう:

て-form + しまう = "completely do" / "end up doing" / "unfortunately do"

COMPLETION:
宿題をしてしまいました
(Shukudai wo shite shimaimashita)
"I finished my homework"

REGRET/ACCIDENT:
忘れてしまった
(wasurete shimatta)
"I forgot (unfortunately)"

全部食べてしまった
(zenbu tabete shimatta)
"I ate it all (oops!)"

CASUAL CONTRACTION: 〜ちゃう/〜じゃう
食べてしまう → 食べちゃう (tabechau)
死んでしまう → 死んじゃう (shinjau)

8. DOING FOR SOMEONE - 〜てあげる/〜てくれる/〜てもらう:

These show who benefits from an action:

〜てあげる: I do for someone (giving favor)
手伝ってあげます (tetsudatte agemasu) - I'll help you

〜てくれる: Someone does for me (receiving favor)
友達が手伝ってくれました (tomodachi ga tetsudatte kuremashita) - My friend helped me

〜てもらう: I receive someone's action (I get them to do)
先生に教えてもらいました (sensei ni oshiete moraimashita) - The teacher taught me

9. LEAVING AS-IS - 〜ておく:

て-form + おく = "do in advance" / "leave as is"

PREPARATION:
明日のために勉強しておきます
(Ashita no tame ni benkyō shite okimasu)
"I'll study in advance for tomorrow"

買っておく (katte oku) - buy ahead of time
調べておく (shirabete oku) - check/research beforehand

CASUAL CONTRACTION: 〜とく
買っておく → 買っとく (kattoku)

10. GIVING/RECEIVING VERBS WITH て-FORM:

〜てあげる (ageru) - I do for others (downward/equal)
弟に本を貸してあげました
(Otōto ni hon wo kashite agemashita)
"I lent my younger brother a book"

〜てくれる (kureru) - Others do for me (I receive favor)
友達が助けてくれました
(Tomodachi ga tasukete kuremashita)
"My friend helped me"

〜てもらう (morau) - I receive someone's action (I get them to do)
母に作ってもらいました
(Haha ni tsukutte moraimashita)
"I had my mother make it (for me)"

NEGATIVE て-FORM - 〜ないで:

Use ない-form + で for negative て-form:

食べる → 食べないで (tabenai de) - without eating
見る → 見ないで (minai de) - without looking/don't look

朝ごはんを食べないで学校に行きました
(Asa-gohan wo tabenai de gakkō ni ikimashita)
"I went to school without eating breakfast"

見ないでください
(Minai de kudasai)
"Please don't look"

CASUAL COMMANDS:

Plain て-form = casual command (used with close friends/family)

食べて! (Tabete!) - Eat!
来て! (Kite!) - Come!
待って! (Matte!) - Wait!
やって! (Yatte!) - Do it!

More polite: Add ね or よ
ちょっと待ってね (chotto matte ne) - Wait a sec, okay?
頑張ってよ (ganbatte yo) - Do your best!

VERY CASUAL (rough):
食べろ (tabero) - Eat! (masculine, rough)
来い (koi) - Come! (very rough)

COMMON MISTAKES:

✗ Using ます-form instead of て-form
食べますください ✗ → 食べてください ✓

✗ Forgetting 行く exception
行いて ✗ → 行って ✓

✗ Using は instead of も in 〜てもいい
食べてはいいですか ✗ → 食べてもいいですか ✓

✗ Conjugating every verb in a sequence
起きて、洗いました ✗ → 起きて、洗って、... ✓
(Only the last verb shows tense!)

✗ Confusing state vs. action with 〜ている
日本に行っています can mean:
- "I'm going to Japan" (progressive action)
- "I've gone to Japan" (I'm there now - state)
Context determines meaning!

PRACTICE DRILL:

Convert to て-form:

飲む → 飲んで (nonde)
食べる → 食べて (tabete)
買う → 買って (katte)
見る → 見て (mite)
する → して (shite)
来る → 来て (kite)
行く → 行って (itte) ⚠️
話す → 話して (hanashite)
読む → 読んで (yonde)
起きる → 起きて (okite)

COMBINING て-FORMS:

You can chain multiple て-forms together:

朝起きて、シャワーを浴びて、服を着て、朝ごはんを食べて、歯を磨いて、学校に行きました。
(Asa okite, shawā wo abite, fuku wo kite, asa-gohan wo tabete, ha wo migaite, gakkō ni ikimashita.)

"I woke up in the morning, took a shower, put on clothes, ate breakfast, brushed my teeth, and went to school."

Notice: ALL verbs in て-form except the last one!

PRACTICAL CONVERSATIONS:

ASKING PERMISSION:
A: すみません、質問してもいいですか?
   (Sumimasen, shitsumon shite mo ii desu ka?)
   "Excuse me, may I ask a question?"

B: はい、どうぞ。
   (Hai, dōzo.)
   "Yes, please go ahead."

MAKING REQUESTS:
A: ちょっと手伝ってください。
   (Chotto tetsudatte kudasai.)
   "Please help me a bit."

B: いいですよ。何をしましょうか?
   (Ii desu yo. Nani wo shimashō ka?)
   "Sure. What should I do?"

DESCRIBING ROUTINE:
毎日、7時に起きて、朝ごはんを食べて、学校に行きます。放課後、図書館で勉強して、家に帰ります。
(Mainichi, shichi-ji ni okite, asa-gohan wo tabete, gakkō ni ikimasu. Hōkago, toshokan de benkyō shite, ie ni kaerimasu.)
"Every day, I wake up at 7, eat breakfast, and go to school. After school, I study at the library and return home."

THE POWER OF て-FORM:

The て-form is the Swiss Army knife of Japanese verbs:
✓ Connects actions naturally
✓ Creates polite requests
✓ Forms progressive tenses
✓ Expresses permission and prohibition
✓ Appears in dozens of grammar patterns
✓ Essential for fluent speech

Master the て-form, and you can:
- Tell stories naturally
- Make polite requests
- Describe ongoing actions
- Express complex ideas with grammar patterns

This is ONE form with DOZENS of uses. The time invested in mastering て-form pays off exponentially!

KEY PATTERNS SUMMARY:

〜てください - please do
〜ている/います - is doing/state
〜てもいい - may/can do
〜てはいけない - must not do
〜てみる - try doing
〜てしまう - end up doing/completely
〜てあげる - do for others
〜てくれる - someone does for me
〜てもらう - receive someone's action
〜ておく - do in advance
〜ないで - without doing/don't

Each pattern multiplies your expressive power!''',
          vocabulary: [
            'てけい (te-kei) - te-form',
            'せつぞく (setsuzoku) - connection, conjunction',
            'しんこうけい (shinkō-kei) - progressive form',
            'いらい (irai) - request',
            'きょか (kyoka) - permission',
            'きんし (kinshi) - prohibition',
            'れんぞく (renzoku) - sequence, series',
          ],
          examples: [
            ExampleItem(
                japanese: 'ちょっと待ってください',
                romaji: 'Chotto matte kudasai',
                english: 'Please wait a moment'),
            ExampleItem(
                japanese: '今、本を読んでいます',
                romaji: 'Ima, hon wo yonde imasu',
                english: 'I am reading a book now'),
            ExampleItem(
                japanese: 'ここに座ってもいいですか',
                romaji: 'Koko ni suwatte mo ii desu ka',
                english: 'May I sit here?'),
            ExampleItem(
                japanese: '朝起きて、顔を洗って、朝ごはんを食べました',
                romaji: 'Asa okite, kao wo aratte, asa-gohan wo tabemashita',
                english: 'I woke up, washed my face, and ate breakfast'),
            ExampleItem(
                japanese: '友達が手伝ってくれました',
                romaji: 'Tomodachi ga tetsudatte kuremashita',
                english: 'My friend helped me'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the て-form of 行く (iku - to go)?',
              options: ['行いて', '行って', '行きて', '行くて'],
              correctAnswer: 1,
              explanation:
                  '行って (itte) is correct! This is the exception to remember. Even though 行く ends in く, it doesn\'t become 行いて. It follows the う、つ、る pattern and becomes 行って. This is one of the most important exceptions in Japanese conjugation.',
            ),
            PracticeItem(
              question: 'How do you say "Please teach me" in Japanese?',
              options: ['教えます', '教えてください', '教えている', '教えてもいい'],
              correctAnswer: 1,
              explanation:
                  '教えてください (oshiete kudasai) is the polite request form. て-form + ください = "please do". This is the standard polite way to ask someone to do something. 教えます means "I will teach", 教えている means "is teaching", and 教えてもいい means "may teach".',
            ),
            PracticeItem(
              question: 'What does 〜ている express?',
              options: [
                'Future action only',
                'Past action only',
                'Progressive action or resulting state',
                'Polite request'
              ],
              correctAnswer: 2,
              explanation:
                  '〜ている expresses both progressive actions (I am doing) and resulting states (I am married, I know, I live). For example: 食べている (is eating - action) vs. 知っている (knows - state of knowledge). Context determines which meaning applies.',
            ),
          ],
        ),
        ContentSection(
          id: 'potential_form',
          title: 'Potential Form - Expressing Ability and Possibility',
          content:
              '''The potential form expresses ability ("can do") and possibility. In Japanese, instead of using a separate word like "can," verbs themselves change to indicate potential. This is one of the key ways Japanese differs from English grammatically.

WHAT IS POTENTIAL FORM?

The potential form indicates:
- Ability to do something (physical or skill-based)
- Possibility of something happening
- Permission (casual, less formal than 〜てもいい)

It's like adding "can" or "be able to" to a verb in English.

FORMATION OF POTENTIAL FORM:

GROUP 1: Change -u ending to -eru

The pattern: consonant + u → consonant + eru

書く (kaku) → 書ける (kakeru) - can write
話す (hanasu) → 話せる (hanaseru) - can speak
飲む (nomu) → 飲める (nomeru) - can drink
読む (yomu) → 読める (yomeru) - can read
買う (kau) → 買える (kaeru) - can buy
待つ (matsu) → 待てる (materu) - can wait
遊ぶ (asobu) → 遊べる (asoberu) - can play
泳ぐ (oyogu) → 泳げる (oyogeru) - can swim
帰る (kaeru) → 帰れる (kaereru) - can return
走る (hashiru) → 走れる (hashireru) - can run

PATTERN BREAKDOWN:
-ku → -keru (書く → 書ける)
-su → -seru (話す → 話せる)
-mu → -meru (飲む → 飲める)
-bu → -beru (遊ぶ → 遊べる)
-gu → -geru (泳ぐ → 泳げる)
-tsu → -teru (待つ → 待てる)
-ru → -reru (帰る → 帰れる)
-u → -eru (買う → 買える)
-nu → -neru (死ぬ → 死ねる)

IMPORTANT: Once converted, potential forms are GROUP 2 verbs!
書ける conjugates like 食べる:
- 書けます (kakemasu) - polite
- 書けない (kakenai) - negative
- 書けた (kaketa) - past
- 書けて (kakete) - te-form

GROUP 2: Drop -ru, add -rareru

This is straightforward!

食べる (taberu) → 食べられる (taberareru) - can eat
見る (miru) → 見られる (mirareru) - can see
寝る (neru) → 寝られる (nerareru) - can sleep
起きる (okiru) → 起きられる (okirareru) - can wake up
教える (oshieru) → 教えられる (oshierareru) - can teach
着る (kiru) → 着られる (kirareru) - can wear
出る (deru) → 出られる (derareru) - can leave/exit
いる (iru) → いられる (irareru) - can exist/stay

⚠️ SHORTENED POTENTIAL (ら-NUKI):

In casual speech, many people drop the ら:
食べられる → 食べれる (tabereru)
見られる → 見れる (mireru)
起きられる → 起きれる (okireru)

This is called ら抜き言葉 (ra-nuki kotoba) - "ra-dropping speech"

CONTROVERSY:
- Traditionally considered incorrect
- Extremely common in modern casual speech
- Gradually becoming more accepted
- Safer to use full form in formal situations

GROUP 3: Irregular

する (suru) → できる (dekiru) - can do

This is completely irregular! できる is its own verb.

来る (kuru) → 来られる (korareru) - can come
Casual: 来れる (koreru) - also uses ら-nuki

SPECIAL CASE WITH できる:

できる is used alone or with nouns:

日本語ができます
(Nihongo ga dekimasu)
"I can speak Japanese" (literally: "Japanese is possible for me")

料理ができる
(Ryōri ga dekiru)
"I can cook"

For する compound verbs:
勉強する → 勉強できる (benkyō dekiru) - can study
運転する → 運転できる (unten dekiru) - can drive
電話する → 電話できる (denwa dekiru) - can call

PARTICLE CHANGE: を → が

With potential form, the object particle often changes from を to が:

REGULAR FORM:
日本語を話します (Nihongo wo hanashimasu)
"I speak Japanese"

POTENTIAL FORM:
日本語が話せます (Nihongo ga hanasemasu)
"I can speak Japanese"

However, を is also acceptable in modern Japanese:
日本語を話せます (also correct)

The が emphasizes the ability; を emphasizes the object.

USES OF POTENTIAL FORM:

1. PHYSICAL ABILITY:

速く走れます
(Hayaku hashiremasu)
"I can run fast"

100メートル泳げます
(Hyaku mētoru oyogemasu)
"I can swim 100 meters"

重い物を持てません
(Omoi mono wo temasen)
"I can't carry heavy things"

2. SKILL/LEARNED ABILITY:

ピアノが弾けます
(Piano ga hikemasu)
"I can play piano"

漢字が読めます
(Kanji ga yomemasu)
"I can read kanji"

車を運転できます
(Kuruma wo unten dekimasu)
"I can drive a car"

3. POSSIBILITY/CONDITIONS:

今日は行けません
(Kyō wa ikemasen)
"I can't go today" (due to circumstances)

明日なら来られます
(Ashita nara koraremasu)
"If it's tomorrow, I can come"

この値段では買えない
(Kono nedan de wa kaenai)
"I can't buy it at this price"

4. PERMISSION (casual):

入れる?
(Haireru?)
"Can I come in?" (casual)

More polite: 入ってもいいですか?
(Haitte mo ii desu ka?)

5. THINGS YOU CAN SEE/HEAR (natural phenomena):

富士山が見えます
(Fuji-san ga miemasu)
"I can see Mt. Fuji" (it's visible)

音楽が聞こえます
(Ongaku ga kikoemasu)
"I can hear music" (it's audible)

SPECIAL VERBS: 見える & 聞こえる

These are special potential verbs that describe natural perception:

見える (mieru) - to be visible, can see
聞こえる (kikoeru) - to be audible, can hear

These are DIFFERENT from:
見られる (mirareru) - can/able to see (ability)
聞ける (kikeru) - can/able to hear (ability)

COMPARE:

目が悪いから、よく見えません
(Me ga warui kara, yoku miemasen)
"Because my eyes are bad, I can't see well" (physical limitation)

暗いから、見られません
(Kurai kara, miraemasen)
"Because it's dark, I can't see/look" (circumstantial)

NEGATIVE POTENTIAL FORM:

Simply conjugate the potential verb as Group 2 negative:

書ける → 書けない (kakenai) - can't write
食べられる → 食べられない (taberarenai) - can't eat
できる → できない (dekinai) - can't do

POLITE:
書けません (kakemasen)
食べられません (taberaremasen)
できません (dekimasen)

PAST POTENTIAL:

できた (dekita) - was able to, could (past)
できなかった (dekinakatta) - couldn't (past)

昨日は行けませんでした
(Kinō wa ikemasen deshita)
"I couldn't go yesterday"

試験に合格できました!
(Shiken ni gōkaku dekimashita!)
"I was able to pass the exam!"

COMPARING POTENTIAL WITH 〜ことができる:

There are two ways to express "can":

1. POTENTIAL FORM (more common, natural):
日本語が話せます
(Nihongo ga hanasemasu)

2. 〜ことができる (more formal, emphatic):
日本語を話すことができます
(Nihongo wo hanasu koto ga dekimasu)

Both mean "I can speak Japanese"

〜ことができる is:
- More formal
- Used in writing
- Emphasizes ability
- Never shortened (no ら-nuki)

Potential form is:
- More conversational
- Shorter, faster
- Used in daily speech
- Can be shortened (ら-nuki)

COMMON EXPRESSIONS:

できるだけ (dekiru dake) - as much as possible
できれば (dekireba) - if possible
〜かもしれない (kamoshirenai) - might be able to (potential + maybe)

できるだけ早く来てください
(Dekiru dake hayaku kite kudasai)
"Please come as soon as possible"

できれば明日までにお願いします
(Dekireba ashita made ni onegai shimasu)
"If possible, please do it by tomorrow"

COMMON MISTAKES:

✗ Using を instead of が (though increasingly accepted)
日本語を話せます (acceptable but が is more standard)
✓ 日本語が話せます (more standard)

✗ Conjugating potential as Group 1
書ける → 書きます ✗ (this would be "write", not "can write")
✓ 書ける → 書けます (Group 2 conjugation)

✗ Confusing 見える (visible) with 見られる (able to see)
富士山が見られます ✗ (sounds like you have permission/ability to look)
✓ 富士山が見えます (it's visible)

✗ Using potential for "want to"
食べられる ≠ "want to eat"
✓ 食べたい = "want to eat"
✓ 食べられる = "can eat"

✗ Using する potential incorrectly
勉強すできる ✗
✓ 勉強できる OR 勉強することができる

PRACTICE CONVERSATIONS:

ASKING ABOUT ABILITY:
A: 日本語が話せますか?
   (Nihongo ga hanasemasu ka?)
   "Can you speak Japanese?"

B: はい、少し話せます。
   (Hai, sukoshi hanasemasu.)
   "Yes, I can speak a little."

EXPRESSING INABILITY:
A: 今日、来られますか?
   (Kyō, koraremasu ka?)
   "Can you come today?"

B: すみません、今日は行けません。明日なら大丈夫です。
   (Sumimasen, kyō wa ikemasen. Ashita nara daijōbu desu.)
   "Sorry, I can't go today. Tomorrow would be fine."

ASKING ABOUT SKILLS:
A: ピアノが弾けますか?
   (Piano ga hikemasu ka?)
   "Can you play piano?"

B: いいえ、弾けません。でも、ギターは弾けます。
   (Iie, hikemasen. Demo, gitā wa hikemasu.)
   "No, I can't. But I can play guitar."

THE POWER OF POTENTIAL FORM:

Mastering potential form allows you to:
✓ Express your abilities and skills
✓ Ask about others' capabilities  
✓ Explain what's possible or impossible
✓ Discuss conditions and circumstances
✓ Sound more natural in Japanese

It's essential for:
- Job interviews (what can you do?)
- Making plans (can you come?)
- Learning situations (can you understand?)
- Daily problem-solving (can we do this?)

PRACTICE DRILL:

Convert to potential form:

書く → 書ける (kakeru)
読む → 読める (yomeru)
食べる → 食べられる (taberareru)
見る → 見られる (mirareru)
する → できる (dekiru)
来る → 来られる (korareru)
泳ぐ → 泳げる (oyogeru)
話す → 話せる (hanaseru)
飲む → 飲める (nomeru)
起きる → 起きられる (okirareru)

Remember: All potential forms conjugate as Group 2 verbs!''',
          vocabulary: [
            'かのう (kanō) - potential, possibility',
            'のうりょく (nōryoku) - ability, capability',
            'ぎじゅつ (gijutsu) - skill, technique',
            'じょうけん (jōken) - condition, requirement',
            'きょか (kyoka) - permission',
          ],
          examples: [
            ExampleItem(
                japanese: '日本語が話せます',
                romaji: 'Nihongo ga hanasemasu',
                english: 'I can speak Japanese'),
            ExampleItem(
                japanese: '漢字が読めません',
                romaji: 'Kanji ga yomemasen',
                english: 'I cannot read kanji'),
            ExampleItem(
                japanese: '富士山が見えます',
                romaji: 'Fuji-san ga miemasu',
                english: 'I can see Mt. Fuji (it\'s visible)'),
            ExampleItem(
                japanese: '明日は来られません',
                romaji: 'Ashita wa koraremasen',
                english: 'I cannot come tomorrow'),
            ExampleItem(
                japanese: 'ピアノが弾けますか',
                romaji: 'Piano ga hikemasu ka',
                english: 'Can you play piano?'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the potential form of 書く (kaku - to write)?',
              options: ['書ける', '書かれる', '書ります', '書きます'],
              correctAnswer: 0,
              explanation:
                  '書ける (kakeru) is correct! Group 1 verbs change -u to -eru for potential. 書く → 書ける means "can write". Remember that potential forms then conjugate as Group 2 verbs: 書けます (polite), 書けない (negative).',
            ),
            PracticeItem(
              question: 'What is the difference between 見える and 見られる?',
              options: [
                'They mean exactly the same thing',
                '見える = visible (natural), 見られる = able to see (ability)',
                '見える is formal, 見られる is casual',
                '見える is past, 見られる is present'
              ],
              correctAnswer: 1,
              explanation:
                  '見える (mieru) describes natural visibility - something is visible to you. 見られる (mirareru) describes your ability or permission to see something. Example: 富士山が見えます (Mt. Fuji is visible) vs. 映画が見られます (I can watch the movie).',
            ),
            PracticeItem(
              question: 'What happens to the particle を in potential form?',
              options: [
                'It always stays を',
                'It must change to に',
                'It often changes to が (though を is acceptable)',
                'It disappears completely'
              ],
              correctAnswer: 2,
              explanation:
                  'With potential form, the object particle often changes from を to が. 日本語を話します → 日本語が話せます. However, を is also acceptable in modern Japanese: 日本語を話せます. The が emphasizes the ability, while を emphasizes the object.',
            ),
          ],
        ),
      ],
    );
  }

// TOPIC 11: POLITENESS LEVELS - Complete Enhancement
  static TopicContent _getPolitenessTopic() {
    return TopicContent(
      id: 'politeness',
      title: 'Politeness Levels',
      description: 'Master Japanese keigo and social harmony',
      color: Colors.brown,
      icon: Icons.diversity_1,
      sections: [
        ContentSection(
          id: 'keigo_introduction',
          title: 'Understanding Keigo - The Heart of Japanese Communication',
          content:
              '''Keigo (敬語) - honorific language - is far more than just "polite Japanese." It's a sophisticated system that reflects and maintains Japan's social fabric, showing respect, humility, and awareness of social relationships. Understanding keigo is understanding Japanese culture itself.

WHY KEIGO MATTERS - THE CULTURAL FOUNDATION:

In English, we might say "Hello" to everyone - from the President to a small child. Japanese doesn't work this way. The language itself changes based on:
- WHO you're speaking to (age, status, relationship)
- WHO you're speaking about (in-group vs. out-group)
- WHAT situation you're in (formal vs. casual)
- WHAT you're trying to achieve (request, report, apologize)

Keigo isn't just about being polite - it's about:
✓ Maintaining harmony (和 - wa)
✓ Showing respect for hierarchy
✓ Distinguishing in-group from out-group
✓ Demonstrating social awareness
✓ Building and maintaining relationships

THE THREE PILLARS OF KEIGO:

Japanese has THREE distinct honorific systems, each serving different purposes:

1. 尊敬語 (SONKEIGO) - RESPECTFUL LANGUAGE
Used to ELEVATE others
Shows respect TO the person you're talking to or about

2. 謙譲語 (KENJŌGO) - HUMBLE LANGUAGE
Used to LOWER yourself
Shows respect BY lowering your own actions

3. 丁寧語 (TEINEIGO) - POLITE LANGUAGE
The baseline polite form
Uses です/ます endings

Think of it like a seesaw:
- Sonkeigo lifts OTHERS up
- Kenjōgo pushes YOURSELF down
- Teineigo is the neutral middle ground

TEINEIGO (丁寧語) - POLITE LANGUAGE:

This is your foundation! The basic polite form you've already learned.

CHARACTERISTICS:
- Ends sentences with です (desu) or ます (masu)
- Used in 80% of everyday formal situations
- Safe default choice when unsure
- Shows general respect without being excessive

FORMATION:
Verbs: ます-form
行く → 行きます (ikimasu)
食べる → 食べます (tabemasu)
する → します (shimasu)

Adjectives: です ending
大きい → 大きいです (ōkii desu)
きれい → きれいです (kirei desu)

Nouns: です
学生 → 学生です (gakusei desu)

WHEN TO USE TEINEIGO:
✓ Strangers on the street
✓ Shop staff (as customer)
✓ Casual business situations
✓ Acquaintances
✓ General public interactions
✓ When you're unsure!

SONKEIGO (尊敬語) - RESPECTFUL LANGUAGE:

Sonkeigo ELEVATES the other person's actions. You use this when talking about what SOMEONE ELSE (of higher status) does.

THE CORE CONCEPT:
When your boss walks into a room, you don't say:
部長が来ました (buchō ga kimashita) ✗

You say:
部長がいらっしゃいました (buchō ga irasshaimashita) ✓
"The department head came" (respectful)

FORMATION METHODS:

METHOD 1: SPECIAL SONKEIGO VERBS
REGULAR → SONKEIGO:
いる/ある (be) → いらっしゃる (irassharu)
行く (go) → いらっしゃる (irassharu)
来る (come) → いらっしゃる (irassharu)
言う (say) → おっしゃる (ossharu)
する (do) → なさる (nasaru)
食べる (eat) → 召し上がる (meshiagaru)
飲む (drink) → 召し上がる (meshiagaru)
見る (see) → ご覧になる (goran ni naru)
知る (know) → ご存じ (gozonji)
くれる (give me) → くださる (kudasaru)

METHOD 2: お + VERB STEM + になる
読む (yomu) → お読みになる (oyomi ni naru)
書く (kaku) → お書きになる (okaki ni naru)
待つ (matsu) → お待ちになる (omachi ni naru)

METHOD 3: (ら)れる RESPECTFUL PASSIVE
話す (hanasu) → 話される (hanasareru)
来る (kuru) → 来られる (korareru)

METHOD 4: ご + SINO-JAPANESE NOUN + になる
利用する (riyō suru) → ご利用になる (goriyō ni naru)
説明する (setsumei suru) → ご説明になる (gosetsumei ni naru)

WHO RECEIVES SONKEIGO:
✓ Your boss, teachers, elders
✓ Customers (if you're working)
✓ Someone else's family members
✓ People of higher social status

✗ Yourself (NEVER!)
✗ Your own family (when talking to outsiders)

KENJŌGO (謙譲語) - HUMBLE LANGUAGE:

Kenjōgo LOWERS your own actions to show respect.

THE CORE CONCEPT:
When YOU go to visit your teacher:
私は先生のお宅に伺います (watashi wa sensei no otaku ni ukagaimasu) ✓
"I will humbly visit the teacher's home"

FORMATION METHODS:

METHOD 1: SPECIAL KENJŌGO VERBS
REGULAR → KENJŌGO:
いる (be) → おる (oru)
行く (go) → 参る/伺う (mairu/ukagau)
来る (come) → 参る (mairu)
言う (say) → 申す/申し上げる (mōsu/mōshiageru)
する (do) → いたす (itasu)
食べる (eat) → いただく (itadaku)
飲む (drink) → いただく (itadaku)
見る (see) → 拝見する (haiken suru)
聞く (ask) → 伺う (ukagau)
知る (know) → 存じる (zonjiru)
あげる (give) → 差し上げる (sashiageru)
もらう (receive) → いただく (itadaku)
会う (meet) → お目にかかる (ome ni kakaru)

METHOD 2: お + VERB STEM + する
読む (yomu) → お読みする (oyomi suru)
書く (kaku) → お書きする (okaki suru)
送る (okuru) → お送りする (ookuri suru)

METHOD 3: お + VERB STEM + いただく
教える → お教えいただく (ooshie itadaku)
手伝う → お手伝いいただく (otetsudai itadaku)

METHOD 4: ご + SINO-JAPANESE NOUN + する
説明する (setsumei suru) → ご説明する (gosetsumei suru)
案内する (annai suru) → ご案内する (goannai suru)

CRITICAL DISTINCTION - SONKEIGO VS. KENJŌGO:

SONKEIGO = Respect the OTHER person's actions
先生がいらっしゃいます (sensei ga irasshaimasu)
"The teacher comes" (respectful)

KENJŌGO = Humble YOUR OWN actions
私が参ります (watashi ga mairimasu)
"I will go" (humble)

COMMON KEIGO PATTERNS:

PATTERN 1: お/ご + VERB STEM + する (Humble)
お手伝いする (otetsudai suru) - I will help
ご案内する (goannai suru) - I will guide

PATTERN 2: お/ご + VERB STEM + になる (Respectful)
お読みになる (oyomi ni naru) - You read
ご利用になる (goriyō ni naru) - You use

PATTERN 3: お/ご + VERB STEM + ください (Polite request)
お座りください (osuwari kudasai) - Please sit
ご記入ください (gokinyū kudasai) - Please fill in

PATTERN 4: 〜ていただけますか (Polite request)
教えていただけますか (oshiete itadakemasu ka) - Could you teach me?
待っていただけますか (matte itadakemasu ka) - Could you wait?

PATTERN 5: 〜させていただく (Extra humble)
説明させていただきます (setsumei sasete itadakimasu) - I will humbly explain
休ませていただきます (yasumasete itadakimasu) - I will humbly take time off

⚠️ WARNING: This pattern is becoming overused. Use for genuine situations.

PATTERN 6: 〜てくださる (Respectful - they do for you)
教えてくださる (oshiete kudasaru) - You kindly teach me
助けてくださいました (tasukete kudasaimashita) - You kindly helped me

PATTERN 7: いかがでしょうか (Polite "how about")
お茶はいかがでしょうか (ocha wa ikaga deshō ka) - How about tea?

MAKING REQUESTS - POLITENESS LEVELS:

LEVEL 1 - CASUAL (Friends/Family):
手伝って (tetsudatte) - Help!

LEVEL 2 - POLITE (Acquaintances):
手伝ってください (tetsudatte kudasai) - Please help

LEVEL 3 - RESPECTFUL (Strangers/Formal):
手伝っていただけますか (tetsudatte itadakemasu ka) - Could you help?

LEVEL 4 - VERY FORMAL (Business/Important):
お手伝いいただけますでしょうか (otetsudai itadakemasu deshō ka) - Might you help?

LEVEL 5 - MAXIMUM FORMAL (VIPs/Critical):
お手伝い願えますでしょうか (otetsudai negaemasu deshō ka) - Might I request your help?

APOLOGIZING - LEVELS OF FORMALITY:

CASUAL: ごめん (gomen) - Sorry
POLITE: すみません (sumimasen) - Excuse me/Sorry
FORMAL: 申し訳ありません (mōshiwake arimasen) - I apologize
VERY FORMAL: 誠に申し訳ございません (makoto ni mōshiwake gozaimasen) - I truly apologize

THANKING - LEVELS OF FORMALITY:

CASUAL: ありがとう (arigatō) - Thanks
POLITE: ありがとうございます (arigatō gozaimasu) - Thank you
FORMAL: 誠にありがとうございます (makoto ni arigatō gozaimasu) - Thank you very much

EMAIL KEIGO:

OPENING:
お世話になっております (osewa ni natte orimasu) - Thank you for your continued support

CLOSING:
よろしくお願いいたします (yoroshiku onegai itashimasu) - I humbly request

COMMON MISTAKES TO AVOID:

❌ MISTAKE 1: Using keigo for yourself
私がいらっしゃいます ✗
✓ 私がおります (watashi ga orimasu)

❌ MISTAKE 2: Using humble form for others
先生が参ります ✗
✓ 先生がいらっしゃいます (sensei ga irasshaimasu)

❌ MISTAKE 3: Mixing formality levels
すみません、お茶持ってきた ✗
✓ すみません、お茶をお持ちしました

❌ MISTAKE 4: Overusing させていただく
すみません、座らせていただきます ✗
✓ すみません、失礼します

❌ MISTAKE 5: Wrong particle with keigo
先生を会いました ✗
✓ 先生にお目にかかりました (sensei ni ome ni kakarimashita)

KEIGO TROUBLESHOOTING:

PROBLEM: "I don't know which verb form to use!"
SOLUTION: Default to です/ます until you're sure. It's always safe!

PROBLEM: "I used the wrong keigo!"
SOLUTION: Say: すみません、失礼しました. Most Japanese people are forgiving!

PROBLEM: "I don't know if I should use keigo or not!"
SOLUTION: When in doubt, be MORE formal. You can relax later.

THE LEARNING PROGRESSION:

STAGE 1: Master Teineigo (です/ます) - Your default for EVERYTHING
STAGE 2: Learn Common Sonkeigo Verbs
STAGE 3: Learn Common Kenjōgo Verbs  
STAGE 4: Understand Uchi-Soto
STAGE 5: Master Patterns
STAGE 6: Natural Usage

Don't try to learn everything at once! Even Japanese people study keigo formally before entering the workforce.''',
          vocabulary: [
            'けいご (keigo) - honorific language, polite speech',
            'そんけいご (sonkeigo) - respectful language (elevating others)',
            'けんじょうご (kenjōgo) - humble language (lowering self)',
            'ていねいご (teineigo) - polite language (です/ます form)',
            'いらっしゃる (irassharu) - to be/go/come (respectful)',
            'まいる (mairu) - to go/come (humble)',
            'うかがう (ukagau) - to visit/ask (humble)',
            'もうす (mōsu) - to say (humble)',
            'いただく (itadaku) - to receive/eat/drink (humble)',
            'めしあがる (meshiagaru) - to eat/drink (respectful)',
            'ございます (gozaimasu) - to be/exist (polite)',
            'かしこまる (kashikomaru) - to understand/comply (humble)',
          ],
          examples: [
            ExampleItem(
                japanese: '先生がいらっしゃいます',
                romaji: 'Sensei ga irasshaimasu',
                english: 'The teacher comes/is here (respectful)'),
            ExampleItem(
                japanese: '私が参ります',
                romaji: 'Watashi ga mairimasu',
                english: 'I will go (humble)'),
            ExampleItem(
                japanese: 'お時間よろしいでしょうか',
                romaji: 'Ojikan yoroshii deshō ka',
                english: 'Do you have time? (very polite business request)'),
            ExampleItem(
                japanese: '少々お待ちください',
                romaji: 'Shōshō omachi kudasai',
                english: 'Please wait a moment (service language)'),
            ExampleItem(
                japanese: '申し訳ございません',
                romaji: 'Mōshiwake gozaimasen',
                english: 'I sincerely apologize (formal apology)'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say "please wait" formally to a customer?',
              options: ['ちょっと待って', '待ってください', '少々お待ちください', 'お待ちになってください'],
              correctAnswer: 2,
              explanation:
                  '少々お待ちください (shōshō omachi kudasai) is the appropriate formal request to a customer. 少々 (shōshō) is more formal than ちょっと, and お待ち adds respect.',
            ),
            PracticeItem(
              question: 'Which form elevates the OTHER person\'s actions?',
              options: ['Kenjōgo', 'Sonkeigo', 'Teineigo', 'Plain form'],
              correctAnswer: 1,
              explanation:
                  'Sonkeigo (尊敬語) elevates and respects the OTHER person\'s actions. Example: 先生がいらっしゃいます (The teacher comes - respectful). Kenjōgo humbles YOUR actions.',
            ),
            PracticeItem(
              question: 'How do you say "I will go" in humble form?',
              options: ['行きます', 'いらっしゃいます', '参ります', 'お行きになります'],
              correctAnswer: 2,
              explanation:
                  '参ります (mairimasu) is the humble form of 行く (iku). Use this to lower your own action of going when speaking to someone of higher status.',
            ),
          ],
        ),
        ContentSection(
          id: 'social_hierarchy',
          title: 'Social Hierarchy and Relationships - Reading the Room',
          content:
              '''Understanding Japanese social hierarchy is essential for proper keigo usage. It's not about memorizing rigid rules, but about developing sensitivity to relationships, context, and group dynamics.

THE JAPANESE SOCIAL STRUCTURE:

Japanese society operates on multiple overlapping hierarchies:
1. AGE (年齢 - nenrei)
2. POSITION/RANK (地位 - chii)
3. EXPERIENCE (経験 - keiken)
4. INSIDE/OUTSIDE GROUP (内外 - uchi-soto)
5. GIVING/RECEIVING RELATIONSHIP (恩 - on)

AGE HIERARCHY - THE SENPAI-KŌHAI SYSTEM:

先輩 (SENPAI) - Senior
- Older in age or entered earlier
- Has more experience
- Deserves respect and deference
- Has obligation to guide and protect

後輩 (KŌHAI) - Junior
- Younger in age or entered later
- Has less experience
- Should show respect
- Can expect guidance and protection

This system applies to schools, companies, sports clubs, and even friend groups!

LANGUAGE IMPLICATIONS:

TO SENPAI:
✓ Use です/ます form (minimum)
✓ Add さん to their name
✓ Use polite expressions

FROM SENPAI TO KŌHAI:
✓ Can use plain form
✓ Can use name without さん
✓ More casual language allowed

WORKPLACE HIERARCHY:

TYPICAL COMPANY STRUCTURE (bottom to top):
1. 新入社員 (shinnyu shain) - New employee
2. 社員 (shain) - Regular employee
3. 係長 (kakarichō) - Section chief
4. 課長 (kachō) - Department manager
5. 部長 (buchō) - General manager
6. 社長 (shachō) - President/CEO

LANGUAGE RULES BY HIERARCHY:

TO SUPERIORS (上司 - jōshi):
✓ Always use keigo
✓ Use sonkeigo for their actions
✓ Use kenjōgo for your actions

TO SUBORDINATES (部下 - buka):
✓ Can use plain form or です/ます
✓ Can be direct

TO EQUALS (同僚 - dōryō):
✓ Usually です/ます to start
✓ May shift to plain form over time

CUSTOMER-SERVICE HIERARCHY:

お客様 (OKYAKU-SAMA) - Customer/Client (ALWAYS higher!)
↑
店員 (TEN'IN) - Store staff

SERVICE STAFF MUST:
✓ Use maximum keigo to customers
✓ Never use plain form

FAMILY HIERARCHY - TWO SETS OF TERMS:

YOUR FAMILY (humble):
父 (chichi) - my father
母 (haha) - my mother
兄 (ani) - my older brother
姉 (ane) - my older sister

OTHER PEOPLE'S FAMILY (respectful):
お父さん (otōsan) - your/their father
お母さん (okāsan) - your/their mother
お兄さん (onīsan) - your/their older brother
お姉さん (onēsan) - your/their older sister

CRITICAL RULE:
WRONG: 私のお父さんは医者です ✗
CORRECT: 私の父は医者です ✓ (My father is a doctor)

THE UCHI-SOTO PRINCIPLE:

内 (UCHI) - YOUR SIDE (in-group):
- Your family
- Your company (when talking to outsiders)
- Your team

外 (SOTO) - THEIR SIDE (out-group):
- Other people
- Clients/customers
- Other companies

THE RULE:
Humble YOUR in-group, Respect THEIR out-group

BUSINESS APPLICATION:
Talking to CLIENT about your BOSS:
社長が伺います ✓ (Our president will go - humble)
NOT: 社長がいらっしゃいます ✗ (Would elevate your boss above the client!)

But WITHIN your company:
社長がいらっしゃいます ✓ (The president is coming - respectful)

SITUATIONAL HIERARCHY:

Context changes everything! The same person can be ABOVE you in one context and treated differently in another.

EXAMPLE:
Your older brother as a client at your office:
AT HOME: お兄さん、ご飯できたよ (Big brother, dinner's ready - casual)
AT OFFICE: お客様、こちらの資料をご覧ください (Customer, please look - maximum keigo)

GROUP HARMONY - 和 (WA):

The ultimate goal of keigo is maintaining 和 (wa) - harmony.

Using appropriate keigo shows:
✓ You understand your place
✓ You respect others' places
✓ You value group harmony
✓ You're socially aware

READING THE AIR - 空気を読む (KŪKI WO YOMU):

"Reading the atmosphere" means sensing the appropriate language level:

FACTORS TO CONSIDER:
1. WHO IS PRESENT? (superiors? just colleagues?)
2. WHAT'S THE SETTING? (office? after-work drinks?)
3. WHAT'S THE TOPIC? (business? personal?)
4. WHAT'S THE RELATIONSHIP? (first meeting? old friends?)
5. WHAT'S THE MOOD? (tense? relaxed?)

THE RESPECT LANGUAGE GRADIENT:

CASUAL ←———————————→ FORMAL

Level 1: Plain form (だ/である) - Close friends, family
Level 2: です/ます (Teineigo) - Default safe level
Level 3: Sonkeigo/Kenjōgo - Superiors, customers
Level 4: Advanced keigo - Very formal business
Level 5: 美化語 (Bikago) - Beautification language (お茶, ご飯)

TITLES AND NAME SUFFIXES:

さん (san) - Standard polite (Mr./Ms.)
様 (sama) - Very respectful (honored ~)
先生 (sensei) - Teacher, doctor, master
君 (kun) - Casual, for boys/young men
ちゃん (chan) - Affectionate, for children

TO SUPERIORS: 田中さん (Tanaka-san) ✓
TO CUSTOMERS: 田中様 (Tanaka-sama) ✓
TO TEACHERS: 田中先生 (Tanaka-sensei) ✓

POSITION TITLES:
Often used INSTEAD of names:
社長 (shachō) - President
部長 (buchō) - Department head  
課長 (kachō) - Section manager

社長、お時間よろしいでしょうか (President, do you have time?)

COMMON RELATIONSHIP PATTERNS:

1. TEACHER-STUDENT: Student uses maximum respect
2. BOSS-EMPLOYEE: Employee uses high respect
3. SENIOR-JUNIOR: Junior uses moderate respect
4. COLLEAGUES: Context-dependent, usually です/ます
5. SERVICE-CUSTOMER: Service uses maximum respect

LEARNING STRATEGY:

1. Master teineigo first (です/ます) - Use as default
2. Learn common keigo verbs
3. Observe native speakers
4. Practice in low-stakes situations
5. Ask Japanese friends for guidance
6. Accept gradual improvement

Japanese people appreciate when foreigners try to use keigo, even if imperfect!''',
          vocabulary: [
            'じょうげかんけい (jōge kankei) - hierarchical relationship',
            'せんぱい (senpai) - senior, predecessor',
            'こうはい (kōhai) - junior, successor',
            'うちそと (uchi-soto) - inside-outside group concept',
            'くうきをよむ (kūki wo yomu) - to read the atmosphere',
            'わ (wa) - harmony, peace',
            'ちい (chii) - position, rank, status',
            'けいけん (keiken) - experience',
          ],
          examples: [
            ExampleItem(
                japanese: '先輩、今日もよろしくお願いします',
                romaji: 'Senpai, kyō mo yoroshiku onegaishimasu',
                english: 'Senpai, please treat me well today too'),
            ExampleItem(
                japanese: '部長が参ります',
                romaji: 'Buchō ga mairimasu',
                english: 'Our department head will go (humble - to client)'),
            ExampleItem(
                japanese: '社長がいらっしゃいました',
                romaji: 'Shachō ga irasshaimashita',
                english: 'The president has arrived (respectful - internal)'),
            ExampleItem(
                japanese: '私の父は医者です',
                romaji: 'Watashi no chichi wa isha desu',
                english: 'My father is a doctor (humble family term)'),
            ExampleItem(
                japanese: 'お客様、こちらへどうぞ',
                romaji: 'Okyaku-sama, kochira e dōzo',
                english: 'Honored customer, this way please'),
          ],
          practice: [
            PracticeItem(
              question: 'What is the relationship between senpai and kōhai?',
              options: [
                'Teacher and student',
                'Senior and junior (by entry time/age)',
                'Boss and employee',
                'Parent and child'
              ],
              correctAnswer: 1,
              explanation:
                  'Senpai (先輩) and kōhai (後輩) refer to senior-junior relationships based on entry time or age. Even one year\'s difference creates this relationship.',
            ),
            PracticeItem(
              question:
                  'When talking to a client about your own boss, which do you use?',
              options: [
                'Sonkeigo (respectful) - 社長がいらっしゃいます',
                'Kenjōgo (humble) - 社長が参ります',
                'Plain form - 社長が行く',
                'Any form is acceptable'
              ],
              correctAnswer: 1,
              explanation:
                  'Use kenjōgo: 社長が参ります! This is uchi-soto. Your boss is YOUR in-group when talking to outsiders. You humble your in-group to show respect to the client.',
            ),
            PracticeItem(
              question:
                  'How do you refer to YOUR father when talking to others?',
              options: ['お父さん', '父', 'お父様', 'パパ'],
              correctAnswer: 1,
              explanation:
                  '父 (chichi) is the humble term for "my father" used when talking to others. お父さん (otōsan) is for OTHER people\'s fathers.',
            ),
          ],
        ),
        ContentSection(
          id: 'practical_keigo',
          title: 'Practical Keigo Usage - Real-World Applications',
          content:
              '''Now that you understand the theory, let's apply keigo to real situations you'll encounter.

ESSENTIAL KEIGO VERBS - YOUR CORE VOCABULARY:

MEMORIZE THESE PAIRS:

SONKEIGO | KENJŌGO | REGULAR
いらっしゃる | おる/参る | いる/ある - to be
いらっしゃる | 参る/伺う | 行く - to go
いらっしゃる | 参る | 来る - to come
おっしゃる | 申す/申し上げる | 言う - to say
なさる | いたす | する - to do
召し上がる | いただく | 食べる/飲む - eat/drink
ご覧になる | 拝見する | 見る - to see
ご存じ | 存じる/存じ上げる | 知る - to know
くださる | 差し上げる | あげる - to give
— | いただく | もらう - to receive
— | お目にかかる | 会う - to meet
— | 伺う | 聞く/訪ねる - to ask/visit

THESE 12 VERBS = 80% of keigo situations!

WORKPLACE SCENARIOS:

SCENARIO 1: ARRIVING AT WORK

To colleagues:
おはようございます (Ohayō gozaimasu) - Good morning

To your boss:
おはようございます。部長 (Ohayō gozaimasu. Buchō) - Good morning, Department Head

SCENARIO 2: ASKING YOUR BOSS A QUESTION

APPROPRIATE:
部長、お時間よろしいでしょうか
(Buchō, ojikan yoroshii deshō ka)
"Department Head, would you have time?"

VERY FORMAL:
部長、恐れ入りますが、お時間を頂戴してもよろしいでしょうか
(Buchō, osore-irimasu ga, ojikan wo chōdai shite mo yoroshii deshō ka)
"I'm sorry to trouble you, but might I have some of your time?"

SCENARIO 3: REPORTING TO YOUR BOSS

REGULAR REPORT:
部長、例の件ですが、調査いたしました
(Buchō, rei no ken desu ga, chōsa itashimashita)
"Department Head, regarding that matter, I have investigated"

PROBLEM REPORT:
申し訳ございません。期日までに完成できませんでした
(Mōshiwake gozaimasen. Kijitsu made ni kansei dekimasen deshita)
"I sincerely apologize. I could not complete it by the deadline"

SCENARIO 4: RECEIVING INSTRUCTIONS

Boss: これ、明日までにやっておいて
(Kore, ashita made ni yatte oite) - Get this done by tomorrow

You: 承知いたしました (Shōchi itashimashita) - Understood (formal)
OR: かしこまりました (Kashikomarimashita) - Certainly (formal)
OR: 分かりました (Wakarimashita) - I understand (polite)

NEVER: オッケー (okkē) "OK" ✗ (too casual for boss!)

SCENARIO 5: EMAILING YOUR BOSS

OPENING:
部長

お疲れ様です。田中です。
(Buchō

Otsukaresama desu. Tanaka desu.)
"Department Head, Thank you for your hard work. This is Tanaka."

BODY:
先日ご指示いただきました件について、ご報告申し上げます。
(Senjitsu goshiji itadakimashita ken ni tsuite, gohōkoku mōshiagemasu.)
"Regarding the matter you instructed me about the other day, I will report."

CLOSING:
ご確認のほど、よろしくお願いいたします。

田中
(Gokakunin no hodo, yoroshiku onegai itashimasu.

Tanaka)
"I humbly request your confirmation. Tanaka"

CLIENT INTERACTIONS:

SCENARIO 6: FIRST MEETING WITH CLIENT

You: 初めまして。ABC社の田中と申します。本日はお時間をいただき、ありがとうございます。
(Hajimemashite. ABC-sha no Tanaka to mōshimasu. Honjitsu wa ojikan wo itadaki, arigatō gozaimasu.)
"How do you do? I am called Tanaka from ABC Company. Thank you for your time today."

Client: こちらこそ、よろしくお願いします。
(Kochira koso, yoroshiku onegaishimasu.)
"Likewise, please treat me well."

SCENARIO 7: OFFERING SOMETHING TO CLIENT

You: お茶をお持ちいたしました。
(Ocha wo omochi itashimashita.)
"I have brought tea."

OR: コーヒーはいかがでしょうか。
(Kōhii wa ikaga deshō ka.)
"How about coffee?"

Client: いただきます。
(Itadakimasu.)
"I'll have some."

SCENARIO 8: ASKING CLIENT TO WAIT

POLITE:
少々お待ちください。
(Shōshō omachi kudasai.)
"Please wait a moment."

VERY POLITE:
恐れ入りますが、少々お待ちいただけますでしょうか。
(Osore-irimasu ga, shōshō omachi itadakemasu deshō ka.)
"I'm sorry to trouble you, but could you please wait a moment?"

SCENARIO 9: APOLOGIZING TO CLIENT

MINOR ISSUE:
申し訳ございません。
(Mōshiwake gozaimasen.)
"I sincerely apologize."

SERIOUS ISSUE:
大変申し訳ございません。二度とこのようなことがないよう、努めて参ります。
(Taihen mōshiwake gozaimasen. Nido to kono yō na koto ga nai yō, tsutomete mairimasu.)
"I sincerely apologize. I will make efforts to ensure this never happens again."

CRITICAL ISSUE:
この度は、誠に申し訳ございませんでした。深くお詫び申し上げます。
(Kono tabi wa, makoto ni mōshiwake gozaimasen deshita. Fukaku owabi mōshiagemasu.)
"This time, I truly apologize. I deeply apologize."

TELEPHONE KEIGO:

SCENARIO 10: ANSWERING COMPANY PHONE

はい、ABC社でございます。
(Hai, ABC-sha de gozaimasu.)
"Yes, this is ABC Company."

SCENARIO 11: IDENTIFYING YOURSELF ON PHONE

To client:
お世話になっております。ABC社の田中と申します。
(Osewa ni natte orimasu. ABC-sha no Tanaka to mōshimasu.)
"Thank you for your continued support. I am Tanaka from ABC Company."

SCENARIO 12: ASKING TO SPEAK TO SOMEONE

POLITE:
山田様はいらっしゃいますか。
(Yamada-sama wa irasshaimasu ka.)
"Is Mr. Yamada there?"

SCENARIO 13: TAKING A MESSAGE

かしこまりました。山田には私から申し伝えます。
(Kashikomarimashita. Yamada ni wa watashi kara mōshitsutaemasu.)
"Certainly. I will convey the message to Yamada."

RESTAURANT/SERVICE SCENARIOS:

SCENARIO 14: GREETING CUSTOMERS (Staff)

いらっしゃいませ！
(Irasshaimase!)
"Welcome!"

何名様でしょうか。
(Nanmei-sama deshō ka.)
"How many people?"

SCENARIO 15: TAKING ORDERS (Staff)

ご注文はお決まりでしょうか。
(Gochūmon wa okimari deshō ka.)
"Have you decided on your order?"

OR: ご注文を伺います。
(Gochūmon wo ukagaimasu.)
"I will take your order."

Customer: これをお願いします。
(Kore wo onegaishimasu.)
"This, please."

Staff: かしこまりました。
(Kashikomarimashita.)
"Certainly."

SCENARIO 16: SERVING FOOD (Staff)

お待たせいたしました。
(Omatase itashimashita.)
"Thank you for waiting."

こちら、ハンバーグでございます。
(Kochira, hanbāgu de gozaimasu.)
"This is the Hamburg steak."

SCENARIO 17: ASKING FOR BILL (Customer)

お会計お願いします。
(Okaikei onegaishimasu.)
"Check, please."

OR: お勘定お願いします。
(Okanjō onegaishimasu.)
"Bill, please."

Staff: かしこまりました。こちらでよろしいでしょうか。
(Kashikomarimashita. Kochira de yoroshii deshō ka.)
"Certainly. Will here be alright?"

SCHOOL SCENARIOS:

SCENARIO 18: ASKING TEACHER A QUESTION

先生、質問してもよろしいでしょうか。
(Sensei, shitsumon shite mo yoroshii deshō ka.)
"Teacher, may I ask a question?"

Teacher: はい、どうぞ。
(Hai, dōzo.)
"Yes, go ahead."

Student: すみません、もう一度説明していただけますか。
(Sumimasen, mō ichido setsumei shite itadakemasu ka.)
"Excuse me, could you explain once more?"

SCENARIO 19: TURNING IN HOMEWORK

先生、宿題を提出いたします。
(Sensei, shukudai wo teishutsu itashimasu.)
"Teacher, I'm submitting my homework."

Teacher: ありがとう。
(Arigatō.)
"Thanks."

SCENARIO 20: ASKING TO LEAVE EARLY

先生、恐れ入りますが、体調が悪いので早退させていただけますでしょうか。
(Sensei, osore-irimasu ga, taichō ga warui node sōtai sasete itadakemasu deshō ka.)
"Teacher, I'm sorry to trouble you, but I'm not feeling well, so might I leave early?"

SHOPPING SCENARIOS:

SCENARIO 21: ASKING FOR HELP (Customer)

すみません、これを見せていただけますか。
(Sumimasen, kore wo misete itadakemasu ka.)
"Excuse me, could you show me this?"

Staff: かしこまりました。少々お待ちください。
(Kashikomarimashita. Shōshō omachi kudasai.)
"Certainly. Please wait a moment."

SCENARIO 22: BUYING SOMETHING (Customer)

これをください。
(Kore wo kudasai.)
"I'll take this."

OR: これをお願いします。
(Kore wo onegaishimasu.)
"This, please." (more polite)

Staff: ありがとうございます。〇〇円でございます。
(Arigatō gozaimasu. XX en de gozaimasu.)
"Thank you very much. It's XX yen."

SCENARIO 23: DECLINING HELP (Customer)

大丈夫です。
(Daijōbu desu.)
"I'm fine, thank you."

OR: 結構です。
(Kekkō desu.)
"I'm fine, thank you." (more formal)

INTERVIEW SCENARIOS:

SCENARIO 24: ENTERING INTERVIEW ROOM

失礼いたします。
(Shitsurei itashimasu.)
"Excuse me." (as you enter and bow)

Interviewer: どうぞ、おかけください。
(Dōzo, okake kudasai.)
"Please, have a seat."

You: 失礼いたします。
(Shitsurei itashimasu.)
"Excuse me." (before sitting)

SCENARIO 25: SELF-INTRODUCTION IN INTERVIEW

本日はお時間をいただき、ありがとうございます。〇〇大学の田中と申します。本日はよろしくお願いいたします。
(Honjitsu wa ojikan wo itadaki, arigatō gozaimasu. XX daigaku no Tanaka to mōshimasu. Honjitsu wa yoroshiku onegai itashimasu.)
"Thank you for your time today. I am Tanaka from XX University. I look forward to today."

SCENARIO 26: ANSWERING INTERVIEW QUESTIONS

はい、お答えいたします。
(Hai, okotae itashimasu.)
"Yes, I will answer."

OR: そうですね...
(Sō desu ne...)
"Well..." (thinking time)

SCENARIO 27: ASKING QUESTIONS IN INTERVIEW

質問してもよろしいでしょうか。
(Shitsumon shite mo yoroshii deshō ka.)
"May I ask a question?"

OR: お聞きしたいことがあるのですが。
(Okiki shitai koto ga aru no desu ga.)
"There's something I'd like to ask."

SCENARIO 28: LEAVING INTERVIEW

本日はありがとうございました。失礼いたします。
(Honjitsu wa arigatō gozaimashita. Shitsurei itashimasu.)
"Thank you very much for today. Excuse me."

(Stand, bow deeply, exit)

COMMON KEIGO MISTAKES IN REAL SITUATIONS:

MISTAKE 1: Using casual language to service staff
✗ ちょっと待って (Chotto matte) - "Wait a sec"
✓ 少々お待ちください (Shōshō omachi kudasai) - "Please wait a moment"

MISTAKE 2: Forgetting to humble yourself with superiors
✗ 私が行きます (Watashi ga ikimasu) - "I will go"
✓ 私が参ります (Watashi ga mairimasu) - "I will humbly go"

MISTAKE 3: Not elevating customers/clients
✗ お客さんが来ました (Okyaku-san ga kimashita) - "Customer came"
✓ お客様がいらっしゃいました (Okyaku-sama ga irasshaimashita) - "Customer came (respectful)"

MISTAKE 4: Using wrong family terms
✗ 私のお父さん (Watashi no otōsan) - "My father" (too respectful)
✓ 私の父 (Watashi no chichi) - "My father" (humble)

MISTAKE 5: Overusing させていただく
✗ トイレに行かせていただきます (Toire ni ikasete itadakimasu) - "I humbly go to bathroom"
✓ トイレに行ってきます (Toire ni itte kimasu) - "I'll go to bathroom"

KEIGO QUICK REFERENCE CHART:

SITUATION | TO USE | EXAMPLE
---|---|---
Boss/Teacher | Sonkeigo | 先生がいらっしゃいます
Your actions to boss | Kenjōgo | 私が参ります
Customer/Client | Maximum keigo | お客様がご覧になります
Coworker (equal) | です/ます | 田中さんが来ます
Service to customer | Humble + Respect | お持ちいたしました
Your family (to others) | Humble terms | 私の父
Their family | Respect terms | お父さん
Email opening (client) | Set phrase | お世話になっております
Apologizing (serious) | Maximum humble | 誠に申し訳ございません
Requesting (formal) | ていただけますか | お待ちいただけますか

PRACTICAL TIPS FOR REAL-WORLD USAGE:

TIP 1: HAVE SET PHRASES READY
Memorize complete phrases for common situations:
- お時間よろしいでしょうか (Asking for time)
- 少々お待ちください (Asking to wait)
- 申し訳ございません (Apologizing)
- かしこまりました (Acknowledging)

TIP 2: WHEN IN DOUBT, ADD お/ご
お名前 (onamae) - name
ご住所 (gojūsho) - address
お電話 (odenwa) - telephone
Makes things more polite instantly!

TIP 3: USE です/ます AS DEFAULT
If you're unsure which keigo form to use, です/ます is always safe. It's better to be consistently polite than to mix casual and keigo awkwardly.

TIP 4: LISTEN AND COPY
Pay attention to how service staff speak to customers - they use perfect keigo. Copy their patterns!

TIP 5: START FORMAL, ADJUST DOWN
Begin with formal language. If the other person uses casual speech, you can gradually match their level. Never start casual and try to go formal later!

TIP 6: PRACTICE WITH SERVICE STAFF
Service interactions are perfect for practicing keigo:
- They expect polite language
- It's low-stakes (you'll probably never see them again)
- They use keigo back, so you can learn
- Common situations you can prepare for

TIP 7: DON'T APOLOGIZE EXCESSIVELY FOR MISTAKES
If you mess up keigo, a simple すみません is enough. Japanese people understand it's difficult and appreciate your effort!

TIP 8: BUSINESS EMAILS = MAXIMUM FORMALITY
Always use full keigo in business emails:
- Opening: お世話になっております
- Body: Kenjōgo for your actions, Sonkeigo for theirs
- Closing: よろしくお願いいたします

TIP 9: PHONE = MORE FORMAL
Phone conversations tend to be more formal than face-to-face because you can't see the person or read visual cues.

TIP 10: CONTEXT SHIFTS INSTANTLY
Be ready to shift levels based on who enters the room:
- Chatting casually with coworker
- Boss walks in → shift to formal immediately
- This is normal and expected!

FINAL KEIGO WISDOM:

Keigo mastery is a journey, not a destination. Even native Japanese speakers:
- Study keigo formally in school
- Practice business keigo before entering workforce
- Continue refining their keigo throughout their careers
- Sometimes make mistakes!

As a learner:
✓ Focus on です/ます first (your safety net)
✓ Gradually add common keigo verbs
✓ Understand the concepts (respect vs. humble)
✓ Practice in real situations
✓ Learn from mistakes
✓ Be patient with yourself

The effort you put into learning keigo shows:
- Respect for Japanese culture
- Willingness to integrate
- Social awareness
- Serious commitment to learning Japanese

Japanese people will notice and appreciate your efforts, even if your keigo isn't perfect. Keep practicing, stay observant, and gradually you'll develop natural keigo instincts!

Remember: Keigo isn't just about grammar - it's about showing respect, maintaining harmony, and navigating social relationships. Master it, and you'll master a crucial aspect of Japanese culture itself!''',
          vocabulary: [
            'しょうち (shōchi) - acknowledgment, understanding',
            'かしこまる (kashikomaru) - to acknowledge humbly, comply',
            'もうしつたえる (mōshitsutaeru) - to convey a message (humble)',
            'おそれいる (osore-iru) - to be sorry, feel obliged',
            'ちょうだいする (chōdai suru) - to receive (humble)',
            'うけたまわる (uketamawaru) - to hear, receive orders (humble)',
            'おうかがいする (oukagai suru) - to visit, ask (humble)',
            'はいけんする (haiken suru) - to see, look at (humble)',
          ],
          examples: [
            ExampleItem(
                japanese: 'お時間よろしいでしょうか',
                romaji: 'Ojikan yoroshii deshō ka',
                english: 'Would you have time? (polite business question)'),
            ExampleItem(
                japanese: '少々お待ちください',
                romaji: 'Shōshō omachi kudasai',
                english: 'Please wait a moment (service language)'),
            ExampleItem(
                japanese: 'ご確認いただけますでしょうか',
                romaji: 'Gokakunin itadakemasu deshō ka',
                english: 'Could you please confirm? (very polite request)'),
            ExampleItem(
                japanese: 'お世話になっております',
                romaji: 'Osewa ni natte orimasu',
                english:
                    'Thank you for your continued support (business greeting)'),
            ExampleItem(
                japanese: '承知いたしました',
                romaji: 'Shōchi itashimashita',
                english: 'I understand (very formal acknowledgment)'),
          ],
          practice: [
            PracticeItem(
              question: 'How should you answer the phone at a company?',
              options: ['もしもし', 'はい、ABC社です', 'はい、ABC社でございます', 'ABC社の田中です'],
              correctAnswer: 2,
              explanation:
                  'はい、ABC社でございます is the proper business phone greeting. でございます is the polite form of です, appropriate for representing your company. もしもし is for personal calls only.',
            ),
            PracticeItem(
              question:
                  'What should staff say when a customer enters a restaurant?',
              options: ['こんにちは', 'ようこそ', 'いらっしゃいませ', 'お入りください'],
              correctAnswer: 2,
              explanation:
                  'いらっしゃいませ (irasshaimase) is the standard welcoming phrase used by service staff. It\'s a set phrase that requires no response from the customer. This is used in all service contexts - restaurants, shops, hotels, etc.',
            ),
            PracticeItem(
              question:
                  'How do you formally acknowledge a superior\'s instruction?',
              options: ['オッケー', 'わかった', '承知いたしました', 'はいはい'],
              correctAnswer: 2,
              explanation:
                  '承知いたしました (shōchi itashimashita) is the most formal way to acknowledge understanding. いたす is the kenjōgo form of する. This is essential in business contexts. わかった and はいはい are too casual for superiors.',
            ),
          ],
        ),
      ],
    );
  }

// TOPIC 12: SHOPPING - Complete Enhancement
// Replace the existing _getShoppingTopic() with this  version

  static TopicContent _getShoppingTopic() {
    return TopicContent(
      id: 'shopping',
      title: 'Shopping',
      description: 'Master shopping conversations and commerce in Japan',
      color: Colors.cyan,
      icon: Icons.shopping_cart,
      sections: [
        ContentSection(
          id: 'shopping_culture',
          title: 'Japanese Shopping Culture - Understanding the Experience',
          content:
              '''Shopping in Japan is a unique cultural experience that goes far beyond simple transactions. The phrase "お客様は神様です" (okyaku-sama wa kamisama desu - "the customer is god") exemplifies the extraordinary level of service you'll encounter.

THE JAPANESE RETAIL PHILOSOPHY:

Japanese shops prioritize customer experience through:
✓ Impeccable service (omotenashi - おもてなし)
✓ Meticulous product presentation
✓ Respectful staff interactions
✓ Attention to smallest details
✓ After-sales care and follow-up

TYPES OF SHOPPING VENUES:

1. DEPARTMENT STORES (デパート - depāto):
Large multi-floor stores like Takashimaya, Mitsukoshi, and Isetan offer:
- High-quality products with premium service
- Food basements (depachika - デパ地下) with amazing prepared foods
- Tax-free shopping for tourists
- Extensive gift wrapping services (free!)
- Spotless facilities and helpful staff

2. CONVENIENCE STORES (コンビニ - konbini):
24/7 stores like 7-Eleven, Lawson, and FamilyMart provide:
- Hot and cold food, drinks, snacks
- Bill payment services
- ATM machines
- Print/copy services
- Ticket purchases for events
- Emergency items

3. 100 YEN SHOPS (百円ショップ):
Everything costs ¥100 (plus tax):
- Daiso, Seria, Can★Do chains
- Incredible variety of quality items
- Perfect for daily necessities
- Great for souvenirs on a budget

4. SUPERMARKETS (スーパー - sūpā):
Daily groceries and household items:
- Fresh produce, meat, fish
- Bento boxes and ready-made meals
- Discount times (usually after 7-8 PM)
- Self-checkout increasingly common

5. SPECIALTY SHOPS (専門店 - senmon-ten):
Focus on specific product categories:
- Electronics (Yodobashi Camera, Bic Camera)
- Books (Kinokuniya, Tsutaya)
- Stationery (Loft, Tokyu Hands)
- Fashion boutiques

SHOPPING ETIQUETTE - CRITICAL RULES:

1. DON'T TOUCH PRODUCTS CARELESSLY:
Unlike Western stores, Japanese shops expect you to:
- Ask permission before touching expensive items
- Handle products with both hands
- Return items to exact original position
- Don't unwrap or open packages

2. QUEUING CULTURE:
- Always form orderly lines
- Wait patiently without rushing
- Don't skip or push ahead
- Respect personal space (arms-length distance)

3. PAYMENT PROCEDURES:
- Place money in the tray provided (not directly in hand)
- Wait for change to be counted and presented
- Receive change with both hands
- Say "arigatō gozaimasu" after transaction

4. BAG ETIQUETTE:
- Staff will ask "fukuro wa irimasu ka?" (need a bag?)
- Many stores charge for bags now (eco-friendly law)
- Bring your own eco-bag (エコバッグ)
- Staff may wrap items beautifully (especially gifts)

5. SOUND LEVEL:
- Keep voice down in shops
- Don't talk on phone while shopping
- Be considerate of other shoppers
- Children should be supervised quietly

THE STAFF GREETING RITUAL:

When you enter ANY shop in Japan, you'll hear:
"いらっしゃいませ！" (Irasshaimase!)

THIS IS IMPORTANT:
✗ Don't respond or say anything back
✓ A slight nod or smile is acceptable
✓ It's a welcoming statement, not a question
✓ Staff may say it multiple times - it's normal
✓ Multiple staff might say it - acknowledge none

This greeting shows the shop values your presence!

TAX AND PRICING SYSTEM:

CONSUMPTION TAX (消費税 - shōhizei):
- Currently 10% for most items
- 8% for food and beverages (reduced rate)
- Tax-inclusive prices show 税込 (zeikomi)
- Tax-exclusive prices show 税抜 (zeinuki)

TAX-FREE SHOPPING (免税 - menzei):
For tourists spending ¥5,000+ at participating stores:
✓ Bring your passport
✓ Look for "Tax-Free" signs
✓ Get tax refund immediately at checkout
✓ Items must leave Japan unopened
✓ Special tax-free counters in major stores

READING PRICE TAGS:

Japanese price displays:
¥1,980 → 1,980円
セール → Sale (sēru)
50%OFF → Half price
2個で500円 → 2 for ¥500
本日限り → Today only
特価 → Special price
お買い得 → Great deal

SEASONAL SHOPPING EVENTS:

1. NEW YEAR SALES (初売り - hatsu-uri):
January 2-3, major discounts, fukubukuro (lucky bags)

2. MID-YEAR SALES (夏のセール - natsu no sēru):
July, summer clearance

3. YEAR-END SALES (歳末セール - saimatsu sēru):
December, preparing for New Year

4. GOLDEN WEEK SALES:
Late April/Early May, spring discounts

FUKUBUKURO (福袋) - LUCKY BAGS:

New Year tradition:
- Sealed bags with mystery contents
- Usually worth 2-3× the price paid
- Available at most major stores
- People line up overnight for popular ones
- Various price points (¥1,000 to ¥10,000+)
- Can't return - it's part of the fun!

GIFT CULTURE AND WRAPPING:

Japanese gift-giving (贈り物 - okurimono) is an art:

OCCASIONS REQUIRING GIFTS:
- Visiting someone's home (手土産 - temiyage)
- Summer gifts (お中元 - o-chūgen)
- Year-end gifts (お歳暮 - o-seibo)
- Wedding gifts
- Return from travel (お土産 - omiyage)

WRAPPING SERVICES:
✓ Most department stores wrap free
✓ Beautiful, elaborate wrapping
✓ Different styles for different occasions
✓ Gift bags available
✓ Noshi (decorative paper) for formal gifts

CHOOSING APPROPRIATE GIFTS:
✓ Regional specialties (food)
✓ Beautifully packaged sweets
✓ Sets (even numbers, avoid 4 and 9)
✓ Quality over quantity
✓ Consider recipient's taste

GIFT PRESENTATION:
- Give and receive with both hands
- Slight bow when presenting
- Say "つまらないものですが" (tsumaranai mono desu ga - "it's nothing special")
- Self-deprecating phrases are polite
- Recipient may refuse once (accept insistence)

PAYMENT METHODS IN JAPAN:

1. CASH (現金 - genkin):
Still KING in Japan!
- Many small shops are cash-only
- Always carry cash
- ATMs may not accept foreign cards
- Combini ATMs often work for foreign cards
- Clean, unwrinkled bills preferred

2. IC CARDS (ICカード):
Rechargeable cards like Suica, PASMO:
- Use for trains AND shopping
- Tap at cashier
- Widely accepted at chains
- Can be charged at stations and konbini

3. CREDIT CARDS (クレジットカード):
Acceptance increasing but not universal:
- Major stores accept Visa, Mastercard
- Small shops may not accept
- Always ask first: "カードは使えますか？"
- Debit cards less common

4. MOBILE PAYMENT (モバイル決済):
PayPay, LINE Pay, Rakuten Pay:
- QR code scanning
- Popular among younger Japanese
- Some tourist-friendly options
- Not yet universal

5. DIGITAL MONEY (電子マネー):
Prepaid electronic money:
- Suica, PASMO, nanaco, WAON
- Contactless payment
- Reload at machines or counters

RECEIPT CULTURE:

Japanese receipts (レシート - reshīto) are detailed:
- Keep all receipts (some places require for returns)
- Receipts often have coupons on back
- Point card stamps may be on receipt
- Store staff will ask: "レシートはご入用ですか？" (need receipt?)

POINT CARDS AND LOYALTY PROGRAMS:

ポイントカード (pointo kādo) are everywhere:
- Earn points with purchases
- Redeem for discounts or products
- Many apps now (less plastic cards)
- Ask: "ポイントカードはお持ちですか？" (do you have point card?)
- Tourists can usually sign up

MAJOR PROGRAMS:
- T-Point (Tsutaya, FamilyMart)
- Rakuten Points
- Ponta (Lawson)
- d-Points (Docomo)
- MUJI Passport

RETURN AND EXCHANGE POLICY:

IMPORTANT: Japan has STRICT return policies!

GENERAL RULES:
✓ Keep receipt - ESSENTIAL
✓ Return within 7-14 days (varies by store)
✓ Item must be unused, with tags
✓ Original packaging required
✓ Some stores don't accept returns at all

PHRASES FOR RETURNS:
"これを返品したいのですが" (kore wo henpin shitai no desu ga)
"I'd like to return this"

"交換できますか" (kōkan dekimasu ka)
"Can I exchange this?"

DEFECTIVE ITEMS:
- Usually exchangeable if defective
- Must show receipt
- Timing matters (report immediately)

BARGAINING CULTURE:

In general: NO BARGAINING in Japan!

FIXED PRICES ARE THE NORM:
✗ Don't haggle in regular shops
✗ Asking for discounts is considered rude
✗ Prices are carefully set and fair

EXCEPTIONS:
✓ Some electronics stores (Akihabara)
✓ Flea markets and outdoor markets
✓ Antique shops (sometimes)
✓ Always polite, never aggressive

AKIHABARA EXCEPTION:
- Compare prices between stores
- Politely ask: "もう少し安くなりませんか？" (can it be a bit cheaper?)
- More likely for expensive electronics
- Cash payment may get discount

SEASONAL PRODUCE AND FOOD SHOPPING:

Japanese supermarkets organize by season:

SPRING (春 - haru):
- Strawberries (いちご)
- Bamboo shoots (たけのこ)
- Cherry blossoms (食用 - edible ones)
- New vegetables

SUMMER (夏 - natsu):
- Watermelon (すいか)
- Peaches (もも)
- Edamame
- Cucumbers, tomatoes

FALL (秋 - aki):
- Persimmons (柿)
- Sweet potatoes (さつまいも)
- Mushrooms (きのこ)
- Chestnuts (栗)

WINTER (冬 - fuyu):
- Mandarins (みかん)
- Daikon radish
- Nabe ingredients
- Root vegetables

EVENING DISCOUNTS:
- After 7-8 PM, stickers appear
- 20-50% off prepared foods
- Great for budget travelers
- Fresh food discounted before closing

UNDERSTANDING FOOD LABELS:

賞味期限 (shōmi kigen) - Best before date
消費期限 (shōhi kigen) - Use by date (stricter)
原材料 (genzairyō) - Ingredients
保存方法 (hozon hōhō) - Storage method
国産 (kokusan) - Domestic (Japan-made)
輸入 (yunyu) - Imported

ALLERGIES:
卵 (tamago) - Egg
乳 (nyū) - Dairy
小麦 (komugi) - Wheat
そば - Buckwheat
落花生 (rakkasei) - Peanuts
えび - Shrimp
かに - Crab

SHOPPING VOCABULARY IMMERSION:

This section has given you deep cultural context. The following sections will provide the practical language skills to navigate any shopping situation in Japan with confidence!''',
          vocabulary: [
            'かいもの (kaimono) - shopping',
            'みせ (mise) - store/shop',
            'てんいん (ten\'in) - store clerk/staff',
            'おきゃくさま (okyaku-sama) - honored customer',
            'ねだん (nedan) - price',
            'デパート (depāto) - department store',
            'コンビニ (konbini) - convenience store',
            'スーパー (sūpā) - supermarket',
            'レジ (reji) - cash register',
            'ふくろ (fukuro) - bag',
            'レシート (reshīto) - receipt',
            'おつり (otsuri) - change (money back)',
          ],
          examples: [
            ExampleItem(
                japanese: 'いらっしゃいませ',
                romaji: 'Irasshaimase',
                english: 'Welcome! (no response needed)'),
            ExampleItem(
                japanese: 'ふくろはいりますか',
                romaji: 'Fukuro wa irimasu ka',
                english: 'Do you need a bag?'),
            ExampleItem(
                japanese: 'レシートはご入用ですか',
                romaji: 'Reshīto wa go-iriyō desu ka',
                english: 'Do you need a receipt?'),
            ExampleItem(
                japanese: 'ポイントカードはお持ちですか',
                romaji: 'Pointo kādo wa omochi desu ka',
                english: 'Do you have a point card?'),
            ExampleItem(
                japanese: 'お客様は神様です',
                romaji: 'Okyaku-sama wa kamisama desu',
                english: 'The customer is god (service philosophy)'),
          ],
          practice: [
            PracticeItem(
              question:
                  'What should you do when entering a shop and staff say "いらっしゃいませ"?',
              options: [
                'Say "こんにちは" back',
                'Say "いらっしゃいませ" back',
                'Nothing - just nod or smile',
                'Say "ありがとうございます"'
              ],
              correctAnswer: 2,
              explanation:
                  'いらっしゃいませ is a welcoming statement, not a greeting that requires a response. A slight nod or smile is appropriate, but saying anything back is unnecessary and marks you as unfamiliar with Japanese customs. The staff doesn\'t expect a reply - they\'re showing respect for your presence.',
            ),
            PracticeItem(
              question: 'What does "福袋" (fukubukuro) mean?',
              options: [
                'Shopping bag',
                'Lucky bag with mystery contents',
                'Gift wrapping service',
                'Discount coupon'
              ],
              correctAnswer: 1,
              explanation:
                  '福袋 (fukubukuro) literally means "lucky bag." It\'s a Japanese New Year tradition where stores sell sealed bags or boxes containing random merchandise, usually worth more than the purchase price. It\'s a fun gamble - you don\'t know what\'s inside! People line up overnight for popular fukubukuro.',
            ),
            PracticeItem(
              question:
                  'In Japanese stores, how should you hand money to the cashier?',
              options: [
                'Place it in the tray provided',
                'Hand it directly to their hand',
                'Throw it on the counter',
                'Leave it on the counter'
              ],
              correctAnswer: 0,
              explanation:
                  'Always place money in the small tray (cashier tray) provided at the register. Handing money directly is considered less polite. The cashier will then take it from the tray, count your change, and place it back in the tray for you to take with both hands. This maintains proper distance and respect.',
            ),
          ],
        ),
        ContentSection(
          id: 'basic_shopping_phrases',
          title: 'Essential Shopping Conversations - From Entry to Exit',
          content:
              '''Mastering shopping conversations requires understanding both customer and staff language. Japanese retail interactions follow predictable patterns - once you know them, shopping becomes easy and enjoyable!

ENTERING THE STORE:

STAFF GREETING (you'll hear this):
"いらっしゃいませ！"
(Irasshaimase!)
"Welcome!"

→ NO RESPONSE NEEDED from you
→ Staff may say this multiple times
→ It's welcoming energy, not a question
→ Smile or slight nod is acceptable

MULTIPLE STAFF may greet you:
"いらっしゃいませ！" (from cashier)
"いらっしゃいませ！" (from floor staff)
"いらっしゃいませ！" (from door greeter)
→ This is NORMAL, not excessive
→ Shows店 hospitality

BROWSING AND LOOKING:

STAFF APPROACH:
"何かお探しですか？"
(Nanika osagashi desu ka?)
"Are you looking for something?"

YOUR RESPONSES:

1. If you need help:
"はい、___を探しています"
(Hai, ___ wo sagashite imasu)
"Yes, I'm looking for ___"

Examples:
"Tシャツを探しています"
(T-shatsu wo sagashite imasu)
"I'm looking for a T-shirt"

"赤いかばんを探しています"
(Akai kaban wo sagashite imasu)
"I'm looking for a red bag"

2. If just browsing:
"いいえ、見ているだけです"
(Iie, mite iru dake desu)
"No, I'm just looking"

OR more casual:
"大丈夫です、ありがとうございます"
(Daijōbu desu, arigatō gozaimasu)
"I'm fine, thank you"

3. Polite browsing phrase:
"ちょっと見せていただいてもいいですか"
(Chotto misete itadaite mo ii desu ka)
"May I take a look for a moment?"

ASKING ABOUT PRODUCTS:

POINTING AND ASKING:
"これは何ですか"
(Kore wa nan desu ka)
"What is this?"

"これはいくらですか"
(Kore wa ikura desu ka)
"How much is this?"

"あれを見せていただけますか"
(Are wo misete itadakemasu ka)
"Could you show me that one?"

SPECIFIC QUESTIONS:

Size:
"サイズはありますか"
(Saizu wa arimasu ka)
"Do you have (other) sizes?"

"Sサイズはありますか"
(S-saizu wa arimasu ka)
"Do you have size S?"

"もっと大きいサイズはありますか"
(Motto ōkii saizu wa arimasu ka)
"Do you have a bigger size?"

"もっと小さいサイズはありますか"
(Motto chiisai saizu wa arimasu ka)
"Do you have a smaller size?"

Color:
"他の色はありますか"
(Hoka no iro wa arimasu ka)
"Do you have other colors?"

"青いのはありますか"
(Aoi no wa arimasu ka)
"Do you have a blue one?"

"これの赤いバージョンはありますか"
(Kore no akai bājon wa arimasu ka)
"Do you have a red version of this?"

Stock:
"在庫はありますか"
(Zaiko wa arimasu ka)
"Do you have it in stock?"

"いつ入荷しますか"
(Itsu nyūka shimasu ka)
"When will you get it in stock?"

TRYING THINGS ON:

CLOTHING:
"試着してもいいですか"
(Shichaku shite mo ii desu ka)
"May I try this on?"

Staff will respond:
"どうぞ、こちらへ"
(Dōzo, kochira e)
"Please, this way"

"何点お持ちしましょうか"
(Nan-ten omochi shimashō ka)
"How many items shall I hold for you?"

After trying:
"これをください" (I'll take this)
"ちょっと考えます" (I'll think about it)
"サイズが合いませんでした" (The size didn't fit)

SHOES:
"履いてみてもいいですか"
(Haite mite mo ii desu ka)
"May I try these on?"

ACCESSORIES:
"つけてみてもいいですか"
(Tsukete mite mo ii desu ka)
"May I try this on?" (for jewelry, watches)

COMPARING PRODUCTS:

"これとあれはどう違いますか"
(Kore to are wa dō chigaimasu ka)
"How are this and that different?"

"どちらがおすすめですか"
(Dochira ga osusume desu ka)
"Which one do you recommend?"

"もっと安いのはありますか"
(Motto yasui no wa arimasu ka)
"Do you have a cheaper one?"

"もっと高品質のはありますか"
(Motto kō-hinshitsu no wa arimasu ka)
"Do you have higher quality ones?"

ASKING FOR RECOMMENDATIONS:

"おすすめは何ですか"
(Osusume wa nan desu ka)
"What do you recommend?"

"人気があるのはどれですか"
(Ninki ga aru no wa dore desu ka)
"Which one is popular?"

"今のシーズンの流行は何ですか"
(Ima no shīzun no ryūkō wa nan desu ka)
"What's trendy this season?"

"一番売れているのは何ですか"
(Ichiban urete iru no wa nan desu ka)
"What's your best seller?"

MAKING THE PURCHASE DECISION:

POSITIVE DECISIONS:

1. Simple purchase:
"これをください"
(Kore wo kudasai)
"I'll take this" (most common)

"これをお願いします"
(Kore wo onegaishimasu)
"This please" (more polite)

"これにします"
(Kore ni shimasu)
"I'll go with this"

2. Multiple items:
"これとあれをください"
(Kore to are wo kudasai)
"I'll take this and that"

"これを二つください"
(Kore wo futatsu kudasai)
"I'll take two of these"

"全部ください"
(Zenbu kudasai)
"I'll take all of them"

3. Gift purchase:
"プレゼント用です"
(Purezento-yō desu)
"It's for a gift"

"ギフト包装をお願いします"
(Gifuto hōsō wo onegaishimasu)
"Please gift-wrap it"

NEGATIVE DECISIONS:

1. Declining politely:
"やめておきます"
(Yamete okimasu)
"I'll pass (for now)"

"また今度にします"
(Mata kondo ni shimasu)
"I'll come back another time"

"ちょっと考えます"
(Chotto kangaemasu)
"I'll think about it a bit"

2. Price concern:
"ちょっと高いですね"
(Chotto takai desu ne)
"It's a bit expensive"

"予算オーバーです"
(Yosan ōbā desu)
"It's over my budget"

3. Not quite right:
"イメージと違いました"
(Imēji to chigaimashita)
"It's different from what I imagined"

"もう少し探してみます"
(Mō sukoshi sagashite mimasu)
"I'll look around a bit more"

AT THE REGISTER (レジ):

STAFF WILL ASK:

1. About bags:
"ふくろはいりますか" / "袋はご入用ですか"
(Fukuro wa irimasu ka / Fukuro wa go-iriyō desu ka)
"Do you need a bag?"

YOUR RESPONSES:
"はい、お願いします" (Yes, please)
"いいえ、大丈夫です" (No, I'm okay)
"エコバッグがあります" (I have an eco-bag)

2. About point cards:
"ポイントカードはお持ちですか"
(Pointo kādo wa omochi desu ka)
"Do you have a point card?"

YOUR RESPONSES:
"はい、お願いします" (Yes, here it is)
"いいえ、持っていません" (No, I don't have one)
"作れますか" (Can I make one?)

3. About receipts:
"レシートはご入用ですか"
(Reshīto wa go-iriyō desu ka)
"Do you need a receipt?"

YOUR RESPONSES:
"はい、お願いします" (Yes, please)
"いいえ、大丈夫です" (No, thank you)

4. Total announcement:
"合計で3,500円になります"
(Gōkei de san-zen go-hyaku en ni narimasu)
"The total comes to ¥3,500"

"消費税込みで5,400円です"
(Shōhizei-komi de go-sen yon-hyaku en desu)
"It's ¥5,400 including tax"

PAYMENT PROCESS:

OFFERING PAYMENT:

Cash:
(Place in tray, don't hand directly)
- No words needed
- Or say: "お願いします" (onegaishimasu)

Card:
"カードでお願いします"
(Kādo de onegaishimasu)
"By card, please"

"クレジットカードは使えますか"
(Kurejitto kādo wa tsukaemasu ka)
"Can I use credit card?"

IC Card (Suica, etc.):
"Suicaで" (Suica de) "With Suica"
Or just tap when staff says:
"どうぞ" (go ahead)

RECEIVING CHANGE:

Staff will say:
"5,000円お預かりします"
(Go-sen en oazukari shimasu)
"I'll take your ¥5,000"

Then:
"1,500円のお返しです"
(Sen go-hyaku en no okaeshi desu)
"Here's ¥1,500 in change"

OR:
"おつりが1,500円です"
(Otsuri ga sen go-hyaku en desu)
"Your change is ¥1,500"

YOU SAY:
"ありがとうございます"
(Arigatō gozaimasu)
"Thank you"

IMPORTANT: Receive change with BOTH HANDS!

LEAVING THE STORE:

STAFF FAREWELL:
"ありがとうございました！"
(Arigatō gozaimashita!)
"Thank you very much!"

"またお越しくださいませ"
(Mata okoshi kudasaimase)
"Please come again"

YOU CAN SAY:
"ありがとうございました"
(Arigatō gozaimashita)
"Thank you"

"失礼します"
(Shitsurei shimasu)
"Excuse me" (as you leave)

Or simply nod and smile!

SPECIAL SITUATIONS:

RETURNS/EXCHANGES:

"これを返品したいのですが"
(Kore wo henpin shitai no desu ga)
"I'd like to return this"

"交換できますか"
(Kōkan dekimasu ka)
"Can I exchange this?"

"レシートがあります"
(Reshīto ga arimasu)
"I have the receipt"

"不良品だったので"
(Furyō-hin datta node)
"Because it was defective"

TAX-FREE SHOPPING:

"免税できますか"
(Menzei dekimasu ka)
"Can I get tax-free?"

"パスポートがあります"
(Pasupōto ga arimasu)
"I have my passport"

"免税カウンターはどこですか"
(Menzei kauntā wa doko desu ka)
"Where is the tax-free counter?"

ASKING FOR HELP:

"すみません"
(Sumimasen)
"Excuse me"

"店員さんを呼んでいただけますか"
(Ten'in-san wo yonde itadakemasu ka)
"Could you call a staff member?"

"英語を話せる方はいますか"
(Eigo wo hanaseru kata wa imasu ka)
"Is there someone who speaks English?"

COMPLIMENTS:

"素敵なお店ですね"
(Suteki na omise desu ne)
"What a lovely shop"

"いい品揃えですね"
(Ii shina-zoroe desu ne)
"You have a good selection"

"サービスが素晴らしいです"
(Sābisu ga subarashii desu)
"The service is wonderful"

CONVERSATION FLOW EXAMPLE:

[You enter]
Staff: "いらっしゃいませ！"
You: [smile/nod]

[Staff approaches]
Staff: "何かお探しですか？"
You: "はい、Tシャツを探しています"

[Staff shows options]
Staff: "こちらはいかがですか"
You: "いいですね。試着してもいいですか"

[After trying]
Staff: "いかがでしたか"
You: "これをください"

[At register]
Staff: "2,500円になります。袋はいりますか"
You: "はい、お願いします"

[Payment]
Staff: "3,000円お預かりします。500円のお返しです"
You: "ありがとうございます"

[Leaving]
Staff: "ありがとうございました！またお越しくださいませ"
You: "ありがとうございました"

Perfect shopping interaction!''',
          vocabulary: [
            'さがす (sagasu) - to look for, search',
            'みせる (miseru) - to show',
            'ためす (tamesu) - to try, test',
            'しちゃく (shichaku) - trying on clothes',
            'おすすめ (osusume) - recommendation',
            'にんき (ninki) - popularity',
            'りゅうこう (ryūkō) - trend, fashion',
            'あずかる (azukaru) - to receive, hold (polite)',
            'おかえし (okaeshi) - change (money returned)',
            'ざいこ (zaiko) - inventory, stock',
            'にゅうか (nyūka) - arrival of goods, restocking',
          ],
          examples: [
            ExampleItem(
                japanese: 'これをください',
                romaji: 'Kore wo kudasai',
                english: 'I\'ll take this (most common purchase phrase)'),
            ExampleItem(
                japanese: '試着してもいいですか',
                romaji: 'Shichaku shite mo ii desu ka',
                english: 'May I try this on?'),
            ExampleItem(
                japanese: 'もっと大きいサイズはありますか',
                romaji: 'Motto ōkii saizu wa arimasu ka',
                english: 'Do you have a bigger size?'),
            ExampleItem(
                japanese: 'ちょっと考えます',
                romaji: 'Chotto kangaemasu',
                english: 'I\'ll think about it (polite way to decline)'),
            ExampleItem(
                japanese: '5,000円お預かりします',
                romaji: 'Go-sen en oazukari shimasu',
                english: 'I\'ll take your 5,000 yen (cashier phrase)'),
          ],
          practice: [
            PracticeItem(
              question:
                  'What\'s the most common way to say "I\'ll take this" in a shop?',
              options: ['これがほしい', 'これをください', 'これを買います', 'これをもらいます'],
              correctAnswer: 1,
              explanation:
                  'これをください (kore wo kudasai) is the standard, polite phrase for purchasing. While これを買います (I will buy this) is grammatically correct, it sounds too direct. これがほしい (I want this) is too casual. これをください is universally appropriate and what you\'ll hear Japanese customers say.',
            ),
            PracticeItem(
              question: 'How should you receive change from the cashier?',
              options: [
                'With your left hand only',
                'With your right hand only',
                'With both hands',
                'Let them place it on the counter'
              ],
              correctAnswer: 2,
              explanation:
                  'Always receive change with both hands cupped together. This shows respect and is proper Japanese etiquette. The cashier will place the bills first, then coins on top, in your hands. Single-handed receipt is considered casual or even rude in formal settings.',
            ),
            PracticeItem(
              question: 'What does "ちょっと考えます" really mean when shopping?',
              options: [
                'I\'ll literally think about it and come back',
                'I need to calculate the price',
                'Polite way to say "no, I don\'t want it"',
                'I want to compare with other stores'
              ],
              correctAnswer: 2,
              explanation:
                  'ちょっと考えます (chotto kangaemasu - "I\'ll think about it a bit") is a polite Japanese way of declining without directly saying "no." While it literally means you\'ll consider it, it\'s understood as a soft refusal. This maintains harmony and doesn\'t put the staff member in an awkward position. You might come back, but there\'s no obligation.',
            ),
          ],
        ),
        ContentSection(
          id: 'money_prices',
          title: 'Money, Prices, and Numbers - Mastering Japanese Currency',
          content:
              '''Understanding Japanese money and price expressions is essential for confident shopping. The yen (円 - en) is the currency, and Japan still heavily relies on cash despite modernization.

JAPANESE CURRENCY - YEN (円):

The yen has NO SUBUNITS (like cents or pence):
✓ Simplest currency system
✓ Smallest unit: ¥1
✓ No decimal points needed
✓ Easy mental math

COINS (硬貨 - kōka):
¥1 - Aluminum (lightest coin in world)
¥5 - Brass with hole (for blind identification)
¥10 - Bronze
¥50 - Silver with hole
¥100 - Silver (most common)
¥500 - Large silver (highest value coin)

BILLS (紙幣 - shihei):
¥1,000 - Hideyo Noguchi (bacteriologist)
¥2,000 - Rare! (Okinawa summit commemorative)
¥5,000 - Ichiyo Higuchi (writer)
¥10,000 - Yukichi Fukuzawa (educator)

NEW BILLS (2024):
New designs being introduced:
¥1,000 - Shibasaburo Kitasato
¥5,000 - Umeko Tsuda
¥10,000 - Eiichi Shibusawa

PRACTICAL TIPS:
✓ ¥10,000 bills widely accepted (unlike \$100 in US)
✓ Coins are heavily used - get a coin purse!
✓ ¥1 and ¥5 coins accumulate quickly
✓ Many vending machines take ¥1,000 bills
✓ Keep bills neat and unwrinkled

READING PRICES IN JAPANESE:

BASIC NUMBER SYSTEM FOR MONEY:

1 - いち (ichi)
2 - に (ni)
3 - さん (san)
4 - よん (yon) - NOT し (shi)
5 - ご (go)
6 - ろく (roku)
7 - なな (nana) - NOT しち (shichi)
8 - はち (hachi)
9 - きゅう (kyū) - NOT く (ku)
10 - じゅう (jū)

PLACE VALUES:

十 (じゅう - jū) = 10
百 (ひゃく - hyaku) = 100
千 (せん - sen) = 1,000
万 (まん - man) = 10,000

CRITICAL: Japanese counts in 10,000s (man), not 1,000s!

PRICE PATTERNS:

¥100 = ひゃくえん (hyaku en)
¥200 = にひゃくえん (ni-hyaku en)
¥300 = さんびゃくえん (san-byaku en) - NOTE: びゃく not ひゃく
¥400 = よんひゃくえん (yon-hyaku en)
¥500 = ごひゃくえん (go-hyaku en)
¥600 = ろっぴゃくえん (rop-pyaku en) - NOTE: ろっぴゃく
¥700 = ななひゃくえん (nana-hyaku en)
¥800 = はっぴゃくえん (hap-pyaku en) - NOTE: はっぴゃく
¥900 = きゅうひゃくえん (kyū-hyaku en)

¥1,000 = せんえん (sen en)
¥2,000 = にせんえん (ni-sen en)
¥3,000 = さんぜんえん (san-zen en) - NOTE: ぜん not せん
¥4,000 = よんせんえん (yon-sen en)
¥5,000 = ごせんえん (go-sen en)
¥6,000 = ろくせんえん (roku-sen en)
¥7,000 = ななせんえん (nana-sen en)
¥8,000 = はっせんえん (has-sen en) - NOTE: はっせん
¥9,000 = きゅうせんえん (kyū-sen en)

¥10,000 = いちまんえん (ichi-man en)
¥20,000 = にまんえん (ni-man en)
¥100,000 = じゅうまんえん (jū-man en)
¥1,000,000 = ひゃくまんえん (hyaku-man en)

SOUND CHANGES (rendaku - 連濁):

Pay attention to these pronunciation shifts:

300 = さんびゃく (not さんひゃく)
600 = ろっぴゃく (not ろくひゃく)
800 = はっぴゃく (not はちひゃく)
3,000 = さんぜん (not さんせん)
8,000 = はっせん (not はちせん)

These changes make pronunciation flow naturally!

COMPLEX PRICE EXAMPLES:

¥1,234 = せんにひゃくさんじゅうよんえん
sen ni-hyaku san-jū yon en

Break it down:
せん (1,000) + に (2) + ひゃく (100) + さん (3) + じゅう (10) + よん (4) + えん

¥5,678 = ごせんろっぴゃくななじゅうはちえん
go-sen rop-pyaku nana-jū hachi en

¥12,500 = いちまんにせんごひゃくえん
ichi-man ni-sen go-hyaku en

¥98,000 = きゅうまんはっせんえん
kyū-man has-sen en

THE 10,000 (万) SYSTEM:

This is where it gets interesting!

English: Ten thousand = 10,000
Japanese: 一万 (ichi-man) = 10,000

English: One hundred thousand = 100,000
Japanese: 十万 (jū-man) = "ten ten-thousands"

English: One million = 1,000,000
Japanese: 百万 (hyaku-man) = "hundred ten-thousands"

EXAMPLE:
¥250,000 in English: "two hundred fifty thousand yen"
¥250,000 in Japanese: にじゅうごまんえん (nijū go-man en)
= "twenty-five ten-thousands yen"

You count: 25 × 10,000 = 250,000

PRACTICE CONVERTING:
¥30,000 = さんまん (san-man) = 3 × 10,000
¥450,000 = よんじゅうごまん (yon-jū go-man) = 45 × 10,000
¥2,000,000 = にひゃくまん (ni-hyaku-man) = 200 × 10,000

ASKING ABOUT PRICES:

BASIC QUESTION:
"いくらですか"
(Ikura desu ka)
"How much is it?"

MORE SPECIFIC:
"これはいくらですか"
(Kore wa ikura desu ka)
"How much is this?"

"それはいくらですか"
(Sore wa ikura desu ka)
"How much is that?"

"全部でいくらですか"
(Zenbu de ikura desu ka)
"How much is it all together?"

"合計いくらですか"
(Gōkei ikura desu ka)
"What's the total?"

POLITE FORMS:
"お値段はいくらでしょうか"
(Onedan wa ikura deshō ka)
"What might the price be?" (very polite)

"おいくらですか"
(Oikura desu ka)
"How much?" (adding お for politeness)

HEARING PRICES:

Staff will say:
"___円です" (___en desu)
"It's ___ yen"

"___円になります" (___en ni narimasu)
"It comes to ___ yen"

"合計で___円です" (Gōkei de ___en desu)
"The total is ___ yen"

"税込みで___円です" (Zeikomi de ___en desu)
"It's ___ yen including tax"

UNDERSTANDING DISCOUNTS:

PERCENTAGE OFF:
10%OFF = じゅっパーセントオフ (jup-pāsento ofu)
20%OFF = にじゅっパーセントオフ (ni-jup-pāsento ofu)
50%OFF = ごじゅっパーセントオフ (go-jup-pāsento ofu)
半額 (hangaku) = half price

FIXED DISCOUNT:
"500円引き" (go-hyaku en biki)
"¥500 off"

"1000円オフ" (sen en ofu)
"¥1,000 off"

SET PRICES:
"2個で500円" (ni-ko de go-hyaku en)
"2 for ¥500"

"3つで1000円" (mittsu de sen en)
"3 for ¥1,000"

SALE SIGNS:
セール (sēru) - Sale
バーゲン (bāgen) - Bargain
特価 (tokka) - Special price
今だけ (ima dake) - Now only
期間限定 (kikan gentei) - Limited time
在庫一掃 (zaiko issō) - Clearance
本日限り (honjitsu kagiri) - Today only
閉店セール (heiten sēru) - Closing sale

NEGOTIATING PRICES:

GENERAL RULE: NO BARGAINING in most shops!

HOWEVER, in certain contexts:

ELECTRONICS (Akihabara):
"もう少し安くなりませんか"
(Mō sukoshi yasuku narimasen ka)
"Could it be a little cheaper?"

"現金払いで安くなりますか"
(Genkin-barai de yasuku narimasu ka)
"Will it be cheaper if I pay cash?"

"まとめて買ったら割引できますか"
(Matomete kattara waribiki dekimasu ka)
"Can I get a discount if I buy multiple items?"

FLEA MARKETS:
"これ、いくらまで下げられますか"
(Kore, ikura made sageraremasu ka)
"How low can you go on this?"

ALWAYS BE POLITE:
✓ Use です/ます forms
✓ Smile and be friendly
✓ Accept "no" gracefully
✓ Never be aggressive

PAYMENT PHRASES:

OFFERING PAYMENT:
"お会計お願いします"
(Okaikei onegaishimasu)
"Check, please"

"これで" (Kore de)
"With this" (handing money)

ASKING ABOUT PAYMENT METHODS:
"カードは使えますか"
(Kādo wa tsukaemasu ka)
"Can I use a card?"

"クレジットカードで払えますか"
(Kurejitto kādo de haraemasu ka)
"Can I pay by credit card?"

"Suicaは使えますか"
(Suica wa tsukaemasu ka)
"Can I use Suica?"

"電子マネーは使えますか"
(Denshi manē wa tsukaemasu ka)
"Can I use electronic money?"

"PayPayは使えますか"
(PayPay wa tsukaemasu ka)
"Can I use PayPay?"

SPECIFYING PAYMENT METHOD:
"現金で" (Genkin de) - "Cash"
"カードで" (Kādo de) - "Card"
"Suicaで" (Suica de) - "Suica"
"PayPayで" (PayPay de) - "PayPay"

RECEIVING CHANGE:

STAFF PHRASES:
"___円お預かりします"
(___en oazukari shimasu)
"I'll take your ___ yen"

"___円のお返しです"
(___en no okaeshi desu)
"Here's ___ yen back"

"おつりが___円です"
(Otsuri ga ___en desu)
"Your change is ___ yen"

"ちょうどいただきます"
(Chōdo itadakimasu)
"I'll take exact amount" (when you give exact change)

YOUR RESPONSE:
"ありがとうございます"
(Arigatō gozaimasu)
"Thank you"

Always receive with BOTH HANDS!

BUDGET AND MONEY EXPRESSIONS:

TALKING ABOUT YOUR BUDGET:
"予算は___円です"
(Yosan wa ___en desu)
"My budget is ___ yen"

"___円以内で探しています"
(___en inai de sagashite imasu)
"I'm looking for something within ___ yen"

"もっと安いのはありますか"
(Motto yasui no wa arimasu ka)
"Do you have something cheaper?"

EXPRESSING PRICE OPINIONS:
"高いですね" (Takai desu ne) - "It's expensive"
"安いですね" (Yasui desu ne) - "It's cheap"
"ちょうどいいですね" (Chōdo ii desu ne) - "It's just right"
"お買い得ですね" (Okaidoku desu ne) - "It's a good deal"
"ちょっと高すぎます" (Chotto takasugimasu) - "It's a bit too expensive"
"手頃な値段ですね" (Tegoro na nedan desu ne) - "It's a reasonable price"

COMPARING PRICES:
"どちらが安いですか"
(Dochira ga yasui desu ka)
"Which is cheaper?"

"これとあれはどちらが高いですか"
(Kore to are wa dochira ga takai desu ka)
"Which is more expensive, this or that?"

"同じ値段ですか"
(Onaji nedan desu ka)
"Are they the same price?"

PRICE DIFFERENCES:
"いくら違いますか"
(Ikura chigaimasu ka)
"How much is the difference?"

"500円の差があります"
(Go-hyaku en no sa ga arimasu)
"There's a ¥500 difference"

TAX AND FEES:

CONSUMPTION TAX:
"税込みですか"
(Zeikomi desu ka)
"Is tax included?"

"税抜きですか"
(Zeinuki desu ka)
"Is tax excluded?"

"税込みで___円です"
(Zeikomi de ___en desu)
"It's ___ yen including tax"

"別途消費税がかかります"
(Betsu-to shōhizei ga kakarimasu)
"Consumption tax is charged separately"

SHIPPING/DELIVERY FEES:
"送料はいくらですか"
(Sōryō wa ikura desu ka)
"How much is shipping?"

"配送料込みですか"
(Haisōryō-komi desu ka)
"Is delivery included?"

"送料無料ですか"
(Sōryō muryō desu ka)
"Is shipping free?"

MEMBERSHIP/SERVICE FEES:
"手数料はかかりますか"
(Tesūryō wa kakarimasu ka)
"Is there a service charge?"

"入会費はいくらですか"
(Nyūkaihi wa ikura desu ka)
"How much is the membership fee?"

PRACTICAL SHOPPING MATH:

MENTAL CALCULATIONS:

Quick 10% discount:
¥2,000 × 10% = ¥200 off
¥2,000 - ¥200 = ¥1,800

Quick 50% (half):
¥3,000 ÷ 2 = ¥1,500

Quick 30% off:
¥5,000 × 0.7 = ¥3,500
(or ¥5,000 - ¥1,500 = ¥3,500)

Adding 10% tax:
¥1,000 × 1.1 = ¥1,100

CURRENCY CONVERSION:

Know approximate exchange rate:
Example: ¥150 = \$1 USD

Quick estimation:
¥15,000 ÷ 150 = \$100
¥3,000 ÷ 150 = \$20

(Adjust for current rate!)

UNDERSTANDING VALUE:

CHEAP: under ¥500
MODERATE: ¥500-¥2,000
AVERAGE: ¥2,000-¥5,000
EXPENSIVE: ¥5,000-¥10,000
VERY EXPENSIVE: over ¥10,000

(Context dependent!)

MONEY SAFETY TIPS:

AT ATMs:
✓ Use bank or post office ATMs
✓ Combini ATMs accept foreign cards
✓ Withdrawal limits apply (usually ¥50,000-100,000)
✓ Fees may apply (¥200-300 per transaction)
✓ Not all ATMs work 24/7

CARRYING CASH:
✓ Japan is VERY SAFE for cash
✓ Carry more than you think you need
✓ Separate bills in different places
✓ Use a secure wallet or money belt
✓ Coins accumulate - have coin purse

COUNTERFEIT:
- Extremely rare in Japan
- Bills have security features
- Merchants rarely check bills
- You can trust the currency

Now you can confidently handle any money situation in Japanese shops!''',
          vocabulary: [
            'えん (en) - yen, Japanese currency',
            'おかね (okane) - money',
            'こうか (kōka) - coin',
            'しへい (shihei) - bill, paper money',
            'ねだん (nedan) - price',
            'やすい (yasui) - cheap, inexpensive',
            'たかい (takai) - expensive, high',
            'わりびき (waribiki) - discount',
            'セール (sēru) - sale',
            'ぜいきん (zeikin) - tax',
            'ぜいこみ (zeikomi) - tax included',
            'ぜいぬき (zeinuki) - tax excluded',
            'げんきん (genkin) - cash',
            'おつり (otsuri) - change (money)',
            'よさん (yosan) - budget',
          ],
          examples: [
            ExampleItem(
                japanese: 'いくらですか',
                romaji: 'Ikura desu ka',
                english: 'How much is it?'),
            ExampleItem(
                japanese: '3,500円になります',
                romaji: 'San-zen go-hyaku en ni narimasu',
                english: 'It comes to 3,500 yen'),
            ExampleItem(
                japanese: '5,000円お預かりします',
                romaji: 'Go-sen en oazukari shimasu',
                english:
                    'I\'ll take your 5,000 yen (cashier receiving payment)'),
            ExampleItem(
                japanese: '1,500円のお返しです',
                romaji: 'Sen go-hyaku en no okaeshi desu',
                english: 'Here\'s 1,500 yen in change'),
            ExampleItem(
                japanese: 'もう少し安くなりませんか',
                romaji: 'Mō sukoshi yasuku narimasen ka',
                english: 'Could it be a little cheaper? (polite negotiation)'),
          ],
          practice: [
            PracticeItem(
              question: 'How do you say ¥2,300 in Japanese?',
              options: ['にせんさんびゃくえん', 'にまんさんびゃくえん', 'にせんさんじゅうえん', 'にせんさんぜんえん'],
              correctAnswer: 0,
              explanation:
                  'にせんさんびゃくえん (ni-sen san-byaku en) is correct. Break it down: に (2) + せん (1,000) + さん (3) + びゃく (100) + えん. Note: 300 uses びゃく not ひゃく due to rendaku (sound change). This equals 2,000 + 300 = 2,300.',
            ),
            PracticeItem(
              question: 'What does "ちょうどいただきます" mean from a cashier?',
              options: [
                'Your change is correct',
                'I\'ll take the exact amount (no change needed)',
                'Please wait a moment',
                'Thank you for your purchase'
              ],
              correctAnswer: 1,
              explanation:
                  'ちょうどいただきます (chōdo itadakimasu) means "I\'ll take the exact amount." The cashier says this when you give exact change, confirming there will be no change back. ちょうど means "exactly" and いただく is the humble form of "receive." It\'s a polite acknowledgment that the transaction is exact.',
            ),
            PracticeItem(
              question: 'How much is ¥250,000 in the Japanese counting system?',
              options: [
                'にひゃくごじゅうせんえん (two hundred fifty thousand)',
                'にじゅうごまんえん (twenty-five ten-thousands)',
                'にまんごせんえん (two ten-thousand five thousand)',
                'にひゃくまんごせんえん (two million five thousand)'
              ],
              correctAnswer: 1,
              explanation:
                  'にじゅうごまんえん (nijū go-man en) is correct! Japanese counts in units of 10,000 (万 - man), not 1,000. So 250,000 = 25 × 10,000. This is fundamentally different from English. You say "twenty-five ten-thousands" rather than "two hundred fifty thousand." Understanding this 万 system is crucial for handling large prices in Japan!',
            ),
          ],
        ),
        ContentSection(
          id: 'food_shopping',
          title: 'Food Shopping - Supermarkets, Konbini, and Markets',
          content:
              '''Food shopping in Japan is a delightful experience with incredible variety, freshness, and unique packaging. From high-end depachika to convenient konbini, each venue offers different experiences.

SUPERMARKET LAYOUT (スーパー):

Japanese supermarkets are organized differently from Western ones:

TYPICAL SECTIONS:

1. ENTRANCE AREA:
- Shopping baskets/carts
- Weekly flyers and sale announcements
- Seasonal displays
- Often has flowers or plants

2. PRODUCE SECTION (青果売り場 - seika uriba):
- Vegetables (野菜 - yasai)
- Fruits (果物 - kudamono)
- Pre-cut vegetables
- Salad mixes
- Mushrooms (きのこ - kinoko)

UNIQUE FEATURES:
✓ Individual items often wrapped
✓ Perfect cosmetic appearance
✓ Seasonal focus (旬 - shun)
✓ Premium gift fruits
✓ Some items sold by piece, not weight

3. MEAT SECTION (精肉売り場 - seiniku uriba):
- Beef (牛肉 - gyūniku)
- Pork (豚肉 - butaniku)
- Chicken (鶏肉 - toriniku)
- Pre-sliced for specific dishes
- Marinated meats
- Ground meat

CUTS YOU'LL SEE:
- Thin slices for shabu-shabu
- Yakiniku cuts
- Karaage chicken
- Pork cutlets

4. FISH SECTION (鮮魚売り場 - sen-gyo uriba):
- Fresh fish (生魚 - namazakana)
- Sashimi packs
- Whole fish
- Fish roe
- Shellfish
- Dried fish

JAPANESE SPECIALTY:
✓ Extremely fresh
✓ Whole fish often available
✓ Sashimi-grade clearly marked
✓ Different fish by season
✓ Staff can prepare fish for you

5. DELI/PREPARED FOODS (惣菜 - sōzai):
- Bento boxes
- Fried foods
- Salads
- Side dishes
- Hot foods
- Seasonal specials

MONEY-SAVING TIP:
After 7-8 PM, look for discount stickers (割引シール):
20%引き - 20% off
半額 - Half price
These go on items nearing expiration!

6. DAIRY (乳製品 - nyū-seihin):
- Milk (牛乳 - gyūnyū)
- Yogurt (ヨーグルト - yōguruto)
- Cheese (チーズ - chīzu)
- Butter (バター - batā)
- Eggs (卵 - tamago)

SIZES:
Milk often in 1L packs
Yogurt in small cups or drinks
Cheese selection smaller than West

7. BREAD & BAKERY (パン売り場 - pan uriba):
- Sliced bread (食パン - shokupan)
- Sweet breads
- Rolls
- Specialty breads
- Sometimes fresh-baked

UNIQUE ITEMS:
- Very soft, fluffy white bread
- Curry bread (カレーパン)
- Melon pan (メロンパン)
- Anpan (あんパン - red bean)

8. FROZEN FOODS (冷凍食品 - reitō shokuhin):
- Frozen meals
- Vegetables
- Seafood
- Ice cream
- Dumplings (餃子 - gyōza)
- Rice

CONVENIENCE:
✓ High quality frozen meals
✓ Single-serving sizes
✓ Fried rice, pasta, etc.
✓ Great for quick meals

9. INSTANT/SHELF-STABLE:
- Instant ramen (インスタントラーメン)
- Curry roux
- Miso soup packets
- Canned goods
- Condiments
- Sauces

MUST-TRY ITEMS:
✓ Various instant ramen
✓ Curry blocks (カレールー)
✓ Furikake (ふりかけ - rice seasoning)
✓ Instant miso soup

10. RICE & GRAINS (米・穀物):
- White rice (白米 - hakumai)
- Brown rice (玄米 - genmai)
- Multi-grain rice
- Rice sold by kg (usually 2kg, 5kg, 10kg)
- Noodles (麺 - men)

TYPES OF NOODLES:
- Udon (うどん)
- Soba (そば)
- Ramen (ラーメン)
- Somen (そうめん)
- Pasta (パスタ)

11. BEVERAGES (飲料 - inryō):
- Tea (お茶 - ocha)
- Coffee (コーヒー)
- Soft drinks
- Juice (ジュース)
- Water (水 - mizu)
- Alcohol (お酒 - osake)

TEA VARIETIES:
- Green tea (緑茶 - ryokucha)
- Barley tea (麦茶 - mugicha)
- Oolong tea (ウーロン茶)
- Black tea (紅茶 - kōcha)

12. SNACKS & SWEETS (お菓子 - okashi):
- Chips/crisps
- Cookies/biscuits
- Chocolate
- Candy
- Rice crackers (せんべい)
- Traditional sweets

POPULAR BRANDS:
- Pocky
- Kit Kat (many flavors!)
- Calbee chips
- Meiji chocolate
- Bourbon biscuits

CHECKOUT AREA:
- Self-checkout becoming common
- Plastic bag charges
- Point card scanners
- Receipt printers

FOOD SHOPPING VOCABULARY:

ASKING ABOUT PRODUCTS:

"これは何ですか"
(Kore wa nan desu ka)
"What is this?"

"これはどうやって食べますか"
(Kore wa dō yatte tabemasu ka)
"How do you eat this?"

"これは日本産ですか"
(Kore wa Nihon-san desu ka)
"Is this made in Japan?"

"賞味期限はいつですか"
(Shōmi kigen wa itsu desu ka)
"When is the best-before date?"

"新鮮ですか"
(Shinsen desu ka)
"Is it fresh?"

"おすすめの魚は何ですか"
(Osusume no sakana wa nan desu ka)
"What fish do you recommend?"

ASKING FOR HELP:

"この魚を三枚におろしてください"
(Kono sakana wo sanmai ni oroshite kudasai)
"Please fillet this fish into three pieces"

"薄く切ってください"
(Usuku kitte kudasai)
"Please slice it thinly"

"半分に切ってください"
(Hanbun ni kitte kudasai)
"Please cut it in half"

QUANTITIES:

"一つください"
(Hitotsu kudasai)
"One, please"

"二つください"
(Futatsu kudasai)
"Two, please"

"100グラムください"
(Hyaku guramu kudasai)
"100 grams, please"

"一パックください"
(Ichi-pakku kudasai)
"One pack, please"

"一本ください"
(Ippon kudasai)
"One (long thing), please"

SPECIFIC FOODS:

PRODUCE:
りんご (ringo) - Apple
バナナ (banana) - Banana
みかん (mikan) - Mandarin orange
いちご (ichigo) - Strawberry
トマト (tomato) - Tomato
きゅうり (kyūri) - Cucumber
にんじん (ninjin) - Carrot
たまねぎ (tamanegi) - Onion
じゃがいも (jagaimo) - Potato
キャベツ (kyabetsu) - Cabbage
レタス (retasu) - Lettuce
ほうれんそう (hōrensō) - Spinach
なす (nasu) - Eggplant
ピーマン (pīman) - Bell pepper
だいこん (daikon) - Japanese radish

MEAT:
牛肉 (gyūniku) - Beef
豚肉 (butaniku) - Pork
鶏肉 (toriniku) - Chicken
ひき肉 (hikiniku) - Ground meat
ソーセージ (sōsēji) - Sausage
ハム (hamu) - Ham
ベーコン (bēkon) - Bacon

FISH:
さけ (sake) - Salmon
まぐろ (maguro) - Tuna
さば (saba) - Mackerel
あじ (aji) - Horse mackerel
いわし (iwashi) - Sardine
えび (ebi) - Shrimp
いか (ika) - Squid
たこ (tako) - Octopus
かに (kani) - Crab

DAIRY:
牛乳 (gyūnyū) - Milk
チーズ (chīzu) - Cheese
ヨーグルト (yōguruto) - Yogurt
バター (batā) - Butter
卵 (tamago) - Eggs
生クリーム (nama kurīmu) - Fresh cream

STAPLES:
米 (kome) - Rice
パン (pan) - Bread
麺 (men) - Noodles
しょうゆ (shōyu) - Soy sauce
みそ (miso) - Miso paste
砂糖 (satō) - Sugar
塩 (shio) - Salt

CONVENIENCE STORE SHOPPING (コンビニ):

KONBINI CULTURE:

Japanese convenience stores are AMAZING:
✓ Open 24/7 (mostly)
✓ Clean bathrooms
✓ Hot and cold food
✓ Bill payment services
✓ ATMs
✓ Print/copy services
✓ Ticket purchases
✓ Package pickup/sending

MAJOR CHAINS:
- 7-Eleven (セブンイレブン)
- Lawson (ローソン)
- FamilyMart (ファミリーマート)
- Ministop (ミニストップ)

WHAT TO BUY AT KONBINI:

HOT FOODS:
おでん (oden) - Hot pot items
肉まん (nikuman) - Steamed pork bun
からあげ (karaage) - Fried chicken
フライドポテト (furaido poteto) - French fries
中華まん (chūkaman) - Chinese-style buns

HOW TO ORDER HOT FOOD:
Point and say:
"これをください"
(Kore wo kudasai)
"This, please"

Or specify:
"肉まん一つください"
(Nikuman hitotsu kudasai)
"One pork bun, please"

READY-TO-EAT:
おにぎり (onigiri) - Rice balls
サンドイッチ (sandoicchi) - Sandwiches
弁当 (bentō) - Bento boxes
サラダ (sarada) - Salads
パスタ (pasuta) - Pasta
カップラーメン (kappu rāmen) - Cup noodles

ONIGIRI FLAVORS:
- 鮭 (sake) - Salmon
- ツナマヨ (tsuna mayo) - Tuna mayo
- 梅 (ume) - Pickled plum
- 昆布 (konbu) - Kelp
- おかか (okaka) - Bonito flakes
- 明太子 (mentaiko) - Spicy cod roe

DRINKS:
HOT (温かい - atatakai):
- Coffee (コーヒー)
- Tea (お茶)
- Cocoa (ココア)

COLD (冷たい - tsumetai):
- Water (水)
- Tea (お茶)
- Sports drinks (スポーツドリンク)
- Juice (ジュース)

Look for RED labels = Hot
Look for BLUE labels = Cold

DESSERTS:
アイスクリーム (aisukurīmu) - Ice cream
プリン (purin) - Pudding
ケーキ (kēki) - Cake
シュークリーム (shū kurīmu) - Cream puff
和菓子 (wagashi) - Japanese sweets

KONBINI SERVICES:

MICROWAVE:
"温めますか"
(Atatamemasu ka)
"Shall I heat it up?"

Response:
"はい、お願いします" (Yes, please)
"いいえ、大丈夫です" (No, I'm okay)

If you want separate heating:
"これは温めてください" (Heat this)
"これは温めないでください" (Don't heat this)

CHOPSTICKS/UTENSILS:
"お箸はおつけしますか"
(Ohashi wa otsuke shimasu ka)
"Shall I include chopsticks?"

"スプーンはいりますか"
(Supūn wa irimasu ka)
"Do you need a spoon?"

Always say yes! They're free and useful!

MARKET SHOPPING (市場):

MORNING MARKETS (朝市 - asaichi):
- Very early (5-9 AM usually)
- Freshest produce and fish
- Local specialties
- Direct from farmers/fishermen
- Often outdoors

FAMOUS MARKETS:
- Tsukiji Outer Market (Tokyo)
- Kuromon Market (Osaka)
- Nishiki Market (Kyoto)
- Hakodate Morning Market
- Local farmers' markets

MARKET ETIQUETTE:

1. LOOK WITH YOUR EYES:
Don't touch produce unless you intend to buy
Ask permission first

2. GREET VENDORS:
"おはようございます"
(Ohayō gozaimasu)
"Good morning"

3. ASK BEFORE PHOTOS:
"写真を撮ってもいいですか"
(Shashin wo totte mo ii desu ka)
"May I take a photo?"

4. BARGAINING:
More acceptable at markets than shops
Still be polite and reasonable
Cash preferred

5. SAMPLING:
Wait to be offered
Don't take multiple samples
Say thank you

MARKET PHRASES:

"これは今日獲れましたか"
(Kore wa kyō toremashita ka)
"Was this caught today?"

"どこ産ですか"
(Doko-san desu ka)
"Where is it from?"

"旬のものは何ですか"
(Shun no mono wa nan desu ka)
"What's in season?"

"試食できますか"
(Shishoku dekimasu ka)
"Can I taste it?"

"まとめて買ったら安くなりますか"
(Matomete kattara yasuku narimasu ka)
"Will it be cheaper if I buy multiple?"

DEPACHIKA (デパ地下):

DEPARTMENT STORE BASEMENTS:

These are FOOD PARADISE:
✓ High-end prepared foods
✓ Beautiful presentation
✓ Gourmet ingredients
✓ Bakeries and sweets
✓ Tea and coffee
✓ Regional specialties

WHAT TO EXPECT:
- Premium pricing
- Exquisite packaging
- Perfect for gifts
- Free samples often available
- Impeccable service
- Seasonal specialties

FAMOUS DEPACHIKA:
- Takashimaya (高島屋)
- Isetan (伊勢丹)
- Mitsukoshi (三越)
- Daimaru (大丸)

WHAT TO BUY:
- Beautifully packaged sweets
- Seasonal fruits (gifts)
- Prepared bento
- Imported foods
- Specialty teas
- Artisan breads
- Gourmet ingredients

GIFT SHOPPING:
"贈り物用です"
(Okurimono-yō desu)
"It's for a gift"

"包装をお願いします"
(Hōsō wo onegaishimasu)
"Please wrap it"

"のしをつけてください"
(Noshi wo tsukete kudasai)
"Please add noshi (decorative paper)"

READING FOOD LABELS:

ESSENTIAL INFORMATION:

名称 (meishō) - Product name
原材料 (genzairyō) - Ingredients
内容量 (naiyōryō) - Net weight/volume
賞味期限 (shōmi kigen) - Best before date
消費期限 (shōhi kigen) - Use by date
保存方法 (hozon hōhō) - Storage method
製造者 (seizōsha) - Manufacturer

ORIGIN:
国産 (kokusan) - Domestic (Japanese)
輸入 (yunyū) - Imported
○○県産 (○○ken-san) - From ○○ Prefecture

ALLERGEN INFORMATION:
アレルギー物質 (arerugī busshitsu) - Allergens

COMMON ALLERGENS:
卵 (tamago) - Egg
乳 (nyū) - Dairy
小麦 (komugi) - Wheat
そば (soba) - Buckwheat
落花生 (rakkasei) - Peanuts
えび (ebi) - Shrimp
かに (kani) - Crab

DIETARY INDICATORS:
ベジタリアン (bejitarian) - Vegetarian
ビーガン (bīgan) - Vegan
ハラール (harāru) - Halal
オーガニック (ōganikku) - Organic
無添加 (mutenka) - No additives
低カロリー (tei karorī) - Low calorie
砂糖不使用 (satō fu-shiyō) - No sugar added

COOKING INSTRUCTIONS:

電子レンジ (denshi renji) - Microwave
500W - 2分 (2 minutes at 500W)
湯煎 (yusen) - Hot water bath
常温保存 (jōon hozon) - Store at room temperature
冷蔵保存 (reizō hozon) - Refrigerate
冷凍保存 (reitō hozon) - Freeze
開封後要冷蔵 (kaifū-go yō-reizō) - Refrigerate after opening

SEASONAL SHOPPING:

SPRING (春 - haru):
- Strawberries (いちご)
- Bamboo shoots (たけのこ)
- Cherry blossoms (食用)
- Spring vegetables
- Sakura-flavored items

SUMMER (夏 - natsu):
- Watermelon (すいか)
- Peaches (もも)
- Edamame (枝豆)
- Eel (うなぎ)
- Cold noodles
- Shaved ice (かき氷)

FALL (秋 - aki):
- Persimmons (柿)
- Chestnuts (栗)
- Sweet potatoes (さつまいも)
- Mushrooms (きのこ)
- Pacific saury (さんま)
- Grapes (ぶどう)

WINTER (冬 - fuyu):
- Mandarins (みかん)
- Daikon (大根)
- Hot pot ingredients
- Root vegetables
- Yellowtail (ぶり)
- Crab (かに)

SHOPPING TIPS:

SAVING MONEY:
✓ Shop after 7-8 PM for discounts
✓ Compare prices between stores
✓ Use point cards
✓ Check weekly flyers (チラシ)
✓ Buy seasonal items
✓ Konbini more expensive than supermarkets
✓ 100-yen shops for basic items

QUALITY INDICATORS:
✓ 国産 (kokusan) - Made in Japan (premium)
✓ 特選 (tokusen) - Premium select
✓ 無添加 (mutenka) - No additives
✓ 有機 (yūki) - Organic
✓ Limited time items usually quality

AVOIDING MISTAKES:
✓ Check expiration dates
✓ Know what you're buying (ask if unsure)
✓ Understand cooking requirements
✓ Be aware of portion sizes
✓ Some items need refrigeration
✓ Read allergen info carefully

ETIQUETTE REMINDERS:
✓ Don't open packages in store
✓ Return items to original spot
✓ Queue patiently at registers
✓ Bring eco-bags
✓ Keep voice down
✓ Don't block aisles

You're now equipped to navigate any food shopping situation in Japan!''',
          vocabulary: [
            'スーパー (sūpā) - supermarket',
            'コンビニ (konbini) - convenience store',
            'しじょう (shijō) - market',
            'やさい (yasai) - vegetables',
            'くだもの (kudamono) - fruit',
            'にく (niku) - meat',
            'さかな (sakana) - fish',
            'デパちか (depachika) - department store basement',
            'しんせん (shinsen) - fresh',
            'しょうみきげん (shōmi kigen) - best before date',
            'しゅん (shun) - in season, seasonal',
            'わりびき (waribiki) - discount',
            'おべんとう (obentō) - boxed lunch',
            'おにぎり (onigiri) - rice ball',
            'あたためる (atatameru) - to heat up, warm',
          ],
          examples: [
            ExampleItem(
                japanese: '温めますか',
                romaji: 'Atatamemasu ka',
                english: 'Shall I heat it up? (konbini staff question)'),
            ExampleItem(
                japanese: 'この魚を三枚におろしてください',
                romaji: 'Kono sakana wo sanmai ni oroshite kudasai',
                english: 'Please fillet this fish into three pieces'),
            ExampleItem(
                japanese: '賞味期限はいつですか',
                romaji: 'Shōmi kigen wa itsu desu ka',
                english: 'When is the best-before date?'),
            ExampleItem(
                japanese: '旬のものは何ですか',
                romaji: 'Shun no mono wa nan desu ka',
                english: 'What\'s in season?'),
            ExampleItem(
                japanese: 'お箸はおつけしますか',
                romaji: 'Ohashi wa otsuke shimasu ka',
                english: 'Shall I include chopsticks? (konbini)'),
          ],
          practice: [
            PracticeItem(
              question:
                  'When shopping at a supermarket after 7 PM, what should you look for to save money?',
              options: [
                '特選 (premium select) labels',
                '割引シール (discount stickers)',
                '国産 (domestic) labels',
                'セール (sale) signs at entrance'
              ],
              correctAnswer: 1,
              explanation:
                  '割引シール (waribiki shīru - discount stickers) appear on prepared foods and items nearing expiration after 7-8 PM. You\'ll see 20%引き (20% off) or 半額 (half price) stickers. This is a great way to save money on fresh food that must be sold the same day. It\'s completely normal and the food is still fresh!',
            ),
            PracticeItem(
              question:
                  'At a konbini, the staff asks "温めますか". What are they asking?',
              options: [
                'Do you have a point card?',
                'Do you need a bag?',
                'Shall I heat it up?',
                'Do you need chopsticks?'
              ],
              correctAnswer: 2,
              explanation:
                  '温めますか (atatamemasu ka) means "Shall I heat it up?" This is a standard question at convenience stores when you buy food. Reply with はい、お願いします (yes, please) or いいえ、大丈夫です (no, I\'m okay). They\'ll microwave it for you if you say yes. Some items you might want heated (bento), others you might not (onigiri, sandwiches).',
            ),
            PracticeItem(
              question: 'What does 旬 (shun) mean when shopping for food?',
              options: [
                'Organic',
                'Imported',
                'In season, at its peak',
                'Premium quality'
              ],
              correctAnswer: 2,
              explanation:
                  '旬 (shun) means "in season" or "at its peak." Seasonal foods are highly valued in Japanese cuisine for their flavor, freshness, and connection to nature. When you ask 旬のものは何ですか (What\'s in season?), you\'re asking for the best, freshest items available that month. Seasonal items are usually cheaper, tastier, and more nutritious!',
            ),
          ],
        ),
        ContentSection(
          id: 'advanced_shopping',
          title:
              'Advanced Shopping Skills - Returns, Complaints, and Special Situations',
          content:
              '''Beyond basic shopping, you may encounter situations requiring more complex Japanese: returns, exchanges, complaints, or special requests. These scenarios require specific language and cultural awareness.

RETURNS AND EXCHANGES (返品・交換):

IMPORTANT: Japanese return policies are STRICTER than Western countries!

GENERAL RULES:
✓ MUST have receipt
✓ Must be within 7-14 days (varies by store)
✓ Item must be unused with tags
✓ Original packaging required
✓ Some stores DON'T accept returns
✓ Sale items often non-returnable

INITIATING A RETURN:

Approach staff:
"すみません、これを返品したいのですが"
(Sumimasen, kore wo henpin shitai no desu ga)
"Excuse me, I'd like to return this"

They will ask:
"レシートはお持ちですか"
(Reshīto wa omochi desu ka)
"Do you have the receipt?"

"理由を教えていただけますか"
(Riyū wo oshiete itadakemasu ka)
"Could you tell me the reason?"

VALID REASONS:

DEFECTIVE PRODUCT:
"不良品でした"
(Furyō-hin deshita)
"It was defective"

"壊れていました"
(Kowarete imashita)
"It was broken"

"動きません"
(Ugokimasen)
"It doesn't work"

SIZE/FIT ISSUES:
"サイズが合いませんでした"
(Saizu ga aimasen deshita)
"The size didn't fit"

"大きすぎました"
(Ōkisugimashita)
"It was too big"

"小さすぎました"
(Chiisasugimashita)
"It was too small"

COLOR/APPEARANCE:
"色が思っていたのと違いました"
(Iro ga omotte ita no to chigaimashita)
"The color was different from what I expected"

"イメージと違いました"
(Imēji to chigaimashita)
"It was different from what I imagined"

WRONG ITEM:
"違う商品でした"
(Chigau shōhin deshita)
"It was the wrong product"

"注文したものと違います"
(Chūmon shita mono to chigaimasu)
"It's different from what I ordered"

EXCHANGE OPTIONS:

SAME ITEM, DIFFERENT SIZE:
"サイズ交換はできますか"
(Saizu kōkan wa dekimasu ka)
"Can I exchange for a different size?"

"Lサイズに交換してください"
(L-saizu ni kōkan shite kudasai)
"Please exchange it for size L"

DIFFERENT ITEM:
"違う商品に交換できますか"
(Chigau shōhin ni kōkan dekimasu ka)
"Can I exchange it for a different product?"

REFUND:
"返金してください"
(Henkin shite kudasai)
"Please refund me"

"お金を返してください"
(Okane wo kaeshite kudasai)
"Please return my money"

STORE CREDIT:
"店舗クレジットでもいいですか"
(Tenpo kurejitto de mo ii desu ka)
"Is store credit okay?"

STAFF RESPONSES:

ACCEPTING RETURN:
"承知いたしました"
(Shōchi itashimashita)
"Understood, I'll process it"

"返金いたします"
(Henkin itashimasu)
"I'll refund you"

"交換いたします"
(Kōkan itashimasu)
"I'll exchange it"

DENYING RETURN:
"申し訳ございません、セール品は返品できません"
(Mōshiwake gozaimasen, sēru-hin wa henpin dekimasen)
"I'm sorry, sale items cannot be returned"

"開封済みのため、返品はお受けできません"
(Kaifū-zumi no tame, henpin wa ouke dekimasen)
"Because it's been opened, we cannot accept returns"

"期限を過ぎているため、返品できません"
(Kigen wo sugite iru tame, henpin dekimasen)
"Because it's past the deadline, we cannot accept returns"

PARTIAL SOLUTIONS:
"交換のみ可能です"
(Kōkan nomi kanō desu)
"Only exchange is possible"

"修理はできますが、返金はできません"
(Shūri wa dekimasu ga, henkin wa dekimasen)
"We can repair it, but we cannot refund"

MAKING COMPLAINTS (苦情):

APPROACH WITH RESPECT:

Japanese culture values harmony, so be:
✓ Calm and polite
✓ Clear and factual
✓ Solution-oriented
✓ Patient

NEVER:
✗ Raise your voice
✗ Make personal attacks
✗ Threaten
✗ Be aggressive

STARTING A COMPLAINT:

"すみません、ちょっとお話ししたいことがあるのですが"
(Sumimasen, chotto ohanashi shitai koto ga aru no desu ga)
"Excuse me, there's something I'd like to discuss"

"恐れ入りますが、問題がございます"
(Osore-irimasu ga, mondai ga gozaimasu)
"I'm sorry to trouble you, but there's a problem"

"店長さんはいらっしゃいますか"
(Tenchō-san wa irasshaimasu ka)
"Is the manager available?"

DESCRIBING PROBLEMS:

QUALITY ISSUES:
"この商品に傷があります"
(Kono shōhin ni kizu ga arimasu)
"This product has a scratch"

"汚れています"
(Yogorete imasu)
"It's dirty/stained"

"破れています"
(Yaburete imasu)
"It's torn"

"色が剥げています"
(Iro ga hagete imasu)
"The color is peeling"

SERVICE ISSUES:
"待ち時間が長すぎます"
(Machijikan ga nagasugimasu)
"The wait time is too long"

"説明が不十分でした"
(Setsumei ga fujūbun deshita)
"The explanation was insufficient"

"対応が不親切でした"
(Taiō ga fushinsetsu deshita)
"The service was unkind"

PRICING ISSUES:
"値札と違う値段を請求されました"
(Nefuda to chigau nedan wo seikyū saremashita)
"I was charged a different price from the tag"

"二重に請求されました"
(Nijū ni seikyū saremashita)
"I was charged twice"

"割引が適用されていません"
(Waribiki ga tekiyō sarete imasen)
"The discount wasn't applied"

REQUESTING RESOLUTION:

"どうしていただけますか"
(Dō shite itadakemasu ka)
"What can you do about this?"

"対応をお願いします"
(Taiō wo onegaishimasu)
"I request that you address this"

"責任者の方とお話しさせていただけますか"
(Sekininsha no kata to ohanashi sasete itadakemasu ka)
"May I speak with someone in charge?"

TYPICAL STAFF RESPONSES:

APOLOGIZING:
"大変申し訳ございません"
(Taihen mōshiwake gozaimasen)
"I sincerely apologize"

"ご迷惑をおかけして申し訳ございません"
(Gomeiwaku wo okake shite mōshiwake gozaimasen)
"I apologize for the inconvenience"

INVESTIGATING:
"確認させていただきます"
(Kakunin sasete itadakimasu)
"Let me confirm"

"少々お待ちください"
(Shōshō omachi kudasai)
"Please wait a moment"

OFFERING SOLUTIONS:
"新しい商品と交換いたします"
(Atarashii shōhin to kōkan itashimasu)
"I'll exchange it for a new product"

"全額返金いたします"
(Zengaku henkin itashimasu)
"I'll give you a full refund"

"修理させていただきます"
(Shūri sasete itadakimasu)
"We'll repair it for you"

COMPENSATION:
"お詫びの品をご用意いたします"
(Owabi no shina wo goyōi itashimasu)
"We'll prepare a complimentary item"

"次回ご使用いただける割引券をお渡しします"
(Jikai goshiyō itadakeru waribiki-ken wo owatashishimasu)
"We'll give you a discount coupon for next time"

SPECIAL REQUESTS:

GIFT WRAPPING:
"プレゼント用に包んでいただけますか"
(Purezento-yō ni tsutsunde itadakemasu ka)
"Could you wrap this as a gift?"

"きれいに包装してください"
(Kirei ni hōsō shite kudasai)
"Please wrap it beautifully"

"のしをつけてください"
(Noshi wo tsukete kudasai)
"Please add noshi" (ceremonial paper)

"熨斗の表書きは何にしますか"
(Noshi no omote-gaki wa nani ni shimasu ka)
"What should I write on the noshi?"

Occasions:
"お中元用です" (For summer gift)
"お歳暮用です" (For year-end gift)
"お祝い用です" (For celebration)
"お礼用です" (For thank you)

ALTERATIONS:
"裾上げはできますか"
(Susoage wa dekimasu ka)
"Can you hem it?"

"サイズ直しをお願いします"
(Saizu naoshi wo onegaishimasu)
"Please alter the size"

"いつできますか"
(Itsu dekimasu ka)
"When will it be ready?"

"料金はいくらですか"
(Ryōkin wa ikura desu ka)
"How much does it cost?"

DELIVERY/SHIPPING:
"配送してもらえますか"
(Haisō shite moraemasu ka)
"Can you deliver it?"

"送料はいくらですか"
(Sōryō wa ikura desu ka)
"How much is shipping?"

"いつ届きますか"
(Itsu todokimasu ka)
"When will it arrive?"

"住所はこちらです"
(Jūsho wa kochira desu)
"Here's my address"

"時間指定はできますか"
(Jikan shitei wa dekimasu ka)
"Can I specify a delivery time?"

HOLDING ITEMS:
"取り置きしてもらえますか"
(Torioki shite moraemasu ka)
"Can you hold it for me?"

"いつまで取っておいていただけますか"
(Itsu made totte oite itadakemasu ka)
"Until when can you hold it?"

"明日取りに来ます"
(Ashita tori ni kimasu)
"I'll come pick it up tomorrow"

RESERVATIONS/PRE-ORDERS:
"予約できますか"
(Yoyaku dekimasu ka)
"Can I make a reservation?"

"取り寄せはできますか"
(Toriyose wa dekimasu ka)
"Can you special order it?"

"入荷したら連絡してください"
(Nyūka shitara renraku shite kudasai)
"Please contact me when it arrives"

TAX-FREE SHOPPING (免税):

FOR TOURISTS:

REQUIREMENTS:
✓ Passport required
✓ Minimum purchase ¥5,000
✓ At participating stores
✓ Items must leave Japan
✓ Can't consume/use in Japan

ASKING ABOUT TAX-FREE:
"免税できますか"
(Menzei dekimasu ka)
"Can I get tax-free?"

"パスポートがあります"
(Pasupōto ga arimasu)
"I have my passport"

"免税の手続きをお願いします"
(Menzei no tetsuzuki wo onegaishimasu)
"Please process the tax-free procedure"

"免税カウンターはどこですか"
(Menzei kauntā wa doko desu ka)
"Where is the tax-free counter?"

PROCESS:
1. Shop normally
2. Show passport at checkout or tax-free counter
3. Staff processes paperwork
4. Receive immediate refund
5. Items sealed in special bag
6. Present documents at airport when leaving

UNDERSTANDING:
"消耗品ですか、一般物品ですか"
(Shōmōhin desu ka, ippan buppin desu ka)
"Is it consumables or general goods?"

Consumables: Food, cosmetics, medicine (can't open)
General goods: Clothes, electronics, accessories (can use)

ONLINE SHOPPING (オンラインショッピング):

USEFUL VOCABULARY:

カート (kāto) - Shopping cart
お気に入り (okiniiri) - Favorites/wishlist
レビュー (rebyū) - Review
評価 (hyōka) - Rating
在庫あり (zaiko ari) - In stock
在庫切れ (zaiko-gire) - Out of stock
予約注文 (yoyaku chūmon) - Pre-order
送料無料 (sōryō muryō) - Free shipping
代引き (daibiki) - Cash on delivery
クレジット決済 (kurejitto kessai) - Credit card payment
コンビニ受取 (konbini uketori) - Convenience store pickup

MAJOR PLATFORMS:
- Amazon Japan (Amazon.co.jp)
- Rakuten (楽天市場)
- Yahoo! Shopping
- Mercari (メルカリ) - Used items
- Uniqlo online
- Yodobashi.com

CULTURAL SHOPPING INSIGHTS:

OMIYAGE (お土産) CULTURE:

When traveling, Japanese people buy omiyage (souvenirs) for:
✓ Coworkers
✓ Family
✓ Friends
✓ Neighbors

CHARACTERISTICS:
- Individually wrapped
- Regional specialties
- Easy to distribute
- Not expensive
- Food items popular

WHERE TO BUY:
- Airport shops
- Train stations
- Tourist areas
- Department stores
- Service areas (highway)

SAYING IT:
"お土産を買いたいんですが"
(Omiyage wo kaitai n desu ga)
"I'd like to buy souvenirs"

"職場用のお土産はありますか"
(Shokuba-yō no omiyage wa arimasu ka)
"Do you have souvenirs for the workplace?"

WRAPPING CULTURE:

Japanese wrapping is an art form!

FUROSHIKI (風呂敷):
Traditional cloth wrapping
Reusable and eco-friendly
Various tying methods
Available in shops

DEPARTMENT STORE WRAPPING:
✓ Free service
✓ Incredibly beautiful
✓ Multiple layers
✓ Ribbon and decoration
✓ Specific occasion styles

REQUESTING:
"きれいに包んでください"
(Kirei ni tsutsunde kudasai)
"Please wrap it beautifully"

"別々に包んでください"
(Betsubetsu ni tsutsunde kudasai)
"Please wrap them separately"

SEASONAL SHOPPING EVENTS:

HATSUURI (初売り) - First Sale:
January 2-3
- Fukubukuro (lucky bags)
- Major discounts
- Long queues
- Shop early!

VALENTINE'S DAY (2/14):
- Women give chocolate to men
- 義理チョコ (giri choko) - Obligation chocolate (coworkers)
- 本命チョコ (honmei choko) - True feeling chocolate (romantic)

WHITE DAY (3/14):
- Men return gifts to women
- Usually more expensive than received
- Cookies, candy, accessories

GOLDEN WEEK (late April/early May):
- Sales at many stores
- Travel souvenirs popular
- Crowds everywhere

SUMMER SALES (7月):
- Major clearance
- 50-70% off
- Get summer items cheap

YEAR-END SALES (12月):
- Prepare for New Year
- Clear inventory
- Gift shopping peak

SHOPPING STRATEGY TIPS:

BEST TIMES TO SHOP:
✓ Weekday mornings (least crowded)
✓ After 8 PM (discounts on food)
✓ End of season (clearance)
✓ New Year sales (January)
✓ Mid-week (avoid weekends)

WORST TIMES:
✗ Weekends (very crowded)
✗ Lunch time (12-1 PM)
✗ After work (6-7 PM)
✗ Holidays
✗ First day of sales

SAVING MONEY:
✓ Join point card programs
✓ Check weekly flyers (チラシ)
✓ Use discount apps
✓ Shop seasonal items
✓ Compare prices (kakaku.com)
✓ Look for "limited time" deals
✓ Evening supermarket discounts

QUALITY SHOPPING:
✓ Read reviews online
✓ Check manufacture date
✓ Inspect items carefully
✓ Ask about warranties
✓ Keep receipts
✓ Understand return policies

CULTURAL TIPS:

DO:
✓ Greet staff with slight bow
✓ Wait patiently in lines
✓ Use both hands for money/products
✓ Keep voice down
✓ Thank staff (ありがとうございます)
✓ Pack your own bags (at some stores)
✓ Bring eco-bags

DON'T:
✗ Eat/drink while shopping
✗ Talk loudly on phone
✗ Open packages before buying
✗ Haggle (except specific markets)
✗ Block aisles
✗ Touch products roughly
✗ Rush staff

FINAL SHOPPING PHRASES SUMMARY:

ENTERING:
[No response to いらっしゃいませ]

BROWSING:
"見ているだけです" (Just looking)
"これを見せてください" (Show me this)

ASKING:
"これはいくらですか" (How much?)
"他の色はありますか" (Other colors?)
"試着できますか" (Can I try it on?)

BUYING:
"これをください" (I'll take this)
"カードで" (By card)

DECLINING:
"ちょっと考えます" (I'll think about it)
"また今度にします" (Another time)

LEAVING:
"ありがとうございました" (Thank you)

PROBLEMS:
"返品したいのですが" (I'd like to return this)
"不良品でした" (It was defective)
"店長さんはいますか" (Is the manager here?)

You now have complete shopping mastery in Japanese! From convenience stores to department stores, from basic purchases to complex situations, you can confidently navigate any shopping experience in Japan. 

Remember: Politeness and patience are key. Japanese retail culture values the customer experience, and showing respect through proper language will make your shopping smooth and enjoyable!''',
          vocabulary: [
            'へんぴん (henpin) - return (of goods)',
            'こうかん (kōkan) - exchange',
            'ふりょうひん (furyō-hin) - defective product',
            'レシート (reshīto) - receipt',
            'てんちょう (tenchō) - store manager',
            'くじょう (kujō) - complaint',
            'しゅうり (shūri) - repair',
            'ほうそう (hōsō) - wrapping, packaging',
            'はいそう (haisō) - delivery, shipping',
            'めんぜい (menzei) - tax-free',
            'おみやげ (omiyage) - souvenir, gift from trip',
            'ふくぶくろ (fukubukuro) - lucky bag',
            'とりおき (torioki) - holding/reserving item',
            'よやく (yoyaku) - reservation, booking',
          ],
          examples: [
            ExampleItem(
                japanese: 'これを返品したいのですが',
                romaji: 'Kore wo henpin shitai no desu ga',
                english: 'I\'d like to return this'),
            ExampleItem(
                japanese: 'サイズが合いませんでした',
                romaji: 'Saizu ga aimasen deshita',
                english: 'The size didn\'t fit'),
            ExampleItem(
                japanese: 'プレゼント用に包んでください',
                romaji: 'Purezento-yō ni tsutsunde kudasai',
                english: 'Please wrap this as a gift'),
            ExampleItem(
                japanese: '配送してもらえますか',
                romaji: 'Haisō shite moraemasu ka',
                english: 'Can you deliver it?'),
            ExampleItem(
                japanese: '大変申し訳ございません',
                romaji: 'Taihen mōshiwake gozaimasen',
                english: 'I sincerely apologize (staff response)'),
          ],
          practice: [
            PracticeItem(
              question:
                  'What\'s the most important thing to have when returning an item?',
              options: [
                'The original bag',
                'A receipt',
                'Your passport',
                'The credit card used'
              ],
              correctAnswer: 1,
              explanation:
                  'A receipt (レシート - reshīto) is absolutely essential for returns in Japan. Without it, most stores will refuse to process returns or exchanges. Japanese return policies are strict, and the receipt is your proof of purchase. Always keep receipts for any item you might want to return. Some stores will check the receipt date to ensure you\'re within the return window.',
            ),
            PracticeItem(
              question: 'When making a complaint, what should you NEVER do?',
              options: [
                'Ask for the manager',
                'Explain the problem clearly',
                'Raise your voice or be aggressive',
                'Show your receipt'
              ],
              correctAnswer: 2,
              explanation:
                  'Never raise your voice or be aggressive when complaining in Japan. This violates the cultural value of harmony (和 - wa) and will likely make the situation worse. Japanese staff are trained to respond to calm, polite complaints. Being aggressive is seen as losing control and will not help your case. Always stay calm, use polite language, and be solution-oriented. The phrase 大変申し訳ございませんが (I\'m very sorry but...) helps maintain politeness even when upset.',
            ),
            PracticeItem(
              question: 'What is お土産 (omiyage) culture about?',
              options: [
                'Buying expensive souvenirs for yourself',
                'Bringing regional gifts for coworkers and friends after traveling',
                'Collecting tourist magnets',
                'Buying duty-free items at airports'
              ],
              correctAnswer: 1,
              explanation:
                  'お土産 (omiyage) refers to regional souvenirs brought back from trips to give to coworkers, family, friends, and sometimes neighbors. It\'s a social obligation showing you thought of them during your travels. Omiyage are typically individually wrapped local foods or specialties that are easy to distribute. This is such an important custom that train stations and airports have extensive omiyage shops, and people often spend significant time choosing appropriate gifts for different groups.',
            ),
          ],
        ),
      ],
    );
  }

  // Placeholder for remaining topics - continuing the pattern
  // Helper method to get all  topics
  static List<TopicContent> getAll() {
    return getAllTopics();
  }
}
