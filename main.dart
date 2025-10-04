Лабораторна робота № 1 
Варіант:9 
  import 'dart:math';


void main() {
  const int variant = 9;

  
  double xStart = 1.23 * variant;
  double y = 4.6 * variant;
  double z = 36.6 / variant;
  
  // Створення замикання
  Function tabulate = outer(xStart, y, z);

  // Цикл для табулювання від X_п до X_к з кроком 1
  for (int i = 0; i <= 10; i++) {
    tabulate();
  }
}

// Функція outer, що створює замикання
Function outer(double x, double y, double z) {
  // Анонімна функція для обчислення виразу b
  Function bFunction = (double x, double y, double z) {
    // Обчислення b
    double bValue = y * (pow(z.abs(), 0.3) / x.abs() + pow(tan(pow(x + z, 2)), 2) / (2 * x - 1.4).abs()) - z * pow(e, pow(x, 2) - y);
    return bValue;
  };

  // Вкладена функція, що повертається як замикання
  return () {
    // Обчислення значення b за допомогою анонімної функції
    double bValue = bFunction(x, y, z);
    
    // Обчислення значення a, використовуючи bValue
    double a = (3 + exp(y - x) + pow((pow(y, 2) + bValue).abs(), 0.3)) /
           (1 + pow(x, 2).abs() * (y - pow(tan(z), 2)).abs());

    // Виведення результатів
    print("x = $x, y = $y, z = $z, b = $bValue, a = $a");

    // Збільшення x для наступної ітерації
    x++;
  };
}


Лабораторна робота № 2 
Варіант:9 


// Інтерфейс Працівник
abstract class Pracivnyk {
  String name;
  String position;

  Pracivnyk(this.name, this.position);

  void showInfo();
}

// Клас Інженер
class Inzhener implements Pracivnyk {
  @override
  String name;

  @override
  String position;

  Inzhener(this.name, {this.position = "Інженер"});

  @override
  void showInfo() {
    print("Працівник: $name, Посада: $position");
  }
}

// Клас Керівник підрозділу (наслідує Інженера)
class KerivnykPidrozdilu extends Inzhener {
  List<Pracivnyk> pracivnyky = [];

  KerivnykPidrozdilu(String name)
      : super(name, position: "Керівник підрозділу");

  void addPracivnyk(Pracivnyk p) {
    pracivnyky.add(p);
  }
 // Перевизначення методу showInfo для повного виведення
  @override
  void showInfo() {
    print("Керівник підрозділу: $name");
    print("Підлеглі:");
    for (var p in pracivnyky) {
      p.showInfo();
    }
    print("----------");
  }
}


void main() {
  // Створюємо керівників
  var ker1 = KerivnykPidrozdilu("Іван Іваненко");
  var ker2 = KerivnykPidrozdilu("Петро Петренко");

  // Додаємо інженерів у підрозділи
  ker1.addPracivnyk(Inzhener("Степан Сидоренко"));
  ker1.addPracivnyk(Inzhener("Василь Мазурик"));

  ker2.addPracivnyk(Inzhener("Анна Ткач"));
  ker2.addPracivnyk(Inzhener("Сергій Головецький "));

  // Виводимо дані
  ker1.showInfo();
  ker2.showInfo();
}

Лабораторна робота № 3
Варіант:9 

  // Другий клас: Прийом (Appointment)
class Appointment {
  String _day;
  String _shift;
  int _visitorsCount;

  // Конструктор
  Appointment(this._day, this._shift, this._visitorsCount);

  // Геттери
  String get day => _day;
  String get shift => _shift;
  int get visitorsCount => _visitorsCount;

  // Сеттери
  set day(String newDay) => _day = newDay;
  set shift(String newShift) => _shift = newShift;
  set visitorsCount(int newCount) => _visitorsCount = newCount;

  // Метод для виведення інформації про прийом
  void displayInfo() {
    print("   Прийом: День - $_day, Зміна - $_shift, Відвідувачів - $_visitorsCount");
  }
}

// Перший клас: Лікар (Doctor)
class Doctor {
  String _surname;
  String _specialty;
  Map<String, Appointment> _appointments = {};

  // Конструктор
  Doctor(this._surname, this._specialty);

  // Геттери
  String get surname => _surname;
  String get specialty => _specialty;

  // Сеттери
  set surname(String newSurname) => _surname = newSurname;
  set specialty(String newSpecialty) => _specialty = newSpecialty;

  // Метод для додавання прийому
  void addAppointment(Appointment appointment) {
    String key = "${appointment.day}_${appointment.shift}";
    _appointments[key] = appointment;
  }

  
  // Метод для знаходження  загальної кількісті відвідувачів
  int getTotalVisitors() {
    int total = 0;
    for (var appointment in _appointments.values) {
      total += appointment.visitorsCount;
    }
    return total;
  }

  // Знайти прийом з мінімальною кількістю відвідувачів
  Appointment? getMinVisitorsAppointment() {
    if (_appointments.isEmpty) {
      return null;
    }

    Appointment? minAppointment = _appointments.values.first;
    for (var appointment in _appointments.values) {
      if (appointment.visitorsCount < minAppointment!.visitorsCount) {
        minAppointment = appointment;
      }
    }
    return minAppointment;
  }

