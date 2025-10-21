import 'package:flutter/material.dart';
import 'package:work_portal/view/screens/employee_screen.dart';

class HRDashboardScreen extends StatelessWidget {
  const HRDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        title: const Text(
          "HR Dashboard",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Colors.indigo,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.indigoAccent,
        label: const Text("Assign Task"),
        icon: const Icon(Icons.add_task),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// -------- Summary Cards Section --------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                SummaryCard(
                  title: "Completed",
                  count: "25",
                  color: Color(0xFFE8F5E9),
                  icon: Icons.check_circle,
                  iconColor: Colors.green,
                ),
                SummaryCard(
                  title: "Pending",
                  count: "10",
                  color: Color(0xFFFFF3E0),
                  icon: Icons.access_time,
                  iconColor: Colors.orange,
                ),
                SummaryCard(
                  title: "In Progress",
                  count: "8",
                  color: Color(0xFFE3F2FD),
                  icon: Icons.rocket_launch,
                  iconColor: Colors.blue,
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// -------- Filters Section --------
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    hint: const Text("Select Date"),
                    items: const [
                      DropdownMenuItem(value: "today", child: Text("Today")),
                      DropdownMenuItem(value: "week", child: Text("This Week")),
                      DropdownMenuItem(value: "month", child: Text("This Month")),
                    ],
                    onChanged: (value) {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    hint: const Text("Status"),
                    items: const [
                      DropdownMenuItem(value: "all", child: Text("All")),
                      DropdownMenuItem(value: "pending", child: Text("Pending")),
                      DropdownMenuItem(value: "completed", child: Text("Completed")),
                    ],
                    onChanged: (value) {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    hint: const Text("Employee"),
                    items: const [
                      DropdownMenuItem(value: "john", child: Text("John")),
                      DropdownMenuItem(value: "emma", child: Text("Emma")),
                      DropdownMenuItem(value: "alex", child: Text("Alex")),
                    ],
                    onChanged: (value) {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// -------- Recent Tasks Table/List --------
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF1F1F1),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Task Title", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("Assigned To", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("Deadline", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("Status", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  /// Example task rows
                  TaskRow("Design UI Layout", "John", "12 Oct", "Pending"),
                  TaskRow("Testing Module", "Emma", "15 Oct", "In Progress"),
                  TaskRow("Prepare Report", "Alex", "16 Oct", "Completed"),

                  TextButton(onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (cxt) => const EmployeeDashboardScreen()));

                  }, child: Text('Next Page')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---------------- Summary Card Widget ----------------
class SummaryCard extends StatelessWidget {
  final String title;
  final String count;
  final Color color;
  final IconData icon;
  final Color iconColor;

  const SummaryCard({
    super.key,
    required this.title,
    required this.count,
    required this.color,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 100,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 28),
            const SizedBox(height: 8),
            Text(
              count,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---------------- Task Row Widget ----------------
class TaskRow extends StatelessWidget {
  final String title;
  final String employee;
  final String deadline;
  final String status;

  const TaskRow(this.title, this.employee, this.deadline, this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (status) {
      case "Completed":
        statusColor = Colors.green.shade100;
        break;
      case "In Progress":
        statusColor = Colors.blue.shade100;
        break;
      default:
        statusColor = Colors.orange.shade100;
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE0E0E0)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(employee),
          Text(deadline),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
