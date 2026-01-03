import 'dart:io';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/constants.dart';
import '../../widgets/custom_gradient_bg.dart';

class ProfileViewScreen extends StatefulWidget {
  const ProfileViewScreen({super.key});

  @override
  State<ProfileViewScreen> createState() => _ProfileViewScreenState();
}

class _ProfileViewScreenState extends State<ProfileViewScreen> {
  final _supabase = Supabase.instance.client;
  final _nomController = TextEditingController();
  final _adresseController = TextEditingController();
  String? _email;
  String? _photoUrl;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  // Chargement des données depuis la table 'profils'
  Future<void> _loadProfile() async {
    final user = _supabase.auth.currentUser;
    if (user != null) {
      final data = await _supabase.from('profils').select().eq('id', user.id).single();
      setState(() {
        _email = data['email'];
        _nomController.text = data['nom'] ?? '';
        _adresseController.text = data['adresse'] ?? '';
        _photoUrl = data['photo_url'];
        _isLoading = false;
      });
    }
  }

  // Fonction pour choisir et uploader une image
  Future<void> _pickAndUploadImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;

    setState(() => _isLoading = true);
    try {
      final file = File(image.path);
      final fileName = '${_supabase.auth.currentUser!.id}.jpg';
      
      // Upload vers le bucket 'avatars'
      await _supabase.storage.from('avatars').upload(fileName, file, fileOptions: const FileOptions(upsert: true));
      
      // Récupération de l'URL publique
      final publicUrl = _supabase.storage.from('avatars').getPublicUrl(fileName);
      
      // Mise à jour de la table profils
      await _supabase.from('profils').update({'photo_url': publicUrl}).eq('id', _supabase.auth.currentUser!.id);
      
      setState(() => _photoUrl = publicUrl);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erreur upload: $e")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Sauvegarde du nom et de l'adresse
  Future<void> _saveProfile() async {
    setState(() => _isLoading = true);
    await _supabase.from('profils').update({
      'nom': _nomController.text,
      'adresse': _adresseController.text,
    }).eq('id', _supabase.auth.currentUser!.id);
    
    setState(() => _isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profil mis à jour !")));
  }

  @override
  Widget build(BuildContext context) {
    return CustomGradientBg(
      child: _isLoading 
      ? const Center(child: CircularProgressIndicator(color: Colors.white))
      : SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Text("MON PROFIL", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              
              // Photo de profil avec changement au clic
              GestureDetector(
                onTap: _pickAndUploadImage,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  backgroundImage: _photoUrl != null ? NetworkImage(_photoUrl!) : null,
                  child: _photoUrl == null ? const Icon(Icons.camera_alt, size: 40, color: SafariColors.primaryDark) : null,
                ),
              ),
              const SizedBox(height: 30),

              // Formulaire
              _buildField("Email (non modifiable)", TextEditingController(text: _email), enabled: false),
              const SizedBox(height: 15),
              _buildField("Nom complet", _nomController),
              const SizedBox(height: 15),
              _buildField("Adresse", _adresseController),
              
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: SafariColors.primaryDark,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: _saveProfile,
                child: const Text("ENREGISTRER LES MODIFICATIONS", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, {bool enabled = true}) {
    return TextField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white.withOpacity(0.9),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}