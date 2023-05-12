
import 'package:flutter/material.dart';

class AboutUs extends StatefulWidget {
  const AboutUs({super.key});

  @override
  _AboutUsState createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff30BFBF),
        title:Text('AboutUs',
          style: TextStyle(
            color: Color(0xffffffff),
            fontSize: 22, fontFamily: 'serif',
            fontWeight: FontWeight.bold,
          ),) ,

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, '/login');
            },
            child: Text(
              'Se connecter',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                //backgroundColor: Color(0xff97bece),

              ),
            ),
          ),
          IconButton(onPressed:  () {
          Navigator.pushNamed(context, '/home');
          },icon: Icon(Icons.home_outlined,), )


           ,] ),






      body: SingleChildScrollView(
        child: Column(children: [
          Container(
            height: 350,
            width: 950,
            decoration: BoxDecoration(
              image:DecorationImage(
                image:AssetImage('img/amal.jpg'),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              '   Bienvenue au Caval-Héros'
                  ' votre club équestre préféré à Monastir! '
                  'Nous sommes ravis de vous accueillir dans notre monde équestre,'
                  'où les chevaux et les cavaliers se rencontrent pour vivre des aventures inoubliables.'
                  ' Notre club est spécialisé dans les disciplines de saut d\'obstacle,'
                  'd\'endurance et de balades à cheval en mer. Nous offrons également des balades en forêt et sur'
                  'le parcours de golf local.'
                  'Que vous soyez débutant ou expérimenté, notre équipe de professionnels passionnés'
                  'est là pour vous aider à développer votre amour pour les chevaux tout en vous assurant'
                  'une expérience de qualité et en toute sécurité. '
                  'Venez découvrir le monde équestre avec Caval Héros.',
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
                  color: Color(0x4430bfbf),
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
                      'Contactez-nous',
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
                              'Numéro de téléphone : ',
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
                      'Suivez-nous sur les réseaux sociaux',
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
