.. _add-schema-based-component:

==================================
Adding a Schema-Based Component
==================================

A **schema-based component** is a component whose metadata is collected with a
manifest that is defined by a schema spreadsheet in the
`COPO-schemas <https://github.com/EarlhamInst/COPO-schemas>`__ repository.
Single-cell (``singlecell``), Reads (``reads_schema``), REMBI
(``rembi``) and ST FISH (``stx_fish``) are schema-based
components.

They all share one implementation, so a new schema usually needs **no new
Django app, views, URLs, templates or JavaScript**. The shared code provides
the component's page, blank manifests, manifest upload and validation, the
records table and submission.

.. list-table:: Where the shared code lives
   :header-rows: 1
   :widths: 40 60

   * - Location
     - What it does
   * - ``common/schemas/schema_handlers/base.py``
     - ``SchemaHandler`` loads schema spreadsheets and writes manifests.
       ``SchemaSpreadsheet`` reads, validates and collects uploaded manifests.
   * - ``common/schemas/schema_handlers/registry.py``
     - Says which handler and spreadsheet classes, and which records collection,
       each schema uses
   * - ``common/schemas/schema_handlers/update.py``
     - ``update_all_schemas()`` loads every schema in ``COPO_SCHEMA_URL``
   * - ``src/apps/copo_schema_submission/``
     - The default classes, the component page and every schema endpoint
   * - ``src/apps/copo_core/profile_type_hooks.py``
     - Lets a profile type change shared pages and tasks
   * - ``src/apps/copo_core/record_actions.py``
     - Lets an app add actions to record buttons

.. raw:: html

   <hr>

What Changed
------------

If you have worked on COPO before, these are the differences from the
single-cell-only setup.

.. list-table::
   :header-rows: 1
   :widths: 30 35 35

   * - Item
     - Before
     - Now
   * - Schema spreadsheet URLs
     - ``SINGLE_CELL_SCHEMAS_URL`` list
     - ``COPO_SCHEMA_URL`` dictionary keyed by schema name, in
       ``src/main_config/settings/data.py``
   * - Loading schemas
     - ``celery -A src call src.apps.copo_single_cell_submission.tasks.update_singlecell_schema``
     - ``celery -A src call src.apps.copo_core.tasks.update_manifest_schemas``.
       It also runs daily and when a Celery worker starts.
   * - COPO's own forms and lookups
     - ``python manage.py setup_schemas``
     - ``python manage.py setup_form_schemas``. It is not needed for a new schema.
   * - Shared schema app
     - ``src/apps/copo_single_cell_submission/``
     - ``src/apps/copo_schema_submission/``
   * - Schemas collection
     - ``SingleCellSchemasCollection`` and class ``SinglecellSchemas``
     - ``SchemasCollection`` (component ``schemas``) and class ``Schemas``
   * - Records collection
     - Every schema's records in ``SingleCellCollection``
     - Each schema can have its own collection, e.g. ``ReadCollection`` and
       ``ImageCollection``
   * - Records class
     - ``Singlecell``
     - ``SchemaRecords``, in ``common/dal/schema_da.py``
   * - Default schema classes
     - ``SingleCellSchemasHandler`` and ``SinglecellschemasSpreadsheet`` in
       ``SingleCellSchemasHandler.py``
     - ``DefaultSchemaHandler`` and ``DefaultSchemaSpreadsheet`` in
       ``src/apps/copo_schema_submission/utils/default_schema_classes.py``
   * - Default validators
     - ``SingleCellSchemaValidators.py`` and ``SingleCellOverallValidators.py``
     - ``schema_validators.py`` and ``overall_validators.py``
   * - Schema views and URL names
     - ``parse_singlecell_spreadsheet``, ``save_singlecell_records`` and
       ``copo_singlecell``
     - ``parse_schema_spreadsheet``, ``save_schema_records`` and ``copo_schema``
   * - URL prefix
     - ``/copo/copo_single_cell/``. Only its ``term/`` URLs still work, and
       they redirect to the new prefix.
     - ``/copo/schemas/``
   * - Component page URL
     - ``/copo/schemas/view/<profile_id>/<schema_name>/<component>``.
       It still works.
     - ``/copo/schemas/<component>/<profile_id>/``
   * - Component ``reverse_url``
     - ``copo_single_cell_submission:copo_singlecell``
     - ``copo_schema_submission:copo_schema_component``. The old namespace
       has been removed.
   * - Schema-specific behaviour
     - ``if schema_name == ...`` checks in shared code
     - Handler and spreadsheet subclasses registered per schema, and profile type hooks
   * - Profile type hooks
     - Listed in ``PROFILE_TYPE_HOOKS`` in ``copo_core``
     - Registered from the profile type's app with ``register_profile_type_hooks``
   * - Page JavaScript and settings
     - Written into the shared templates
     - ``page_scripts`` and ``requires_data_files`` on the schema's handler, and
       ``get_profile_page_scripts()`` on profile type hooks
   * - Record button actions
     - Listed in ``copo_forms`` in ``copo_core``
     - App-specific actions registered from the app with
       ``register_record_action``
   * - API manifest list (``/api/populate_manifest_table``)
     - Each schema listed in ``manifest_view.py``
     - Every schema in ``COPO_SCHEMA_URL``, unless it sets ``in_api=False``

