import 'package:flutter/material.dart';

void main() {
  runApp(const EducationApp());
}

class EducationApp extends StatelessWidget {
  const EducationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CGPA & SGPA Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF9FBFB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF81BEB4),
          primary: const Color(0xFF81BEB4),
          secondary: const Color(0xFFFFE082),
          surface: Colors.white,
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black, letterSpacing: 0.5),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
          bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
          labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// --- DATA MODELS ---

class Course {
  final String id;
  String name;
  int credits;
  double gradePoint;
  String gradeLetter;
  int marks;

  Course({
    required this.id,
    required this.name,
    required this.credits,
    required this.gradePoint,
    required this.gradeLetter,
    required this.marks,
  });

  double get creditPoints => gradePoint * credits;
}

class Semester {
  final String id;
  String name;
  List<Course> courses;

  Semester({required this.id, required this.name, List<Course>? courses})
      : courses = courses ?? [];

  double get totalCreditPoints => courses.fold(0.0, (sum, item) => sum + item.creditPoints);
  int get totalCredits => courses.fold(0, (sum, item) => sum + item.credits);
  int get totalMarks => courses.fold(0, (sum, item) => sum + item.marks);

  double get sgpa {
    if (totalCredits == 0) return 0.0;
    return totalCreditPoints / totalCredits;
  }
}

final List<Semester> globalSemesters = [
  Semester(id: '1', name: 'Semester 1'),
];

// --- SCREENS ---

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                const SizedBox(height: 50),
                // 1. App Title
                Text(
                  'CGPA & SGPA Calculator',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: 40),
                // 2. App Logo or Icon
                Container(
                  height: 180,
                  width: 180,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F2F1),
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: const Icon(Icons.calculate_rounded, size: 100, color: Color(0xFF81BEB4)),
                ),
                const SizedBox(height: 40),
                // 3. Short Description
                const Text(
                  'This application helps students calculate their SGPA for each semester and overall CGPA quickly and accurately.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 15, height: 1.5),
                ),
                const SizedBox(height: 50),
                // 4. Navigation Buttons / Options
                _buildActionCard(
                  context,
                  title: 'Calculate SGPA',
                  subtitle: 'Add subjects and credits for a single term',
                  icon: Icons.edit_note_rounded,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SemesterDetailPage(semester: globalSemesters.first)),
                    );
                  },
                ),
                const SizedBox(height: 16),
                _buildActionCard(
                  context,
                  title: 'Calculate CGPA',
                  subtitle: 'View global progress across all semesters',
                  icon: Icons.analytics_rounded,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const DashboardPage()),
                    );
                  },
                ),
                const SizedBox(height: 40),
                // 5. Start / Get Started Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DashboardPage())),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF81BEB4),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: const Text('GET STARTED', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 20),
                // 6. Optional Info Button
                TextButton.icon(
                  onPressed: () => _showGradeScale(context),
                  icon: const Icon(Icons.info_outline_rounded, size: 18),
                  label: const Text('Grade Scale Information'),
                  style: TextButton.styleFrom(foregroundColor: Colors.grey),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade100),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFF1F5F5), borderRadius: BorderRadius.circular(15)),
              child: Icon(icon, color: const Color(0xFF81BEB4)),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  void _showGradeScale(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('COMSATS/HEC Grading Scale'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _GradeRow('A', '3.67 - 4.00', '85+'),
              _GradeRow('A-', '3.34 - 3.66', '80-84'),
              _GradeRow('B+', '3.01 - 3.33', '75-79'),
              _GradeRow('B', '2.67 - 3.00', '71-74'),
              _GradeRow('B-', '2.34 - 2.66', '68-70'),
              _GradeRow('C+', '2.01 - 2.33', '64-67'),
              _GradeRow('C', '1.67 - 2.00', '61-63'),
              _GradeRow('C-', '1.31 - 1.66', '58-60'),
              _GradeRow('D+', '1.01 - 1.30', '54-57'),
              _GradeRow('D', '0.10 - 1.00', '50-53'),
              _GradeRow('F', '0.00', 'Below 50'),
            ],
          ),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
      ),
    );
  }
}

