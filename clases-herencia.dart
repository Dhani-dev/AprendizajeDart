void main(){
  var persona = Persona("Dani", 20);
  persona.saludar();
  persona.edad = 10;
  print(persona.edad);
  persona.saludar(); //Se sobreescribe la edad

  Empleado empleado = Empleado("Neti", 20, "Desarrollador");
  empleado.saludar();

  fetchData();

  runAfterDelay();

  simuladorLogin("admin", "admin");

  simuladorLogin("admin1", "admin1");

  int? edad = null;
  createUserData("123", "Feli", edad, "Pendiente");

  createUserData2(id: "123", nombre:"Ela", status:"Pendiente");
}

class Persona {
  String nombre;
  int edad;

  Persona(this.nombre, this.edad); //Constructor

  void saludar(){
    print("Hola soy $nombre y tengo $edad años");
  }
}

class Empleado extends Persona {
  String cargo;

  Empleado(String nombre, int edad, this.cargo) : super(nombre, edad);

  @override
  void saludar(){
    print("Hola, soy $nombre, trabajo como $cargo");
  }
}

class Estudiante extends Persona {
  String carrera;

  Estudiante(String nombre, int edad, this.carrera) : super(nombre, edad);

  void estudiar(){
    print("Hola soy $nombre, estoy estudiando $carrera");
  }
}

class Proferor extends Persona {
  String materia;
  
  Proferor(String nombre, int edad, this.materia) : super(nombre, edad);

  void ensenar(){
    print("Hola, soy $nombre, estoy enseñando $materia");
  }
}

mixin Deportista {
  void entrenar() => print("Estoy entrenando");
}

class EstudianteDeportista extends Estudiante with Deportista {
  EstudianteDeportista(String nombre, int edad, String carrera) : super(nombre, edad, carrera);
}

class Animal{
  void eat() => print("Estoy comiendo");
}

class Dog extends Animal{
  void bark() => print("Guau!");
}

mixin Swimmer{
  void swin() => print("Esoy nadando");
}

class Dolphin with Swimmer {}

class Vehicle {
  String marca;
  Vehicle(this.marca);
  
  void pitar() => print("Estoy pitando");
}

class Car extends Vehicle {
  Car(String marca) : super(marca);

  void manejar() => print("Estoy manejando");
}

class Bike extends Vehicle {
  Bike(String marca) : super(marca);

  void honk() => print("$marca hace ring-ring");
}

mixin Electric {
  void cargarBateria() => print("Cargando bateria");
}

mixin BluetoothConnectable {
  void conectarBluettoth() => print("Conectado vía bluetooth");
}

class ElectriCar extends Vehicle with Electric {
  ElectriCar(String marca) : super(marca);
}

class ElectricScooter extends Vehicle with Electric, BluetoothConnectable {
  ElectricScooter(String marca) : super(marca);
}

class ZooAnimal {
  String name;

  ZooAnimal(this.name);

  makeSound() => print("$name hace un sonido");
}

class Mammal extends ZooAnimal {
  Mammal(String name) : super(name);

  @override
  void makeSound() => print("$name hace: Grrrr");
}

class Reptile extends ZooAnimal {
  Reptile(String name) : super(name);

  @override
  void makeSound() => print("$name hace: Sssss");
}

mixin Flyer {
  void fly() => print("Estoy volando");
}

mixin Walker {
  void walk() => print("Estoy caminando");
}

class Duck extends ZooAnimal with Flyer, Walker {
  Duck(String name) : super(name);
}

class Monkey extends ZooAnimal with Walker {
  Monkey(String name) : super(name);
}

void describeZoo(List<ZooAnimal> animals) {
  for(var animal in animals){
    animal.makeSound();
  }
}

abstract class Animal2 {
  makeSound();
  eat();
}

class Cat implements Animal2 {
  @override
  makeSound() => print("miau");

  @override
  eat() => print("Estoy comiendo");
}

Future<void> fetchData() async {
  print("Obteniendo datos del servidor...");

  await Future.delayed(Duration(seconds: 3));

  print("Datos recibidos");
}

Future<void> runAfterDelay() async {
  await Future.delayed(Duration(seconds: 2));
  print("Accion realizada después de 2 segundos");
}

Future<void> simuladorLogin(String usuario, String password) async {
  print("simulando login como usuario $usuario");

  await Future.delayed(Duration(seconds: 3));

  if(usuario == "admin" && password == "admin"){
    print("Login Exitoso. Bienvenido");
  }else {
    print("Credenciales incorrectas");
  }
}

createUserData(String id, String nombre, int? edad, String status) {

}

 void createUserData2({required String id, required String nombre, int? edad, String? status}) {
  
}