from django.urls import path, include

from . import views

urlpatterns = [
     # chat/
    path('',
         views.index,
         name='index'),
     
     # chat/{id}/{room}/{token}
    path('<int:my_id>/<int:room_user_id>/<str:token>/',
         views.room,
         name='room'),

     # chat/api/
    path('api/',
         include('chat.api.urls'))
]
