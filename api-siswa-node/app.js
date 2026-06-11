const express = require("express");
const mysql = require("mysql2");
const cors = require("cors");
const bodyParser = require("body-parser");

const app = express();
app.use(cors());
app.use(bodyParser.json());

// --- KONEKSI KE MYSQL ---
const db = mysql.createConnection({
    host: "localhost",
    user: "root",
    password: "",
    database: "db_sekolah",
});

db.connect((err) => {
    if (err) {
        console.error("Gagal terhubung ke MySQL:", err.message);
        return;
    }
    console.log("Terhubung ke MySQL!");
});

// --- ROUTES ---

// 1. Ambil semua data siswa
app.get("/siswa", (req, res) => {
    const sql = "SELECT * FROM siswa";
    db.query(sql, (err, results) => {
        if (err) return res.status(500).json({ message: err.message });
        res.json(results);
    });
});

// 2. Ambil satu data siswa berdasarkan ID
app.get("/siswa/:id", (req, res) => {
    const { id } = req.params;
    const sql = "SELECT * FROM siswa WHERE id = ?";
    db.query(sql, [id], (err, result) => {
        if (err) return res.status(500).json({ message: err.message });
        if (result.length === 0) return res.status(404).json({ message: "Siswa tidak ditemukan" });
        res.json(result[0]);
    });
});

// 3. Tambah data siswa
app.post("/siswa", (req, res) => {
    const { nama, nis, kelas } = req.body;
    if (!nama || !nis) return res.status(400).json({ message: "Nama dan NIS wajib diisi" });

    const sql = "INSERT INTO siswa (nama, nis, kelas) VALUES (?, ?, ?)";
    db.query(sql, [nama, nis, kelas], (err, result) => {
        if (err) return res.status(500).json({ message: err.message });
        res.status(201).json({ id: result.insertId, nama, nis, kelas });
    });
});

// 4. Update data siswa
app.put("/siswa/:id", (req, res) => {
    const { id } = req.params;
    const { nama, nis, kelas } = req.body;
    const sql = "UPDATE siswa SET nama = ?, nis = ?, kelas = ? WHERE id = ?";
    db.query(sql, [nama, nis, kelas, id], (err, result) => {
        if (err) return res.status(500).json({ message: err.message });
        if (result.affectedRows === 0) return res.status(404).json({ message: "Siswa tidak ditemukan" });
        res.json({ message: "Data siswa berhasil diupdate" });
    });
});

// 5. Hapus data siswa
app.delete("/siswa/:id", (req, res) => {
    const { id } = req.params;
    const sql = "DELETE FROM siswa WHERE id = ?";
    db.query(sql, [id], (err, result) => {
        if (err) return res.status(500).json({ message: err.message });
        if (result.affectedRows === 0) return res.status(404).json({ message: "Siswa tidak ditemukan" });
        res.json({ message: "Data siswa berhasil dihapus" });
    });
});

// Jalankan server
const PORT = 3000;
app.listen(PORT, () => {
    console.log(`Server jalan di port ${PORT}`);
});
