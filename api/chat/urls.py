from django.urls import path, include

from . import views

urlpatterns = [
    path('',
         views.index,
         name='index'),

    path('api/', include('chat.api.urls'),),

    path('start-conv/',
         views.CreateThread.as_view(),
         name='start-chat'),

    path('<str:room_name>/',
         views.room,
         name='room'),
]
