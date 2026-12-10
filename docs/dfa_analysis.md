# Анализ потоков данных (DFA)

## 1.1. Таблица Def-Use цепочек

### Переменная: log_entry
- **Def**: строка 3 (`log_entry = "Start processing"`)
- **Def**: строка 10 (`log_entry = "Transaction finished with status: " + status`) — только при `amount > 0`
- **Use**: строка 13 (`file.write(log_entry)`)

### Переменная: status
- **Def**: строка 5 (`status = "approved"`) — только при `amount > 0`
- **Use**: строка 10 (конкатенация)
- **Use**: строка 14 (`return status`)

### Переменная: balance
- **Def**: строка 6 (`balance = get_balance(user_id)`) — только при `amount > 0`
- **Use**: строка 7 (`new_balance = balance - amount`)

### Переменная: new_balance
- **Def**: строка 7 (`new_balance = balance - amount`) — только при `amount > 0`
- **Use**: строка 8 (`update_balance(user_id, new_balance)`)

### Переменная: file
- **Def**: строка 12 (`file = open("audit_log.txt", "w")`)
- **Use**: строка 13 (`file.write(log_entry)`)
- **Нет Use**: отсутствует `file.close()` или выход из контекстного менеджера

## 1.2. Выявленные дефекты методами DFA

### Дефект 1. Использование неинициализированной переменной
- **Переменная**: `status`
- **Строка ошибки**: 14 (`return status`)
- **Условие**: когда `amount <= 0`
- **Что происходит**: переменная `status` определяется только внутри блока `if amount > 0`. При отрицательной или нулевой сумме возникает `UnboundLocalError`.

### Дефект 2. Мёртвое присваивание (Dead Store)
- **Переменная**: `log_entry`
- **Строка**: 3 (`log_entry = "Start processing"`)
- **Проблема**: при `amount > 0` значение сразу перезаписывается на строке 10 и никогда не используется. Это классический Dead Store.

### Дефект 3. Утечка ресурса (Resource Leak)
- **Ресурс**: файловый дескриптор
- **Строка**: 12 (`file = open(...)`)
- **Проблема**: файл открывается, но нигде не закрывается (`file.close()` отсутствует). При возникновении исключения после открытия ресурс останется занятым.
