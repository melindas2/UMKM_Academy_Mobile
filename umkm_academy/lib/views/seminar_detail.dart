import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:umkm_academy/utils/app_colors.dart';
import 'package:umkm_academy/utils/date_time.dart';
import 'package:umkm_academy/view_model/seminar_view_model.dart';
import 'package:umkm_academy/widgets/button.dart';

class SeminarDetailScreen extends StatefulWidget {
  final String seminarId;

  const SeminarDetailScreen({super.key, required this.seminarId});

  @override
  State<SeminarDetailScreen> createState() => _SeminarDetailScreenState();
}

class _SeminarDetailScreenState extends State<SeminarDetailScreen> {
  @override
  void initState() {
    super.initState();
    //debugPrint('SeminarDetailScreen seminarId: "${widget.seminarId}"'); 
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SeminarViewModel>(
        context,
        listen: false,
      ).fetchSeminarById(widget.seminarId);
    });
  }

  void _handleDaftarSekarang(
    BuildContext context,
    String seminarId,
    bool isEnrolled,
  ) async {
    if (isEnrolled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Anda sudah terdaftar di seminar ini.")),
      );
      return;
    }

    final vm = Provider.of<SeminarViewModel>(context, listen: false);
    final success = await vm.enrollToSeminar(seminarId);

    if (!mounted) return;

    if (success) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Berhasil mendaftar seminar!")),
      );
    } else {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(vm.error ?? "Gagal mendaftar seminar.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        title: const Text("Detail Seminar", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),),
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
            return Center(child: Text("Error: ${vm.error}"));
          }

          // Your ViewModel puts the single fetched seminar into the list
          final seminar = vm.seminars.isNotEmpty ? vm.seminars.first : null;

          if (seminar == null) {
            return const Center(child: Text("Seminar tidak ditemukan"));
          }

          //final bool isEnrolled = seminar.isEnrolled ?? false;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    seminar.image ?? "",
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      "assets/default_seminar_picture.jpg",
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 18.0),
                Text(
                  seminar.seminarName ?? "Seminar",
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),

                // NEW: Date and Location section
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 18,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      seminar.dateTime != null
                          ? "${seminar.dateTime!.day} ${getMonthName(seminar.dateTime!.month)} ${seminar.dateTime!.year} | ${getFormattedTime(seminar.dateTime)} WIB"
                          : "-",
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 18, color: Colors.red),
                    const SizedBox(width: 8),
                    Text("${seminar.locationCity}"),
                  ],
                ),

                const SizedBox(height: 18.0),
                Text(
                  seminar.description ?? "",
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),

                const SizedBox(height: 24),
                // Institution Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFD0D0D0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Penyelenggara",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundImage:
                                (seminar.institutionLogoUrl != null &&
                                    seminar.institutionLogoUrl!.isNotEmpty)
                                ? NetworkImage(seminar.institutionLogoUrl!)
                                : const AssetImage(
                                        "assets/institution_default.jpg",
                                      )
                                      as ImageProvider,
                          ),
                          const SizedBox(width: 12),
                          Text(seminar.institutionName ?? "Lembaga"),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Consumer<SeminarViewModel>(
        builder: (context, vm, child) {
          final seminar = vm.seminars.isNotEmpty ? vm.seminars.first : null;
          if (seminar == null) return const SizedBox.shrink();

          final bool isEnrolled = seminar.isEnrolled ?? false;

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              //color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Button(
                width: double.infinity,
                onTap: vm.isEnrolling
                    ? null // disable while loading
                    : () => _handleDaftarSekarang(
                        context,
                        seminar.id,
                        isEnrolled,
                      ),
                buttonText: isEnrolled
                    ? "Anda Sudah Terdaftar"
                    : "Daftar Seminar",
                color: isEnrolled ? Colors.blueGrey : AppColors.buttonColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
