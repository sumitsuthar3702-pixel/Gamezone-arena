import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const GameZoneApp());

const bg = Color(0xFF090B18);
const panel = Color(0xFF151A2E);
const neon = Color(0xFF9B5CFF);
const cyan = Color(0xFF22D3EE);

class GameZoneApp extends StatefulWidget {
  const GameZoneApp({super.key});
  @override
  State<GameZoneApp> createState() => _GameZoneAppState();
}

class _GameZoneAppState extends State<GameZoneApp> {
  String lang = 'ગુજરાતી';
  String t(String gu, String hi, String en) =>
      lang == 'ગુજરાતી' ? gu : lang == 'हिन्दी' ? hi : en;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GameZone Arena',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: neon, brightness: Brightness.dark,
          surface: panel,
        ),
        useMaterial3: true,
      ),
      home: HomePage(
        lang: lang,
        onLanguage: (v) => setState(() => lang = v),
        t: t,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String lang;
  final ValueChanged<String> onLanguage;
  final String Function(String, String, String) t;
  const HomePage({super.key, required this.lang, required this.onLanguage, required this.t});

  @override
  Widget build(BuildContext context) {
    final games = [
      ('🧠', t('સામાન્ય જ્ઞાન ક્વિઝ', 'सामान्य ज्ञान क्विज़', 'General Knowledge Quiz'),
        t('પ્રશ્નોના જવાબ આપો', 'सवालों के जवाब दें', 'Answer trivia questions'), const QuizPage()),
      ('⭕', t('ટિક ટેક ટો', 'टिक टैक टो', 'Tic Tac Toe'),
        t('મિત્ર સામે રમો', 'दोस्त के साथ खेलें', 'Play a quick match'), const TicTacToePage()),
      ('🔢', t('નંબર પઝલ', 'नंबर पज़ल', 'Number Puzzle'),
        t('નંબર યોગ્ય ક્રમમાં ગોઠવો', 'नंबर सही क्रम में लगाएँ', 'Arrange numbers in order'), const NumberPuzzlePage()),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('GAMEZONE ARENA', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        actions: [
          PopupMenuButton<String>(
            initialValue: lang,
            onSelected: onLanguage,
            icon: const Icon(Icons.language, color: cyan),
            itemBuilder: (_) => ['ગુજરાતી', 'हिन्दी', 'English']
                .map((v) => PopupMenuItem(value: v, child: Text(v))).toList(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF39206C), Color(0xFF123B55)]),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: neon.withValues(alpha: .55)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t('રમત શરૂ કરો!', 'खेल शुरू करें!', 'LET THE GAMES BEGIN!'),
                style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text(t('મફત રમો • મજા કરો • તમારો સ્કોર વધારો',
                'मुफ़्त खेलें • मज़े करें • स्कोर बढ़ाएँ',
                'Play free • Have fun • Beat your score')),
              const SizedBox(height: 14),
              const Row(children: [
                Icon(Icons.stars_rounded, color: Colors.amber),
                SizedBox(width: 6),
                Text('FREE PLAY  •  NO CASH BETS', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
              ]),
            ]),
          ),
          const SizedBox(height: 24),
          Text(t('તમારી ગેમ્સ', 'आपके गेम', 'YOUR GAMES'),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: cyan)),
          const SizedBox(height: 12),
          ...games.map((g) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => g.$4)),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: panel, borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: neon.withValues(alpha: .28)),
                ),
                child: Row(children: [
                  Container(width: 54, height: 54, alignment: Alignment.center,
                    decoration: BoxDecoration(color: neon.withValues(alpha: .15), borderRadius: BorderRadius.circular(15)),
                    child: Text(g.$1, style: const TextStyle(fontSize: 28))),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(g.$2, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(g.$3, style: TextStyle(color: Colors.white.withValues(alpha: .65), fontSize: 12)),
                  ])),
                  const Icon(Icons.chevron_right, color: cyan),
                ]),
              ),
            ),
          )),
          const SizedBox(height: 12),
          Text(t('વધુ ગેમ્સ ટૂંક સમયમાં આવશે', 'और गेम जल्द आ रहे हैं', 'More games coming soon'),
            textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: .55))),
        ],
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});
  @override
  State<QuizPage> createState() => _QuizPageState();
}
class _QuizPageState extends State<QuizPage> {
  int index = 0, score = 0;
  int? selected;
  final questions = const [
    ('ભારતની રાજધાની કઈ છે?', 'भारत की राजधानी क्या है?', 'What is the capital of India?', ['અમદાવાદ','નવી દિલ્હી','મુંબઈ','જયપુર'], ['अहमदाबाद','नई दिल्ली','मुंबई','जयपुर'], ['Ahmedabad','New Delhi','Mumbai','Jaipur'], 1),
    ('લાલ ગ્રહ કયો છે?', 'लाल ग्रह कौन सा है?', 'Which planet is called the Red Planet?', ['શુક્ર','મંગળ','ગુરુ','શનિ'], ['शुक्र','मंगल','बृहस्पति','शनि'], ['Venus','Mars','Jupiter','Saturn'], 1),
    ('પાણીનું રાસાયણિક સૂત્ર શું છે?', 'पानी का रासायनिक सूत्र क्या है?', 'What is the chemical formula of water?', ['CO2','O2','H2O','NaCl'], ['CO2','O2','H2O','NaCl'], ['CO2','O2','H2O','NaCl'], 2),
  ];
  String lang = 'ગુજરાતી';
  @override
  Widget build(BuildContext context) {
    final q = questions[index];
    final title = lang == 'ગુજરાતી' ? q.$1 : lang == 'हिन्दी' ? q.$2 : q.$3;
    final opts = lang == 'ગુજરાતી' ? q.$4 : lang == 'हिन्दी' ? q.$5 : q.$6;
    return Scaffold(
      appBar: AppBar(title: const Text('QUIZ ARENA'), actions: [
        DropdownButton<String>(value: lang, underline: const SizedBox(),
          items: ['ગુજરાતી','हिन्दी','English'].map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),
          onChanged: (v)=>setState(()=>lang=v!)),
        const SizedBox(width: 12),
      ]),
      body: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('QUESTION ${index+1} / ${questions.length}', style: const TextStyle(color: cyan, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        ...List.generate(4, (i) => Padding(padding: const EdgeInsets.only(bottom: 10), child: OutlinedButton(
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16), side: BorderSide(color: selected == i ? cyan : neon)),
          onPressed: selected == null ? () => setState(() { selected = i; if (i == q.$7) score++; }) : null,
          child: Text(opts[i], style: const TextStyle(fontSize: 17)),
        ))),
        if (selected != null) Text(selected == q.$7 ? '✓ Correct!' : '✕ Correct answer: ${opts[q.$7]}',
          style: TextStyle(color: selected == q.$7 ? Colors.greenAccent : Colors.orangeAccent, fontWeight: FontWeight.bold)),
        const Spacer(),
        FilledButton(onPressed: selected == null ? null : () {
          if (index == questions.length-1) {
            showDialog(context: context, builder: (_) => AlertDialog(
              title: const Text('Quiz complete!'),
              content: Text('Your score: $score / ${questions.length}'),
              actions: [TextButton(onPressed: () { Navigator.pop(context); setState(() {index=0;score=0;selected=null;}); }, child: const Text('Play again'))],
            ));
          } else { setState(() { index++; selected=null; }); }
        }, child: Text(index == questions.length-1 ? 'Finish' : 'Next')),
      ])),
    );
  }
}

