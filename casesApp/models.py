import os
import datetime
import uuid
from django.db import models
from django.contrib.auth import get_user_model
from config import abstract_model
from PIL import Image

User = get_user_model()


class FileManager:
    ''' Will manage Image files and photos '''
    @staticmethod
    def photo_path(instance, filename):
        basefilename, file_extension = os.path.splitext(filename)
        date = datetime.datetime.today()
        uid = uuid.uuid4()
        return f'Chekced_Images/{instance.user.email}/{uid}-{date}\
            {file_extension}'


class DetectedImage(abstract_model.BaseAbstractModel):
    ''' Responsible for Storing Detected Image file '''
    user = models.ForeignKey(
        User,
        on_delete=models.DO_NOTHING,
        related_name='checked_images')
    image = models.ImageField(upload_to=FileManager.photo_path)

    def save(self, *args, **kwargs):
        super(DetectedImage, self).save(*args, **kwargs)
        if self.image:
            img = Image.open(self.image.path)
            if img.height > 600 or img.width > 450:
                output_size = (600, 450)
                img.thumbnail(output_size)
                img.save(self.image.path)

    def __str__(self):
        return f'{self.user}\'s checked image on {self.posted_on}'


class RaisedCase(abstract_model.BaseAbstractModel):
    ''' Responsible for storing Raised cases information '''
    user = models.ForeignKey(User,
                             on_delete=models.DO_NOTHING,
                             related_name='issue_raiser')
    detected_image = models.ForeignKey(DetectedImage,
                                       on_delete=models.CASCADE,
                                       related_name='case_image')
    updated_by = models.ForeignKey(User,
                                   on_delete=models.DO_NOTHING,
                                   related_name='last_updator',
                                   blank=True, null=True)
    lat = models.DecimalField(max_digits=22,
                              decimal_places=16,
                              blank=False, null=True)
    lng = models.DecimalField(max_digits=22,
                              decimal_places=16,
                              blank=False, null=True)
    is_solved = models.BooleanField(default=False)
    is_approved = models.BooleanField(default=False)

    def __str__(self):
        return f'Case No: {self.id}'
