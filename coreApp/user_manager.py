from django.contrib.auth.hashers import make_password
from django.contrib.auth.models import BaseUserManager
from django.utils.translation import ugettext_lazy as _

class UserManager(BaseUserManager):
    """
    Is responsible for creating different types of system users
    """

    # def create_user(self, email, username, password=None, **kwargs):
    def create_user(self, email, password=None, **kwargs):
        """
        Creates and saves a new user
        """
        if not email or not kwargs['nid']:
            print(kwargs['nid'])
            raise ValueError(_('Email and NID no. is required'))
        if len(password) < 6:
            raise ValueError(_('Password cannot be less than 4 charector'))
        # TODO: Validate Mixed type password
        user = self.model(email=self.normalize_email(email), **kwargs)
        user.set_password(password)
        user.save(using=self._db)
        
        return user

    
    # def create_superuser(self, email, username, password, **kwargs):
    def create_superuser(self, email, password, **kwargs):
        """
        For superusers registration
        """
        user = self.create_user(email, password, **kwargs)
        # user = self.create_user(email, username, password, **kwargs)
        user.is_staff = True
        user.is_superuser = True
        user.is_active = True
        user.is_authority = True
        user.save(using=self._db)
        
        return user
        