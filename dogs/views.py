# dogs/views.py

from django.http import HttpResponse

def home(request):
    return HttpResponse("<h1>DogAPI Placeholder Running!</h1><p>Check the Docker setup and PostgreSQL connection by going to /admin/</p>")