import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/date_time.dart';
import 'package:umkm_academy/view_model/seminar_view_model.dart';
import 'package:umkm_academy/views/seminar_detail.dart';
import 'package:umkm_academy/widgets/course_list_card.dart';

class SeminarListScreen extends StatefulWidget {
  const SeminarListScreen({super.key});

  @override
  State<SeminarListScreen> createState() => _SeminarListScreenState();
}

class _SeminarListScreenState extends State<SeminarListScreen> {
  bool _isSearching = false;
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SeminarViewModel()..fetchSeminars(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: _isSearching
              ? TextField(
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: "Cari nama seminar...",
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.black38),
                  ),
                  style: const TextStyle(color: Colors.black87),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value.toLowerCase();
                    });
                  },
                )
              : const Text(
                  "List Seminar",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
          actions: [
            IconButton(
              icon: Icon(_isSearching ? Icons.close : Icons.search),
              onPressed: () {
                setState(() {
                  _isSearching = !_isSearching;
                  if (!_isSearching) _searchQuery = "";
                });
              },
            ),
          ],
        ),
        body: Consumer<SeminarViewModel>(
          builder: (context, vm, child) {
            if (vm.isLoadingSeminar) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.buttonColor,
                  backgroundColor: AppColors.primary,
                ),
              );
            }

            if (vm.error != null) {
              return Center(child: Text(vm.error!));
            }

            if (vm.seminars.isEmpty) {
              return const Center(child: Text("Tidak ada seminar"));
            }

            final filteredSeminars =
                vm.seminars.where((seminar) {
                  if (_searchQuery.isEmpty) return true;
                  return (seminar.seminarName ?? '').toLowerCase().contains(
                    _searchQuery,
                  );
                }).toList()..sort((a, b) {
                  final aTime = a.dateTime ?? DateTime(2100);
                  final bTime = b.dateTime ?? DateTime(2100);
                  return aTime.compareTo(bTime); // ascending (earliest first)
                });

            if (filteredSeminars.isEmpty) {
              return const Center(
                child: Text(
                  "Seminar tidak ditemukan",
                  style: TextStyle(color: Colors.grey),
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await vm.fetchSeminars();
              },
              child: ListView.separated(
                padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
                itemCount: filteredSeminars.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final seminar = filteredSeminars[index];
                  return CourseListCard(
                    imageUrl: seminar.image,
                    text1: seminar.seminarName,
                    text2: seminar.locationCity,
                    text3: seminar.dateTime != null
                        ? "${seminar.dateTime!.day} ${getMonthName(seminar.dateTime!.month)} ${seminar.dateTime!.year} • ${getFormattedTime(seminar.dateTime)} WIB"
                        : "-",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChangeNotifierProvider(
                            create: (_) => SeminarViewModel(),
                            child: SeminarDetailScreen(seminarId: seminar.id),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
