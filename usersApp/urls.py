from django.urls import path, include

from . import views


urlpatterns = [
    path('join/', views.UserRegisterApiView.as_view(), name='register-user'),
    path('list/', views.UserListAPIView.as_view(), name='user-list'),
    path('<int:pk>/', views.UserDetailAPIView.as_view(), name='user-detail'),
    path('', include('dj_rest_auth.urls')),
]

