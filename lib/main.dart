// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// // --- CONFIGURATION ---
// const String appScriptUrl = "https://script.google.com/macros/s/AKfycbypLNmQ7rXeYiqjH5yoWlwGMoo-alUHqxUuZGYsq_9D4DfAOfbf396lk_YiEoAg9b75/exec";
// const String protectedFieldPassword = "zas1122";
// const String adminPassword = "zasadmin@";
// // --- END CONFIGURATION ---


// // --- APP COLORS ---
// class AppColors {
//   static const Color primary = Color(0xFF003B46);      // Deep Teal Blue
//   static const Color accent = Color(0xFF07575B);       // Lighter Teal
//   static const Color background = Color(0xFFF5F5F5);   // Light Gray
//   static const Color card = Colors.white;
//   static const Color textPrimary = Color(0xFF333333);   // Dark Gray Text
//   static const Color textSecondary = Color(0xFF666666); // Light Gray Text
//   static const Color error = Color(0xFFD32F2F);         // Red
// }


// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'OM Pharma Monitoring',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         primaryColor: AppColors.primary,
//         scaffoldBackgroundColor: AppColors.background,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: AppColors.primary,
//           primary: AppColors.primary,
//           secondary: AppColors.accent,
//           background: AppColors.background,
//           error: AppColors.error,
//         ),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: AppColors.primary,
//           foregroundColor: Colors.white,
//           elevation: 2,
//           centerTitle: true,
//         ),
//         // --- FIX 1: Changed CardTheme to CardThemeData ---
//         cardTheme: CardThemeData(
//           elevation: 2,
//           margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           color: AppColors.card,
//         ),
//         // --- FIX 2: Cleaned up the ElevatedButtonThemeData ---
//         elevatedButtonTheme: ElevatedButtonThemeData(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: AppColors.accent,
//             foregroundColor: Colors.white,
//             padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             )
//           )
//         ),
//         floatingActionButtonTheme: const FloatingActionButtonThemeData(
//           backgroundColor: AppColors.primary,
//           foregroundColor: Colors.white,
//         ),
//         inputDecorationTheme: InputDecorationTheme(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: AppColors.primary, width: 2),
//           ),
//         ),
//         textTheme: const TextTheme(
//           titleLarge: TextStyle(color: AppColors.textPrimary),
//           bodyMedium: TextStyle(color: AppColors.textSecondary),
//           bodySmall: TextStyle(color: AppColors.textSecondary),
//         ),
//       ),
//       home: const LoginScreen(),
//     );
//   }
// }


// // --- LOGIN SCREEN ---

// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});

