from django.urls import path, include
from rest_framework.routers import SimpleRouter
# from rest_framework_jwt.views import obtain_jwt_token, refresh_jwt_token

from . import views

router = SimpleRouter()
router.register('userlist', views.UserViewset)

urlpatterns = [
    path('', include(router.urls)),
    # path('login/token/', obtain_jwt_token),
    # path('login/token-refresher/', refresh_jwt_token),
]
