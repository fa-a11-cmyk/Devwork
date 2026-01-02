import 'package:flutter/material.dart';

class FAQPage extends StatelessWidget {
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
                  'FAQ ',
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
      body: ListView(
        children: <Widget>[
          FAQItem(
            question: 'What is the purpose of the application?',
            answer:
            'The purpose of the application is to facilitate the management of IT professionals by providing a collaborative platform that connects them with job providers, streamlining the process of job offers and work assignments.'          ),
          FAQItem(
            question: 'How will the application facilitate access and information retrieval for each user?',
            answer:
            'The application will provide easy access to information for each user through user-friendly interfaces and intuitive navigation. It will offer personalized profiles and dashboards where users can view and manage their information, making it convenient to retrieve relevant data.',
          ),
          FAQItem(
              question: 'How will Power BI be implemented in the application?',
              answer:
              ' Power BI will be integrated into the application to create statistics and analytics that can aid in decision-making. It will provide insights and visualizations based on the data collected within the application, helping users make informed choices.',
          ),
          FAQItem(
            question: 'Why did you choose Flutter as the frontend framework?',
            answer:
            ' Flutter was chosen for its speed, smoothness, and cross-platform compatibility. It allows you to develop applications that can run on multiple digital devices, ensuring a consistent user experience across different platforms.',
          ),
          FAQItem(
            question: 'Which backend framework will you use?',
            answer:
            ' Laravel is the chosen backend framework for its compatibility with various operating systems. This choice makes it easier to enhance and improve the application as it can be deployed on multiple platforms.',
          ),
          // Add more FAQ items as needed
        ],
      ),
    );
  }
}

class FAQItem extends StatefulWidget {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});

  @override
  _FAQItemState createState() => _FAQItemState();
}

class _FAQItemState extends State<FAQItem> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8.0),
      child: ExpansionTile(
        title: Text(
          widget.question,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.0,
          ),
        ),
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              widget.answer,
              style: TextStyle(fontSize: 14.0),
            ),
          ),
        ],
        onExpansionChanged: (expanded) {
          setState(() {
            isExpanded = expanded;
          });
        },
        trailing: Icon(
          isExpanded ? Icons.expand_less : Icons.expand_more,
        ),
      ),
    );
  }
}



class FAQApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAQ App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: FAQPage(),
    );
  }
}
