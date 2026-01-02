
import 'package:flutter/material.dart';

class AboutUs extends StatefulWidget {
  const AboutUs({super.key});

  @override
  _AboutUsState createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> with SingleTickerProviderStateMixin {
  @override
  late bool _dark;

  @override
  void initState() {
    super.initState();
    _dark = false;
  }

  Brightness _getBrightness() {
    return _dark ? Brightness.dark : Brightness.light;
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          elevation: 0,
          brightness: _getBrightness(),
          iconTheme: IconThemeData(color: _dark ? Colors.white : Colors.black),
          backgroundColor:  Color(0xff6a22ff),
            title:Text('AboutUs',
              style: TextStyle(
                color: Color(0xffffffff),
                fontSize: 22, fontFamily: 'serif',
                fontWeight: FontWeight.bold,
              ), ),
           // style: TextStyle(color: _dark ? Colors.white : Colors.black),
          actions: <Widget>[
            IconButton(
              icon: Icon(Icons.dark_mode),
              onPressed: () {
                setState(() {
                  _dark = !_dark;
                });
              },
            )
          ],
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          Container(
            height: 350,
            width: 950,
            decoration: BoxDecoration(
              image:DecorationImage(
                image:AssetImage('img/img222.jpg'),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              '   Welcome to our application! We are a dedicated team of developers passionate about creating innovative solutions in the world of technology.'
               ' Our team consists of talented individuals, all pursuing our 3rd year in Business Computing at ISI Mahdia. Our extensive knowledge and expertise in software development have been instrumental in bringing this application to life.'

            'Our goal is to provide you with a user-friendly platform that caters to your specific needs. We understand the importance of efficiency and effectiveness in today fast-paced business environment, which is why we have meticulously crafted this application to streamline your workflow and enhance productivity.'

               ' We value your feedback and continuously work towards improving our application based on your suggestions and requirements. Your satisfaction is our top priority, and we are committed to delivering a reliable and cutting-edge solution that meets your expectations.'

           ' Thank you for choosing our application. We hope you enjoy using it as much as we enjoyed creating it. If you have any questions or need assistance, please do not hesitate to reach out to us. We are here to help and make your experience exceptional.'

               ' Best regards,'
                'The DevWork Team.',
              style: TextStyle(
                // color: Color(0xff97bece),
                backgroundColor: Colors.white.withOpacity(0.8),
                fontSize: 16, fontFamily: 'serif',
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
          SizedBox(height: 30.0),
          Row(
            children: [
              SizedBox(height: 30.0),
              Container(
                margin: EdgeInsets.symmetric(
                  //vertical: 10.0, // Marge de 10 pixels en haut et en bas
                  horizontal:60.0, // Marge de 20 pixels à gauche et à droite
                ),
                alignment: Alignment.center,
                height: 120,
                width: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image:DecorationImage(
                    image:AssetImage('img/fatma.jpg'),
                  ),
                ),
              ),
              SizedBox(width: 10.0), // Ajout d'un SizedBox pour espacer les deux containers
              Container(
                alignment: Alignment.center,
                height: 120,
                width: 80,
                margin: EdgeInsets.symmetric(
                  //vertical: 10.0, // Marge de 10 pixels en haut et en bas
                  horizontal: 60.0, // Marge de 20 pixels à gauche et à droite
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image:DecorationImage(
                    image:AssetImage('img/amal.jpg'),
                  ),
                ),
              ),
            ],
          ),


          SizedBox(height: 30.0),

          Padding(
              padding: const EdgeInsets.all(2.0),
              child: Container(
                decoration: const BoxDecoration(
                  color:  Color.fromARGB(143, 108, 34, 255),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(0),
                    topRight: Radius.circular(0),
                    bottomLeft: Radius.circular(0),
                    bottomRight: Radius.circular(0),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Contact us',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Icon(Icons.phone),
                        SizedBox(width: 10.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Phone number : ',
                              style: TextStyle(fontSize: 16.0,

                              ),
                            ),
                            Text(
                              '+216 51 461 533 ',
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20.0),
                    Text(
                      'Follow us on social media',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {


                          },
                          child: Row(
                            children: [
                              Icon(Icons.facebook),
                              SizedBox(width: 10.0),
                              Text(
                                'Dev Work',
                                style: TextStyle(fontSize: 16.0,),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10.0),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {

                          },
                          child: Row(
                            children: [
                              Icon(Icons.mail_outlined),
                              SizedBox(width: 10.0),
                              Text(
                                'Devwork@gmail.com',
                                style: TextStyle(fontSize: 16.0,),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10.0),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {

                          },
                          child: Row(
                            children: [
                              Icon(Icons.location_on),
                              SizedBox(width: 10.0),
                              Text(
                                'Tunisie ',
                                style: TextStyle(fontSize: 16.0,),
                              ),
                            ],
                          ),

                        ),
                      ],
                    ),
                  ],
                ),
              )  ),
        ]),
      ),
    );
  }
}
