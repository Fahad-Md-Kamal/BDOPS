from django.db import models
from config import abstract_model
from django.contrib.auth import get_user_model

User = get_user_model()


class PatientInfo(abstract_model.BaseAbstractModel):
    name = models.CharField(max_length=100)
    date_of_birth = models.DateField(null=True, blank=True)
    identified_positive = models.DateField(null=True, blank=True)
    lat = models.DecimalField(max_digits=22,
                              decimal_places=16,
                              blank=False, null=True)
    lng = models.DecimalField(max_digits=22,
                              decimal_places=16,
                              blank=False, null=True)
    stored_by = models.ForeignKey(User, on_delete=models.DO_NOTHING)
    is_still_positive = models.BooleanField(default=True)

    @property
    def getWarnedAreas(self):
        return WarnedArea.objects.filter(patient=self.id)

    def __str__(self):
        return self.name


class WarnedArea(abstract_model.BaseAbstractModel):
    patient = models.ForeignKey(PatientInfo,
                                on_delete=models.CASCADE,
                                related_name='warned_areas')
    lat = models.DecimalField(max_digits=22,
                              decimal_places=16,
                              blank=False,
                              null=True)
    lng = models.DecimalField(max_digits=22,
                              decimal_places=16,
                              blank=False,
                              null=True)

    def __str__(self):
        return self.patient.name
