# Makefile для задания 1 - Bash утилита

# Переменные
SCRIPT_NAME = system_info.sh
INSTALL_DIR = /usr/local/bin
MAN_DIR = /usr/share/man/man1
VERSION = 1.0

.PHONY: all install uninstall clean test

all: check

check:
	@echo "Проверка синтаксиса скрипта..."
	@bash -n $(SCRIPT_NAME)
	@echo "Синтаксис корректен."
	@chmod +x $(SCRIPT_NAME)

install: check
	@echo "Установка $(SCRIPT_NAME) в $(INSTALL_DIR)..."
	@sudo install -m 755 $(SCRIPT_NAME) $(INSTALL_DIR)/system-info
	@echo "Создание man-страницы..."
	@sudo mkdir -p $(MAN_DIR)
	@sudo sh -c 'echo ".TH SYSTEM-INFO 1 \"$(shell date +"%B %Y")\" \"Version $(VERSION)\" \"System Information Utility\"" > $(MAN_DIR)/system-info.1'
	@sudo sh -c 'echo ".SH NAME\nsystem-info \- утилита для получения системной информации" >> $(MAN_DIR)/system-info.1'
	@sudo sh -c 'echo ".SH SYNOPSIS\n.B system-info\n[\-u | \-\-users] [\-p | \-\-processes] [\-l PATH | \-\-log PATH] [\-e PATH | \-\-errors PATH] [\-h | \-\-help]" >> $(MAN_DIR)/system-info.1'
	@echo "Установка завершена."

uninstall:
	@echo "Удаление system-info..."
	@sudo rm -f $(INSTALL_DIR)/system-info
	@sudo rm -f $(MAN_DIR)/system-info.1
	@echo "Удаление завершено."

test:
	@echo "Запуск тестов..."
	@echo "1. Тест справки:"
	@./$(SCRIPT_NAME) -h | head -5
	@echo ""
	@echo "2. Тест вывода пользователей:"
	@./$(SCRIPT_NAME) -u | head -5
	@echo ""
	@echo "3. Тест вывода процессов:"
	@./$(SCRIPT_NAME) -p | head -5
	@echo ""
	@echo "4. Тест с записью в файл:"
	@./$(SCRIPT_NAME) -u -l /tmp/test_output.log
	@echo "Проверка файла:"
	@head -5 /tmp/test_output.log
	@echo ""
	@echo "Тестирование завершено."

clean:
	@echo "Очистка временных файлов..."
	@rm -f /tmp/system_info_*.log /tmp/test_output.log /tmp/errors.log
	@echo "Очистка завершена."

help:
	@echo "Доступные цели:"
	@echo "  all     - Проверка скрипта (по умолчанию)"
	@echo "  install - Установка утилиты в систему"
	@echo "  uninstall - Удаление утилиты из системы"
	@echo "  test    - Запуск тестов"
	@echo "  clean   - Очистка временных файлов"
	@echo "  help    - Показать эту справку"
