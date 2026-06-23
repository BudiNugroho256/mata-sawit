import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import '../components/app_top_bar.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String selectedFilter = 'Semua';

  Future<void> exportHistory() async {

    final box = Hive.box('historyBox');

    List<List<dynamic>> rows = [];

    rows.add([
      'Label',
      'Confidence',
      'Date',
    ]);

    for (var item in box.values) {

      rows.add([
        item['label'],
        item['confidence'],
        item['date'],
      ]);
    }

    final csvData = rows
        .map((row) => row.map((e) => '"$e"').join(','))
        .join('\n');

    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/history.csv',
    );

    await file.writeAsString(csvData);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'CSV berhasil disimpan\n${file.path}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAF7F0),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 12,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// TOP BAR
              const AppTopBar(),

              const SizedBox(height: 28),

              /// TITLE
              const Row(
                children: [

                  Icon(
                    Icons.history,
                    color: Color(0xff2E7D32),
                    size: 28,
                  ),

                  SizedBox(width: 10),

                  Text(
                    'Riwayat',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              ValueListenableBuilder(
                valueListenable: Hive.box('historyBox').listenable(),
                builder: (context, box, _) {

                  final entries = box.toMap().entries.toList().reversed.toList();

                  final filteredEntries = selectedFilter == 'Semua'
                      ? entries
                      : entries.where(
                          (entry) =>
                              entry.value['label'] == selectedFilter,
                        ).toList();

                  return Text(
                    '${filteredEntries.length} hasil klasifikasi',
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                    ),
                  );
                },
              ),

              const SizedBox(height: 22),

              /// FILTER + EXPORT
              Row(
                children: [

                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),
                      child: DropdownButton<String>(
                        value: selectedFilter,
                        isExpanded: true,
                        underline: const SizedBox(),
                        items: const [
                          DropdownMenuItem(
                            value: 'Semua',
                            child: Text('Semua'),
                          ),
                          DropdownMenuItem(
                            value: 'Belum Masak',
                            child: Text('Belum Masak'),
                          ),
                          DropdownMenuItem(
                            value: 'Masak',
                            child: Text('Masak'),
                          ),
                          DropdownMenuItem(
                            value: 'Terlalu Masak',
                            child: Text('Terlalu Masak'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedFilter = value!;
                          });
                        },
                      ),
                    ),
                  ),

                  // const SizedBox(width: 12),

                  // GestureDetector(
                  //   onTap: exportHistory,
                  //   child: Container(
                  //     padding: const EdgeInsets.symmetric(
                  //       horizontal: 18,
                  //       vertical: 14,
                  //     ),
                  //     decoration: BoxDecoration(
                  //       color: Colors.white,
                  //       borderRadius: BorderRadius.circular(14),
                  //       border: Border.all(
                  //         color: Colors.grey.shade300,
                  //       ),
                  //     ),
                  //     child: const Row(
                  //       children: [
                  //         Icon(
                  //           Icons.download_outlined,
                  //           size: 20,
                  //         ),
                  //         SizedBox(width: 8),
                  //         Text(
                  //           'Export',
                  //           style: TextStyle(
                  //             fontSize: 16,
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // )
                ],
              ),
              const SizedBox(height: 24),

              ValueListenableBuilder(
                valueListenable: Hive.box('historyBox').listenable(),

                builder: (context, box, _) {

                final entries = box.toMap().entries.toList().reversed.toList();

                final filteredEntries = selectedFilter == 'Semua'
                    ? entries
                    : entries.where(
                        (entry) =>
                            entry.value['label'] == selectedFilter,
                      ).toList();

                  if (filteredEntries.isEmpty) {
                    return Container(
                      width: double.infinity,

                      padding: const EdgeInsets.symmetric(
                        vertical: 60,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),

                      child: const Column(
                        children: [

                          Icon(
                            Icons.history,
                            size: 50,
                            color: Colors.grey,
                          ),

                          SizedBox(height: 16),

                          Text(
                            'Belum ada riwayat',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    children: List.generate(
                      filteredEntries.length,
                      (index) {

                        final item = filteredEntries[index].value;
                        final key = filteredEntries[index].key;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24),

                          child: buildHistoryCard(
                            context: context,
                            box: box,
                            hiveKey: key,
                            imagePath: item['image'],
                            label: item['label'],
                            confidence: item['confidence'],
                            date: item['date'],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHistoryCard({
    required BuildContext context,
    required Box box,
    required dynamic hiveKey,
    required String imagePath,
    required String label,
    required String confidence,
    required String date,
  }) {

    Color labelColor;

    switch (label) {
      case 'Belum Masak':
        labelColor = Colors.orange;
        break;

      case 'Masak':
        labelColor = Colors.green;
        break;

      case 'Terlalu Masak':
        labelColor = Colors.red;
        break;

      default:
        labelColor = Colors.grey;
    }

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
          ),
        ],
      ),

      child: Row(
        children: [

          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(16),

            child: Image.file(
              File(imagePath),
              width: 64,
              height: 64,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          /// INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),

                      decoration: BoxDecoration(
                        color: labelColor,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Text(
                      confidence,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [

                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 12,
                      color: Colors.black54,
                    ),

                    const SizedBox(width: 6),

                    Text(
                      date,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          /// DELETE
          GestureDetector(
            onTap: () async {

              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Hapus Riwayat'),
                    content: const Text(
                      'Yakin ingin menghapus data ini?',
                    ),
                    actions: [

                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, false);
                        },
                        child: const Text('Batal'),
                      ),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context, true);
                        },
                        child: const Text('Hapus'),
                      ),
                    ],
                  );
                },
              );

              if (confirm == true) {
                await box.delete(hiveKey);
              }
            },
            child: const Icon(
              Icons.delete_outline,
              color: Colors.redAccent,
            ),
          ),

          const SizedBox(width: 10),
        ],
      ),
    );
  }
}