.. important::

   After deploying these changes to a server that has existing data, run
   this once:

   .. code-block:: bash
      :caption: Move schemas and records into their new collections

      python manage.py migrate_collections --dry-run   # shows what would change
      python manage.py migrate_collections
      python manage.py setup_profile_types   # saves the new reverse_url values

.. raw:: html

   <hr>

Choose What You Need
--------------------

.. list-table::
   :header-rows: 1
   :widths: 55 45

   * - If the new schema...
     - Follow
   * - Only has its own spreadsheet and otherwise behaves like single-cell
     - Steps 1 to 4
   * - Stores its records in their own collection
     - Add Step 5
   * - Needs its own validation, manifest layout, page behaviour or record
       buttons
     - Add Step 6, which needs a Django app
   * - Belongs to a profile type that changes shared pages (e.g. the Samples page)
     - Add Step 7

The examples use the schema name ``MY_SCHEMA`` and the component name
``my_schema``.

.. raw:: html

   <hr>

Step 1: Create the Schema Spreadsheet
-------------------------------------

Add the spreadsheet to the COPO-schemas repository, named
``<path>_v<version>.xlsx``, e.g. ``my_schema/my_schema_main_v0.1.xlsx``.
See :ref:`defining-other-data-types` for its worksheets and columns.

Every schema can also have an optional ``checklists_filter`` worksheet. It
limits the checklists offered on the component's page. Each row has a checklist
``key`` and one column per value to match. A blank cell matches any value.

.. code-block:: text
   :caption: checklists_filter worksheet

   key                 sample_type
   version_tissue_x    Tissue
   version_any_y

By default, each column is matched against the profile's field of the same
name. A handler can give other values; see Step 6.

If a worksheet's data does not start on the manifest's usual row, set the
optional ``first_data_line_no`` column for that component in the
``components`` worksheet. The default is ``2``. Validation messages use it to
report the right row numbers.

Step 2: Register the Schema in ``data.py``
------------------------------------------

In ``src/main_config/settings/data.py``, add the schema's version to
``MANIFEST_VERSION`` and its spreadsheet to ``COPO_SCHEMA_URL``.

.. code-block:: python
   :caption: src/main_config/settings/data.py

   MANIFEST_VERSION = {
       ...
       'MY_SCHEMA': '0.1',
   }

   COPO_SCHEMA_URL = {
       ...
       # Loads <COPO_SCHEMAS_REPOSITORY_URL>/my_schema/my_schema_main_v0.1.xlsx
       'MY_SCHEMA': _copo_schema('MY_SCHEMA', 'my_schema/my_schema_main'),
   }

.. note::

   - The key, ``MY_SCHEMA``, is the **schema name**. It must be the same in
     ``MANIFEST_VERSION``, ``COPO_SCHEMA_URL``, the component's ``schema_name``
     (Step 4) and any registration (Steps 5 and 6).
   - The API manifest list includes the schema's checklists, with the
     manifest ``type`` ``my_schema`` (the lowercased schema name). To use
     another type, pass ``api_manifest_type='...'`` to ``_copo_schema``. To
     leave the schema out of the list, pass ``in_api=False``. Schemas COPO
     does not already list appear after the others, sorted by type.
   - To try a local spreadsheet, set ``'url'`` to its path relative to the
     project root, e.g.
     ``{'url': 'my_schema_main_v0.1.xlsx', 'version': '0.1'}``.
   - To release a new schema version, add the new file to COPO-schemas and
     change only the version in ``MANIFEST_VERSION``.

Step 3: Load the Schema
-----------------------

In the web container (see :ref:`project-local-setup-index`), run:

.. code-block:: bash
   :caption: Load every schema in COPO_SCHEMA_URL

   celery -A src call src.apps.copo_core.tasks.update_manifest_schemas

This saves each schema to ``SchemasCollection`` and writes its blank manifests
to ``MANIFEST_PATH``. The task also runs daily and whenever a Celery worker
starts. If one schema fails to load, the error is logged and the other schemas
are still loaded.

