import 'package:flutter/material.dart';
import '../../services/storage_service.dart';

enum ApplicationStatus { applied, interview, offer, rejected }

class JobApplication {
  final String id;
  final String jobTitle;
  final String company;
  final String date;
  ApplicationStatus status;

  JobApplication({
    required this.id,
    required this.jobTitle,
    required this.company,
    required this.date,
    required this.status,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'jobTitle': jobTitle,
    'company': company,
    'date': date,
    'status': status.index,
  };

  factory JobApplication.fromMap(Map<String, dynamic> map) => JobApplication(
    id: map['id'],
    jobTitle: map['jobTitle'],
    company: map['company'],
    date: map['date'],
    status: ApplicationStatus.values[map['status']],
  );
}

class ApplicationsScreen extends StatefulWidget {
  const ApplicationsScreen({super.key});

  @override
  State<ApplicationsScreen> createState() => _ApplicationsScreenState();
}

class _ApplicationsScreenState extends State<ApplicationsScreen> {
  final List<JobApplication> _applications = [];
  final _jobTitleController = TextEditingController();
  final _companyController = TextEditingController();
  final _storage = StorageService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadApplications();
  }

  Future<void> _loadApplications() async {
    final data = await _storage.getApplications();
    setState(() {
      _applications.clear();
      _applications.addAll(data.map((a) => JobApplication.fromMap(a)));
      _isLoading = false;
    });
  }

  Future<void> _saveApplications() async {
    await _storage.saveApplications(
      _applications.map((a) => a.toMap()).toList(),
    );
  }

  Color _statusColor(ApplicationStatus status) {
    switch (status) {
      case ApplicationStatus.applied:
        return const Color(0xFF2563EB);
      case ApplicationStatus.interview:
        return const Color(0xFFD97706);
      case ApplicationStatus.offer:
        return const Color(0xFF059669);
      case ApplicationStatus.rejected:
        return const Color(0xFFDC2626);
    }
  }

  String _statusText(ApplicationStatus status) {
    switch (status) {
      case ApplicationStatus.applied:
        return 'Applied';
      case ApplicationStatus.interview:
        return 'Interview';
      case ApplicationStatus.offer:
        return 'Offer';
      case ApplicationStatus.rejected:
        return 'Rejected';
    }
  }

  void _addApplication() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Add Application',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _jobTitleController,
              decoration: const InputDecoration(
                labelText: 'Job Title',
                prefixIcon: Icon(Icons.work_outline),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _companyController,
              decoration: const InputDecoration(
                labelText: 'Company Name',
                prefixIcon: Icon(Icons.business_outlined),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              _jobTitleController.clear();
              _companyController.clear();
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_jobTitleController.text.isNotEmpty &&
                  _companyController.text.isNotEmpty) {
                setState(() {
                  _applications.add(
                    JobApplication(
                      id: DateTime.now().toString(),
                      jobTitle: _jobTitleController.text,
                      company: _companyController.text,
                      date: DateTime.now().toString().substring(0, 10),
                      status: ApplicationStatus.applied,
                    ),
                  );
                });
                await _saveApplications();
                _jobTitleController.clear();
                _companyController.clear();
                if (mounted) Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7C3AED),
              foregroundColor: Colors.white,
            ),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _updateStatus(JobApplication app) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Update Status',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ApplicationStatus.values.map((status) {
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: _statusColor(status).withOpacity(0.1),
                child: Icon(
                  Icons.circle,
                  color: _statusColor(status),
                  size: 16,
                ),
              ),
              title: Text(_statusText(status)),
              onTap: () async {
                setState(() => app.status = status);
                await _saveApplications();
                if (mounted) Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _deleteApplication(String id) async {
    setState(() {
      _applications.removeWhere((app) => app.id == id);
    });
    await _saveApplications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Job Applications'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1E293B),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addApplication,
        backgroundColor: const Color(0xFF7C3AED),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Column(
                children: [
                  // stats row
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        _MiniStat(
                          label: 'Applied',
                          value: _applications
                              .where(
                                (a) => a.status == ApplicationStatus.applied,
                              )
                              .length
                              .toString(),
                          color: const Color(0xFF2563EB),
                        ),
                        const SizedBox(width: 8),
                        _MiniStat(
                          label: 'Interview',
                          value: _applications
                              .where(
                                (a) => a.status == ApplicationStatus.interview,
                              )
                              .length
                              .toString(),
                          color: const Color(0xFFD97706),
                        ),
                        const SizedBox(width: 8),
                        _MiniStat(
                          label: 'Offer',
                          value: _applications
                              .where((a) => a.status == ApplicationStatus.offer)
                              .length
                              .toString(),
                          color: const Color(0xFF059669),
                        ),
                        const SizedBox(width: 8),
                        _MiniStat(
                          label: 'Rejected',
                          value: _applications
                              .where(
                                (a) => a.status == ApplicationStatus.rejected,
                              )
                              .length
                              .toString(),
                          color: const Color(0xFFDC2626),
                        ),
                      ],
                    ),
                  ),

                  // list
                  Expanded(
                    child: _applications.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF5F3FF),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Icon(
                                    Icons.work_outline,
                                    size: 60,
                                    color: Color(0xFF7C3AED),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'No applications yet',
                                  style: TextStyle(
                                    color: Color(0xFF1E293B),
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Tap + to add your first application',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _applications.length,
                            itemBuilder: (context, index) {
                              final app = _applications[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.grey.shade100,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.04),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.all(16),
                                  leading: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: _statusColor(
                                        app.status,
                                      ).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.business_center_outlined,
                                      color: _statusColor(app.status),
                                    ),
                                  ),
                                  title: Text(
                                    app.jobTitle,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1E293B),
                                    ),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 4),
                                      Text(
                                        app.company,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _statusColor(
                                            app.status,
                                          ).withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Text(
                                          _statusText(app.status),
                                          style: TextStyle(
                                            color: _statusColor(app.status),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  trailing: PopupMenuButton(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    itemBuilder: (context) => [
                                      const PopupMenuItem(
                                        value: 'status',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.edit_outlined,
                                              color: Color(0xFF2563EB),
                                            ),
                                            SizedBox(width: 8),
                                            Text('Update Status'),
                                          ],
                                        ),
                                      ),
                                      const PopupMenuItem(
                                        value: 'delete',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                            ),
                                            SizedBox(width: 8),
                                            Text(
                                              'Delete',
                                              style: TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                    onSelected: (value) {
                                      if (value == 'status') {
                                        _updateStatus(app);
                                      } else if (value == 'delete') {
                                        _deleteApplication(app.id);
                                      }
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade100),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
