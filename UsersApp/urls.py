from django.urls import path, include
from rest_framework.routers import DefaultRouter, SimpleRouter

from UsersApp import views

router = DefaultRouter()
router.register('users', views.UserViewset)
router.register('address', views.AddressViewSet)

urlpatterns = [
    path('', include(router.urls)),
    # path('auth/', views.UserAuthToken.as_view()),
    path('auth', include('rest_framework.urls'))
]