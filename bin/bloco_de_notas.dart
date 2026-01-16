import 'dart:io';
void main() {
  List<String> notas = <String>[];
  menu(notas);
}

String getComando () {
  print("Digite o comando: 1- Adicionar nota, 2- Ver notas, 0- Sair");
  List<String> comandos = <String>["1", "2", "0"];
  String? entrada = "";

  entrada = stdin.readLineSync();

  if (entrada == null || !comandos.contains(entrada)) {
    print ("Comando inválido!");
    getComando();
  }

  return entrada!;  
  
}

List<String> adicionarNota(List<String> notas) {
  print("Digite a nota que deseja adicionar:");
  String? nota = "";


  nota = stdin.readLineSync();
  
  if (nota == null || nota.isEmpty) {
    print("Nota inválida!");
    adicionarNota(notas);
  }

  notas.add(nota!);

  return notas;
}

void listarNotas(List<String> notas) {
  for (var i=0; i < notas.length; i++) {
    print(notas[i]);
  }
}

void menu(List<String> notas) {
  print("");
  cabecalho();
  print("");
  String comando = getComando();
  print("");

  switch (comando) {
    case "1":
      adicionarNota(notas);
      menu(notas);
      
    case "2":
      listarNotas(notas);
      menu(notas);
      
    case "0":
      print("Saindo...");
      
  }
}

void cabecalho() {
  print("  ___ _                  _       _  _     _           ");
  print(" | _ ) |___  __ ___   __| |___  | \\| |___| |_ __ _ ___");
  print(" | _ \\ / _ \\/ _/ _ \\ / _` / -_) | .` / _ \\  _/ _` (_-<");
  print(" |___/_\\___/\\__\\___/ \\__,_\\___| |_|\\_\\___/\\__\\__,_/__/");
  print("                                                      ");
  
}