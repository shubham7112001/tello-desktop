import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:devlog/globals/global.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:track_it/track_it.dart';

class UserEvents {
  static Timer? timer;
  static String encryptedKey = "12345678123456781234567812345678"; // Make it 32 bit long

  static startTakingScreenshot(int cardId, int durationInSeconds) {
    if (timer != null) {
      timer!.cancel();
    }

    timer = Timer.periodic(Duration(seconds: durationInSeconds), (t) {
      getScreenShot(cardId);
    });
  }

  static stopTakingScreenShot() {
    if (timer != null) {
      timer!.cancel();
    }
  }

  static Future<void> getScreenShot(int cardId) async {
    try {
      Directory baseDirectory = await getApplicationSupportDirectory();
      String basePath = baseDirectory.path;

      String cardFolderPath = '$basePath/screenshots/$cardId';
      Directory cardDir = Directory(cardFolderPath);
      if (!await cardDir.exists()) {
        await cardDir.create(recursive: true);
      }
      debugPrint("Screenshot path: $cardFolderPath");

      AppGlobals.databaseHelper.addImgPath(cardId, cardFolderPath);

      String timestamp = DateTime.now().toIso8601String().replaceAll(":", "-");
      String filePath = '$cardFolderPath/$timestamp.enc'; // Use .enc for encrypted files

      Uint8List? imgBytes = await TrackIt.getScreenShot();

      if (imgBytes != null) {
        final key = encrypt.Key.fromUtf8(encryptedKey); // 32 chars
        final iv = encrypt.IV.fromLength(16);
        final encrypter = encrypt.Encrypter(encrypt.AES(key));
        final encrypted = encrypter.encryptBytes(imgBytes, iv: iv);

        File encryptedFile = File(filePath);
        await encryptedFile.writeAsBytes(encrypted.bytes);

        debugPrint('Encrypted screenshot saved: $filePath');
      } else {
        debugPrint('Received null image bytes.');
      }
    } catch (e) {
      debugPrint('Error saving screenshot: $e');
    }
  }

  Future<Uint8List?> getImages(String filePath) async {
    try {
      final encryptedBytes = await File(filePath).readAsBytes();
      final key = encrypt.Key.fromUtf8(encryptedKey);
      final iv = encrypt.IV.fromLength(16); 

      final encrypter = encrypt.Encrypter(encrypt.AES(key));

      final decryptedBytes = encrypter.decryptBytes(
        encrypt.Encrypted(encryptedBytes),
        iv: iv,
      );

      return Uint8List.fromList(decryptedBytes);
    } catch (e) {
      debugPrint('Error decrypting image: $e');
      return null;
    }
  }
}
