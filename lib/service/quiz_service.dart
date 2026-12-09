import 'package:w9_practice/model/player_answer.dart';

import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;
  List<PlayerAnswer> playerAnswer = [];

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id:"1",
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id:"2",
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  void setPlayerAnswer(String questionId, String choiceId){
    PlayerAnswer p = PlayerAnswer(questionId: questionId, answerId: choiceId);
    playerAnswer.add(p);
  }


  int get score {
    int correct = 0;
    
    for (PlayerAnswer a in playerAnswer) {
      Question q = quiz.questions.firstWhere((e)=>e.id == a.questionId);

      if(a.answerId == q.goodAnswer){
        correct ++;
      }
    }

    return correct;
  }

  void reset(){
    playerAnswer.clear();
  }
}