.. tip::

   You do **not** need ``setup_form_schemas`` for a new schema. That command
   builds COPO's own forms and lookups, such as the profile form in
   ``common/schemas/copo/uimodels/mappings/copo_mappings/copo_profile.json``.
   Run it only if you change one of those, e.g. to add a profile field for a
   new profile type.

Step 4: Add the Component
-------------------------

In ``src/apps/copo_core/management/commands/setup_profile_types.py``, create
the component, give it buttons and add it to the profile types that offer it.

.. code-block:: python
   :caption: src/apps/copo_core/management/commands/setup_profile_types.py

   my_schema = Component().create_component(
       name="my_schema",
       title="My schema",
       widget_icon="table",
       widget_colour="teal",
       widget_icon_class="fa fa-table",
       material_icon="table",
       table_id="singlecell_table",
       reverse_url="copo_schema_submission:copo_schema_component",
       subtitle="#component_subtitle",
       schema_name="MY_SCHEMA",
       upload_folder="my_schema",
       base_component="singlecell",
       button_label="My schema",
       show_count=True,
   )

   my_schema.recordaction_buttons.set(
       [delete_singlecell_multi, download_singlecell_manifest_single]
   )
   my_schema.title_buttons.set(
       [
           new_singlecell_spreadsheet_template,
           download_blank_manifest_template,
           quick_tour_template,
       ]
   )

   # Add it to the profile types that offer it
   biodata.components.set([..., my_schema])

.. list-table:: Fields that make it a schema-based component
   :header-rows: 1
   :widths: 25 75

   * - Field
     - Value
   * - ``name``
     - Appears in the page URL ``/copo/schemas/<name>/<profile_id>/``. Use
       lowercase letters, digits and underscores, and avoid ``view`` and
       ``term``.
   * - ``schema_name``
     - The schema name from Step 2. A component with a ``schema_name`` always
       opens the shared schema page.
   * - ``reverse_url``
     - ``copo_schema_submission:copo_schema_component``
   * - ``base_component``
     - ``singlecell``, so that the shared page, JavaScript and buttons are used
   * - ``table_id``
     - ``singlecell_table``
   * - ``upload_folder``
     - Folder that local file uploads for the component are stored in
   * - ``show_count``
     - ``True`` to show the number of records on the component's button on the
       Work profiles page. The default is ``False``.

Optionally, add the text for the page's "Getting started" section to
``COMPONENTS_DESCRIPTION`` in ``profile_components_description.py``, and its
quick tour to ``COMPONENTS_TOUR_CONFIG`` in
``profile_components_tour_config.py``. Both dictionaries are keyed by the
component ``name``.

Then run:

.. code-block:: bash

   python manage.py setup_profile_types

.. warning::

   ``setup_profile_types`` deletes and recreates every profile type, component
   and button. Always change them in the command, not only in the Django admin.

Step 5: Give the Records Their Own Collection (Optional)
--------------------------------------------------------

By default, a schema's records are stored in ``SingleCellCollection``. To store
them in their own collection, do the following:

1. Add the collection to ``COMPONENT_COLLECTIONS`` in
   ``common/dal/collections.py``:

   .. code-block:: python

      'my_schema': 'MySchemaCollection',

2. Register it for the schema:

   - **Without its own app:** add it to ``BUILT_IN_SCHEMA_RECORDS_COMPONENTS`` in
     ``src/apps/copo_schema_submission/apps.py``:

     .. code-block:: python

        BUILT_IN_SCHEMA_RECORDS_COMPONENTS = {
            ...
            'MY_SCHEMA': 'my_schema',
        }

   - **With its own app:** pass ``records_component='my_schema'`` to
     ``register_schema_classes`` (Step 6).

3. If records of the schema already exist, move them with:

   .. code-block:: bash

      python manage.py migrate_collections

In code, use ``SchemaRecords(schema_name=...)`` (from
``common.dal.schema_da``) so the schema's collection is
used. Lookups by study or record ID alone, such as
``SchemaRecords.find_record()``, search every schema's collection.

Step 6: Create a Django App (Only If the Schema Behaves Differently)
--------------------------------------------------------------------

Create an app when the schema needs its own validators, manifest layout,
checks or page behaviour. The app only holds the schema's classes and
registers them. The shared page and endpoints still serve the component.

1. Create the app and add it to ``PROJECT_APPS`` in
   ``src/main_config/settings/base.py``:

   .. code-block:: bash

      mkdir src/apps/my_schema
      python manage.py startapp my_schema src/apps/my_schema

   .. code-block:: python
      :caption: src/main_config/settings/base.py

      PROJECT_APPS = [
          ...
          'src.apps.my_schema',
      ]

