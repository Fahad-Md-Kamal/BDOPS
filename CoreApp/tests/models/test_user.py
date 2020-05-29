from django.test import  TestCase
from django.contrib.auth import get_user_model
import pytest
from mixer.backend.django import mixer

from CoreApp.CustomManagers import CutomUserManager

User = get_user_model()


@pytest.mark.django_db
class TestUserManager(TestCase):


    def test_empty_email_and_username_to_create_user(self):
        with pytest.raises(ValueError):
            user = CutomUserManager.create_user(User, email='', username='', password='123')
            

    def test_password_check(self):
        with pytest.raises(ValueError):
            user = CutomUserManager.create_user(User, email='ff@gm.com', username='abc123', password='123')


    def test_user_created(self):
        user = mixer.blend(User)
        assert user.id == 1


    def test_create_user(self):
        user = User.objects.create_user(email='user@gmail.com', username='user123', password='123456')
        self.assertEquals(user.email, 'user@gmail.com')
        self.assertFalse(user.is_active)
        self.assertFalse(user.is_staff)
        self.assertFalse(user.is_superuser)


    def test_create_superuser(self):
        user = User.objects.create_superuser(email='user@gmail.com', username='user123', password='123456')
        self.assertEquals(user.email, 'user@gmail.com')
        self.assertTrue(user.is_active)
        self.assertTrue(user.is_staff)
        self.assertTrue(user.is_superuser)
        self.assertTrue(user.is_superuser)
