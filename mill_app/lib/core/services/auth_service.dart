import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SocialAuthResult {
  final User user;
  final bool isNewUser;

  SocialAuthResult({required this.user, required this.isNewUser});
}

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? get currentUserId => _auth.currentUser?.uid;

  User? get currentUser => _auth.currentUser;


  Future<UserCredential> signUp(
      String email, String password, String name) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = cred.user?.uid;
    if (uid == null) throw Exception("User creation failed");

    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return cred;
  }

  Future<UserCredential> signIn(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<bool> requiresEmailVerification() async {
    final user = _auth.currentUser;
    if (user == null) return false;

    final isPassword = user.providerData.any(
          (p) => p.providerId == 'password',
    );

    if (!isPassword) return false;

    await user.reload();
    return !(user.emailVerified);
  }

  Future<User?> signInWithGoogle() async {
    final result = await signInWithGoogleDetailed();
    return result?.user;
  }

  Future<SocialAuthResult?> signInWithGoogleDetailed() async {
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;

    final googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential =
    await _auth.signInWithCredential(credential);

    final user = userCredential.user;
    if (user == null) return null;

    final isNewUser =
        userCredential.additionalUserInfo?.isNewUser ?? false;

    if (isNewUser) {
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'name': user.displayName ?? '',
        'email': user.email ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    return SocialAuthResult(user: user, isNewUser: isNewUser);
  }

  Future<User?> signInWithFacebook() async {
    final result = await signInWithFacebookDetailed();
    return result?.user;
  }

  Future<SocialAuthResult?> signInWithFacebookDetailed() async {
    final result = await FacebookAuth.instance.login(
      permissions: ["public_profile", "email"],
    );

    if (result.status != LoginStatus.success) {
      print("Facebook error: ${result.message}");
      return null;
    }

    final accessToken = result.accessToken!;
    final credential =
    FacebookAuthProvider.credential(accessToken.tokenString);

    final userCredential =
    await _auth.signInWithCredential(credential);

    final user = userCredential.user;
    if (user == null) return null;

    final isNewUser =
        userCredential.additionalUserInfo?.isNewUser ?? false;

    if (isNewUser) {
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'name': user.displayName ?? '',
        'email': user.email ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    return SocialAuthResult(user: user, isNewUser: isNewUser);
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
    await FacebookAuth.instance.logOut();
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<Map<String, dynamic>?> getCurrentUserData() async {
    final uid = currentUserId;
    if (uid == null) return null;

    final doc =
    await _firestore.collection('users').doc(uid).get();

    return doc.data();
  }

  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    final uid = currentUserId;
    if (uid == null) return;

    await _firestore.collection('users').doc(uid).set(
      data,
      SetOptions(merge: true),
    );

    if (data['name'] is String) {
      await _auth.currentUser?.updateDisplayName(data['name']);
    }
  }

  Future<void> updateProfilePic(String imageUrl) async {
    final uid = currentUserId;
    if (uid == null) return;

    await _firestore.collection('users').doc(uid).update({
      'profilePic': imageUrl,
    });
  }

  Future<void> updateCoverPic(String imageUrl) async {
    final uid = currentUserId;
    if (uid == null) return;

    await _firestore.collection('users').doc(uid).update({
      'coverPic': imageUrl,
    });
  }

  Future<String> uploadProfileImage(
      File file, {
        bool isCover = false,
      }) async {
    final uid = currentUserId;
    if (uid == null) throw Exception("User not logged in");

    final path = isCover
        ? 'user_images/${uid}_cover.jpg'
        : 'user_images/$uid.jpg';

    final ref = FirebaseStorage.instance.ref().child(path);

    await ref.putFile(file);
    return await ref.getDownloadURL();
  }
  Future<void> deleteUserDocument(String documentId) async {
    final uid = currentUserId;
    if (uid == null) return;

    await _firestore
        .collection('users')
        .doc(uid)
        .collection('documents')
        .doc(documentId)
        .delete();
  }
}