import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';



class DashboaredPage extends StatelessWidget {
  void _launchURL() async {
    const url = 'https://app.powerbi.com/view?r=eyJrIjoiY2RhZTRlYTItMGFjZi00MDJiLWExY2UtMzBkMzhiMjgyZDAyIiwidCI6ImRiZDY2NjRkLTRlYjktNDZlYi05OWQ4LTVjNDNiYTE1M2M2MSIsImMiOjl9&pageName=ReportSection'; // Remplacez par l'URL de votre site web
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Impossible de lancer l\'URL : $url';
    }
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
       appBar: PreferredSize(
         preferredSize: Size.fromHeight(kToolbarHeight * 1.5),
         child: Container(
           decoration: BoxDecoration(
             color: Color(0xff6a22ff),
             borderRadius: BorderRadius.only(
               bottomLeft: Radius.circular(320.0),
               bottomRight: Radius.circular(320.0),
               topLeft: Radius.circular(320.0),
               topRight: Radius.circular(320.0),
             ),
             border: Border.all(
               color: Color.fromARGB(255, 252, 246, 244),
               width: 4.0,
             ),
           ),
           child: AppBar(
             title: Row(children: [
               SizedBox(
                 height: 40.0,
                 child: Image.asset(
                   'img/dd.png',
                   width: 150.0,
                   height: 100.0,
                 ),
               ),
               SizedBox(
                 height:20.0,
                 child: Text(
                   'Dashboard ',
                   style: TextStyle(
                     color: Color.fromARGB(255, 252, 249, 248),
                     fontSize: 20,
                     fontFamily: 'serif',
                     fontWeight: FontWeight.bold,
                   ),
                 ),
               ),
             ]),
             elevation: 0.0,
             backgroundColor: Color.fromARGB(0, 235, 244, 245),
           ),
         ),
       ),
        body: Center(
          child: TextButton(
            onPressed: _launchURL,
            child: Text('Show dashboard DevWork',  style: TextStyle(
              fontSize: 20.0,
               color: Color(0xff6a22ff),
              fontWeight: FontWeight.bold,
            ), ),
          ),
        ),

    );
  }
}
