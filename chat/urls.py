from django.urls import path, include

from . import views

urlpatterns = [
    path('',
         views.index,
         name='index'),
    path('<int:my_id>/<int:room_user_id>/<str:token>/',
         views.room,
         name='room'),
    path('api/',
         include('chat.api.urls'))
]
