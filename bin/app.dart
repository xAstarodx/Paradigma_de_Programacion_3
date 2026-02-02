
import 'dart:async';
import 'dart:math';

class Paquete {
  final String IP;
  final double tKB;
  final String protocolo;
  final bool sospechoso;

  Paquete({
    required this.IP,
    required this.tKB,
    required this.protocolo,
    required this.sospechoso,
  });

  @override
  String toString() => '[$protocolo] IP: $IP | Tamaño: ${tKB.toStringAsFixed(2)} KB';
}

Future<void> ejecutarEscaneoSeguridad(Paquete paquete) async {
  print('🟡 ALERTA DE SEGURIDAD Analizando IP: ${paquete.IP}');
  await Future.delayed(Duration(seconds: 2));
  print('🟢 ANÁLISIS COMPLETADO La amenaza en ${paquete.IP} fue solucionada');
}

Stream<Paquete> flujoTraficoRed() async* {
  final aleatorio = Random();
  final protocolos = ['TCP', 'UDP', 'HTTP', 'HTTPS'];

  while (true) {
    await Future.delayed(Duration(seconds: 1));

    yield Paquete(
      IP: '192.168.1.${aleatorio.nextInt(255)}',
      tKB: aleatorio.nextDouble() * 1024,
      protocolo: protocolos[aleatorio.nextInt(protocolos.length)],
      sospechoso: aleatorio.nextInt(10) > 7,
    );
  }
}

void main() async {
  print('==============================================');
  print(' SISTEMA DE MONITOREO DE RED INICIADO');
  print('==============================================\n');

  await for (var paquete in flujoTraficoRed()) {
    print(paquete);
    if (paquete.sospechoso) {
      ejecutarEscaneoSeguridad(paquete);
    }
  }
}
