# Portfolio Pessoál – Django + MySQL

## Pasu instalasaun
1. Instala Python 3.10+ no MySQL Server (XAMPP/MySQL).
2. Kria database:   `mysql -u root -p < setup_database.sql`
3. Edita `config/settings.py` -> DATABASES (USER, PASSWORD).
4. Kria virtual env no instala:
   python -m venv venv
   venv\Scripts\activate        (Windows)   |  source venv/bin/activate (Linux/Mac)
   pip install -r requirements.txt
5. Migrasaun:
   python manage.py makemigrations portfolio
   python manage.py migrate
6. Kria admin:     python manage.py createsuperuser
7. Hala'o:         python manage.py runserver
   Website: http://127.0.0.1:8000/     Admin: http://127.0.0.1:8000/admin/

Iha admin, hatama Profile uluk, tuir mai Education, Skills, Projects, Experience.
Haree mensajen visitante iha "Contact messages".
