import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
 
class QuestionScreen extends StatelessWidget {
  final Question question;
  const QuestionScreen({super.key, required this.onAnswerSelected,required this.question});

  final ValueChanged<String> onAnswerSelected;
  // equivelant to void Function(String value)

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Question title
          Align(
            child: Text(
              question.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, color: Colors.white),
            ),
          ),
          const SizedBox(height: 30),

          Expanded(
            child: ListView.builder(
              itemCount: question.possibleAnswers.length,
              itemBuilder: (context,index){
                return ListTile(
                  title: Text(question.possibleAnswers[index]),
                  onTap: ()=> onAnswerSelected(question.possibleAnswers[index]),
                );
              },
            ),
          ),

          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.stretch,
          //   children: question.possibleAnswers.map((answer) {
          //     return QuestionButton(
          //       answer,
          //       onTap: () => onAnswerSelected(answer),
          //     );
          //   }).toList(), 
          // )
        ],
      ),
    );
  }
}

class QuestionButton extends StatelessWidget {
  const QuestionButton(this.title, {super.key, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
          backgroundColor: Colors.blue[300],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        child: Text(title, textAlign: TextAlign.center),
      ),
    );
  }
}
