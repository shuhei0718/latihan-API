import 'package:flutter/material.dart';
import '../models/siswa_model.dart';
import '../services/api_service.dart';

class SiswaViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Siswa> _siswaList = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Siswa> get siswaList => _siswaList;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchSiswa() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _siswaList = await _apiService.getAllSiswa();
    } catch (e) {
      _errorMessage = 'Gagal mengambil data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addSiswa(Siswa siswa) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _apiService.createSiswa(siswa);
      await fetchSiswa();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambah data: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateSiswa(int id, Siswa siswa) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _apiService.updateSiswa(id, siswa);
      await fetchSiswa();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal update data: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteSiswa(int id) async {
    try {
      await _apiService.deleteSiswa(id);
      await fetchSiswa();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus data: $e';
      return false;
    }
  }
}
