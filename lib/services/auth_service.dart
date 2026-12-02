import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;
  Stream<User?> get userStream => _auth.authStateChanges();

  Future<User?> signInWithEmail(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
        email: email.trim(), password: password);
    return result.user;
  }

  Future<User?> registerWithEmail(String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(
        email: email.trim(), password: password);
    return result.user;
  }

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  static Future<void>? _googleInit;

  Future<void> _initGoogle() => _googleInit ??=
      GoogleSignIn.instance.initialize().catchError((Object e) {
        _googleInit = null;
        throw e;
      });

  /// Sai da sessão Google sem bloquear o fluxo se o plugin falhar.
  Future<void> _signOutGoogle() async {
    try {
      await _initGoogle();
      await GoogleSignIn.instance.signOut();
    } catch (_) {}
  }

  /// Abre o login Google. Retorna null se o usuário cancelou.
  Future<OAuthCredential?> _googleCredential() async {
    await _initGoogle();
    final GoogleSignInAccount account;
    try {
      account = await GoogleSignIn.instance.authenticate();
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    }
    return GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
  }

  Future<User?> signInWithGoogle() async {
    final credential = await _googleCredential();
    if (credential == null) return null;
    final result = await _auth.signInWithCredential(credential);
    return result.user;
  }

  Future<(OAuthCredential, String)?> _appleCredential() async {
    final rand = Random.secure();
    final nonce = base64UrlEncode(List.generate(32, (_) => rand.nextInt(256)));
    final hash = sha256.convert(utf8.encode(nonce)).toString();
    try {
      final apple = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email],
        nonce: hash,
      );
      final credential = OAuthProvider('apple.com').credential(
        idToken: apple.identityToken,
        rawNonce: nonce,
        accessToken: apple.authorizationCode,
      );
      return (credential, apple.authorizationCode);
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) return null;
      rethrow;
    }
  }

  Future<User?> signInWithApple() async {
    final apple = await _appleCredential();
    if (apple == null) return null;
    final result = await _auth.signInWithCredential(apple.$1);
    return result.user;
  }

  Future<void> signOut() async {
    await _signOutGoogle();
    await _auth.signOut();
  }

  /// Reautentica pelo provedor do login, apaga os dados via [apagarDados],
  /// revoga o token da Apple e exclui o usuário. A reautenticação vem antes de
  /// apagar qualquer dado, para a conta nunca ficar viva e vazia.
  /// [pedirSenha] é chamado para contas de e-mail/senha.
  /// Retorna false se o usuário cancelou a reautenticação.
  /// Pode lançar [FirebaseAuthException] (ex.: `invalid-credential`, `user-mismatch`).
  Future<bool> deleteAccount(
    Future<void> Function() apagarDados, {
    required Future<String?> Function() pedirSenha,
  }) async {
    final user = _auth.currentUser!;
    final provedores = user.providerData.map((p) => p.providerId).toSet();
    String? appleCode;
    if (provedores.contains('apple.com')) {
      final apple = await _appleCredential();
      if (apple == null) return false;
      await user.reauthenticateWithCredential(apple.$1);
      appleCode = apple.$2;
    } else if (provedores.contains('google.com')) {
      final google = await _googleCredential();
      if (google == null) return false;
      await user.reauthenticateWithCredential(google);
    } else if (provedores.contains('password')) {
      final senha = await pedirSenha();
      if (senha == null || senha.isEmpty) return false;
      await user.reauthenticateWithCredential(
          EmailAuthProvider.credential(email: user.email!, password: senha));
    }
    await apagarDados();
    if (appleCode != null) {
      await _auth.revokeTokenWithAuthorizationCode(appleCode);
    }
    await user.delete();
    await _signOutGoogle();
    return true;
  }
}
