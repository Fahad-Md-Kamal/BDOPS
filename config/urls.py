from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/users/', include('UsersApp.urls')),
    path('api/auth/', include('UsersApp.auth.urls')),
]
