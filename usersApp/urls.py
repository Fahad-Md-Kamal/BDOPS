from django.urls import path, include

from . import views

app_name = 'user'

urlpatterns = [
    path('', views.UserCreateAndListApiView.as_view(), name='register-and-list'),
    path('<int:pk>/', views.UserDetailApiView.as_view(), name='customuser-detail'),
]

