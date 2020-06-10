from django.urls import path, include

from .views import AuthTokenObtainPairView
 
urlpatterns = [
    path('token/', AuthTokenObtainPairView.as_view(), name='customized_token'),
 ]