2. Subclass the default classes and override only what differs:

   .. code-block:: python
      :caption: src/apps/my_schema/utils/handler.py

      from src.apps.copo_schema_submission.utils.default_schema_classes import (
          DefaultSchemaHandler,
          DefaultSchemaSpreadsheet,
      )

      from . import validators


      class MySchemaHandler(DefaultSchemaHandler):
          # A blank manifest writes each sample's name to this field
          sample_name_field = 'specimen_id'

          def check_blank_manifest(self, profile, request_data):
              if not profile.get('sample_type'):
                  return {'status': 'error', 'message': 'Set the sample type first.'}
              return {'status': 'success', 'message': ''}


      class MySchemaSpreadsheet(DefaultSchemaSpreadsheet):
          required_validators_module = validators

3. Register them when the app is ready:

   .. code-block:: python
      :caption: src/apps/my_schema/apps.py

      from django.apps import AppConfig


      class MySchemaConfig(AppConfig):
          default_auto_field = 'django.db.models.BigAutoField'
          name = 'src.apps.my_schema'

          def ready(self):
              from common.schemas.schema_handlers.registry import (
                  register_schema_classes,
              )

              from .utils.handler import MySchemaHandler, MySchemaSpreadsheet

              register_schema_classes(
                  'MY_SCHEMA',
                  handler=MySchemaHandler,
                  spreadsheet=MySchemaSpreadsheet,
                  records_component='my_schema',  # Optional, see Step 5
              )

   Any class or records component that is not given falls back to the
   default one.

.. list-table:: What a handler (``SchemaHandler``) can change
   :header-rows: 1
   :widths: 35 65

   * - Attribute or method
     - Use
   * - ``schema_sheets``
     - Worksheet names, if the spreadsheet uses other names. Set one to
       ``None`` if the schema has no such worksheet.
   * - ``check_schema_sheets``
     - Function returning quality warnings for the schema's worksheets
   * - ``sample_name_field``, ``get_sample_name_field(schema)``
     - Field a blank manifest writes sample names to. The default is the
       ``sample`` component's identifier.
   * - ``write_manifest(...)``
     - How manifests are written. It receives ``profile_id`` and ``request``.
   * - ``get_checklist_filter_values(profile)``
     - Values matched against ``checklists_filter``. The default is
       ``[profile]``.
   * - ``get_page_context(profile, checklist_ids_by_filter)``
     - Extra template context for the component's page
   * - ``check_blank_manifest(profile, request_data)``
     - Whether a blank manifest can be downloaded
   * - ``check_manifest_upload(profile, request_data)``
     - Whether a manifest can be uploaded
   * - ``carry_over_existing_rows(...)``
     - Existing rows that a new upload keeps. By default, none are kept.
   * - ``page_scripts``
     - JavaScript files the component's page loads after the shared page
       script, as paths for ``{% static %}``, e.g.
       ``('copo/js/my_schema.js',)``. Put the files in the app's
       ``static/copo/js/`` folder.
   * - ``requires_data_files``
     - Whether the page asks for data files before a manifest. The default
       is ``True``.

.. list-table:: What a spreadsheet (``SchemaSpreadsheet``) can change
   :header-rows: 1
   :widths: 35 65

   * - Attribute
     - Use
   * - ``required_validators_module``
     - Module whose ``Validator`` subclasses run on each worksheet
   * - ``overall_validators_module``
     - Module whose ``Validator`` subclasses run across all worksheets
   * - ``messages``
     - Messages shown to users, e.g. ``incorrect_manifest``

A validator subclasses ``common.validators.validator.Validator`` and
implements ``validate()``:

- **Per-worksheet validators** get one worksheet as ``data`` with its
  ``schema``, ``component`` and ``first_data_line_no``. They return
  ``(errors, warnings, flag, missing_mandatory_column_count)``. If the count
  is above ``0``, validation stops and the upload is reported as the wrong
  manifest.
- **Overall validators** get every worksheet as ``data`` with ``schemas``.
  They return ``(errors, warnings, flag)``.

The default validators in
``src/apps/copo_schema_submission/utils/validator/`` are examples.

.. note::

   Every manifest has a hidden ``copo_checklist`` worksheet that records the
   checklist it was made for. An upload made for another checklist is rejected
   with the ``incorrect_manifest`` message. Manifests without that worksheet
   (older ones) are accepted.