//   void _showAdminLoginDialog(BuildContext context) {
//     final passwordController = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Admin Login'),
//           content: TextField(
//             controller: passwordController,
//             obscureText: true,
//             decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
//           ),
//           actions: [
//             TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
//             ElevatedButton(
//               onPressed: () {
//                 if (passwordController.text == adminPassword) {
//                   Navigator.pop(context); // Close the dialog
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(builder: (context) => const HomePage(isAdmin: true)),
//                   );
//                 } else {
//                   Navigator.pop(context); // Close the dialog
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: const Text("Incorrect Admin Password"), backgroundColor: Theme.of(context).colorScheme.error),
//                   );
//                 }
//               },
//               child: const Text('Login'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Pharma Monitoring'),
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(32.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               ElevatedButton.icon(
//                 icon: const Icon(Icons.person),
//                 label: const Text('Employee'),
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 onPressed: () {
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(builder: (context) => const HomePage(isAdmin: false)),
//                   );
//                 },
//               ),
//               const SizedBox(height: 24),
//               ElevatedButton.icon(
//                 icon: const Icon(Icons.admin_panel_settings),
//                 label: const Text('Login as Admin'),
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 onPressed: () {
//                   _showAdminLoginDialog(context);
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // --- HOME PAGE (DATA DISPLAY) ---

// class HomePage extends StatefulWidget {
//   final bool isAdmin;
//   const HomePage({super.key, required this.isAdmin});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   List<dynamic> _entries = [];
//   bool _isLoading = true;
//   bool _isProtectedVisible = false;

//   @override
//   void initState() {
//     super.initState();
//     if (widget.isAdmin) {
//       setState(() {
//         _isProtectedVisible = true;
//       });
//     }
//     _fetchEntries();
//   }

//   Future<void> _fetchEntries() async {
//     setState(() { _isLoading = true; });
//     try {
//       String url = appScriptUrl;

//       if (_isProtectedVisible) {
//         url += "${url.contains('?') ? '&' : '?'}password=$protectedFieldPassword";
//       }

//       final response = await http.get(Uri.parse(url));

//       if (response.statusCode == 200) {
//         final json = jsonDecode(response.body);
//         if (json['status'] == 'success') {
//           setState(() { _entries = json['data']; });
//         }
//       } else {
//         _showError('Failed to load data from server.');
//       }
//     } catch (e) {
//       _showError('Error fetching data: $e');
//     } finally {
//       setState(() { _isLoading = false; });
//     }
//   }

//   Future<void> _addNewEntry(Map<String, dynamic> data) async {
//     setState(() { _isLoading = true; });
//     try {
//       await http.post(
//         Uri.parse(appScriptUrl),
//         body: jsonEncode({
//           "command": "ADD_ROW",
//           "data": data,
//         }),
//       );
//       _fetchEntries();
//     } catch (e) {
//       _showError('Error adding new entry: $e');
//     }
//   }

//   Future<void> _updateEntry(int rowIndex, Map<String, dynamic> data) async {
//     setState(() { _isLoading = true; });
//     try {
//       await http.post(
//         Uri.parse(appScriptUrl),
//         body: jsonEncode({
//           "command": "UPDATE_ROW",
//           "data": data,
//         }),
//       );
//       _fetchEntries();
//     } catch (e) {
//       _showError('Error updating entry: $e');
//     }
//   }

//   Future<void> _requestUpdate(int rowIndex) async {
//     setState(() { _isLoading = true; });
//     try {
//       await http.post(
//         Uri.parse(appScriptUrl),
//         body: jsonEncode({
//           "command": "REQUEST_UPDATE",
//           "data": {"rowNumber": rowIndex},
//         }),
//       );
//       _fetchEntries();
//     } catch (e) {
//       _showError('Error requesting update: $e');
//     }
//   }


//   Future<void> _deleteEntry(int rowIndex) async {
//     setState(() { _isLoading = true; });
//     try {
//       final response = await http.post(
//         Uri.parse(appScriptUrl),
//         body: jsonEncode({
//           "command": "DELETE_ROW",
//           "adminPassword": adminPassword,
//           "data": {"rowNumber": rowIndex},
//         }),
//       );
//       final json = jsonDecode(response.body);
//       if (json['status'] == 'success') {
//         _fetchEntries();
//       } else {
//         _showError('Failed to delete entry: ${json['message']}');
//       }
//     } catch (e) {
//       _showError('Error deleting entry: $e');
//     }
//   }

//   void _showProtectedDataDialog() {
//     final passwordController = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text(_isProtectedVisible ? 'Hide Protected Data' : 'View Protected Data'),
//           content: _isProtectedVisible ? const Text("Do you want to hide the protected data?") : TextField(
//             controller: passwordController,
//             obscureText: true,
//             decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
//           ),
//           actions: [
//             TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
//             ElevatedButton(
//               onPressed: () {
//                 if (_isProtectedVisible) {
//                     setState(() {
//                       _isProtectedVisible = false;
//                       _fetchEntries();
//                     });
//                     Navigator.pop(context);
//                     return;
//                 }

//                 if (passwordController.text == protectedFieldPassword) {
//                   setState(() => _isProtectedVisible = true);
//                   _fetchEntries();
//                   Navigator.pop(context);
//                 } else {
//                   Navigator.pop(context);
//                   _showError("Incorrect Password");
//                 }
//               },
//               child: Text(_isProtectedVisible ? 'Hide' : 'Show'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   String _getTodayDate() {
//     final now = DateTime.now();
//     String pad(int n) => n.toString().padLeft(2, '0');
//     return "${now.year}-${pad(now.month)}-${pad(now.day)}";
//   }

//   void _showAddNewEntryDialog() {
//     final dateController = TextEditingController(text: _getTodayDate());
//     final idController = TextEditingController();
//     final empNameController = TextEditingController();
//     final prescriberController = TextEditingController();
//     final engagementController = TextEditingController();
//     final productController = TextEditingController();
//     final targetController = TextEditingController();
//     final achievementController = TextEditingController();
//     final achievementPctController = TextEditingController();
//     final lastMonthAchPctController = TextEditingController();
//     final dailyRxTargetController = TextEditingController();
//     final rxPrevController = TextEditingController();
//     final salesTodayController = TextEditingController();
//     final totalRxController = TextEditingController();
//     final statusController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Add New Entry'),
//           content: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 TextField(controller: dateController, decoration: const InputDecoration(labelText: 'Date (YYYY-MM-DD)')),
//                 const SizedBox(height: 10),
//                 TextField(controller: idController, decoration: const InputDecoration(labelText: 'ID')),
//                 const SizedBox(height: 10),
//                 TextField(controller: empNameController, decoration: const InputDecoration(labelText: 'Employee Name')),
//                 const SizedBox(height: 10),
//                 TextField(controller: prescriberController, decoration: const InputDecoration(labelText: 'Prescriber Name')),
//                 const SizedBox(height: 10),
//                 if (widget.isAdmin) ...[
//                   TextField(controller: engagementController, decoration: const InputDecoration(labelText: 'Engagement Status')),
//                   const SizedBox(height: 10),
//                 ],
//                 TextField(controller: productController, decoration: const InputDecoration(labelText: 'Focus Product')),
//                 const SizedBox(height: 10),
//                 TextField(controller: targetController, decoration: const InputDecoration(labelText: 'Monthly Target')),
//                 const SizedBox(height: 10),
//                 TextField(controller: achievementController, decoration: const InputDecoration(labelText: 'Achievement')),
//                 const SizedBox(height: 10),
//                 TextField(controller: achievementPctController, decoration: const InputDecoration(labelText: 'Achievement %')),
//                 const SizedBox(height: 10),
//                 TextField(controller: lastMonthAchPctController, decoration: const InputDecoration(labelText: 'Last Month Ach. %')),
//                 const SizedBox(height: 10),
//                 TextField(controller: dailyRxTargetController, decoration: const InputDecoration(labelText: 'Daily Rx Target')),
//                 const SizedBox(height: 10),
//                 TextField(controller: rxPrevController, decoration: const InputDecoration(labelText: 'Rx Previous Day')),
//                 const SizedBox(height: 10),
//                 TextField(controller: salesTodayController, decoration: const InputDecoration(labelText: 'Sales Today')),
//                 const SizedBox(height: 10),
//                 TextField(controller: totalRxController, decoration: const InputDecoration(labelText: 'Total Rx')),
//                 const SizedBox(height: 10),
//                 TextField(controller: statusController, decoration: const InputDecoration(labelText: 'Status')),
//               ],
//             ),
//           ),
//           actions: [
//             TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
//             ElevatedButton(
//               onPressed: () {
//                 if (dateController.text.isEmpty) {
//                   _showError("Date field is mandatory.");
//                   return;
//                 }
//                 final data = {
//                   "date": dateController.text, "id": idController.text, "employeeName": empNameController.text,
//                   "prescriberName": prescriberController.text, "engagementStatus": engagementController.text, "focusProduct": productController.text,
//                   "monthlyTarget": targetController.text, "achievement": achievementController.text, "achievementPercent": achievementPctController.text,
//                   "lastMonthAchievementPercent": lastMonthAchPctController.text, "dailyRxTarget": dailyRxTargetController.text, "rxPreviousDay": rxPrevController.text,
//                   "salesToday": salesTodayController.text, "totalRx": totalRxController.text, "status": statusController.text, "updateStatus": "None"
//                 };
//                 _addNewEntry(data);
//                 Navigator.pop(context);
//               },
//               child: const Text('Add Entry'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _showEditDialog(int rowIndex, dynamic entry) {
//     String getString(String key) {
//         var value = entry[key];
//         if (value == '**********') { return ''; }
//         return value?.toString() ?? '';
//     }

//     final dateController = TextEditingController(text: getString('date'));
//     final idController = TextEditingController(text: getString('id'));
//     final empNameController = TextEditingController(text: getString('employeeName'));
//     final prescriberController = TextEditingController(text: getString('prescriberName'));
//     final engagementController = TextEditingController(text: widget.isAdmin ? getString('engagementStatus') : '');
//     final productController = TextEditingController(text: getString('focusProduct'));
//     final targetController = TextEditingController(text: getString('monthlyTarget'));
//     final achievementController = TextEditingController(text: getString('achievement'));
//     final achievementPctController = TextEditingController(text: getString('achievementPercent'));
//     final lastMonthAchPctController = TextEditingController(text: getString('lastMonthAchievementPercent'));
//     final dailyRxTargetController = TextEditingController(text: getString('dailyRxTarget'));
//     final rxPrevController = TextEditingController(text: getString('rxPreviousDay'));
//     final salesTodayController = TextEditingController(text: getString('salesToday'));
//     final totalRxController = TextEditingController(text: getString('totalRx'));
//     final statusController = TextEditingController(text: getString('status'));
    
//     String currentUpdateStatus = getString('updateStatus');
//     final validStatuses = ['None', 'Pending', 'Approved', 'Declined'];
//     if (currentUpdateStatus.isEmpty || !validStatuses.contains(currentUpdateStatus)) {
//       currentUpdateStatus = 'None';
//     }
//     String dropdownValue = currentUpdateStatus;

//     showDialog(
//       context: context,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setStateInDialog) {
//             return AlertDialog(
//               title: Text(widget.isAdmin ? 'Admin: Edit All Data' : 'Update Entry'),
//               content: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     TextField(controller: dateController, decoration: const InputDecoration(labelText: 'Date (YYYY-MM-DD)')),
//                     const SizedBox(height: 10),
//                     TextField(controller: idController, decoration: const InputDecoration(labelText: 'ID')),
//                     const SizedBox(height: 10),
//                     TextField(controller: empNameController, decoration: const InputDecoration(labelText: 'Employee Name')),
//                     const SizedBox(height: 10),
//                     TextField(controller: prescriberController, decoration: const InputDecoration(labelText: 'Prescriber Name')),
//                     const SizedBox(height: 10),
//                     if (widget.isAdmin) ...[
//                       TextField(controller: engagementController, decoration: const InputDecoration(labelText: 'Engagement Status')),
//                       const SizedBox(height: 10),
//                     ],
//                     TextField(controller: productController, decoration: const InputDecoration(labelText: 'Focus Product')),
//                     const SizedBox(height: 10),
//                     TextField(controller: targetController, decoration: const InputDecoration(labelText: 'Monthly Target')),
//                     const SizedBox(height: 10),
//                     TextField(controller: achievementController, decoration: const InputDecoration(labelText: 'Achievement')),
//                     const SizedBox(height: 10),
//                     TextField(controller: achievementPctController, decoration: const InputDecoration(labelText: 'Achievement %')),
//                     const SizedBox(height: 10),
//                     TextField(controller: lastMonthAchPctController, decoration: const InputDecoration(labelText: 'Last Month Ach. %')),
//                     const SizedBox(height: 10),
//                     TextField(controller: dailyRxTargetController, decoration: const InputDecoration(labelText: 'Daily Rx Target')),
//                     const SizedBox(height: 10),
//                     TextField(controller: rxPrevController, decoration: const InputDecoration(labelText: 'Rx Previous Day')),
//                     const SizedBox(height: 10),
//                     TextField(controller: salesTodayController, decoration: const InputDecoration(labelText: 'Sales Today')),
//                     const SizedBox(height: 10),
//                     TextField(controller: totalRxController, decoration: const InputDecoration(labelText: 'Total Rx')),
//                     const SizedBox(height: 10),
//                     TextField(controller: statusController, decoration: const InputDecoration(labelText: 'Status')),
//                     if (widget.isAdmin) ...[
//                       const SizedBox(height: 10),
//                       DropdownButtonFormField<String>(
//                         value: dropdownValue,
//                         decoration: const InputDecoration(labelText: 'Update Status'),
//                         items: validStatuses.map((String value) {
//                           return DropdownMenuItem<String>(value: value, child: Text(value));
//                         }).toList(),
//                         onChanged: (newValue) {
//                           if (newValue != null) {
//                             setStateInDialog(() { dropdownValue = newValue; });
//                           }
//                         },
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//               actions: [
//                 TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (dateController.text.isEmpty) {
//                       _showError("Date field is mandatory.");
//                       return;
//                     }

//                     final data = {
//                       "rowNumber": rowIndex, "date": dateController.text, "id": idController.text, "employeeName": empNameController.text,
//                       "prescriberName": prescriberController.text, "engagementStatus": widget.isAdmin ? engagementController.text : (entry['engagementStatus'] == '**********' ? '' : getString('engagementStatus')),
//                       "focusProduct": productController.text, "monthlyTarget": targetController.text, "achievement": achievementController.text,
//                       "achievementPercent": achievementPctController.text, "lastMonthAchievementPercent": lastMonthAchPctController.text,
//                       "dailyRxTarget": dailyRxTargetController.text, "rxPreviousDay": rxPrevController.text, "salesToday": salesTodayController.text,
//                       "totalRx": totalRxController.text, "status": statusController.text, "updateStatus": widget.isAdmin ? dropdownValue : "None",
//                     };
//                     _updateEntry(rowIndex, data);
//                     Navigator.pop(context);
//                   },
//                   child: const Text('Save Changes'),
//                 ),
//               ],
//             );
//           }
//         );
//       },
//     );
//   }

//   void _showError(String message) {
//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(message), backgroundColor: Theme.of(context).colorScheme.error),
//       );
//     }
//   }

//   void _logout() {
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (context) => const LoginScreen()),
//       (Route<dynamic> route) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('OM Pharma Monitoring'),
//         actions: [
//           if (!widget.isAdmin)
//             IconButton(
//               icon: Icon(_isProtectedVisible ? Icons.lock_open_rounded : Icons.lock_outline_rounded),
//               tooltip: _isProtectedVisible ? 'Hide Protected Data' : 'View Protected Data',
//               onPressed: _showProtectedDataDialog,
//             ),
//           IconButton(
//             icon: const Icon(Icons.logout),
//             tooltip: 'Logout',
//             onPressed: _logout,
//           ),
//         ],
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               itemCount: _entries.length,
//               itemBuilder: (context, index) {
//                 final entry = _entries[index];
//                 return DataCard(
//                   entry: entry, rowIndex: index, isAdmin: widget.isAdmin,
//                   isProtectedVisible: _isProtectedVisible,
//                   onEdit: (idx) => _showEditDialog(idx, entry),
//                   onRequestUpdate: (idx) => _requestUpdate(idx),
//                   onAdminDelete: (idx) => _deleteEntry(idx),
//                 );
//               },
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _showAddNewEntryDialog,
//         tooltip: 'Add New Entry',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

// // --- WIDGET FOR DISPLAYING DATA ---

// class DataCard extends StatelessWidget {
//   final dynamic entry;
//   final int rowIndex;
//   final bool isAdmin;
//   final bool isProtectedVisible;
//   final Function(int) onEdit;
//   final Function(int) onRequestUpdate;
//   final Function(int) onAdminDelete;

//   const DataCard({
//     super.key,
//     required this.entry,
//     required this.rowIndex,
//     required this.isAdmin,
//     required this.isProtectedVisible,
//     required this.onEdit,
//     required this.onRequestUpdate,
//     required this.onAdminDelete,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final textTheme = Theme.of(context).textTheme;
//     String getString(String key) => entry[key]?.toString() ?? 'N/A';
    
//     Color statusColor;
//     switch(getString('status').toLowerCase()){
//         case 'green': statusColor = Colors.green.shade600; break;
//         case 'red': statusColor = Colors.red.shade600; break;
//         case 'yellow': statusColor = Colors.yellow.shade700; break;
//         case 'blue': statusColor = Colors.blue.shade600; break;
//         default: statusColor = AppColors.textPrimary;
//     }

//     final String updateStatus = getString('updateStatus');
//     Color updateStatusColor = Colors.grey;
//     if (updateStatus.toLowerCase() == 'pending') { updateStatusColor = Colors.orange.shade700; }
//     else if (updateStatus.toLowerCase() == 'approved') { updateStatusColor = Colors.green.shade600; }
//     else if (updateStatus.toLowerCase() == 'declined') { updateStatusColor = Colors.red.shade600; }

//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(getString('date'), style: textTheme.bodySmall),
//             const SizedBox(height: 4),
//             Text(getString('prescriberName'), style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
//             const SizedBox(height: 4),
//             Text("${getString('employeeName')} • ${getString('focusProduct')}", style: textTheme.bodyMedium),
//             if (getString('id').isNotEmpty && getString('id') != 'N/A')
//               Padding(
//                 padding: const EdgeInsets.only(top: 4.0),
//                 child: Text("ID: ${getString('id')}", style: textTheme.bodySmall),
//               ),
            
//             if (isAdmin && updateStatus.isNotEmpty && updateStatus != 'N/A' && updateStatus.toLowerCase() != 'none')
//               Padding(
//                 padding: const EdgeInsets.only(top: 8.0),
//                 child: Chip(
//                   label: Text('Update Status: $updateStatus', style: textTheme.labelSmall?.copyWith(color: Colors.white)),
//                   backgroundColor: updateStatusColor,
//                   padding: const EdgeInsets.all(2),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                   side: BorderSide.none,
//                 ),
//               ),

//             const Divider(height: 24),

//             DataRowWidget(title: 'Status:', value: getString('status'), color: statusColor),
//             DataRowWidget(title: 'Sales Today:', value: getString('salesToday')),
//             DataRowWidget(title: 'Rx Previous Day:', value: getString('rxPreviousDay')),
//             DataRowWidget(title: 'Total Rx:', value: getString('totalRx')),
//             DataRowWidget(title: 'Daily Rx Target:', value: getString('dailyRxTarget')),

//             if (isAdmin)
//               Padding(
//                 padding: const EdgeInsets.only(top: 8.0),
//                 child: DataRowWidget(title: 'Engagement Status:', value: getString('engagementStatus'), color: Colors.indigo.shade600),
//               ),
            
//             const Divider(height: 24),

//             DataRowWidget(title: 'Monthly Target:', value: getString('monthlyTarget')),
//             DataRowWidget(title: 'Achievement:', value: getString('achievement')),
//             DataRowWidget(title: 'Achievement %:', value: "${getString('achievementPercent')}%"),
//             DataRowWidget(title: 'Last Month Ach. %:', value: "${getString('lastMonthAchievementPercent')}%"),

//             const SizedBox(height: 16),
            
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 if (isAdmin) ...[
//                   TextButton.icon(
//                     icon: const Icon(Icons.edit, size: 18),
//                     label: const Text('Edit'),
//                     style: TextButton.styleFrom(foregroundColor: AppColors.accent),
//                     onPressed: () => onEdit(rowIndex),
//                   ),
//                   TextButton.icon(
//                     icon: const Icon(Icons.delete, size: 18),
//                     label: const Text('Delete'),
//                     style: TextButton.styleFrom(foregroundColor: AppColors.error),
//                     onPressed: () => onAdminDelete(rowIndex),
//                   ),
//                 ] else ...[
//                   if (updateStatus.toLowerCase() == 'approved')
//                     TextButton.icon(
//                       icon: const Icon(Icons.update, size: 18),
//                       label: const Text('Update'),
//                       style: TextButton.styleFrom(foregroundColor: AppColors.accent),
//                       onPressed: () => onEdit(rowIndex),
//                     )
//                   else
//                     TextButton.icon(
//                       icon: Icon(
//                         updateStatus.toLowerCase() == 'pending' ? Icons.pending
//                         : (updateStatus.toLowerCase() == 'declined' ? Icons.block : Icons.pending_actions),
//                         size: 18
//                       ),
//                       label: Text(
//                         updateStatus.toLowerCase() == 'pending' ? 'Request Sent'
//                         : (updateStatus.toLowerCase() == 'declined' ? 'Request Declined' : 'Request Update')
//                       ),
//                       style: TextButton.styleFrom(foregroundColor: updateStatus.toLowerCase() == 'declined' ? AppColors.error : AppColors.textPrimary),
//                       onPressed: (updateStatus.toLowerCase() == 'pending' || updateStatus.toLowerCase() == 'declined')
//                         ? null
//                         : () => onRequestUpdate(rowIndex),
//                     ),
//                 ]
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// class DataRowWidget extends StatelessWidget {
//   final String title;
//   final String value;
//   final Color? color;

//   const DataRowWidget({super.key, required this.title, required this.value, this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title, style: Theme.of(context).textTheme.bodyMedium),
//           Text(
//             value,
//             style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold, color: color ?? AppColors.textPrimary),
//           ),
//         ],
//       ),
//     );
//   }
// }








//new code from here::


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// --- CONFIGURATION ---
const String appScriptUrl = "https://script.google.com/macros/s/AKfycbypLNmQ7rXeYiqjH5yoWlwGMoo-alUHqxUuZGYsq_9D4DfAOfbf396lk_YiEoAg9b75/exec";
const String protectedFieldPassword = "zas1122";
const String adminPassword = "zasadmin@";
// --- END CONFIGURATION ---


// --- APP COLORS ---
class AppColors {
  static const Color primary = Color(0xFF003B46);      // Deep Teal Blue
  static const Color accent = Color(0xFF07575B);      // Lighter Teal
  static const Color background = Color(0xFFF5F5F5);  // Light Gray
  static const Color card = Colors.white;
  static const Color textPrimary = Color(0xFF333333);  // Dark Gray Text
  static const Color textSecondary = Color(0xFF666666); // Light Gray Text
  static const Color error = Color(0xFFD32F2F);        // Red
}


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pharma Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
          background: AppColors.background,
          error: AppColors.error,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          color: AppColors.card,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            )
          )
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(color: AppColors.textPrimary),
          bodyMedium: TextStyle(color: AppColors.textSecondary),
          bodySmall: TextStyle(color: AppColors.textSecondary),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}


// --- LOGIN SCREEN ---

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  void _showAdminLoginDialog(BuildContext context) {
    final passwordController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Admin Login'),
          content: TextField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (passwordController.text == adminPassword) {
                  Navigator.pop(context); // Close the dialog
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage(isAdmin: true)),
                  );
                } else {
                  Navigator.pop(context); // Close the dialog
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: const Text("Incorrect Admin Password"), backgroundColor: Theme.of(context).colorScheme.error),
                  );
                }
              },
              child: const Text('Login'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pharma Monitoring'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.person),
                label: const Text('Employee'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage(isAdmin: false)),
                  );
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                icon: const Icon(Icons.admin_panel_settings),
                label: const Text('Login as Admin'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  _showAdminLoginDialog(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- HOME PAGE (DATA DISPLAY) ---

class HomePage extends StatefulWidget {
  final bool isAdmin;
  const HomePage({super.key, required this.isAdmin});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> _entries = [];
  bool _isLoading = true;
  bool _isProtectedVisible = false;

  @override
  void initState() {
    super.initState();
    if (widget.isAdmin) {
      setState(() {
        _isProtectedVisible = true;
      });
    }
    _fetchEntries();
  }

  Future<void> _fetchEntries() async {
    setState(() { _isLoading = true; });
    try {
      String url = appScriptUrl;

      if (_isProtectedVisible) {
        url += "${url.contains('?') ? '&' : '?'}password=$protectedFieldPassword";
      }

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['status'] == 'success') {
          setState(() { _entries = json['data']; });
        }
      } else {
        _showError('Failed to load data from server.');
      }
    } catch (e) {
      _showError('Error fetching data: $e');
    } finally {
      setState(() { _isLoading = false; });
    }
  }

  Future<void> _addNewEntry(Map<String, dynamic> data) async {
    setState(() { _isLoading = true; });
    try {
      await http.post(
        Uri.parse(appScriptUrl),
        body: jsonEncode({
          "command": "ADD_ROW",
          "data": data,
        }),
      );
      _fetchEntries();
    } catch (e) {
      _showError('Error adding new entry: $e');
    }
  }

  Future<void> _updateEntry(int rowIndex, Map<String, dynamic> data) async {
    setState(() { _isLoading = true; });
    try {
      await http.post(
        Uri.parse(appScriptUrl),
        body: jsonEncode({
          "command": "UPDATE_ROW",
          "data": data,
        }),
      );
      _fetchEntries();
    } catch (e) {
      _showError('Error updating entry: $e');
    }
  }

  Future<void> _requestUpdate(int rowIndex) async {
    setState(() { _isLoading = true; });
    try {
      await http.post(
        Uri.parse(appScriptUrl),
        body: jsonEncode({
          "command": "REQUEST_UPDATE",
          "data": {"rowNumber": rowIndex},
        }),
      );
      _fetchEntries();
    } catch (e) {
      _showError('Error requesting update: $e');
    }
  }


  Future<void> _deleteEntry(int rowIndex) async {
    setState(() { _isLoading = true; });
    try {
      final response = await http.post(
        Uri.parse(appScriptUrl),
        body: jsonEncode({
          "command": "DELETE_ROW",
          "adminPassword": adminPassword,
          "data": {"rowNumber": rowIndex},
        }),
      );
      final json = jsonDecode(response.body);
      if (json['status'] == 'success') {
        _fetchEntries();
      } else {
        _showError('Failed to delete entry: ${json['message']}');
      }
    } catch (e) {
      _showError('Error deleting entry: $e');
    }
  }

  void _showProtectedDataDialog() {
    final passwordController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(_isProtectedVisible ? 'Hide Protected Data' : 'View Protected Data'),
          content: _isProtectedVisible ? const Text("Do you want to hide the protected data?") : TextField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (_isProtectedVisible) {
                    setState(() {
                      _isProtectedVisible = false;
                      _fetchEntries();
                    });
                    Navigator.pop(context);
                    return;
                }

                if (passwordController.text == protectedFieldPassword) {
                  setState(() => _isProtectedVisible = true);
                  _fetchEntries();
                  Navigator.pop(context);
                } else {
                  Navigator.pop(context);
                  _showError("Incorrect Password");
                }
              },
              child: Text(_isProtectedVisible ? 'Hide' : 'Show'),
            ),
          ],
        );
      },
    );
  }

  String _getTodayDate() {
    final now = DateTime.now();
    String pad(int n) => n.toString().padLeft(2, '0');
    return "${now.year}-${pad(now.month)}-${pad(now.day)}";
  }

  void _showAddNewEntryDialog() {
    final dateController = TextEditingController(text: _getTodayDate());
    final idController = TextEditingController();
    final empNameController = TextEditingController();
    final prescriberController = TextEditingController();
    final engagementController = TextEditingController();
    final productController = TextEditingController();
    final targetController = TextEditingController();
    final achievementController = TextEditingController();
    final achievementPctController = TextEditingController();
    final lastMonthAchPctController = TextEditingController();
    final dailyRxTargetController = TextEditingController();
    final rxPrevController = TextEditingController();
    final salesTodayController = TextEditingController();
    final totalRxController = TextEditingController();
    final statusController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Entry'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: dateController, decoration: const InputDecoration(labelText: 'Date (DD-MM-YYYY)')),
                const SizedBox(height: 10),
                TextField(controller: idController, decoration: const InputDecoration(labelText: 'ID')),
                const SizedBox(height: 10),
                TextField(controller: empNameController, decoration: const InputDecoration(labelText: 'Employee Name')),
                const SizedBox(height: 10),
                TextField(controller: prescriberController, decoration: const InputDecoration(labelText: 'Prescriber Name')),
                const SizedBox(height: 10),
                if (widget.isAdmin) ...[
                  TextField(controller: engagementController, decoration: const InputDecoration(labelText: 'Engagement Status')),
                  const SizedBox(height: 10),
                ],
                TextField(controller: productController, decoration: const InputDecoration(labelText: 'Focus Product')),
                const SizedBox(height: 10),
                TextField(controller: targetController, decoration: const InputDecoration(labelText: 'Monthly Target')),
                const SizedBox(height: 10),
                TextField(controller: achievementController, decoration: const InputDecoration(labelText: 'Achievement')),
                const SizedBox(height: 10),
                TextField(controller: achievementPctController, decoration: const InputDecoration(labelText: 'Achievement %')),
                const SizedBox(height: 10),
                TextField(controller: lastMonthAchPctController, decoration: const InputDecoration(labelText: 'Last Month Ach. %')),
                const SizedBox(height: 10),
                TextField(controller: dailyRxTargetController, decoration: const InputDecoration(labelText: 'Daily Rx Target')),
                const SizedBox(height: 10),
                TextField(controller: rxPrevController, decoration: const InputDecoration(labelText: 'Rx Previous Day')),
                const SizedBox(height: 10),
                TextField(controller: salesTodayController, decoration: const InputDecoration(labelText: 'Sales Today')),
                const SizedBox(height: 10),
                TextField(controller: totalRxController, decoration: const InputDecoration(labelText: 'Total Rx')),
                const SizedBox(height: 10),
                TextField(controller: statusController, decoration: const InputDecoration(labelText: 'Status')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (dateController.text.isEmpty) {
                  _showError("Date field is mandatory.");
                  return;
                }
                final data = {
                  "date": dateController.text, "id": idController.text, "employeeName": empNameController.text,
                  "prescriberName": prescriberController.text, "engagementStatus": engagementController.text, "focusProduct": productController.text,
                  "monthlyTarget": targetController.text, "achievement": achievementController.text, "achievementPercent": achievementPctController.text,
                  "lastMonthAchievementPercent": lastMonthAchPctController.text, "dailyRxTarget": dailyRxTargetController.text, "rxPreviousDay": rxPrevController.text,
                  "salesToday": salesTodayController.text, "totalRx": totalRxController.text, "status": statusController.text, "updateStatus": "None"
                };
                _addNewEntry(data);
                Navigator.pop(context);
              },
              child: const Text('Add Entry'),
            ),
          ],
        );
      },
    );
  }

  void _showEditDialog(int rowIndex, dynamic entry) {
    String getString(String key) {
        var value = entry[key];
        if (value == '**********') { return ''; }
        return value?.toString() ?? '';
    }

    final dateController = TextEditingController(text: getString('date'));
    final idController = TextEditingController(text: getString('id'));
    final empNameController = TextEditingController(text: getString('employeeName'));
    final prescriberController = TextEditingController(text: getString('prescriberName'));
    final engagementController = TextEditingController(text: widget.isAdmin ? getString('engagementStatus') : '');
    final productController = TextEditingController(text: getString('focusProduct'));
    final targetController = TextEditingController(text: getString('monthlyTarget'));
    final achievementController = TextEditingController(text: getString('achievement'));
    final achievementPctController = TextEditingController(text: getString('achievementPercent'));
    final lastMonthAchPctController = TextEditingController(text: getString('lastMonthAchievementPercent'));
    final dailyRxTargetController = TextEditingController(text: getString('dailyRxTarget'));
    final rxPrevController = TextEditingController(text: getString('rxPreviousDay'));
    final salesTodayController = TextEditingController(text: getString('salesToday'));
    final totalRxController = TextEditingController(text: getString('totalRx'));
    final statusController = TextEditingController(text: getString('status'));
    
    String currentUpdateStatus = getString('updateStatus');
    final validStatuses = ['None', 'Pending', 'Approved', 'Declined'];
    if (currentUpdateStatus.isEmpty || !validStatuses.contains(currentUpdateStatus)) {
      currentUpdateStatus = 'None';
    }
    String dropdownValue = currentUpdateStatus;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateInDialog) {
            return AlertDialog(
              title: Text(widget.isAdmin ? 'Admin: Edit All Data' : 'Update Entry'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(controller: dateController, decoration: const InputDecoration(labelText: 'Date (DD-MM-YYYY)')),
                    const SizedBox(height: 10),
                    TextField(controller: idController, decoration: const InputDecoration(labelText: 'ID')),
                    const SizedBox(height: 10),
                    TextField(controller: empNameController, decoration: const InputDecoration(labelText: 'Employee Name')),
                    const SizedBox(height: 10),
                    TextField(controller: prescriberController, decoration: const InputDecoration(labelText: 'Prescriber Name')),
                    const SizedBox(height: 10),
                    if (widget.isAdmin) ...[
                      TextField(controller: engagementController, decoration: const InputDecoration(labelText: 'Engagement Status')),
                      const SizedBox(height: 10),
                    ],
                    TextField(controller: productController, decoration: const InputDecoration(labelText: 'Focus Product')),
                    const SizedBox(height: 10),
                    TextField(controller: targetController, decoration: const InputDecoration(labelText: 'Monthly Target')),
                    const SizedBox(height: 10),
                    TextField(controller: achievementController, decoration: const InputDecoration(labelText: 'Achievement')),
                    const SizedBox(height: 10),
                    TextField(controller: achievementPctController, decoration: const InputDecoration(labelText: 'Achievement %')),
                    const SizedBox(height: 10),
                    TextField(controller: lastMonthAchPctController, decoration: const InputDecoration(labelText: 'Last Month Ach. %')),
                    const SizedBox(height: 10),
                    TextField(controller: dailyRxTargetController, decoration: const InputDecoration(labelText: 'Daily Rx Target')),
                    const SizedBox(height: 10),
                    TextField(controller: rxPrevController, decoration: const InputDecoration(labelText: 'Rx Previous Day')),
                    const SizedBox(height: 10),
                    TextField(controller: salesTodayController, decoration: const InputDecoration(labelText: 'Sales Today')),
                    const SizedBox(height: 10),
                    TextField(controller: totalRxController, decoration: const InputDecoration(labelText: 'Total Rx')),
                    const SizedBox(height: 10),
                    TextField(controller: statusController, decoration: const InputDecoration(labelText: 'Status')),
                    if (widget.isAdmin) ...[
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        value: dropdownValue,
                        decoration: const InputDecoration(labelText: 'Update Status'),
                        items: validStatuses.map((String value) {
                          return DropdownMenuItem<String>(value: value, child: Text(value));
                        }).toList(),
                        onChanged: (newValue) {
                          if (newValue != null) {
                            setStateInDialog(() { dropdownValue = newValue; });
                          }
                        },
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () {
                    if (dateController.text.isEmpty) {
                      _showError("Date field is mandatory.");
                      return;
                    }

                    final data = {
                      "rowNumber": rowIndex, "date": dateController.text, "id": idController.text, "employeeName": empNameController.text,
                      "prescriberName": prescriberController.text, "engagementStatus": widget.isAdmin ? engagementController.text : (entry['engagementStatus'] == '**********' ? '' : getString('engagementStatus')),
                      "focusProduct": productController.text, "monthlyTarget": targetController.text, "achievement": achievementController.text,
                      "achievementPercent": achievementPctController.text, "lastMonthAchievementPercent": lastMonthAchPctController.text,
                      "dailyRxTarget": dailyRxTargetController.text, "rxPreviousDay": rxPrevController.text, "salesToday": salesTodayController.text,
                      "totalRx": totalRxController.text, "status": statusController.text, "updateStatus": widget.isAdmin ? dropdownValue : "None",
                    };
                    _updateEntry(rowIndex, data);
                    Navigator.pop(context);
                  },
                  child: const Text('Save Changes'),
                ),
              ],
            );
          }
        );
      },
    );
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Theme.of(context).colorScheme.error),
      );
    }
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pharma Tracker'),
        actions: [
          if (!widget.isAdmin)
            IconButton(
              icon: Icon(_isProtectedVisible ? Icons.lock_open_rounded : Icons.lock_outline_rounded),
              tooltip: _isProtectedVisible ? 'Hide Protected Data' : 'View Protected Data',
              onPressed: _showProtectedDataDialog,
            ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Data',
            onPressed: _fetchEntries,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _entries.length,
              itemBuilder: (context, index) {
                final entry = _entries[index];
                return DataCard(
                  entry: entry, rowIndex: index, isAdmin: widget.isAdmin,
                  isProtectedVisible: _isProtectedVisible,
                  onEdit: (idx) => _showEditDialog(idx, entry),
                  onRequestUpdate: (idx) => _requestUpdate(idx),
                  onAdminDelete: (idx) => _deleteEntry(idx),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddNewEntryDialog,
        tooltip: 'Add New Entry',
        child: const Icon(Icons.add),
      ),
    );
  }
}

