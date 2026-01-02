import 'package:apppliaction_with_amal/RoundedButtonSignup.dart';
import 'package:flutter/material.dart';
import 'package:apppliaction_with_amal/RoundedIcon.dart';
import 'package:apppliaction_with_amal/text_filed_container_Con.dart';
import 'package:apppliaction_with_amal/rounded_input_field_Com.dart';
import 'package:apppliaction_with_amal/roundedButton.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/widgets.dart' show Document, PageTheme, Font;
class CondidatPage extends StatelessWidget {
  const CondidatPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor:Color(0xff6a22ff),

        body: SingleChildScrollView(

          child: Column(
              children: [
                Stack(
                  children: [
                    ClipPath(
                      clipper: DrawClip2(),
                      child: Container(
                        width: size.width,
                        height: size.height * 0.8,
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                                colors: [Color(0xffffff), Color(0xffCFF4D2)],
                                begin: Alignment.bottomCenter,
                                end: Alignment.bottomRight)),
                      ),
                    ),
                    ClipPath(
                      clipper: DrawClip(),
                      child: Container(
                        width: size.width,
                        height: size.height * 0.8,
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                                colors: [Color(0xff6a22ff), Color(0xffCFF4D2)],

                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight)),
                      ),
                    ),



                    Padding(
                      padding: const EdgeInsets.only(top: 70.0),
                      child: Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(50),
                            topRight: Radius.circular(50),
                            bottomRight: Radius.circular(50),
                            bottomLeft: Radius.circular(50),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            const SizedBox(
                              height: 20,
                            ),
                            const Text(
                              "New work request ",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'OpenSans',
                                  fontSize: 25,
                                  fontWeight: FontWeight.w600),
                            ),
                            Form(
                              child: Column(
                                children: [
                                  
                                  const  RoundedInputField(



                                      hintText: "Age",  icon: Icons.person_add_alt_sharp ),
                                  const   RoundedInputField(



                                      hintText: "job", icon: Icons.house  ),
                                  const   RoundedInputField(

                  hintText: "Framework ", icon: Icons.laptop),

                  ElevatedButton(
  style: ElevatedButton.styleFrom(
    primary: Color(0xFF6A22FF),
  ),
  onPressed: generatePDF,
  child: Text('Générer le PDF'),
),

                                  RoundedButtonSignup(text: 'Add', press: () {


                                  },),
                                 
                                  const SizedBox(
                                    height: 10,
                                  ),

                                  const SizedBox(
                                    height: 20,
                                  ),


                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                )

              ]
          ),

        ),
      ),
    );

  }
}




void generatePDF() {
  try {
    // Get the document directory path
    String documentsDirectory = Directory.current.path;

    // Specify the relative path to the PDF file
    String pdfPath = path.join(documentsDirectory, 'path', 'to', 'pdf', 'file.pdf');

    // Create the directory if it doesn't exist
    Directory pdfDirectory = Directory(path.dirname(pdfPath));
    if (!pdfDirectory.existsSync()) {
      pdfDirectory.createSync(recursive: true);
    }

    // Code to generate the PDF and save it to the specified path
    File pdfFile = File(pdfPath);
    // Rest of the code to generate the PDF...

    // Example: Writing a sample text to the file
    pdfFile.writeAsStringSync('Sample PDF content');

    print('PDF generated successfully!');
  } catch (e) {
    print('Error occurred while generating the PDF: $e');
  }
}




class DrawClip extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height * 0.80);
    path.cubicTo(size.width / 4, size.height, 3 * size.width / 4,
        size.height / 2, size.width, size.height * 0.8);
    path.lineTo(size.width, 0);
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}

class DrawClip2 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height * 0.80);
    path.cubicTo(size.width / 4, size.height, 3 * size.width / 4,
        size.height / 2, size.width, size.height * 0.9);
    path.lineTo(size.width, 0);
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}