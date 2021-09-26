
from django.contrib import admin
from django.urls import path, include
from django.conf.urls.static import static
from django.conf import settings
from .views import HomePageView

urlpatterns = [
    path('', HomePageView.as_view(), name='homepage'),
    path('admin/', admin.site.urls),
    path('user/', include('userApp.urls')),
    path('forum/', include('forumApp.urls')),
    path('assignment/', include('userAssignments.urls')),
    path('donation/', include('donation_app.urls')),
    path('chat/', include('chat.urls')),
    path('case/', include('casesApp.urls', namespace='casesApp')),
    path('patient/', include('patientTracking.urls',
                             namespace='patientTracking')),

]+static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
