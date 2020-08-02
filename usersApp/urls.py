from django.urls import path, include

from . import views

app_name = 'user'

urlpatterns = [
    path('join', views.UserRegisterApiView.as_view(), name='user-register'),
    path('list/', views.UserListApiView.as_view(), name='user-list'),
    path('<int:pk>/', views.UserDetailApiView.as_view(), name='customuser-detail'),
    path('', include('dj_rest_auth.urls')),
]

