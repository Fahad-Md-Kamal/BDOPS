from django.urls import path


from . import views
app_name = 'casesApp'

urlpatterns = [
    # Get All cases List
    path(
        '',
        views.CaseCreateListApiView.as_view(),
        name='cases-list'
    ),
    
    # Get A singel case's detail
    path(
        '<int:pk>/',
        views.CaseDetailApiView.as_view(),
        name='detail-case'
    ),
    # Check image
    path(
        'check-image/',
        views.ImageCheckApiView.as_view(),
        name='check-image'
    ),
    
    # Get chart's data
    path(
        'chart-data/',
        views.CasesChartData.as_view(),
        name='chart-data'
    ),

    # Get Generated PDF
    path(
        'report/',
        views.generate_report,
        name='chart-report'
    ),



]
