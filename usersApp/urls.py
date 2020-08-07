from django.urls import path, include
from rest_framework_simplejwt.views import (
    TokenObtainPairView,
    TokenRefreshView,
)

from . import views


urlpatterns = [
    path('join/', views.UserRegisterApiView.as_view(), name='register-user'),
    path('list/', views.UserListAPIView.as_view(), name='user-list'),
    path('<int:pk>/', views.UserDetailAPIView.as_view(), name='user-detail'),
    path('login/', TokenObtainPairView.as_view(), name='login-token-pair'),
    path('token/refresh/', TokenRefreshView.as_view(), name='token_refresh'),
    # path('', include('dj_rest_auth.urls')), # TODO: Activate Passowrd views for reset and changes
]

