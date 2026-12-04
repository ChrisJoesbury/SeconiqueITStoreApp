"""
URL configuration for the project.
"""
from django.contrib import admin
from django.urls import include, path

admin.site.site_header = "Seconique IT Store"
admin.site.site_title = "IT Store"
admin.site.index_title = "Records"

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', include('stockroom.urls')),
]
