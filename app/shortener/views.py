from django.shortcuts import render
from .models import ShortURL
import uuid


def home(request):
    if request.method == "POST":
        original_url = request.POST.get("original_url")

        short_code = uuid.uuid4().hex[:8]

        ShortURL.objects.create(
            original_url=original_url,
            short_code=short_code
        )

        return render(request, "shortener/home.html", {
            "short_code": short_code
        })

    return render(request, "shortener/home.html")

from django.shortcuts import render , get_object_or_404, redirect


def redirect_url(request, short_code):
    url = get_object_or_404(ShortURL, short_code=short_code)
    return redirect(url.original_url)