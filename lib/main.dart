import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق الاقتباسات',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const QuotesScreen(),
    );
  }
}

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  // قائمة الاقتباسات
  final List<String> quotes = [
    "النجاح ليس النهاية، والفشل ليس قاتلاً، الأهم هو الشجاعة لمواصلة الطريق.",
    "لا تنتظر الفرصة، بل اصنعها بنفسك.",
    "الطريقة الوحيدة لإنجاز عمل عظيم هي أن تحب ما تفعله.",
    "رحلة الألف ميل تبدأ بخطوة واحدة.",
    "ليس هناك حدود لما يمكنك إنجازه، سوى القيود التي تضعها في عقلك."
  ];

  String currentQuote = "اضغط على الزر للحصول على اقتباس ملهم!";

  // دالة لتغيير الاقتباس عشوائياً
  void generateQuote() {
    final random = Random();
    setState(() {
      currentQuote = quotes[random.nextInt(quotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اقتباسات ملهمة', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentQuote,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: generateQuote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text(
                  'اقتباس جديد',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}