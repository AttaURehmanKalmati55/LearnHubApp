import 'package:flutter/material.dart';
import '../main.dart';

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const Map<String, List<_QuizQuestion>> _bank = {
    'Java': [
      _QuizQuestion(
        question: 'Which keyword is used to inherit a class in Java?',
        options: ['implements', 'extends', 'inherits', 'super'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which method is the entry point of a standard Java application?',
        options: ['start()', 'run()', 'main()', 'init()'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'What is the size of an int variable in Java?',
        options: ['16-bit', '32-bit', '64-bit', '8-bit'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which collection class does not allow duplicate elements?',
        options: ['ArrayList', 'LinkedList', 'HashSet', 'Vector'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which keyword prevents a variable or method from being modified or overridden?',
        options: ['static', 'final', 'volatile', 'transient'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which exception is thrown when dividing an integer by zero?',
        options: ['NullPointerException', 'IOException', 'ArithmeticException', 'NumberFormatException'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which interface must a class implement to support thread execution via run()?',
        options: ['Serializable', 'Runnable', 'Comparable', 'Cloneable'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What is the parent class of all classes in Java?',
        options: ['Class', 'Object', 'System', 'String'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which access modifier makes a member accessible within the same package only?',
        options: ['private', 'protected', 'Default (no modifier)', 'public'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which package is imported by default in every Java program?',
        options: ['java.util', 'java.io', 'java.lang', 'java.net'],
        correctIndex: 2,
      ),
    ],
    'MySQL': [
      _QuizQuestion(
        question: 'Which SQL command is used to retrieve data from a table?',
        options: ['GET', 'SELECT', 'FETCH', 'PULL'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which clause filters grouped rows after GROUP BY?',
        options: ['WHERE', 'HAVING', 'ORDER BY', 'DISTINCT'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which key uniquely identifies each record in a table?',
        options: ['Foreign Key', 'Primary Key', 'Candidate Key', 'Composite Key'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which statement permanently removes a table and its structure?',
        options: ['DELETE TABLE', 'TRUNCATE TABLE', 'DROP TABLE', 'REMOVE TABLE'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which JOIN returns all rows from the left table and matching rows from the right?',
        options: ['INNER JOIN', 'LEFT JOIN', 'CROSS JOIN', 'NATURAL JOIN'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which aggregate function returns the total number of rows?',
        options: ['SUM()', 'COUNT()', 'TOTAL()', 'ROWS()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which command modifies existing rows in a table?',
        options: ['CHANGE', 'MODIFY', 'UPDATE', 'ALTER'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which constraint ensures a column cannot store NULL values?',
        options: ['UNIQUE', 'NOT NULL', 'CHECK', 'DEFAULT'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which clause sorts query results?',
        options: ['SORT BY', 'GROUP BY', 'ORDER BY', 'ARRANGE BY'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which keyword removes duplicate rows from a SELECT result?',
        options: ['UNIQUE', 'DISTINCT', 'SINGLE', 'FILTER'],
        correctIndex: 1,
      ),
    ],
    'Flutter': [
      _QuizQuestion(
        question: 'Which programming language is used to write Flutter apps?',
        options: ['Kotlin', 'Dart', 'Swift', 'JavaScript'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which widget is used when UI needs to update dynamically with changing state?',
        options: ['StatelessWidget', 'StatefulWidget', 'Placeholder', 'SafeArea'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which function starts a Flutter application?',
        options: ['runApp()', 'main()', 'build()', 'initState()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which widget arranges its children horizontally in a single row?',
        options: ['Column', 'Row', 'Stack', 'ListView'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which method triggers a rebuild of a StatefulWidget?',
        options: ['updateUI()', 'setState()', 'refresh()', 'markDirty()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which widget provides basic Material Design layout structure like AppBar and body?',
        options: ['Container', 'Scaffold', 'Expanded', 'Card'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which widget avoids system status bar and notch overlap?',
        options: ['Padding', 'SafeArea', 'Align', 'Center'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which Navigator method pushes a new named route onto the stack?',
        options: ['Navigator.pop()', 'Navigator.pushNamed()', 'Navigator.replace()', 'Navigator.clear()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which widget overlays children on top of each other?',
        options: ['Row', 'Column', 'Stack', 'Wrap'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which command checks Flutter SDK and environment setup?',
        options: ['flutter check', 'flutter doctor', 'flutter verify', 'flutter status'],
        correctIndex: 1,
      ),
    ],
    'C++': [
      _QuizQuestion(
        question: 'Which operator is used with cin for standard input in C++?',
        options: ['<<', '>>', '::', '->'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which operator is used to access members through a pointer to an object?',
        options: ['.', '->', '::', '&'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What is a constructor in C++?',
        options: [
          'A function that deletes objects',
          'A special member function called when an object is created',
          'A static loop helper',
          'A header file macro',
        ],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which keyword enables runtime polymorphism in base class member functions?',
        options: ['virtual', 'inline', 'register', 'mutable'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which operator frees memory allocated with new?',
        options: ['free', 'delete', 'remove', 'dispose'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which STL container stores elements in contiguous dynamic memory?',
        options: ['std::map', 'std::set', 'std::vector', 'std::queue'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which operator resolves scope such as namespaces or class members?',
        options: ['::', '?:', '&&', '||'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'What is a destructor name prefix in C++?',
        options: ['!', '~', '#', '@'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which header is required for std::string?',
        options: ['<cmath>', '<string>', '<fstream>', '<ctime>'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which keyword is used to define generic function or class templates?',
        options: ['generic', 'template', 'typename_of', 'blueprint'],
        correctIndex: 1,
      ),
    ],
    'HTML': [
      _QuizQuestion(
        question: 'What does HTML stand for?',
        options: [
          'HyperText Markup Language',
          'HighText Machine Language',
          'Hyperlink and Text Management Language',
          'Home Tool Markup Language',
        ],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which tag creates a hyperlink in HTML?',
        options: ['<link>', '<a>', '<href>', '<url>'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which HTML element defines the largest heading?',
        options: ['<h6>', '<h3>', '<h1>', '<head>'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which attribute specifies the destination URL of an anchor tag?',
        options: ['src', 'href', 'link', 'path'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which tag is used to create an unordered bulleted list?',
        options: ['<ol>', '<ul>', '<li>', '<dl>'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which input type hides typed characters as dots or asterisks?',
        options: ['text', 'hidden', 'password', 'secure'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which attribute provides alternate text when an image cannot load?',
        options: ['title', 'alt', 'label', 'caption'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which HTML5 tag represents self-contained content like a blog post or article?',
        options: ['<section>', '<article>', '<aside>', '<nav>'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which tag defines a table row?',
        options: ['<td>', '<th>', '<tr>', '<table>'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which declaration tells the browser the document uses HTML5?',
        options: ['<!DOCTYPE html>', '<html5>', '<version 5>', '<?doctype html>'],
        correctIndex: 0,
      ),
    ],
    'CSS': [
      _QuizQuestion(
        question: 'What does CSS stand for?',
        options: [
          'Cascading Style Sheets',
          'Creative Style System',
          'Computer Styling Syntax',
          'Cascading Script Sheets',
        ],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which property changes the text color of an element?',
        options: ['text-color', 'font-color', 'color', 'fg-color'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which property adds space inside an element border?',
        options: ['margin', 'padding', 'gap', 'spacing'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which selector targets an element with id="header"?',
        options: ['.header', '#header', '*header', 'header()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which display value activates a flexible one-dimensional layout?',
        options: ['block', 'flex', 'inline-block', 'table'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which property controls spacing outside an element border?',
        options: ['margin', 'padding', 'inset', 'outline'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which CSS unit is relative to the root html element font size?',
        options: ['em', 'rem', 'vh', 'px'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which property rounds the corners of a box?',
        options: ['corner-radius', 'border-radius', 'box-round', 'round-border'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which rule applies styles conditionally based on viewport width?',
        options: ['@media', '@screen', '@viewport', '@responsive'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which property controls stack order of positioned elements?',
        options: ['layer-index', 'z-index', 'stack-order', 'depth'],
        correctIndex: 1,
      ),
    ],
    'JavaScript': [
      _QuizQuestion(
        question: 'Which keyword declares a block-scoped variable that can be reassigned?',
        options: ['var', 'let', 'const', 'define'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which method adds one or more elements to the end of an array?',
        options: ['push()', 'pop()', 'shift()', 'unshift()'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which operator checks both value and type equality without coercion?',
        options: ['==', '===', '!=', '='],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which method converts a JSON string into a JavaScript object?',
        options: ['JSON.stringify()', 'JSON.parse()', 'JSON.toObject()', 'JSON.decode()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which DOM method selects the first element matching a CSS selector?',
        options: ['getElement()', 'querySelector()', 'findElement()', 'selectOne()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What does typeof null return in JavaScript?',
        options: ['"null"', '"undefined"', '"object"', '"boolean"'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which array method creates a new array by transforming each element?',
        options: ['forEach()', 'map()', 'filter()', 'reduce()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which keyword is used inside an async function to wait for a Promise?',
        options: ['hold', 'await', 'yield', 'defer'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which method removes the last element from an array and returns it?',
        options: ['pop()', 'push()', 'slice()', 'splice()'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which function schedules a callback to run once after a delay in milliseconds?',
        options: ['setInterval()', 'setTimeout()', 'requestFrame()', 'delay()'],
        correctIndex: 1,
      ),
    ],
    'Python': [
      _QuizQuestion(
        question: 'How are code blocks defined in Python?',
        options: ['Curly braces {}', 'Indentation', 'Semicolons ;', 'Begin/End keywords'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which data type is ordered and mutable in Python?',
        options: ['tuple', 'list', 'frozenset', 'int'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which keyword is used to define a function in Python?',
        options: ['function', 'def', 'fn', 'func'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What does len([10, 20, 30]) return?',
        options: ['2', '3', '30', '60'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which structure stores data in key-value pairs?',
        options: ['list', 'set', 'dict', 'tuple'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which keyword is used to handle exceptions in Python?',
        options: ['catch', 'except', 'rescue', 'error'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What does 2 ** 3 evaluate to in Python?',
        options: ['6', '8', '9', '5'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which method adds an item to the end of a Python list?',
        options: ['add()', 'append()', 'insert_end()', 'push()'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which built-in function returns a sequence of numbers?',
        options: ['range()', 'sequence()', 'series()', 'iterate()'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which keyword creates an anonymous inline function in Python?',
        options: ['anon', 'lambda', 'arrow', 'inline'],
        correctIndex: 1,
      ),
    ],
    'Laravel': [
      _QuizQuestion(
        question: 'Which architectural pattern does Laravel primarily follow?',
        options: ['MVVM', 'MVC', 'Flux', 'Microkernel'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What is Laravel\'s built-in command-line tool called?',
        options: ['Composer', 'Artisan', 'Craft', 'TinkerCLI'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which file extension is used for Laravel Blade templates?',
        options: ['.html.php', '.blade.php', '.tpl.php', '.view.php'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What is Laravel\'s ActiveRecord ORM implementation called?',
        options: ['Doctrine', 'Eloquent', 'RedBean', 'Propel'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which route file typically defines web routes with sessions and CSRF protection?',
        options: ['routes/api.php', 'routes/web.php', 'routes/console.php', 'routes/channels.php'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which Artisan command creates a new controller?',
        options: ['php artisan new:controller', 'php artisan make:controller', 'php artisan gen:controller', 'php artisan create:controller'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What are Laravel database migrations used for?',
        options: [
          'Version-controlling database schemas',
          'Compiling CSS assets',
          'Caching Blade views',
          'Sending emails',
        ],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Where can HTTP requests be filtered before reaching a route or controller?',
        options: ['Seeders', 'Middleware', 'Factories', 'Providers'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which command starts Laravel\'s local development server?',
        options: ['php artisan serve', 'php artisan run', 'php artisan start', 'php artisan up'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which directory stores Eloquent models by default in modern Laravel?',
        options: ['app/Models', 'resources/models', 'database/models', 'config/models'],
        correctIndex: 0,
      ),
    ],
    'Node.js': [
      _QuizQuestion(
        question: 'Which JavaScript engine powers Node.js?',
        options: ['SpiderMonkey', 'V8', 'JavaScriptCore', 'Chakra'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'How does Node.js handle concurrent I/O operations efficiently?',
        options: [
          'Spawning a new OS thread per request',
          'Event-driven non-blocking I/O and event loop',
          'Synchronous blocking queues',
          'Compiling to WebAssembly only',
        ],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which built-in module is used to work with file paths?',
        options: ['fs', 'path', 'os', 'url'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which built-in module is used to work with file paths?',
        options: ['fs', 'path', 'os', 'url'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which command initializes a new package.json file?',
        options: ['npm start', 'npm init', 'npm create', 'npm setup'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which built-in module creates an HTTP server in Node.js?',
        options: ['net', 'http', 'stream', 'dns'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'How do you export values in CommonJS modules?',
        options: ['export default', 'module.exports', 'exports.default', 'import.meta'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which global object holds environment variables in Node.js?',
        options: ['window.env', 'process.env', 'global.env', 'system.env'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which built-in module provides file system read/write methods?',
        options: ['fs', 'crypto', 'zlib', 'util'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'Which package manager comes bundled with Node.js?',
        options: ['yarn', 'npm', 'pip', 'cargo'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which class allows emitting and listening to named events in Node.js?',
        options: ['EventLoop', 'EventEmitter', 'StreamHub', 'SocketBus'],
        correctIndex: 1,
      ),
    ],
    'Networking': [
      _QuizQuestion(
        question: 'How many layers are in the standard OSI model?',
        options: ['4', '5', '7', '8'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which protocol translates human-readable domain names into IP addresses?',
        options: ['DHCP', 'DNS', 'ARP', 'FTP'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which transport protocol is connection-oriented and guarantees reliable delivery?',
        options: ['UDP', 'TCP', 'ICMP', 'IP'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'What is the default port number for HTTP?',
        options: ['21', '22', '80', '443'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'What is the default port number for HTTPS?',
        options: ['80', '443', '8080', '53'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which device forwards packets between different networks using IP addresses?',
        options: ['Hub', 'Switch', 'Router', 'Repeater'],
        correctIndex: 2,
      ),
      _QuizQuestion(
        question: 'Which protocol automatically assigns IP addresses to devices on a network?',
        options: ['DHCP', 'SNMP', 'SMTP', 'SSH'],
        correctIndex: 0,
      ),
      _QuizQuestion(
        question: 'How many bits are in an IPv4 address?',
        options: ['16', '32', '64', '128'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which layer of the OSI model handles routing and logical IP addressing?',
        options: ['Data Link Layer', 'Network Layer', 'Session Layer', 'Physical Layer'],
        correctIndex: 1,
      ),
      _QuizQuestion(
        question: 'Which protocol maps an IP address to a MAC address on a local network?',
        options: ['ARP', 'RARP', 'NAT', 'BGP'],
        correctIndex: 0,
      ),
    ],
  };

  late String _subject;
  late List<_QuizQuestion> _questions;
  late List<int?> _answers;
  int _currentIndex = 0;
  bool _submitted = false;
  int _scoreCount = 0;

  @override
  void initState() {
    super.initState();
    _loadSubjectQuiz();
  }

  void _loadSubjectQuiz() {
    _subject = AppSession.selectedSubject;
    _questions = _bank[_subject] ?? _bank['Flutter']!;
    _answers = List<int?>.filled(_questions.length, null);
    _currentIndex = 0;
    _submitted = false;
    _scoreCount = 0;
  }

  void _selectAnswer(int optionIndex) {
    if (_submitted) return;
    setState(() {
      _answers[_currentIndex] = optionIndex;
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() => _currentIndex++);
    }
  }

  void _prevQuestion() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    }
  }

  void _submitQuiz() {
    int correct = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].correctIndex) {
        correct++;
      }
    }

    final int percent = ((correct / _questions.length) * 100).round();

    setState(() {
      _scoreCount = correct;
      _submitted = true;
    });

    AppSession.selectedSubject = _subject;
    AppSession.lastCorrectCount = correct;
    AppSession.lastTotalQuestions = _questions.length;
    AppSession.lastScorePercent = percent;
    AppSession.completedQuizzes += 1;
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF140E3A);
    const yellow = Color(0xFFF6C828);
    const cardBg = Color(0xFFF3F4F8);

    final _QuizQuestion q = _questions[_currentIndex];
    final int? selectedOption = _answers[_currentIndex];
    final int answeredCount = _answers.where((a) => a != null).length;
    final int scorePercent = ((_scoreCount / _questions.length) * 100).round();
    final bool passed = scorePercent >= 50;
    final String learnerName =
        AppSession.userName.isEmpty ? 'Learner' : AppSession.userName;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text(
          '$_subject Quiz',
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: yellow,
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              child: Column(
                children: [
                  Text(
                    '$_subject Assessment',
                    style: const TextStyle(
                      color: navy,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Question ${_currentIndex + 1} of ${_questions.length} • Answered: $answeredCount/${_questions.length}',
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              q.question,
              style: const TextStyle(
                color: navy,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            ...List.generate(q.options.length, (index) {
              final bool isSelected = selectedOption == index;
              final String letter = ['A', 'B', 'C', 'D'][index];

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () => _selectAnswer(index),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? yellow : cardBg,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected ? navy : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? navy : Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            letter,
                            style: TextStyle(
                              color: isSelected ? Colors.white : navy,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            q.options[index],
                            style: const TextStyle(
                              color: navy,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _currentIndex > 0 ? _prevQuestion : null,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: navy,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Previous',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _currentIndex < _questions.length - 1
                        ? _nextQuestion
                        : _submitQuiz,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: yellow,
                      foregroundColor: navy,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      _currentIndex < _questions.length - 1
                          ? 'Next'
                          : 'Submit Quiz',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            if (!_submitted && answeredCount == _questions.length) ...[
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _submitQuiz,
                style: ElevatedButton.styleFrom(
                  backgroundColor: navy,
                  foregroundColor: yellow,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Finish & Calculate Score',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
            if (_submitted) ...[
              const SizedBox(height: 18),
              Container(
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      passed ? 'Quiz Passed' : 'Quiz Completed',
                      style: const TextStyle(
                        color: navy,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Correct Answers: $_scoreCount out of ${_questions.length}',
                      style: const TextStyle(color: Colors.black87, fontSize: 15),
                    ),
                    Text(
                      'Score: $scorePercent%',
                      style: const TextStyle(
                        color: navy,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Candidate: $learnerName',
                      style: const TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/certificate'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: navy,
                  foregroundColor: yellow,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'View Certificate',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => setState(_loadSubjectQuiz),
                child: const Text(
                  'Retake Quiz',
                  style: TextStyle(color: navy, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
        
