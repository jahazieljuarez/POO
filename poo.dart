import 'dart:io';

// Clase Alumno, con sus atributos nombre, edad y matricula
class Alumno {
  final String _nombre;
  final int _edad;
  final String _matricula;

  Alumno(this._nombre, this._edad, this._matricula);

  String get nombre => _nombre;
  int get edad => _edad;
  String get matricula => _matricula;
}

// Clase Materia donde se le dara el nombre
class Materia {
 final String _nombre;

  Materia(this._nombre);

  String get nombre => _nombre;
}

// Clase Inscripcion donde se muestra el nombre del alumno y el nombre de la materia
class Inscripcion {
  void mostrarInscripcion(String alumno, String materia) {
    print("$alumno está inscrito en $materia");
  }
}

void main() {
  print("Ingrese el nombre del alumno:");
  String nombre = stdin.readLineSync()!;

  print("Ingrese la edad del alumno:");
  int edad= int.parse(stdin.readLineSync()!);

  print("Ingrese la matrícula del alumno:");
  String matricula = stdin.readLineSync()!;

  print("Ingrese el nombre de la materia:");
  String nombreMateria = stdin.readLineSync()!;

  Alumno alumno1 = Alumno(nombre, edad, matricula);
  Materia materia1 = Materia(nombreMateria);

  Inscripcion inscripcion1 = Inscripcion();

  print("Nombre: ${alumno1.nombre}");
  print("Edad: ${alumno1.edad}");
  print("Matrícula: ${alumno1.matricula}");
  inscripcion1.mostrarInscripcion(alumno1.nombre, materia1.nombre);
}
