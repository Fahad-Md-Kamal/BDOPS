import pytest
from django.test import  TestCase
from mixer.backend.django import mixer

from CoreApp import models
from CoreApp.CustomManagers import CutomUserManager

@pytest.mark.django_db
class TestUser(TestCase):

    def setUp(self):
        return super().setUp()

    def test_empty_email_and_username_to_create_user(self):
        with pytest.raises(ValueError):
            user = CutomUserManager.create_user(models.User, email='', username='', password='123')

    def test_password_check(self):
        with pytest.raises(ValueError):
            user = CutomUserManager.create_user(models.User, email='ff@gm.com', username='abc123', password='123')
    
    def test_user_incorrect_email_formate(self):
        # user = CutomUserManager.create_user(models.User, email='Fahad.hossain@gmail.com')
        user = mixer.blend(models.User, email="Fahad.hossain@gmail.com")
        assert user.email != user.email.lower()

    def test_user_created(self):
        user = mixer.blend(models.User)
        assert user.id == 1
