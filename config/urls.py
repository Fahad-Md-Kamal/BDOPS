
from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('user/', include('usersApp.urls', namespace='user')),
    path('auth/', include('dj_rest_auth.urls')),
]
