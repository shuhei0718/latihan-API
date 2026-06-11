import 'package:dio/dio.dart';
import '../models/siswa_model.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'http://localhost:3000', // Gunakan localhost untuk Chrome/Web
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 3),
  ));

  Future<List<Siswa>> getAllSiswa() async {
    try {
      final response = await _dio.get('/siswa');
      return (response.data as List).map((e) => Siswa.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> createSiswa(Siswa siswa) async {
    try {
      await _dio.post('/siswa', data: siswa.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateSiswa(int id, Siswa siswa) async {
    try {
      await _dio.put('/siswa/$id', data: siswa.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteSiswa(int id) async {
    try {
      await _dio.delete('/siswa/$id');
    } catch (e) {
      rethrow;
    }
  }
}
