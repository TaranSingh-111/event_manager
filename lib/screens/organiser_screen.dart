import 'package:event_manager/features/admin/admin_controller.dart';
import 'package:event_manager/features/auth/auth_controller.dart';
import 'package:event_manager/features/organiser/organiser_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class OrganiserScreen extends StatelessWidget {
  OrganiserScreen({super.key});

 // final AdminController admin = Get.find();
  final OrganiserController organiser = Get.find();
  final AuthController auth = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.purple,
                  Colors.blue
                ]
            )
        ),
        child: SafeArea(
          child: Obx(() => organiser.isLoading.value
              ? const Center(child: CircularProgressIndicator(color: Colors.white,))
              : CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                pinned: true,
                expandedHeight: 120,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    'Organiser Panel',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18
                    ),
                  ),
                  titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
                ),
                actions: [
                  IconButton(
                    onPressed: auth.logout,
                    icon: const Icon(Icons.logout, color: Colors.red,),
                  )
                ],
              ),
              //Overview section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _OverviewWidget(),
                ),
              ),

              //Events Section
              SliverToBoxAdapter(
                child: _SectionHeader(
                  title: 'Events',
                  onAdd: () => _showAddBottomSheet(
                    context,
                    title: 'Add Events',
                    hint: 'Event name',
                    onAdd: (name) => organiser.addEvent(name),
                  ),
                ),
              ),
              //Event list
              Obx(() => SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) => _PersonCard(
                    name: organiser.events[index],
                    icon: Icons.person_outline,
                    color: const Color(0xFF6A11CB),
                  ),
                  childCount: organiser.events.length,
                ),
              )),

              //Attender Section
              SliverToBoxAdapter(
                child: _SectionHeader(
                  title: 'Attenders',
                  onAdd: () => _showAddBottomSheet(
                    context,
                    title: 'Add Attender',
                    hint: 'Attender name',
                    onAdd: (name) => organiser.addAttender(name),
                  ),
                ),
              ),
              //Attender List
              Obx(() => SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) => _PersonCard(
                    name: organiser.attenders[index],
                    icon: Icons.people_outline,
                    color: const Color(0xFF2575FC),
                  ),
                  childCount: organiser.attenders.length,
                ),
              )),
              const SliverToBoxAdapter(
                child: SizedBox(height: 32),
              ),
            ],
          )
          ),
        ),
      ),
    );
  }
  void _showAddBottomSheet(
      BuildContext context, {
        required String title,
        required String hint,
        required Function(String) onAdd,
      }) {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6A11CB),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: hint,
                  filled: true,
                  fillColor: Colors.grey.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                        color: Color(0xFF6A11CB), width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      onAdd(controller.text);
                      Get.back();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6A11CB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Add',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _OverviewWidget extends StatelessWidget {

  final AdminController admin = Get.find();
  final OrganiserController organiser = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'Events',
            count: organiser.events.length,
            color: Colors.purple.shade100,
            icon: Icons.person,
            iconColor: Colors.grey,
          ),
        ),
        const SizedBox(width: 16,),
        Expanded(
          child: _StatCard(
            title: 'Attenders',
            count: admin.attenders.length,
            color: Colors.blue.shade100,
            icon: Icons.person,
            iconColor: Colors.grey,
          ),
        )
      ],
    ));
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final int count;
  final IconData icon;
  final Color color;
  final Color iconColor;

  const _StatCard({
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
    required this.iconColor
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4)
            )
          ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24,),
          ),
          const SizedBox(height: 12,),
          Text(
              '$count',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              )
          ),
          Text(
            title,
            style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600
            ),
          )
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onAdd;
  const _SectionHeader({required this.title, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white
            ),
          ),
          GestureDetector(
              onTap: onAdd,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white38),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.add, color: Colors.white, size: 18),
                    SizedBox(width: 4),
                    Text(
                      'Add New',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )
          )
        ],
      ),
    );
  }
}

class _PersonCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;

  const _PersonCard({
    required this.name,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Text(
            name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A2E),
            ),
          ),
        ],
      ),
    );
  }
}




