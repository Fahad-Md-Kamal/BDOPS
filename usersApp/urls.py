from django.urls import path, include
from rest_framework.routers import SimpleRouter, DefaultRouter

from . import views

app_name = 'user'

router = SimpleRouter()
# router = DefaultRouter()
router.register('', views.UserViewset)

urlpatterns = router.urls
