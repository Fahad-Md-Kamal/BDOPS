# Bangladesh Dengue Outbreak Prevention Surveillance System (B-DOPS)

### **RESTful API**- **Django Rest Framewok**
![API](https://user-images.githubusercontent.com/34704464/100951259-6989a080-3538-11eb-985b-7877a4a9de3c.png)



_**Steps to start the app:**_
**Step:1::** create virtual environment:

`python -m venv env`

activate the environment according to the OS instruction


**Step:2::** Install dependencies:

`pip install -r requirements.txt`


**Step:3::** Make database migrations and apply migrations:

`python manage.py makemigrations`

`python manage.py migrate`


**Step:4::** Create a superuser:

`python manage.py createsuperuser`


**Step:5::** Start the server:

`python manage.py runserver 0.0.0.0:8000`

This will start the API so that Client App can use the local ip address to connect with the API.


**API Gate ways:**
 - assignment/create/
 - /assignment/detail/<int:pk>/
 - /assignment/list/
 - /assignment/task/<int:pk>/
 - /assignment/task/create/
 - /case/
 - /case/<int:pk>/
 - /case/chart-data/
 - /case/check-image/
 - /case/report/
 - /chat/
 - /chat/<int:my_id>/<int:room_user_id>/<str:token>/
 - /chat/api/
 - /donation/
 - /donation/list-create/
 - /forum/blog/<int:pk>/
 - /forum/blog/comment/detail/<int:pk>/
 - /forum/blog/comment/list/
 - /forum/blog/comment/write/
 - /forum/blog/list/
 - /forum/blog/write/
 - /patient/create/
 - /patient/detail/<int:pk>/
 - /patient/list/
 - /patient/warned-area/create/
 - /patient/warned-area/detail/<int:pk>/
 - /patient/warned-area/list/
 - /user/<int:pk>/
 - /user/join/
 - /user/list/
 - /user/login/
 - /user/token/refresh/


### **Android App** - **Flutter**
![2020-12-17_18-39](https://user-images.githubusercontent.com/34704464/102489144-46fa9a00-4097-11eb-89be-602ca48aa69a.png)
![2020-11-30_18-58](https://user-images.githubusercontent.com/34704464/100953900-b328ba00-353d-11eb-9906-2fb1170314be.png)
![2020-11-30_19-00_2](https://user-images.githubusercontent.com/34704464/100953908-b6bc4100-353d-11eb-8553-2d893458e8bd.png)



Project Screencast: https://drive.google.com/file/d/1G7rNlVlu4quC6LAsEcZfRmxgpr_oBsBX/view?usp=sharing
