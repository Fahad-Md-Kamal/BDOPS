from django.contrib.auth.models import BaseUserManager
from django.utils.translation import ugettext_lazy as _


class CutomUserManager(BaseUserManager):
    """
    Is responsible for creating different types of system users.
    """
    def create_user(self, email, username, password, **kwargs):
        """
        For signup new users to the system.
        """
        if not email or not username:
            raise ValueError(_('Email and Username is required'))
        if len(password) < 4:
            raise ValueError(_('Password cannot be less than 4 charector'))
        email = self.normalize_email(email)
        user = self.model(email=email, username = username, **kwargs)
        user.set_password(password)
        user.save()
        return user


    def create_superuser(self, email, username, password, **kwargs):
        """
        For registering superusers of the system.
        """
        user = self.create_user(email=email, username=username,password=password)
        user.is_superuser = True
        user.is_staff = True
        user.is_active = True
        user.is_supervisor = True
        user.save()

        return user