To add a record button that runs the app's own code, e.g. to submit the
selected record to another service, register a **record action** in the
app's ``AppConfig.ready()``. The handler gets the request's ``BrokerDA``,
with ``profile_id``, ``request_dict`` (the posted data) and ``context``, and
returns the context sent back to the page.

.. code-block:: python
   :caption: src/apps/my_schema/utils/record_actions.py

   def submit_to_service(broker):
       study_id = broker.request_dict.get('study_id', '')
       ...
       broker.context['action_feedback'] = {'status': 'success', 'message': 'Submitted'}
       return broker.context

.. code-block:: python
   :caption: src/apps/my_schema/apps.py

   def ready(self):
       ...
       from src.apps.copo_core.record_actions import register_record_action

       from .utils.record_actions import submit_to_service

       register_record_action('submit_to_service', submit_to_service)

Then, in ``setup_profile_types.py``, create a button whose ``action`` is the
same name and add it to the component's ``recordaction_buttons``:

.. code-block:: python
   :caption: src/apps/copo_core/management/commands/setup_profile_types.py

   submit_to_service_single = RecordActionButton().create_record_action_button(
       name="submit_to_service_single",
       title="Submit record to the service",
       label="Submit",
       type="single",
       error_message="Please select one record to submit",
       icon_class="fa fa-paper-plane",
       action="submit_to_service",
       icon_colour="teal",
   )

COPO's own actions, such as ``delete_singlecell``, cannot be replaced this way.

Step 7: Extend a Profile Type With Hooks (Optional)
---------------------------------------------------

Profile type hooks change shared pages and tasks for one profile type,
whichever components it has. Examples are the Work profiles page, the Samples
page and sample submission. Subclass ``ProfileTypeHooks``, override only what
differs, and register the class in the app's ``AppConfig.ready()``:

.. code-block:: python
   :caption: src/apps/my_schema/utils/profile_type_hooks.py

   from src.apps.copo_core.profile_type_hooks import SUCCESS, ProfileTypeHooks


   class MyProfileTypeHooks(ProfileTypeHooks):
       def check_sample_submission(self, profile, sample_ids):
           if not profile.get('budget_holder'):
               return {'status': 'error', 'message': 'Add a budget holder first.'}
           return SUCCESS

.. code-block:: python
   :caption: src/apps/my_schema/apps.py

   def ready(self):
       ...
       from src.apps.copo_core.profile_type_hooks import register_profile_type_hooks

       # The hooks can be given by dotted path so that their module is
       # only imported when they are used
       register_profile_type_hooks(
           'my_type', 'src.apps.my_schema.utils.profile_type_hooks.MyProfileTypeHooks'
       )

``copo_core`` does not need to change.

.. list-table:: Hooks
   :header-rows: 1
   :widths: 40 60

   * - Hook
     - Use
   * - ``can_create_profile(user)``
     - Whether the user is offered the profile type
   * - ``get_profile_card_fields()``, ``get_profile_card(profile)``
     - Extra details and ``data-*`` attributes on the profile's card
   * - ``get_profile_page_scripts()``
     - JavaScript files the Work profiles page loads for the profile type,
       e.g. for its cards' buttons, as paths for ``{% static %}``
   * - ``get_sample_page_context(profile)``
     - Extra context for the Samples page, e.g. a ``manifest_group`` dropdown
   * - ``check_blank_sample_manifest``, ``get_blank_sample_manifest_row_limit``
     - Blank sample manifests
   * - ``prepare_sample_upload``, ``check_sample_submission``
     - Sample uploads and submission
   * - ``join_shared_profile(profile, token)``
     - Joining a profile from a share link
   * - ``get_linked_biosamples(profile)``
     - BioSamples linked to the profile
   * - ``get_missing_value_message(component, field_name)``
     - Message for a missing value

To run code when a profile is saved or deleted, set the profile type's
``pre_save_action``, ``post_save_action`` or ``post_delete_action`` in
``setup_profile_types.py`` to a function's dotted path.

.. raw:: html

   <hr>

Check It Works
--------------

#. ``python manage.py check`` reports no issues.
#. The Celery task from Step 3 logs no error for ``MY_SCHEMA``.
#. The component appears on the profile's card on the Work profiles page and
   opens ``/copo/schemas/my_schema/<profile_id>/``.
#. A blank manifest downloads, and an upload of it is validated and listed in
   the table.
#. If you added a collection in Step 5, the records are saved in it.
#. ``/api/populate_manifest_table`` lists the schema's checklists, unless it sets
   ``in_api=False``.

.. seealso::

   - :ref:`defining-other-data-types`
   - :ref:`profile-setup-component`
   - :ref:`project-local-setup-index`
