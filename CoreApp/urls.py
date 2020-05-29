from django.urls import path, include
from rest_framework.routers import DefaultRouter

from UsersApp import views as UsersAppViews

router = DefaultRouter()
router.register('users', UsersAppViews.UserViewset)

urlpatterns = [
    path('', include(router.urls)),
]