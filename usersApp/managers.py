from django.contrib.auth.hashers import make_password
from django.contrib.auth.models import BaseUserManager
from django.utils.translation import ugettext_lazy as _

class UserManager(BaseUserManager):
    """
    Is responsible for creating different types of system users
    """

    def create_user(self, email, password=None, **kwargs):
        """
        Creates and saves a new user
        """
        if not email or not username:
            raise ValueError(_('Email and username is required'))
        if len(password) < 6:
            raise ValueError(_('Password cannot be less than 4 charector'))
        # TODO: Validate Mixed type password
        user = self.model(email=self.normalize_email(email), **kwargs)
        user.set_password(password)
        user.save(using=self._db)
        
        return user

    
    def create_superuser(self, email, username, password):
        """
        For superusers registration
        """
        user = self.create_user(email=email, password=password)
        user.is_staff = True
        user.is_superuser = True
        user.is_active = True
        user.is_authority = True
        user.save(using=self._db)
        
        return user
        