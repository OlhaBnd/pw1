import 'dart:io';

double calculateEnergy(double gasConsumption, double hours) {
  double efficiency = 10; // коефіцієнт
  return gasConsumption * hours * efficiency;
}

void main() {
  print('Теплова електростанція (природний газ)\n');

  double totalEnergy = 0;
  double totalGas = 0;

  for (int i = 1; i <= 3; i++) {
    print('Пристрій $i');

    stdout.write('Витрата газу (м³/год): ');
    double gas = double.parse(stdin.readLineSync()!);

    stdout.write('Час роботи (год): ');
    double hours = double.parse(stdin.readLineSync()!);

    double energy = calculateEnergy(gas, hours);

    print('Енергія: $energy кВт·год\n');

    totalEnergy += energy;
    totalGas += gas * hours;
  }

  double losses = totalEnergy * 0.1;

  print('Загальне споживання газу: $totalGas м³');
  print('Загальна енергія: $totalEnergy кВт·год');
  print('Втрати (10%): $losses кВт·год');
}