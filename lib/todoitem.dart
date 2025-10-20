import 'package:flutter/material.dart';
import 'package:yapilacaklar_uygulamasi/constants/tasktype.dart';
import 'package:yapilacaklar_uygulamasi/model/task.dart';

class TodoItem extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;

  const TodoItem({super.key, required this.task, required this.onToggle});

  String getTaskTypeText(TaskType type) {
    switch (type) {
      case TaskType.note:
        return "Not";
      case TaskType.calendar:
        return "Etkinlik";
      case TaskType.contest:
        return "Okuma";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: task.isCompleted ? Colors.grey[100] : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: task.isCompleted ? 1 : 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // İkon container
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: task.isCompleted
                    ? Colors.grey[200]
                    : Colors.pink.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: task.type == TaskType.note
                  ? Image.asset(
                      "lib/assets/images/category_1.png",
                      width: 32,
                      height: 32,
                    )
                  : task.type == TaskType.calendar
                  ? Image.asset(
                      "lib/assets/images/category_2.png",
                      width: 32,
                      height: 32,
                    )
                  : Image.asset(
                      "lib/assets/images/category_3.png",
                      width: 32,
                      height: 32,
                    ),
            ),
            const SizedBox(width: 12),

            // Ana içerik - Expanded ekleyerek kalan alanı kaplamasını sağlıyoruz
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Başlık - Expanded ekleyerek kalan alanı kaplamasını sağlıyoruz
                      Expanded(
                        child: Text(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          task.title,
                          style: TextStyle(
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: task.isCompleted
                                ? Colors.grey[600]
                                : Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Görev tipi etiketi
                      Container(
                        constraints: BoxConstraints(
                          maxWidth:
                              MediaQuery.of(context).size.width *
                              0.20, // Maksimum genişlik sınırını küçülttüm
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6, // Padding'i küçülttüm
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: task.isCompleted
                              ? Colors.grey[300]
                              : Colors.pink.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          getTaskTypeText(task.type),
                          style: TextStyle(
                            fontSize: 9, // Font boyutunu küçülttüm
                            fontWeight: FontWeight.w600,
                            color: task.isCompleted
                                ? Colors.grey[600]
                                : Colors.pink.shade800,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  if (task.description.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      task.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: task.isCompleted
                            ? Colors.grey[500]
                            : Colors.grey[700],
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8, // Elemanlar arası yatay boşluk
                    runSpacing: 4, // Satırlar arası dikey boşluk
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 14,
                            color: task.isCompleted
                                ? Colors.grey[400]
                                : Colors.grey[600],
                          ),
                          const SizedBox(width: 4),
                          Text(
                            task.date.isEmpty ? "Tarih yok" : task.date,
                            style: TextStyle(
                              fontSize: 12,
                              color: task.isCompleted
                                  ? Colors.grey[400]
                                  : Colors.grey[600],
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 14,
                            color: task.isCompleted
                                ? Colors.grey[400]
                                : Colors.grey[600],
                          ),
                          const SizedBox(width: 4),
                          Text(
                            task.time.isEmpty ? "Saat yok" : task.time,
                            style: TextStyle(
                              fontSize: 12,
                              color: task.isCompleted
                                  ? Colors.grey[400]
                                  : Colors.grey[600],
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4), // Boşluğu azalttım
            // Checkbox
            Transform.scale(
              scale: 1.1, // Ölçeği biraz küçülttüm
              child: Checkbox(
                value: task.isCompleted,
                onChanged: (val) => onToggle(),
                activeColor: Colors.green,
                checkColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                materialTapTargetSize: MaterialTapTargetSize
                    .shrinkWrap, // Checkbox boyutunu küçülttüm
              ),
            ),
          ],
        ),
      ),
    );
  }
}
