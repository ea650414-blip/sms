// import 'package:sms/sms.dart' as sms;
import 'dart:io';
import 'dart:convert';

void main(List<String> arguments) {
  StudentManegar themanager = StudentManegar();
  Student student = Student();
  while (true) {
    print('''
 Student Management System
1. Add Student
2. Remove Student
3. Show Students
4. Add Subject to Student
5. Sort Students
6.disp
7. Exit
''');

    print("enter a choice from 1to5");
    int? n = int.parse(stdin.readLineSync()!);
    switch (n) {
      case 1:
        {
          stdout.write("Name: ");
          String name = stdin.readLineSync()!;

          stdout.write("Age: ");
          int age = int.parse(stdin.readLineSync()!);

          stdout.write("ID: ");
          String id = stdin.readLineSync()!;

          stdout.write("Level: ");
          String level = stdin.readLineSync()!;

          themanager.addStudent(Student.r3(name, age, id, level));
          break;
        }
      case 2:
        {
          stdout.write("enter the student id");
          String? id = stdin.readLineSync()!;
          themanager.removeStudent(id);
          break;
        }
      case 3:
        {
          stdout.write("enter the id of the student");
          String? id = stdin.readLineSync()!;
          Student? foundStudent = themanager.getStudent(id);

          if (foundStudent != null) {
            print("--- Student Data ---");
            print("Name: ${foundStudent.name}");
            print("Age: ${foundStudent.age}");
            print("Level: ${foundStudent.gradelevel}");
          } else {
            print("Student not found!");
          }
          break;
        }
      case 4:
        {
          stdout.write("enter the student id to add subject: ");
          String? id = stdin.readLineSync()!.trim();
          Student? s = themanager.getStudent(id);

          if (s != null) {
            stdout.write("enter the subject name");
            String? name = stdin.readLineSync()!;
            stdout.write("enter the subject name");
            double? grade = double.parse(stdin.readLineSync()!);
            s.addSubject(Subject(name, grade));
          } else {
            print("Student not found!");
          }
          break;
        }
      case 5:
        {
          print("1name,2age,3gradelevel");
          int? type = int.parse(stdin.readLineSync()!.trim());
          themanager.sortStudent(type);
        }
        case 6:
    {

    }
      case 7:
        break;
      default:
        print("invalide choice");
    }
  }
}

abstract class Person {
  String? name;
  int? age;
  Person();
  Person.g4(this.name, this.age);
  String to_String() {
    return "the name is $name and the age is $age";
  }

  Map<String, dynamic> toJson() {
    return {'kname': name, 'age': age};
  }
}

class Student extends Person {
  String? student_id;
  String? gradelevel;
  List<Subject?> subjects = [];
  Student();
  Student.r3(String? name, int? age, this.student_id, this.gradelevel)
    : super.g4(name, age);

  void addSubject(Subject? subject) {
    subjects.add(subject);
  }

  void removeSubject(String? name) {
    subjects.removeWhere((e) => e?.name == name);
  }

  void updateSubject(String? subjectname, double? newgrade) {
    for (var subject in subjects) {
      if (subject?.name == subjectname) {
        subject?.name = subjectname;
        subject?.grade = newgrade;
      }
    }
  }

  double? calculateAverage() {
    
      if (subjects.isEmpty) return 0;
      double sum = subjects.fold(0, (pv, s) => pv + s!.grade!);
   return sum / subjects.length; }
    
 

  @override
  String? toString2() {
    super.to_String();
    return "the id is $student_id and the grade level is $gradelevel";
  }
}

class Subject {
  String? name;
  double? grade;
  String toString() {
    return "the name of the subject is$name and the grade of the subject is $grade";
  }

  Subject(this.name, this.grade);
  void ubdateGrade(double? grade) {
    this.grade = grade;
  }
}

class StudentManegar {
  List<Student?> students = [];
  void addStudent(Student student) {
    students.add(student);
  }

  void removeStudent(String? studentid) {
    students.removeWhere((element) => element?.student_id == studentid);
  }

  ubdateStudent(
    String? id,
    String? newname,
    int? newage,
    String? newgradeLevel,
  ) {
    students.forEach((studentt) {
      if (studentt?.student_id == id) {
        studentt?.name = newname;
        studentt?.age = newage;
        studentt?.gradelevel = newgradeLevel;
        print("student ubdated succsefully");
      } else
        () {
          print("student not found");
        };
    });
  }

  Student? getStudent(String? id) {
    try {
      return students.firstWhere((elemant) => elemant?.student_id == id);
    } catch (e) {
      return null;
    }
  }

  void disPlayallstudent() {
    if (students.isEmpty) {
      print("nothing here");
    } else {
      for (var Student in students) {
        print(Student);
      }
    }
  }

  void sortStudent(int? sortType) {
    if (sortType == 1) {
      students.sort((e, w) => e!.name!.compareTo(w!.name!));
    } else if (sortType == 2) {
      students.sort((e, w) => e!.age!.compareTo(w!.age!));
    } else if (sortType == 3) {
      students.sort((e, w) => e!.gradelevel!.compareTo(w!.gradelevel!));
    } else
      () {
        print("nothing");
      };
  }
}
