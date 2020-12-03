from rest_framework import serializers

from .models import DetectedImage, RaisedCase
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

    class Meta:
        model = DetectedImage
        fields = ('id',
                  'image',
                  'posted_on',
                  'updated_on',
                  'user',)

    # TODO: if there is checked image send result else send original image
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
        # if larva:
        #     for (x, y, w, h) in larva:
        #         image = cv2.rectangle(converted_colored_image,
        #                               (x, y), (x+w, y+h), (255, 0, 0), 2)
        #     # convert the image from the array
        #     detected_img = Image.fromarray(image)
        # else:
        #     detected_img = Image.fromarray(converted_colored_image)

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


class CasesSerializer(serializers.ModelSerializer):

    user = UserListSerializer(read_only=True)
    updated_by = UserListSerializer(read_only=True)
    checked_image = ImageCheckerSerializer(
        source='detected_image', read_only=True)

    class Meta:
        model = RaisedCase
        fields = ('id',
                  'detected_image',
                  'posted_on',
                  'updated_on',
                  'updated_by',
                  'is_solved',
                  'is_approved',
                  'lat',
                  'lng',
                  'user',
                  'checked_image',)

        read_only_fields = (
            'user',
            'updated_by',
        )

    def update(self, instance, validated_data):
        instance.is_solved = validated_data.get(
            'is_solved',
            instance.is_solved
        )
        instance.is_approved = validated_data.get(
            'is_approved',
            instance.is_approved
        )
        instance.lat = validated_data.get(
            'lat',
            instance.lat
        )
        instance.lng = validated_data.get(
            'lng',
            instance.lng
        )
        instance.save()
        return instance
