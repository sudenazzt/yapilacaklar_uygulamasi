import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:yapilacaklar_uygulamasi/model/task.dart';
import 'package:yapilacaklar_uygulamasi/screens/add_new_task.dart';
import '../todoitem.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  bool _isLocaleInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeLocale();
  }

  Future<void> _initializeLocale() async {
    await initializeDateFormatting('tr_TR', null);
    setState(() {
      _isLocaleInitialized = true;
    });
  }

  void addNewTask(Task newTask) {
    setState(() => tasks.add(newTask));
  }

  void toggleTask(Task task) {
    setState(() => task.isCompleted = !task.isCompleted);
  }

  @override
  Widget build(BuildContext context) {
    double deviceHeight = MediaQuery.of(context).size.height;
    double deviceWidth = MediaQuery.of(context).size.width;

    List<Task> uncompleted = tasks.where((t) => !t.isCompleted).toList();
    List<Task> completed = tasks.where((t) => t.isCompleted).toList();

    String todayDate = _isLocaleInitialized
        ? DateFormat.yMMMMEEEEd('tr_TR').format(DateTime.now())
        : DateFormat.yMMMMEEEEd().format(DateTime.now());

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: const Color.fromARGB(255, 234, 240, 174),
        body: Column(
          children: [
            // Header
            Container(
              width: deviceWidth,
              height: deviceHeight / 3,
              decoration: BoxDecoration(
                color: Colors.pink.shade100,
                image: const DecorationImage(
                  image: AssetImage("lib/assets/images/civciv.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Text(
                      todayDate,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Text(
                      "Yapılacaklar Listem",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Tamamlanmamış Görevler
            Expanded(
              flex: 3, // Daha fazla alan kaplasın
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (uncompleted.isNotEmpty)
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: uncompleted
                                .map(
                                  (t) => TodoItem(
                                      task: t, onToggle: () => toggleTask(t)),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    if (uncompleted.isEmpty)
                      const Expanded(
                        child: Center(
                          child: Text(
                            "Henüz görev yok",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Tamamlananlar Başlığı - DÜZELTİLDİ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.pink.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Tamamlanan",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16, // Font boyutunu küçülttüm
                    ),
                  ),
                ),
              ),
            ),

            // Tamamlanan Görevler - DÜZELTİLDİ
            Expanded(
              flex: 2, // Daha az alan kaplasın
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                child: completed.isEmpty
                    ? const Center(
                        child: Text(
                          "Henüz tamamlanan görev yok",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: completed
                              .map(
                                (t) => TodoItem(
                                    task: t, onToggle: () => toggleTask(t)),
                              )
                              .toList(),
                        ),
                      ),
              ),
            ),

            // Add New Task Button
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink.shade100,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) =>
                          AddNewTaskScreen(addNewTask: addNewTask),
                    ),
                  );
                },
                child: const Text(
                  "Yeni Görev Ekle",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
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