  // Вивести довжину прізвища
  int getSurnameLength() {
    return _surname.length;
  }
}

void main() {
  // Створення об'єкта класу Doctor
  Doctor doctor = Doctor("Іванович", "Хірург");

  // Додавання об'єктів класу Appointment
  doctor.addAppointment(Appointment("Понеділок", "Перша", 15));
  doctor.addAppointment(Appointment("Вівторок", "Друга", 20));
  doctor.addAppointment(Appointment("Середа", "Перша", 10));
  doctor.addAppointment(Appointment("Четвер", "Друга", 25));

  // Виведення даних лікаря
  print("Лікар: ${doctor.surname}, Фах: ${doctor.specialty}");
  print("--- Статистика прийомів ---");

  // Виклик методів для реалізації основного завдання та виведення результатів
  int totalVisitors = doctor.getTotalVisitors();
  print("Загальна кількість відвідувачів: $totalVisitors");

  Appointment? minAppointment = doctor.getMinVisitorsAppointment();
  if (minAppointment != null) {
    print("Прийом з мінімальною кількістю відвідувачів:");
    minAppointment.displayInfo();
  }

  int surnameLength = doctor.getSurnameLength();
  print("Довжина прізвища: $surnameLength");
}

Лабораторна робота № 4
Варіант:9 
// Generic клас для роботи зі списком будь-яких об'єктів
class DataStorage<T> {
  List<T> _items = [];

  void addItem(T item) {
    _items.add(item);
  }

  List<T> getAllItems() => _items;

  // Generic метод: пошук елемента за умовою
  T? findItem(bool Function(T) condition) {
    for (var item in _items) {
      if (condition(item)) return item;
    }
    return null;
  }

  // Generic метод: конвертація у список іншого типу
  List<R> mapItems<R>(R Function(T) converter) {
    return _items.map(converter).toList();
  }

  // Generic метод: підрахунок числових значень (наприклад, кількість відвідувачів)
  num sumBy(num Function(T) selector) {
    num total = 0;
    for (var item in _items) {
      total += selector(item);
    }
    return total;
  }
}

// Другий клас: Прийом (Appointment)
class Appointment {
  String _day;
  String _shift;
  int _visitorsCount;

  Appointment(this._day, this._shift, this._visitorsCount);

  String get day => _day;
  String get shift => _shift;
  int get visitorsCount => _visitorsCount;

  set day(String newDay) => _day = newDay;
  set shift(String newShift) => _shift = newShift;
  set visitorsCount(int newCount) => _visitorsCount = newCount;

  void displayInfo() {
    print("   Прийом: День - $_day, Зміна - $_shift, Відвідувачів - $_visitorsCount");
  }
}

// Перший клас: Лікар (Doctor)
class Doctor {
  String _surname;
  String _specialty;
  DataStorage<Appointment> _appointments = DataStorage<Appointment>();

  Doctor(this._surname, this._specialty);

  String get surname => _surname;
  String get specialty => _specialty;

  set surname(String newSurname) => _surname = newSurname;
  set specialty(String newSpecialty) => _specialty = newSpecialty;

  void addAppointment(Appointment appointment) {
    _appointments.addItem(appointment);
  }

  int getTotalVisitors() {
    return _appointments.sumBy((a) => a.visitorsCount).toInt();
  }

  Appointment? getMinVisitorsAppointment() {
    return _appointments.findItem((a) =>
        a.visitorsCount ==
        _appointments
            .getAllItems()
            .map((ap) => ap.visitorsCount)
            .reduce((a, b) => a < b ? a : b));
  }

  int getSurnameLength() => _surname.length;
}

void main() {
  Doctor doctor = Doctor("Іванович", "Хірург");

  doctor.addAppointment(Appointment("Понеділок", "Перша", 15));
  doctor.addAppointment(Appointment("Вівторок", "Друга", 20));
  doctor.addAppointment(Appointment("Середа", "Перша", 10));
  doctor.addAppointment(Appointment("Четвер", "Друга", 25));

  print("Лікар: ${doctor.surname}, Фах: ${doctor.specialty}");
  print("--- Статистика прийомів ---");

  int totalVisitors = doctor.getTotalVisitors();
  print("Загальна кількість відвідувачів: $totalVisitors");

  Appointment? minAppointment = doctor.getMinVisitorsAppointment();
  if (minAppointment != null) {
    print("Прийом з мінімальною кількістю відвідувачів:");
    minAppointment.displayInfo();
  }

  int surnameLength = doctor.getSurnameLength();
  print("Довжина прізвища: $surnameLength");

  // Демонстрація generic методу mapItems
  var days = doctor._appointments.mapItems((a) => a.day);
  print("Список днів прийомів: $days");
}

Лабораторна робота № 5
Варіант:9 
// Generic клас для роботи зі списком будь-яких об'єктів
class DataStorage<T> {
  List<T> _items = [];

  void addItem(T item) {
    _items.add(item);
  }

