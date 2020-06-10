from django.urls import path, include
from rest_framework.routers import SimpleRouter

from UsersApp import views

router = SimpleRouter()
router.register('', views.UserViewset)
router.register('address', views.AddressViewSet)

urlpatterns = [
    path('', include(router.urls)),
]