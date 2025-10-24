import 'package:flutter/material.dart';

import 'home_page.dart';

class IntroPage extends StatelessWidget{
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Image.asset('lib/images/logo.png',
                height: 240,),
              ),
              const SizedBox(height: 48,),
              Text(
                'F A N T A S Y',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                    color: Colors.pink,
                ),
              ),
              const SizedBox(height: 24,),
              Text(
                'Brand new Sandals made with Enchanted Magical Items',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48,),
              GestureDetector(
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomePage(),
                )
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.pink[800],
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: const Center(
                    child: Padding(
                      padding: EdgeInsets.all(25.0),
                      child: Text(
                        'S H O P  N O W',
                      style: TextStyle(
                          color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

}