  List<T> getAllItems() => _items;

  // Generic метод: пошук елемента за умовою
  T? findItem(bool Function(T) condition) {
    for (var item in _items) {
      if (condition(item)) return item;
    }
    return null;
  }

  // Generic метод: конвертація у список іншого типу
  List<R> mapItems<R>(R Function(T) converter) {
    return _items.map(converter).toList();
  }

  // Generic метод: підрахунок числових значень (наприклад, кількість відвідувачів)
  num sumBy(num Function(T) selector) {
    num total = 0;
    for (var item in _items) {
      total += selector(item);
    }
    return total;
  }
}

// Другий клас: Прийом (Appointment)
class Appointment {
  String _day;
  String _shift;
  int _visitorsCount;

  Appointment(this._day, this._shift, this._visitorsCount);

  String get day => _day;
  String get shift => _shift;
  int get visitorsCount => _visitorsCount;

  set day(String newDay) => _day = newDay;
  set shift(String newShift) => _shift = newShift;
  set visitorsCount(int newCount) => _visitorsCount = newCount;

  void displayInfo() {
    print("   Прийом: День - $_day, Зміна - $_shift, Відвідувачів - $_visitorsCount");
  }
}

// Перший клас: Лікар (Doctor)
class Doctor {
  String _surname;
  String _specialty;
  DataStorage<Appointment> _appointments = DataStorage<Appointment>();

  Doctor(this._surname, this._specialty);

  String get surname => _surname;
  String get specialty => _specialty;

  set surname(String newSurname) => _surname = newSurname;
  set specialty(String newSpecialty) => _specialty = newSpecialty;

  void addAppointment(Appointment appointment) {
    _appointments.addItem(appointment);
  }

  int getTotalVisitors() {
    return _appointments.sumBy((a) => a.visitorsCount).toInt();
  }

  Appointment? getMinVisitorsAppointment() {
    return _appointments.findItem((a) =>
        a.visitorsCount ==
        _appointments
            .getAllItems()
            .map((ap) => ap.visitorsCount)
            .reduce((a, b) => a < b ? a : b));
  }

  int getSurnameLength() => _surname.length;

  // Доступ до прийомів
  DataStorage<Appointment> get appointments => _appointments;
}

//  Асинхронні версії generic-методів

// Future з конструктором Future(() { ... })
Future<T?> asyncFindItem<T>(
    DataStorage<T> storage, bool Function(T) condition) {
  return Future(() {
    return storage.findItem(condition);
  });
}

// Future з конструктором Future.value(...)
Future<List<R>> asyncMapItems<T, R>(
    DataStorage<T> storage, R Function(T) converter) {
  return Future.value(storage.mapItems(converter));
}

// Future з конструктором Future(() { ... })
Future<num> asyncSumBy<T>(
    DataStorage<T> storage, num Function(T) selector) {
  return Future(() {
    return storage.sumBy(selector);
  });
}

//  Асинхронна функція з послідовним викликом і обробкою помилок
Future<void> processAppointments(Doctor doctor) async {
  try {
    print("\n--- Асинхронна обробка ---");

    // 1. Порахувати відвідувачів
    var total = await asyncSumBy(doctor.appointments, (a) => a.visitorsCount);
    print("Загальна кількість відвідувачів (async): $total");

    // 2. Знайти мінімальний прийом
    var minAppt = await asyncFindItem(
        doctor.appointments,
        (a) =>
            a.visitorsCount ==
            doctor.appointments
                .getAllItems()
                .map((ap) => ap.visitorsCount)
                .reduce((a, b) => a < b ? a : b));
    if (minAppt != null) {
      print("Прийом з мінімальною кількістю відвідувачів (async):");
      minAppt.displayInfo();
    }

    // 3. Вивести список днів
    var days = await asyncMapItems(doctor.appointments, (a) => a.day);
    print("Список днів прийомів (async): $days");
  } catch (e) {
    print("Виникла помилка при асинхронній обробці: $e");
  }
}

//  main
void main() async {
  Doctor doctor = Doctor("Іванович", "Хірург");

  doctor.addAppointment(Appointment("Понеділок", "Перша", 15));
  doctor.addAppointment(Appointment("Вівторок", "Друга", 20));
  doctor.addAppointment(Appointment("Середа", "Перша", 10));
  doctor.addAppointment(Appointment("Четвер", "Друга", 25));

  print("Лікар: ${doctor.surname}, Фах: ${doctor.specialty}");
  print("--- Статистика прийомів ---");

  int totalVisitors = doctor.getTotalVisitors();
  print("Загальна кількість відвідувачів: $totalVisitors");

  Appointment? minAppointment = doctor.getMinVisitorsAppointment();
  if (minAppointment != null) {
    print("Прийом з мінімальною кількістю відвідувачів:");
    minAppointment.displayInfo();
  }

  int surnameLength = doctor.getSurnameLength();
  print("Довжина прізвища: $surnameLength");

  var days = doctor.appointments.mapItems((a) => a.day);
  print("Список днів прийомів: $days");

  //  Виклик асинхронної функції
  await processAppointments(doctor);
}