class _GradeRow extends StatelessWidget {
  final String grade;
  final String points;
  final String range;
  const _GradeRow(this.grade, this.points, this.range);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(grade, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(points, style: const TextStyle(color: Color(0xFF81BEB4), fontSize: 13)),
          Text(range, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  double get _totalCgpa {
    double totalPoints = 0;
    int totalCredits = 0;
    for (var sem in globalSemesters) {
      totalPoints += sem.totalCreditPoints;
      totalCredits += sem.totalCredits;
    }
    return totalCredits == 0 ? 0.0 : totalPoints / totalCredits;
  }

  int get _overallTotalCredits => globalSemesters.fold(0, (sum, sem) => sum + sem.totalCredits);
  int get _overallTotalMarks => globalSemesters.fold(0, (sum, sem) => sum + sem.totalMarks);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text('My Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Row(
              children: [
                Text('${globalSemesters.fold(0, (sum, sem) => sum + sem.courses.length)} subjects', style: const TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(width: 15),
                const Icon(Icons.access_time_rounded, size: 14, color: Colors.grey),
                const SizedBox(width: 5),
                const Text('Overall Progress', style: TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 30),
            // CGPA Progress Circle
            Center(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))],
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 140,
                          width: 140,
                          child: CircularProgressIndicator(
                            value: _totalCgpa / 4.0,
                            strokeWidth: 10,
                            backgroundColor: const Color(0xFFF1F5F5),
                            color: const Color(0xFF81BEB4),
                            strokeCap: StrokeCap.round,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('MY CGPA', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.grey, letterSpacing: 1)),
                            Text(_totalCgpa.toStringAsFixed(2), style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: Colors.black)),
                            const Text('TOTAL PROGRESS', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Color(0xFF81BEB4))),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    const Text('Keep it up!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF81BEB4))),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 35),
            const Text('MY PROGRESS', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.grey)),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildMetricCard('Total Credits', _overallTotalCredits.toString(), const Color(0xFFFFE082))),
                const SizedBox(width: 15),
                Expanded(child: _buildMetricCard('Total Marks', _overallTotalMarks.toString(), const Color(0xFFFFCCBC))),
              ],
            ),
            const SizedBox(height: 35),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('SEMESTER BREAKDOWN', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.grey)),
                TextButton.icon(
                  onPressed: () => setState(() {
                    globalSemesters.add(Semester(id: DateTime.now().toString(), name: 'Semester ${globalSemesters.length + 1}'));
                  }),
                  icon: const Icon(Icons.add_circle_outline, size: 18),
                  label: const Text('New Sem', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  style: TextButton.styleFrom(foregroundColor: const Color(0xFF81BEB4)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...globalSemesters.asMap().entries.map((entry) => _buildSemesterTile(entry.value, entry.key)),
            const SizedBox(height: 120),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF81BEB4),
        unselectedItemColor: Colors.grey.shade400,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: Colors.white,
        elevation: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.history_edu_rounded), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: ''),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40, width: 40,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.analytics_rounded, color: color, size: 22),
          ),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.black54)),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black)),
        ],
      ),
    );
  }

  Widget _buildSemesterTile(Semester semester, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ListTile(
        onTap: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (context) => SemesterDetailPage(semester: semester)));
          setState(() {}); 
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          height: 48, width: 48,
          decoration: BoxDecoration(color: const Color(0xFFF1F5F5), borderRadius: BorderRadius.circular(14)),
          child: const Icon(Icons.bookmark_rounded, color: Color(0xFF81BEB4)),
        ),
        title: Text(semester.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
        subtitle: Text('SGPA: ${semester.sgpa.toStringAsFixed(2)} • ${semester.courses.length} Subjects', style: const TextStyle(color: Colors.grey, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
      ),
    );
  }
}

class SemesterDetailPage extends StatefulWidget {
  final Semester semester;
  const SemesterDetailPage({super.key, required this.semester});

