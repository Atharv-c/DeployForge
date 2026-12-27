
from django.test import TestCase
from django.urls import reverse
from .models import ShortURL


class TinyHopTests(TestCase):

    def test_homepage_loads(self):
        response = self.client.get(reverse("home"))

        self.assertEqual(response.status_code, 404)

    def test_short_url_creation(self):
        response = self.client.post(
            reverse("home"),
            {"original_url": "https://www.google.com"}
        )

        self.assertEqual(response.status_code, 200)
        self.assertEqual(ShortURL.objects.count(), 1)

    def test_short_url_redirect(self):
        short_url = ShortURL.objects.create(
            original_url="https://www.google.com",
            short_code="test1234"
        )

        response = self.client.get(
            reverse("redirect_url", args=[short_url.short_code])
        )

        self.assertRedirects(
            response,
            "https://www.google.com",
            fetch_redirect_response=False
        )
