# Модуль №2
## Частина №2 (Практична)

## Опис
Цей проєкт реалізує чотири практичні завдання:
1. Локальне збереження налаштувань (`SettingsService`)
2. SQLite CRUD для задач (`TaskDatabase`)
3. REST API клієнт (`PostApiClient`)
4. Unit та Widget тести для калькулятора (`Calculator`)

---

## Завдання 1 — SettingsService
Клас для роботи з `SharedPreferences`.  

### Методи:
- `saveTheme(bool isDark)`
- `loadTheme() → Future<bool>`
- `saveLanguage(String lang)`
- `loadLanguage() → Future<String>`
- `saveLastLogin(DateTime date)`
- `loadLastLogin() → Future<DateTime?>`
- `clearAll()`

### Приклад:
```dart
final settings = SettingsService();
await settings.saveTheme(true);
await settings.saveLanguage('en');
await settings.saveLastLogin(DateTime.now());

print(await settings.loadTheme());     // true
print(await settings.loadLanguage());  // 'en'
print(await settings.loadLastLogin()); // DateTime.now()
```

---

## Завдання 2 — TaskDatabase
Клас для роботи з локальною базою SQLite (sqflite).  

### Таблиця tasks:  
- id INTEGER PRIMARY KEY AUTOINCREMENT
- title TEXT
- isDone INTEGER (0/1)
- createdAt TEXT

### Методи:
- initDb()
- addTask(String title)
- getAllTasks()
- toggleTask(int id, bool isDone)
- deleteTask(int id)
- getActiveTasks()

### Приклад:
```dart
final db = TaskDatabase();
await db.initDb();
await db.addTask('Купити молоко');
await db.addTask('Зробити ДЗ');

print(await db.getAllTasks());
```

---

## Завдання 3 — PostApiClient
Клас для роботи з REST API https://jsonplaceholder.typicode.com.

### Методи:
- getPosts()
- getPostById(int id)
- createPost(String title, String body, int userId)
- deletePost(int id)

### Особливість:
JSONPlaceholder — демо‑API. Воно завжди повертає 100 постів, а POST/DELETE лише імітують успіх, але не змінюють базу.

### Приклад:
```dart
final api = PostApiClient();
final posts = await api.getPosts();     // 100 постів
final post = await api.getPostById(1);  // {id:1, title:'...', ...}
final newPost = await api.createPost('Нова стаття', 'Текст', 1);
final deleted = await api.deletePost(1); // true
```

---

# Завдання 4 — Тести для Calculator
### Клас:
```dart
class Calculator {
    double add(double a, double b) => a + b;
    double subtract(double a, double b) => a - b;
    double multiply(double a, double b) => a * b;
    double divide(double a, double b) {
        if (b == 0) throw ArgumentError('Ділення на нуль');
            return a / b;
    }
}
```

### Unit тести (мінімум 6):
- додавання додатних чисел
- додавання від’ємних чисел
- віднімання
- множення
- ділення
- ділення на нуль (ArgumentError)

### Widget тести (мінімум 2):
Для CalculatorWidget:
- перевірка наявності двох TextField і кнопки
- перевірка, що після введення чисел і натискання кнопки показується результат