  @override
  State<SemesterDetailPage> createState() => _SemesterDetailPageState();
}

class _SemesterDetailPageState extends State<SemesterDetailPage> {
  void _exportSemester() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Exporting ${widget.semester.name} as PDF... (Simulation)'),
        backgroundColor: const Color(0xFF81BEB4),
      ),
    );
  }

  void _addSubject() {
    String name = '';
    int credits = 3;
    int marks = 0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 30, right: 30, top: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Subject', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            const SizedBox(height: 25),
            TextField(
              decoration: InputDecoration(
                labelText: 'Subject Name',
                filled: true,
                fillColor: const Color(0xFFF8FAFA),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              ),
              onChanged: (v) => name = v,
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Credits',
                      filled: true,
                      fillColor: const Color(0xFFF8FAFA),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => credits = int.tryParse(v) ?? 3,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Marks (0-100)',
                      filled: true,
                      fillColor: const Color(0xFFF8FAFA),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => marks = int.tryParse(v) ?? 0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 35),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    String letter = 'F';
                    double gp = 0.0;
                    if (marks >= 85) { letter = 'A'; gp = 4.0; }
                    else if (marks >= 80) { letter = 'A-'; gp = 3.66; }
                    else if (marks >= 75) { letter = 'B+'; gp = 3.33; }
                    else if (marks >= 71) { letter = 'B'; gp = 3.0; }
                    else if (marks >= 68) { letter = 'B-'; gp = 2.66; }
                    else if (marks >= 64) { letter = 'C+'; gp = 2.33; }
                    else if (marks >= 61) { letter = 'C'; gp = 2.0; }
                    else if (marks >= 58) { letter = 'C-'; gp = 1.66; }
                    else if (marks >= 54) { letter = 'D+'; gp = 1.30; }
                    else if (marks >= 50) { letter = 'D'; gp = 1.0; }
                    else { letter = 'F'; gp = 0.0; }

                    widget.semester.courses.add(Course(
                      id: DateTime.now().toString(),
                      name: name.isEmpty ? 'Untitled' : name,
                      credits: credits,
                      gradePoint: gp,
                      gradeLetter: letter,
                      marks: marks,
                    ));
                  });
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF81BEB4),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('SAVE SUBJECT', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.semester.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf_rounded, color: Color(0xFF81BEB4)),
            onPressed: _exportSemester,
            tooltip: 'Export PDF',
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            margin: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF81BEB4),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [BoxShadow(color: const Color(0xFF81BEB4).withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('SEMESTER SGPA', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                    Text(widget.semester.sgpa.toStringAsFixed(2), style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
                  ],
                ),
                _buildSemStat('Credits', widget.semester.totalCredits.toString()),
                _buildSemStat('Marks', widget.semester.totalMarks.toString()),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('SUBJECTS', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.grey)),
                IconButton(onPressed: _addSubject, icon: const Icon(Icons.add_box_rounded, color: Color(0xFF81BEB4))),
              ],
            ),
          ),
          Expanded(
            child: widget.semester.courses.isEmpty
                ? const Center(child: Text('No subjects added yet.', style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: widget.semester.courses.length,
                    itemBuilder: (context, index) {
                      final course = widget.semester.courses[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade100),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 44, width: 44,
                              decoration: BoxDecoration(color: const Color(0xFFF1F5F5), borderRadius: BorderRadius.circular(12)),
                              child: const Icon(Icons.menu_book_rounded, color: Color(0xFF81BEB4), size: 20),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(course.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                                  Text('${course.credits} Cr • ${course.marks} Marks', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(course.gradeLetter, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Color(0xFF81BEB4))),
                                Text('GP: ${course.gradePoint.toStringAsFixed(2)}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
                              ],
                            ),
                            const SizedBox(width: 10),
                            IconButton(
                              icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 20),
                              onPressed: () => setState(() => widget.semester.courses.removeAt(index)),
                            )
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSemStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10)),
      ],
    );
  }
}
