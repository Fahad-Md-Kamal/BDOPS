from django.urls import path


from . import views
app_name = 'casesApp'

urlpatterns = [
    path(
        '',
        views.CaseCreateListApiView.as_view(),
        name='cases-list'
    ),
    path(
        '<int:pk>/',
        views.CaseDetailApiView.as_view(),
        name='detail-case'
    ),
    path(
        'check-image/',
        views.ImageCheckApiView.as_view(),
        name='check-image'
    ),
    # path(
    #     'statistic/',
    #     views.ChartView.as_view(),
    #     name='cases-chart-view'
    # ),
    path(
        'chart-data/',
        views.CasesChartData.as_view(),
        name='chart-data'
    ),
]
