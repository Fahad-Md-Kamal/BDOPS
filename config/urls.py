
from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('user/', include('usersApp.urls')),
    # path('forum/', include('forumApp.urls', namespace='forum')),
]
