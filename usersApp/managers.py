from django.contrib.auth.models import BaseUserManager
from django.utils.translation import ugettext_lazy as _

class UserManager(BaseUserManager):
    """
    Is responsible for creating different types of system users
    """

    def create_user(self, email, username, password, **kwargs):
        """
        For users registration
        """
        if not email or not username:
            raise ValueError(_('Email and username is required'))
        if len(password) < 6:
            raise ValueError(_('Password cannot be less than 4 charector'))
        # TODO: Validate Mixed type password
        email = self.normalize_email(email)
        user = self.model(email=email, username=username)
        user.set_password(password)
        user.save()
        return user

    
    def create_superuser(self, email, username, password, **kwargs):
        """
        For superusers registration
        """
        user = self.create_user(email=email, username=username, password=password)
        user.is_superuser = True
        user.is_staff = True
        user.is_active = True
        user.is_authority = True
        user.save()
        return user