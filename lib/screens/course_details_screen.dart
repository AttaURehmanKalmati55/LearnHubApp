import 'package:flutter/material.dart';
import '../main.dart';

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  static const Map<String, Map<String, dynamic>> courseCatalog = {
    'Java': {
      'about':
          'Master object-oriented programming, JVM architecture, collections, exception handling, and multithreading in Java.',
      'points': [
        'Classes, objects, inheritance & interfaces',
        'Java Collections Framework & Generics',
        'Exception handling & file I/O',
        'Multithreading & JVM memory model',
      ],
    },
    'MySQL': {
      'about':
          'Learn relational database design, SQL queries, joins, indexing, normalization, and transactions in MySQL.',
      'points': [
        'SELECT, INSERT, UPDATE, DELETE queries',
        'INNER, LEFT & RIGHT JOIN operations',
        'Primary keys, foreign keys & normalization',
        'Indexes, views & stored procedures',
      ],
    },
    'Flutter': {
      'about':
          'Build cross-platform mobile apps using Flutter and Dart with responsive widgets, navigation, and state management.',
      'points': [
        'Dart programming fundamentals',
        'Stateless & Stateful widget trees',
        'Responsive layouts & Material UI',
        'Navigation, forms & local state',
      ],
    },
    'C++': {
      'about':
          'Learn high-performance programming with pointers, memory management, OOP, templates, and the Standard Template Library.',
      'points': [
        'Pointers, references & dynamic memory',
        'Classes, constructors & polymorphism',
        'STL containers: vector, map & set',
        'Function & class templates',
      ],
    },
    'HTML': {
      'about':
          'Structure accessible and semantic web pages using modern HTML5 elements, forms, tables, and media tags.',
      'points': [
        'Semantic HTML5 tags & page structure',
        'Forms, input types & validation attributes',
        'Links, images, lists & tables',
        'SEO & accessibility best practices',
      ],
    },
    'CSS': {
      'about':
          'Style responsive websites using selectors, the box model, Flexbox, CSS Grid, transitions, and media queries.',
      'points': [
        'Selectors, specificity & cascade',
        'Margin, padding, border & box-sizing',
        'Flexbox & CSS Grid layouts',
        'Responsive design with media queries',
      ],
    },
    'JavaScript': {
      'about':
          'Build interactive web applications with modern ES6+ JavaScript, DOM manipulation, events, and asynchronous promises.',
      'points': [
        'Variables, scope, closures & functions',
        'Arrays, objects & ES6 destructuring',
        'DOM selection & event listeners',
        'Promises, async/await & Fetch API',
      ],
    },
    'Python': {
      'about':
          'Write clean, readable Python programs covering data structures, functions, modules, file handling, and OOP.',
      'points': [
        'Lists, tuples, sets & dictionaries',
        'Functions, comprehensions & decorators',
        'File handling & exception management',
        'Object-oriented programming in Python',
      ],
    },
    'Laravel': {
      'about':
          'Develop structured PHP web applications with Laravel routing, MVC controllers, Blade templates, and Eloquent ORM.',
      'points': [
        'Routing, middleware & controllers',
        'Blade templating & form validation',
        'Database migrations & Eloquent ORM',
        'Authentication & REST API routes',
      ],
    },
    'Node.js': {
      'about':
          'Build scalable backend services with Node.js event loop, modules, npm packages, file system APIs, and Express servers.',
      'points': [
        'Non-blocking I/O & event loop',
        'CommonJS & ES module imports',
        'HTTP servers & RESTful endpoints',
        'Working with npm & environment configs',
      ],
    },
    'Networking': {
      'about':
          'Understand computer networks, OSI and TCP/IP models, IP addressing, subnetting, DNS, HTTP, and routing basics.',
      'points': [
        'OSI 7-layer & TCP/IP protocol models',
        'IPv4/IPv6 addressing & subnet masks',
        'TCP vs UDP transport protocols',
        'DNS, DHCP, HTTP/HTTPS & firewalls',
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF140E3A);
    const yellow = Color(0xFFF6C828);

    final String subject = AppSession.selectedSubject;
    final data = courseCatalog[subject] ?? courseCatalog['Flutter']!;
    final String about = data['about'] as String;
    final List<String> points = List<String>.from(data['points'] as List);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text(
          '$subject Course',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F5F9),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.school, color: navy, size: 34),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    subject,
                    style: const TextStyle(
                      color: navy,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: yellow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '10 Quiz Questions',
                    style: TextStyle(
                      color: navy,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9ECF4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Certificate Included',
                    style: TextStyle(
                      color: navy,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Text(
              'About the Course',
              style: TextStyle(
                color: navy,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              about,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 15,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'What you will learn:',
              style: TextStyle(
                color: navy,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...points.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: navy, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/quiz'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: yellow,
                  foregroundColor: navy,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Start $subject Quiz (10 Questions)',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
