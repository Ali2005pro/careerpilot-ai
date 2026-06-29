import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  // Save generated resume
  Future<void> saveResume(String resume) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> resumes = prefs.getStringList('resumes') ?? [];
    resumes.insert(
      0,
      jsonEncode({'content': resume, 'date': DateTime.now().toString()}),
    );
    await prefs.setStringList('resumes', resumes);
  }

  // Get all saved resumes
  Future<List<Map<String, dynamic>>> getResumes() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> resumes = prefs.getStringList('resumes') ?? [];
    return resumes.map((r) => jsonDecode(r) as Map<String, dynamic>).toList();
  }

  // Save generated cover letter
  Future<void> saveCoverLetter(String letter) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> letters = prefs.getStringList('cover_letters') ?? [];
    letters.insert(
      0,
      jsonEncode({'content': letter, 'date': DateTime.now().toString()}),
    );
    await prefs.setStringList('cover_letters', letters);
  }

  // Get all saved cover letters
  Future<List<Map<String, dynamic>>> getCoverLetters() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> letters = prefs.getStringList('cover_letters') ?? [];
    return letters.map((l) => jsonDecode(l) as Map<String, dynamic>).toList();
  }

  // Save job applications
  Future<void> saveApplications(List<Map<String, dynamic>> applications) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('applications', jsonEncode(applications));
  }

  // Get job applications
  Future<List<Map<String, dynamic>>> getApplications() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString('applications');
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  // Clear all data
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
