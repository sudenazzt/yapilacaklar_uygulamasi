import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:yapilacaklar_uygulamasi/constants/tasktype.dart';
import 'package:yapilacaklar_uygulamasi/model/task.dart';

class AddNewTaskScreen extends StatefulWidget {
  final void Function(Task newTask) addNewTask;

  const AddNewTaskScreen({super.key, required this.addNewTask});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TaskType taskType = TaskType.note;

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String dateText = "";
  String timeText = "";
  bool _isLocaleInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeLocale();
  }

  Future<void> _initializeLocale() async {
    try {
      await initializeDateFormatting('tr_TR', null);
      setState(() {
        _isLocaleInitialized = true;
      });
    } catch (e) {
      setState(() {
        _isLocaleInitialized = false;
      });
    }
  }

  void showCategorySnackbar(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 800),
        content: Text(text),
      ),
    );
  }

  Future<void> _selectDate() async {
    try {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate ?? DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2030),
        locale: _isLocaleInitialized ? const Locale('tr', 'TR') : null,
      );
      if (picked != null) {
        setState(() {
          selectedDate = picked;
          if (_isLocaleInitialized) {
            dateText = DateFormat('d MMMM yyyy EEEE', 'tr_TR').format(picked);
          } else {
            dateText = DateFormat('dd/MM/yyyy').format(picked);
          }
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Tarih seçiminde hata oluştu")),
      );
    }
  }

  Future<void> _selectTime() async {
    try {
      final TimeOfDay? picked = await showTimePicker(
        context: context,
        initialTime: selectedTime ?? TimeOfDay.now(),
      );
      if (picked != null) {
        setState(() {
          selectedTime = picked;
          timeText = picked.format(context);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Saat seçiminde hata oluştu")),
      );
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double deviceWidth = MediaQuery.of(context).size.width;
    double deviceHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color.fromARGB(255, 234, 240, 174),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: deviceWidth,
              height: deviceHeight / 10,
              decoration: BoxDecoration(
                color: Colors.pink.shade100,
                image: const DecorationImage(
                  image: AssetImage("lib/assets/images/civciv2.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.close,
                      size: 25,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 10),
              child: Text(
                "Görev Başlığı",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Görev başlığını girin...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide.none,
                  ),
                ),
                // 🌍 TÜRKÇE KARAKTER DESTEĞİ İÇİN EKLENMESİ GEREKENLER
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.sentences,
                enableSuggestions: true,
                autocorrect: true,
                // Bu satır çok önemli:
                inputFormatters: null, // Eğer inputFormatter varsa kaldırın
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 20),
              child: Text(
                "Kategori",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 10),

            // TAMAMEN YENİ KATEGORİ BÖLÜMÜ - WRAP İLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Wrap(
                spacing: 8, // Yatay boşluk
                runSpacing: 8, // Dikey boşluk
                alignment: WrapAlignment.center,
                children: [
                  // Not Kategorisi
                  GestureDetector(
                    onTap: () {
                      setState(() => taskType = TaskType.note);
                      showCategorySnackbar("Not kategorisi seçildi");
                    },
                    child: Container(
                      width: 100, // Sabit genişlik
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: taskType == TaskType.note
                            ? Colors.pink.shade100
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: taskType == TaskType.note
                              ? Colors.pink
                              : Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "lib/assets/images/category_1.png",
                            width: 30,
                            height: 30,
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            "Not",
                            style: TextStyle(fontSize: 12),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Takvim Kategorisi
                  GestureDetector(
                    onTap: () {
                      setState(() => taskType = TaskType.calendar);
                      showCategorySnackbar("Etkinlik kategorisi seçildi");
                    },
                    child: Container(
                      width: 100, // Sabit genişlik
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: taskType == TaskType.calendar
                            ? Colors.pink.shade100
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: taskType == TaskType.calendar
                              ? Colors.pink
                              : Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "lib/assets/images/category_2.png",
                            width: 30,
                            height: 30,
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            "Etkinlik",
                            style: TextStyle(fontSize: 12),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Etkinlik Kategorisi
                  GestureDetector(
                    onTap: () {
                      setState(() => taskType = TaskType.contest);
                      showCategorySnackbar("Okuma kategorisi seçildi");
                    },
                    child: Container(
                      width: 100, // Sabit genişlik
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: taskType == TaskType.contest
                            ? Colors.pink.shade100
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: taskType == TaskType.contest
                              ? Colors.pink
                              : Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            "lib/assets/images/category_3.png",
                            width: 30,
                            height: 30,
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            "Okuma",
                            style: TextStyle(fontSize: 12),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // YENİ KATEGORİ BÖLÜMÜ SONU
            const Padding(
              padding: EdgeInsets.only(top: 20),
              child: Text(
                "Tarih",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            GestureDetector(
              onTap: _selectDate,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        dateText.isEmpty
                            ? "Tarih seçmek için tıklayın"
                            : dateText,
                        style: TextStyle(
                          color: dateText.isEmpty
                              ? Colors.grey
                              : Colors.black87,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Icon(Icons.calendar_today, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 20),
              child: Text(
                "Saat",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            GestureDetector(
              onTap: _selectTime,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        timeText.isEmpty
                            ? "Saat seçmek için tıklayın"
                            : timeText,
                        style: TextStyle(
                          color: timeText.isEmpty
                              ? Colors.grey
                              : Colors.black87,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Icon(Icons.access_time, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 20),
              child: Text(
                "Açıklama",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 120,
                child: TextField(
                  controller: descriptionController,
                  expands: true,
                  maxLines: null,
                  textAlignVertical: TextAlignVertical.top,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Görev açıklamasını girin...",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.all(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (titleController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Görev başlığı boş olamaz!"),
                        ),
                      );
                      return;
                    }

                    final newTask = Task(
                      type: taskType,
                      title: titleController.text,
                      description: descriptionController.text,
                      isCompleted: false,
                      date: dateText.isEmpty ? "Tarih belirlenmedi" : dateText,
                      time: timeText.isEmpty ? "Saat belirlenmedi" : timeText,
                    );
                    widget.addNewTask(newTask);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink.shade200,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Kaydet",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