class TicTacToePage extends StatefulWidget {
  const TicTacToePage({super.key});
  @override
  State<TicTacToePage> createState() => _TicTacToePageState();
}
class _TicTacToePageState extends State<TicTacToePage> {
  List<String> cells = List.filled(9, '');
  String turn = 'X', status = 'X turn';
  void play(int i) {
    if (cells[i].isNotEmpty || status.contains('wins') || status == 'Draw') return;
    setState(() {
      cells[i] = turn;
      const lines = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]];
      if (lines.any((l) => cells[l[0]] == turn && cells[l[1]] == turn && cells[l[2]] == turn)) {
        status = '$turn wins!';
      } else if (cells.every((v) => v.isNotEmpty)) {
        status = 'Draw';
      } else {
        turn = turn == 'X' ? 'O' : 'X';
        status = '$turn turn';
      }
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('TIC TAC TOE')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(status, style: const TextStyle(fontSize: 24, color: cyan, fontWeight: FontWeight.bold)),
      const SizedBox(height: 24),
      SizedBox(width: 312, height: 312, child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(), itemCount: 9,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemBuilder: (_, i) => InkWell(onTap: () => play(i), child: Container(
          decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(14), border: Border.all(color: neon)),
          child: Center(child: Text(cells[i], style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: cells[i]=='X'?cyan:neon))),
        )),
      )),
      const SizedBox(height: 20),
      FilledButton.icon(onPressed: () => setState(() { cells = List.filled(9, ''); turn='X'; status='X turn'; }),
        icon: const Icon(Icons.refresh), label: const Text('New Game')),
    ])),
  );
}

class NumberPuzzlePage extends StatefulWidget {
  const NumberPuzzlePage({super.key});
  @override
  State<NumberPuzzlePage> createState() => _NumberPuzzlePageState();
}
class _NumberPuzzlePageState extends State<NumberPuzzlePage> {
  List<int> tiles = [1,2,3,4,5,6,7,8,0];
  int moves = 0;
  void shuffle() {
    final r = Random();
    // Generate a solvable board by applying legal moves from solved state.
    tiles = [1,2,3,4,5,6,7,8,0];
    for (int n=0; n<120; n++) {
      final z = tiles.indexOf(0);
      final options = <int>[z-3,z+3];
      if (z%3>0) options.add(z-1);
      if (z%3<2) options.add(z+1);
      final valid = options.where((v)=>v>=0 && v<9 && (v-z).abs()!=2).toList();
      final pick = valid[r.nextInt(valid.length)];
      tiles[z] = tiles[pick]; tiles[pick] = 0;
    }
    moves = 0;
  }
  void tap(int i) {
    final z = tiles.indexOf(0);
    if ((i-z).abs()==3 || (i-z).abs()==1 && i~/3==z~/3) {
      setState(() { tiles[z]=tiles[i]; tiles[i]=0; moves++; });
    }
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('NUMBER PUZZLE')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('Arrange 1 to 8 in order', style: TextStyle(fontSize: 20, color: cyan)),
      const SizedBox(height: 8),
      Text('Moves: $moves'),
      const SizedBox(height: 20),
      SizedBox(width: 300, height: 300, child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(), itemCount: 9,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemBuilder: (_, i) => InkWell(onTap: ()=>tap(i), child: Container(
          decoration: BoxDecoration(color: tiles[i]==0?bg:panel, borderRadius: BorderRadius.circular(14), border: Border.all(color: neon)),
          child: Center(child: Text(tiles[i]==0?'': '${tiles[i]}', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: cyan))),
        )),
      )),
      const SizedBox(height: 20),
      FilledButton.icon(onPressed: ()=>setState(shuffle), icon: const Icon(Icons.shuffle), label: const Text('Shuffle')),
    ])),
  );
}
