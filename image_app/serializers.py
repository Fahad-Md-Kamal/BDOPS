from rest_framework import serializers

from .models import DetectedImage
from userApp.serializers import UserListSerializer
from PIL import Image
from io import BytesIO
import cv2
import os
import numpy as np
from django.core.files.uploadedfile import InMemoryUploadedFile

CASCADE_TRAINED_DATA = cv2.CascadeClassifier(
    f'{os.path.abspath(os.path.dirname(__file__))}/cascade/cascade.xml')


class ImageCheckerSerializer(serializers.ModelSerializer):

    user = UserListSerializer(required=False, read_only=True)
    is_detected = serializers.BooleanField(read_only=True)

    class Meta:
        model = DetectedImage
        fields = ('image',
                  'is_detected',
                  'user',)

    def create(self, validated_data):
        request = self.context.get('request')
        user = request.user

        # Open Image
        pil_img = Image.open(validated_data['image'])

        # convert image to array
        converted_colored_image = np.array(pil_img)

        # check the image
        img_grey = cv2.cvtColor(converted_colored_image, cv2.COLOR_BGR2GRAY)
        larva = CASCADE_TRAINED_DATA.detectMultiScale(img_grey, 1.01, 7)
        for (x, y, w, h) in larva:
            image = cv2.rectangle(converted_colored_image,
                                  (x, y), (x+w, y+h), (255, 0, 0), 2)

        # convert the image from the array
        detected_img = Image.fromarray(image)

        # # Save image
        buffer = BytesIO()
        detected_img.save(buffer, format='jpeg')
        img_file = InMemoryUploadedFile(buffer,
                                        'photo',
                                        'detected_image.jpeg',
                                        'image/jpeg',
                                        None,
                                        None)
        obj = DetectedImage(user=user, image=img_file)
        obj.save()
        return obj
