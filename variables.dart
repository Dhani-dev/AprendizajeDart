void main() {
  int edad = 30;
  const int edad2 = 20;
  print(edad);

  String nombre = "Dani";

  var estado = "aprobado";
  estado = "pendiente";

  const nombre2 = "Neti";
  //nombre2 = "Feli"; no se puede

  final fruta = "manzana";
  //fruta = "pera"; no se puede

  final fecha = DateTime.now();
  print(fecha);
  //const fecha2 = DateTime.now(); no se puede

  List<String> frutas = ["Manzanas"];
  frutas.add("Pera");
  print(frutas);

  List<int> numeros = [1, 2, 3];

  dynamic cualquierCosa = 123;
  print(cualquierCosa);
  cualquierCosa = "ahora soy un texto";
  print(cualquierCosa);
  cualquierCosa = true;
  print(cualquierCosa);

  final tiempo = DateTime.now();
  print(tiempo);

  final tiempo2 = DateTime.now();
  print(tiempo2);

  final tiempo3 = tiempo2.add(Duration(hours:1)); //Se agrega una hora más
  print(tiempo3);

  var numeroComoTexto = "123"; //texto
  int numero = int.parse(numeroComoTexto); //pasa a ser entero
  
  double decimal = double.parse("3.14");

  String texto = numero.toString(); //convierte en string

  print(decimal);
  print(texto);

  String apellido = "Agu"; //mutable
  //apellido = null; no se puede

  String? apellido2 = null; //para permitir que algo sea nulo se usa ?

  //List<int> numero2 = [1, 2, null, 3]; no se puede declarar un null dentro de una lista

  List<int?> numeros2 = [];

  int? edadNulleable = null;

  String? mensaje = null;
  print(mensaje); //Para asegurar que el valor no es nulo se pone !

  String? mensaje2 = null;

  String? hola = "hola";
  print("Mensaje que puede ser null: $hola");
  print("Mensaje que puede ser null: ${numero + 3}");

  if(mensaje != null){
    print(mensaje);
  }

  String valorSeguro = mensaje ?? "valor por defecto";
  print(valorSeguro);

  String? nombreUsuario;

  String mostrarUsuario = nombreUsuario ?? "Anonimo";
  print("nombre del usuario: $mostrarUsuario");

  var lista = [1,2,3];
  //lista.add("hola"); no se puede porque a pesar de que la lista sea muable no puede contener varios tipos

  List<dynamic> lista2 = [1, 2, "3"];
  lista2.add("hola");
  print(lista2);

  frutas.add("Freas");

  for(var fruta in frutas) {
    print("fruta: $fruta");
  }

  var conjunto = <String>{"Rojo", "Amarillo", "Azul"};

  var map = {"nombre":"Dani", "Apellido":"Agu"};
  
  Map<String, dynamic> datos = {
    "nombre": "Neti",
    "Edad": 20,
    "Peso": 72,
  };

  Map<dynamic, dynamic> datos2 = {
    "1": 1,
    2: "String",
    3: [1,2,3],
  };

  print(conjunto);
  print(datos);

  print(datos["nombre"]); //Para acceder solo a una variable de un map

  var ciudades = {
    "Bogota":"Colombia",
    "Quito":"Ecuador",
    "Lima":"Peru",
  };

  ciudades.forEach((ciudad, pais){
    print("Ciudad: $ciudad, País: $pais");
  });

  ciudades.forEach((key, value){
    print("Key: $key, Value: $value");
  });

  int suma (int a, int b){
    return a + b;
  }
  print(suma(1,5));

  double cuadrado(double x) => x * x;
  print(cuadrado(5));

  List<int> nums = [10,20,30];
  int sumarLista(List<int> valores){
    int total = 0;
    for( var v in valores) {
      total += v;
    }
    return total;
  }
  print("Suma de [10, 20, 30] = ${sumarLista(nums)}");

  bool? esMayorQue(int a, int b){
    if(a > b){
      return true;
    };
  }
  print("10 es mayor que 20: ${esMayorQue(10, 20)}");
  print("10 es mayor que 20: ${esMayorQue(30, 20)}");

  var a = 5;
  var b = 10;

  var mayor = a > b ? a : b; //Si a es mayor que b retorna a y sino retorna b
  /*if(a > b){
    return a; 
  } else {
    return b;
  }*/
  print(mayor);

  int num = 7;
  String resultadoEsPar = num % 2 == 0 ? "Es par" : "Es impar";
  print("Resultado: $resultadoEsPar");

  //DESESTRUCTURACIÓN

  var coordenada = [10, 20];
  var [x, y] = coordenada;
  print("x: $x, y: $y");

  var datosUsuario = {
    "nombre": "Feli",
    "edad":"20",
  };
  //var nombre3 = datosUsuario["ombre"]; se debe ser cuidadoso con lo que se escribe porque no marca error

  var datosUsuario2 = ["Dres", 30, "Colombia"];
  var [nombreUsuario2, edadUsuario, paisUsuario] = datosUsuario2;
  print("Nombre usuario: $nombreUsuario2, edad: $edadUsuario, pais: $paisUsuario");

  for(int i = 1; i <= 5; i++){
    print("valor: $i");
  }

  int contador = 1;
  while (contador < 3){
    print(contador);
    contador++;
  }

  int z = 0;
  do {
    print("valor de x: $z");
    z++;
  } while (z < 3);

  List<int> listaNumeros = [4, 7, 9, 28, 18, 33];
  for(var n in listaNumeros) {
    if(n % 2 == 0){
      print("$n es par");
    }
  }

  int cuenta = 5; //hace un ciclo inverso
  while (cuenta > 0){
    print("Cuenta: $cuenta");
    cuenta--;
  }







}