// --- WIDGET FOR DISPLAYING DATA ---

class DataCard extends StatelessWidget {
  final dynamic entry;
  final int rowIndex;
  final bool isAdmin;
  final bool isProtectedVisible;
  final Function(int) onEdit;
  final Function(int) onRequestUpdate;
  final Function(int) onAdminDelete;

  const DataCard({
    super.key,
    required this.entry,
    required this.rowIndex,
    required this.isAdmin,
    required this.isProtectedVisible,
    required this.onEdit,
    required this.onRequestUpdate,
    required this.onAdminDelete,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    String getString(String key) => entry[key]?.toString() ?? 'N/A';
    
    Color statusColor;
    switch(getString('status').toLowerCase()){
        case 'green': statusColor = Colors.green.shade600; break;
        case 'red': statusColor = Colors.red.shade600; break;
        case 'yellow': statusColor = Colors.yellow.shade700; break;
        case 'blue': statusColor = Colors.blue.shade600; break;
        default: statusColor = AppColors.textPrimary;
    }

    final String updateStatus = getString('updateStatus');
    Color updateStatusColor = Colors.grey;
    if (updateStatus.toLowerCase() == 'pending') { updateStatusColor = Colors.orange.shade700; }
    else if (updateStatus.toLowerCase() == 'approved') { updateStatusColor = Colors.green.shade600; }
    else if (updateStatus.toLowerCase() == 'declined') { updateStatusColor = Colors.red.shade600; }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(getString('date'), style: textTheme.bodySmall),
            const SizedBox(height: 4),
            Text(getString('prescriberName'), style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text("${getString('employeeName')} • ${getString('focusProduct')}", style: textTheme.bodyMedium),
            if (getString('id').isNotEmpty && getString('id') != 'N/A')
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text("ID: ${getString('id')}", style: textTheme.bodySmall),
              ),
            
            if (isAdmin && updateStatus.isNotEmpty && updateStatus != 'N/A' && updateStatus.toLowerCase() != 'none')
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Chip(
                  label: Text('Update Status: $updateStatus', style: textTheme.labelSmall?.copyWith(color: Colors.white)),
                  backgroundColor: updateStatusColor,
                  padding: const EdgeInsets.all(2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  side: BorderSide.none,
                ),
              ),

            const Divider(height: 24),

            DataRowWidget(title: 'Status:', value: getString('status'), color: statusColor),
            DataRowWidget(title: 'Sales Today:', value: getString('salesToday')),
            DataRowWidget(title: 'Rx Previous Day:', value: getString('rxPreviousDay')),
            DataRowWidget(title: 'Total Rx:', value: getString('totalRx')),
            DataRowWidget(title: 'Daily Rx Target:', value: getString('dailyRxTarget')),

            if (isAdmin)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: DataRowWidget(title: 'Engagement Status:', value: getString('engagementStatus'), color: const Color.fromARGB(255, 35, 65, 255)),
              ),
            
            const Divider(height: 24),

            DataRowWidget(title: 'Monthly Target:', value: getString('monthlyTarget')),
            DataRowWidget(title: 'Achievement:', value: getString('achievement')),
            DataRowWidget(title: 'Achievement %:', value: "${getString('achievementPercent')}%"),
            DataRowWidget(title: 'Last Month Ach. %:', value: "${getString('lastMonthAchievementPercent')}%"),

            const SizedBox(height: 16),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (isAdmin) ...[
                  TextButton.icon(
                    icon: const Icon(Icons.edit, size: 18),
                    label: const Text('Edit'),
                    style: TextButton.styleFrom(foregroundColor: AppColors.accent),
                    onPressed: () => onEdit(rowIndex),
                  ),
                  TextButton.icon(
                    icon: const Icon(Icons.delete, size: 18),
                    label: const Text('Delete'),
                    style: TextButton.styleFrom(foregroundColor: AppColors.error),
                    onPressed: () => onAdminDelete(rowIndex),
                  ),
                ] else ...[
                  if (updateStatus.toLowerCase() == 'approved')
                    TextButton.icon(
                      icon: const Icon(Icons.update, size: 18),
                      label: const Text('Update'),
                      style: TextButton.styleFrom(foregroundColor: AppColors.accent),
                      onPressed: () => onEdit(rowIndex),
                    )
                  else
                    TextButton.icon(
                      icon: Icon(
                        updateStatus.toLowerCase() == 'pending' ? Icons.pending
                        : (updateStatus.toLowerCase() == 'declined' ? Icons.block : Icons.pending_actions),
                        size: 18
                      ),
                      label: Text(
                        updateStatus.toLowerCase() == 'pending' ? 'Request Sent'
                        : (updateStatus.toLowerCase() == 'declined' ? 'Request Declined' : 'Request Update')
                      ),
                      style: TextButton.styleFrom(foregroundColor: updateStatus.toLowerCase() == 'declined' ? AppColors.error : AppColors.textPrimary),
                      onPressed: (updateStatus.toLowerCase() == 'pending' || updateStatus.toLowerCase() == 'declined')
                        ? null
                        : () => onRequestUpdate(rowIndex),
                    ),
                ]
              ],
            )
          ],
        ),
      ),
    );
  }
}

class DataRowWidget extends StatelessWidget {
  final String title;
  final String value;
  final Color? color;

  const DataRowWidget({super.key, required this.title, required this.value, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold, color: color ?? AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}