from django.urls import path


from . import views

urlpatterns = [
    path('', views.DonationSessionView.as_view(), name='donation-detail'),
]
