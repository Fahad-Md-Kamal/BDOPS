from django.contrib import admin

from .models import Donation


@admin.register(Donation)
class DonationAdmin(admin.ModelAdmin):
    list_display = ('amount',)
    list_filter = ('donated_by', 'amount', )
    search_fields = ('donated_by',)
    ordering = ('timestamp',)
