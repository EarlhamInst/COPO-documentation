from django.contrib.auth.models import User
from django.db import models


class AssociatedProfileType(models.Model):
    users = models.ManyToManyField(User)
    name = models.CharField(max_length=100)
    label = models.CharField(max_length=100)
    is_approval_required = models.BooleanField(default=False)
    is_approval_required_for_updated_manifest = models.BooleanField(default=True)
    is_acceptance_email_notification_required = models.BooleanField(default=False)
    acceptance_email_body = models.TextField(blank=True, null=True)

    def __str__(self):
        return self.name

    def create_associated_profile_type(
        self,
        name,
        label,
        is_approval_required=False,
        is_acceptance_email_notification_required=False,
        acceptance_email_body="",
        is_approval_required_for_updated_manifest=True,
    ):
        self.name = name
        self.label = label
        self.is_approval_required = is_approval_required
        self.is_acceptance_email_notification_required = (
            is_acceptance_email_notification_required
        )
        self.acceptance_email_body = acceptance_email_body
        self.is_approval_required_for_updated_manifest = (
            is_approval_required_for_updated_manifest
        )
        self.save()
        return self

    def remove_all_associated_profile_types(self):
        AssociatedProfileType.objects.all().delete()
        return True

    def get_associated_profile_types(self):
        return AssociatedProfileType.objects.all()
