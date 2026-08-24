from django.http import JsonResponse
from django.urls import path


def health(request):
    return JsonResponse({"service": "backend2", "status": "ok"})


urlpatterns = [path("health/", health, name="health")]
