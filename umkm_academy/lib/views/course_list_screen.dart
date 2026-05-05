import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/views/course_detail.dart';
import 'package:umkm_academy/widgets/course_list_card.dart';
import 'package:umkm_academy/widgets/single_select_chip.dart';
import '../view_model/course_view_model.dart';

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({super.key});

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  String selectedCategory = "Semua";

  bool _isSearching = false;
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CourseViewModel()..fetchCourses(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          // Toggle between Text and TextField
          title: _isSearching
              ? TextField(
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: "Cari nama pelajaran...",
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
                  "Daftar Pelajaran",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
          actions: [
            // Add search/close icon
            IconButton(
              icon: Icon(_isSearching ? Icons.close : Icons.search),
              onPressed: () {
                setState(() {
                  _isSearching = !_isSearching;
                  if (!_isSearching) _searchQuery = ""; // Reset search on close
                });
              },
            ),
          ],
        ),
        body: Consumer<CourseViewModel>(
          builder: (context, vm, child) {
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (vm.error != null) {
              return Center(child: Text(vm.error!));
            }

            if (vm.courses.isEmpty) {
              return const Center(child: Text("Tidak ada course"));
            }

            final categories = [
              "Semua",
              ...vm.courses.map((course) {
                // 1. Normalize category to lowercase and trim spaces
                String cat = course.category?.trim().toLowerCase() ?? "";

                // 2. Handle empty/null values
                if (cat.isEmpty) return "non-kategori";

                // 3. Convert to Title Case (Optional: makes "finance" -> "Finance")
                return "${cat[0].toUpperCase()}${cat.substring(1)}";
              }).toSet(), // Now "Finance" and "finance" are merged!
            ];

            final filteredCourses = vm.courses.where((course) {
              final category =
                  course.category?.trim().toLowerCase() ?? "non-kategori";

              final matchesCategory = selectedCategory == "Semua"
                  ? true
                  : category == selectedCategory.toLowerCase();

              final matchesSearch = _searchQuery.isEmpty
                  ? true
                  : course.name.toLowerCase().contains(_searchQuery);

              return matchesCategory && matchesSearch;
            }).toList()
              ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

            return Padding(
              padding: const EdgeInsets.only(left: 12, right: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Chip
                  SizedBox(
                    height: 50,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 5), // Gap size
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        return SingleSelectChip(
                          name: category,
                          isSelected: selectedCategory == category,
                          onSelected: () {
                            setState(() {
                              selectedCategory = category;
                            });
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 7),

                  // Course List
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        await vm.fetchCourses();
                      },
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: filteredCourses.length,
                        separatorBuilder: (context, index) => const Divider(
                          color: Color(0xFFD9D9D9),
                          thickness: 1,
                          height: 25,
                        ),
                        itemBuilder: (context, index) {
                          final course = filteredCourses[index];

                          return CourseListCard(
                            imageUrl: course.image,
                            text1: course.name,
                            text2:
                                course.institutionName ??
                                "Nama Instansi Tidak Tersedia",
                            text3: course.category ?? "Non-kategori",
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ChangeNotifierProvider(
                                    create: (_) =>
                                        CourseViewModel()
                                          ..fetchCourseById(course.id),
                                    child: CourseDetailScreen(
                                      courseId: course.id,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
