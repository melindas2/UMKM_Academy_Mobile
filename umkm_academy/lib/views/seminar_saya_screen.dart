import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/view_model/seminar_view_model.dart';
import 'package:umkm_academy/views/seminar_detail.dart';
import 'package:umkm_academy/widgets/filter_tab.dart';
import 'package:umkm_academy/widgets/seminar_history_card.dart';

class SeminarSayaScreen extends StatefulWidget {
  const SeminarSayaScreen({super.key});

  @override
  State<SeminarSayaScreen> createState() => _SeminarSayaScreenState();
}

class _SeminarSayaScreenState extends State<SeminarSayaScreen> {
  final List<bool> _selectedStatus = [true, false];

  void _handleTabChange(int index) {
    setState(() {
      for (int i = 0; i < _selectedStatus.length; i++) {
        _selectedStatus[i] = i == index;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      Provider.of<SeminarViewModel>(context, listen: false).getSeminarHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text(
          "Riwayat Seminar",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: Consumer<SeminarViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoadingSeminar) {
            return const Center(child: CircularProgressIndicator(
              color: AppColors.buttonColor,
              backgroundColor: AppColors.primary,
            ));
          }

          if (vm.error != null) {
            return Center(child: Text(vm.error!));
          }

          final bool showPast = _selectedStatus[1];

          final filteredSeminars = vm.seminars.where((seminar) {
            if (showPast) {
              return seminar.isUpcoming == false;
            } else {
              return seminar.isUpcoming == true;
            }
          }).toList();

          filteredSeminars.sort((a, b) {
            final aTime = a.dateTime ?? DateTime(2100);
            final bTime = b.dateTime ?? DateTime(2100);
            return aTime.compareTo(bTime);
          });

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Column(
              children: [
                // Replace the ToggleButtons widget with this
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      FilterTabItem(
                        label: 'Akan Datang',
                        isActive: _selectedStatus[0],
                        onTap: () => _handleTabChange(0),
                      ),
                      FilterTabItem(
                        label: 'Selesai',
                        isActive: _selectedStatus[1],
                        onTap: () => _handleTabChange(1),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: filteredSeminars.isEmpty
                      ? const Center(child: Text("Tidak ada riwayat seminar"))
                      : ListView.separated(
                          itemCount: filteredSeminars.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final seminar = filteredSeminars[index];

                            return SeminarHistoryCard(
                              imageUrl: seminar.image ?? "", // adjust if exists
                              text1: seminar.seminarName ?? "",
                              text2: seminar.locationCity ?? "",
                              text3: seminar.seminarDate ?? "",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ChangeNotifierProvider(
                                      create: (_) => SeminarViewModel(),
                                      child: SeminarDetailScreen(
                                        seminarId: seminar.seminarId,
                                      ),
                                    ),
                                  ),
                                );
                              },
                              onDelete: () async {
                                final confirm = await showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title: const Text("Hapus Riwayat"),
                                    content: const Text(
                                      "Yakin ingin menghapus riwayat seminar ini?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, false),
                                        child: const Text("Batal"),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, true),
                                        child: const Text(
                                          "Hapus",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                                if (confirm == true) {
                                  final success = await vm.unenrollSeminar(
                                    seminar.seminarId,
                                  );

                                  if (!context.mounted) return;

                                  if (success) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Riwayat berhasil dihapus",
                                        ),
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          vm.error ?? "Terjadi kesalahan",
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
