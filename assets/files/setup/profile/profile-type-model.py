# models.py
from django.db import models
from .component_model import Component
from .associated_profile_type_model import AssociatedProfileType
from .record_action_button_model import RecordActionButton


class ProfileType(models.Model):
    class Meta:
        ordering = ["description"]

    associated_profile_types = models.ManyToManyField(AssociatedProfileType, blank=True)
    components = models.ManyToManyField(Component, blank=True)
    action_buttons = models.ManyToManyField(RecordActionButton, blank=True)
    type = models.CharField(max_length=20, unique=True)
    description = models.CharField(max_length=255)
    widget_colour = models.CharField(max_length=200, blank=True, null=True)
    is_dtol_profile = models.BooleanField(default=False)
    is_permission_required = models.BooleanField(default=True)
    is_sample_released_on_submission = models.BooleanField(
        default=False,
        help_text=(
            "Automatically release samples and make them public immediately "
            "after submission, without requiring a review or a separate publish step."
        ),
    )
    post_save_action = models.CharField(max_length=100, blank=True, null=True)
    pre_save_action = models.CharField(max_length=100, blank=True, null=True)
    post_delete_action = models.CharField(max_length=100, blank=True, null=True)
    is_deprecated = models.BooleanField(default=False, blank=True, null=True)
    tour_id = models.CharField(
        max_length=100,
        blank=True,
        null=True,
        help_text="Optional tour ID for quick tours",
    )

    def __str__(self):
        return self.type + " : " + self.description

    def create_profile_type(
        self,
        type,
        description,
        widget_colour,
        is_dtol_profile,
        is_permission_required,
        is_sample_released_on_submission=False,
        post_save_action=None,
        pre_save_action=None,
        post_delete_action=None,
        is_deprecated=False,
        tour_id=None,
    ):
        self.type = type
        self.description = description
        self.widget_colour = widget_colour
        self.is_dtol_profile = is_dtol_profile
        self.is_permission_required = is_permission_required
        self.is_sample_released_on_submission = is_sample_released_on_submission
        self.post_save_action = post_save_action
        self.pre_save_action = pre_save_action
        self.post_delete_action = post_delete_action
        self.is_deprecated = is_deprecated
        self.tour_id = tour_id

        self.save()
        return self

    def remove_all_profile_types(self):
        ProfileType.objects.all().delete()
        return True

    def get_profile_types(self):
        return ProfileType.objects.all()
