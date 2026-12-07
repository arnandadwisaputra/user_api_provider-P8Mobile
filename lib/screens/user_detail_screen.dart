import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 36,
              backgroundColor: Colors.deepPurple,
              child: Text(
                user.initial,
                style: const TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              user.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Center(
            child: Text(
              '@${user.username}',
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 20),
          _buildSectionCard(
            title: 'Informasi Kontak',
            children: [
              _buildRow('ID', '${user.id}'),
              _buildRow('Email', user.email),
              _buildRow('Telepon', user.phone),
              _buildRow('Website', user.website),
            ],
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            title: 'Alamat & Geo',
            children: [
              _buildRow('Jalan', user.address.street),
              _buildRow('Suite', user.address.suite),
              _buildRow('Kota', user.address.city),
              _buildRow('Kode Pos', user.address.zipcode),
              _buildRow('Latitude', user.address.geo.lat),
              _buildRow('Longitude', user.address.geo.lng),
            ],
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            title: 'Perusahaan',
            children: [
              _buildRow('Nama', user.company.name),
              _buildRow('Catchphrase', user.company.catchPhrase),
              _buildRow('BS', user.company.bs),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}