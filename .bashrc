#
# ~/.bashrc
#


django() {
    echo "🛠️ Починаю налаштування проєкту..."

    # Створюємо venv, якщо його немає
    if [ ! -d "venv" ]; then
        python3 -m venv venv
        echo "✅ Віртуальне оточення створено."
    fi

    # Активуємо
    source venv/bin/activate

    # Перевіряємо та ставимо Django
    if ! pip show django > /dev/null 2>&1; then
        echo "📦 Встановлюю Django..."
        pip install --upgrade pip
        pip install django
        
        # Якщо в папці порожньо (крім venv), створюємо проєкт
        django-admin startproject core
	echo "🏗️ Структура проєкту створена."
    fi
    
    echo "🚀 Готово! venv активовано, Django на місці."
}


# Функція для швидкого React + Vite
react() {
    echo "⚡ Створюю React проєкт через Vite..."
    
    # Створюємо проєкт у поточній папці (назва 'frontend')
    npm create vite@latest frontend -- --template react
    
    cd frontend
    echo "📦 Встановлюю залежності (це може зайняти хвилину)..."
    npm install
    
    echo "🚀 Проєкт готовий! Запускаю сервер..."
    npm run dev
}


# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '



alias git_push='git add . && git commit -m "update" && git push --set-upstream origin master'
alias runserver="python manage.py runserver"
alias createsuperuser="python manage.py createsuperuser"
alias bash_command="nano ~/.bashrc"
alias activate=". venv/bin/activate"
alias venv="python3 -m venv venv"
alias migration="python manage.py makemigrations && python manage.py migrate"
alias set_bg="~/set_bg.sh"
alias wifi="nmtui"
alias flutter_phone="flutter emulators --launch Medium_Phone_API_36.1"
alias about="neofetch"




# iNiR launcher PATH
case ":$PATH:" in
  *:"/home/ruslan/.local/bin":*) ;;
  *) export PATH="/home/ruslan/.local/bin:$PATH" ;;
esac
# end iNiR launcher PATH


# iNiR environment
export INIR_VENV="/home/ruslan/.local/state/quickshell/.venv"
export ILLOGICAL_IMPULSE_VIRTUAL_ENV="$INIR_VENV"
# Apply terminal color sequences (Material You from wallpaper)
if [ -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt ]; then
  cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
fi
# end iNiR
