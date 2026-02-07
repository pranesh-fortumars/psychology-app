import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String?> uploadImage(File image) async {
    try {
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference reference = _storage.ref().child('images/$fileName');
      UploadTask uploadTask = reference.putFile(image);
      TaskSnapshot snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  Future<List<String>> listImages() async {
    List<String> imageUrls = [];
    try {
      ListResult result = await _storage.ref().child('images').listAll();
      for (var ref in result.items) {
        String downloadURL = await ref.getDownloadURL();
        imageUrls.add(downloadURL);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return imageUrls;
  }

  Future<void> deleteImage(String imageUrl) async {
    try {
      Reference reference = _storage.refFromURL(imageUrl);
      await reference.delete();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<String?> uploadProfilePicture(File image) async {
    try {
      String fileName = 'profile_picture';
      Reference reference = _storage.ref().child('profile_pictures/$fileName');
      UploadTask uploadTask = reference.putFile(image);
      TaskSnapshot snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  Future<String?> getProfilePicture() async {
    try {
      String fileName = 'profile_picture';
      Reference reference = _storage.ref().child('profile_pictures/$fileName');
      return await reference.getDownloadURL();
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }
}
