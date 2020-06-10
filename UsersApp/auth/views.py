
from rest_framework.authtoken.views import ObtainAuthToken
from rest_framework.authtoken.models import Token
from rest_framework_simplejwt.views import TokenObtainSlidingView

from UsersApp.auth.serializers import JwtTokenObtainSerializer

class AuthTokenObtainPairView(TokenObtainSlidingView):
    serializer_class = JwtTokenObtainSerializer
