import 'package:devlog/utilities/app_assets/app_asset.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SizedBox(
        height: size.height,
        width: size.width,
        child: Stack(
          children: [
            SizedBox(
              height: size.height,
              width: size.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: size.height * 0.3,
                    width: size.width,
                    decoration: const BoxDecoration(
                        gradient: LinearGradient(colors: [
                      Color(0xFF6fa7fe),
                      Color(0xFF1a1e75)
                    ])),
                  ),
                  SizedBox(height: size.height * 0.12,),
                  Text("Shubham Tiwari", style: MyAppTextStyles.appMainTextStylesbold24)
                ],
              ),
            ),
            Positioned(
              top: size.height * 0.2,
              left: size.width * 0.1,
              child: Container(
                height: size.height * 0.2,
                width: size.height * 0.2,
                // color: Colors.amber,
                padding: const EdgeInsets.all(1),
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.all(Radius.circular(size.height * 0.1)),
                  color: Colors.white,
                ),
                child: Center(child: Image.asset(MyAppAssets.avatar,fit: BoxFit.contain,)),
              ),
            ),
            Positioned(
              top: 5,
              left: 5,
              child: InkWell(
                onTap: (){
                  Navigator.pop(context);
                },
              child: const Icon(Icons.arrow_back_outlined,size: 30,color: Colors.white,)))
          ],
        ),
      ),
    );
  }
}
