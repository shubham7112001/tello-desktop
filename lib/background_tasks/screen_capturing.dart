import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:screen_capturer/screen_capturer.dart';

class ScreenCapturing{
  static  Timer? timer;

  static captureRegularlyScreenShot(){
    timer = Timer.periodic(const Duration(seconds: 2), (t) async {
      await captureScreenShot();
    });
  }

  static captureScreenShot()async{
    Directory directory = await getApplicationDocumentsDirectory();
    String dateTime = currentDateTime();
    String filePath = '${directory.path}/screenshots/$dateTime.png';
    log(filePath);

    File file = File(filePath);
    CapturedData? capturedData = await screenCapturer.capture(
      mode: CaptureMode.screen, 
      imagePath: filePath,
      copyToClipboard: false,
    );
    log(capturedData!.imageWidth.toString());
    await file.writeAsBytes(capturedData.imageBytes!);
    // CustomFunctions.saveImageBytes(capturedData.imageBytes!);
  }

  static String currentDateTime(){
    DateTime dateTime = DateTime.now();
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String year = dateTime.year.toString();
    String month = twoDigits(dateTime.month);
    String day = twoDigits(dateTime.day);
    String hour = twoDigits(dateTime.hour);
    String minute = twoDigits(dateTime.minute);
    String second = twoDigits(dateTime.second);

    return 'd${year}e${month}v${day}l${hour}o${minute}g$second';

  }

  static Future<void> saveImageBytes(Uint8List? imageBytes) async {
    Directory directory = await getApplicationDocumentsDirectory();

    String filePath = '${directory.path}/screenshots/${DateTime.now()}.png';
    log(filePath);

    File file = File(filePath);
    if(imageBytes!=null)await file.writeAsBytes(imageBytes);

    log('File saved at: $filePath');
  }

  static closeCapturingScreenshot(){
    if(timer != null){
      timer!.cancel();
    }
  }
}