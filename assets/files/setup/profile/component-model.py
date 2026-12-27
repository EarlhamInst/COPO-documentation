# models.py
from django.db import models
from .title_button_model import TitleButton
from .record_action_button_model import RecordActionButton


class Component(models.Model):
    class Meta:
        ordering = ["id"]

    base_component = models.CharField(max_length=100, null=True)
    name = models.CharField(max_length=100, unique=True)
    title = models.CharField(max_length=100)
    subtitle = models.CharField(max_length=100, blank=True, null=True)
    button_label = models.CharField(max_length=100, blank=True, null=True)
    schema_name = models.CharField(max_length=100, blank=True, null=True)
    group_name = models.CharField(max_length=100, blank=True, null=True)
    table_id = models.CharField(max_length=100)
    # Name of folder for local file uploads
    upload_folder = models.CharField(max_length=100, blank=True, null=True)
    reverse_url = models.CharField(max_length=100, blank=True, null=True)
    widget_icon = models.CharField(max_length=100, blank=True, null=True)
    widget_icon_class = models.CharField(max_length=100, blank=True, null=True)
    material_icon = models.CharField(max_length=100, blank=True, null=True)
    widget_colour = models.CharField(max_length=200, blank=True, null=True)
    recordaction_buttons = models.ManyToManyField(RecordActionButton, blank=True)
    title_buttons = models.ManyToManyField(TitleButton, blank=True)
    tour_config = models.JSONField(default=dict, blank=True)
    # HTML shown in the 'Getting started' section of the component's page
    description = models.TextField(blank=True, null=True)
    show_count = models.BooleanField(default=False)

    def __str__(self):
        return self.name + " : " + self.title

    def create_component(
        self,
        name,
        title,
        subtitle,
        widget_icon,
        widget_colour,
        widget_icon_class,
        table_id,
        reverse_url,
        schema_name="",
        base_component="",
        group_name="",
        button_label="",
        material_icon="",
        upload_folder="",
        show_count=False,
    ):
        self.name = name.lower()
        self.title = title
        self.button_label = button_label if button_label else title
        self.subtitle = subtitle
        self.widget_icon = widget_icon
        self.widget_colour = widget_colour
        self.widget_icon_class = widget_icon_class
        self.material_icon = material_icon
        self.table_id = table_id
        self.reverse_url = reverse_url
        self.schema_name = schema_name
        self.base_component = base_component or self.name
        self.group_name = group_name
        self.upload_folder = upload_folder
        self.show_count = show_count
        self.save()
        return self

    def remove_all_components(self):
        Component.objects.all().delete()
        return True
