.. _profile-setup-profile-type:

ProfileType
~~~~~~~~~~~~~~

ProfileType is an individual element or module that make up the profile. Each
profile type is uniquely identified and characterised by various fields that
determine its behaviour and appearance.

.. raw:: html

   <hr>

ProfileType Database Table Structure
-------------------------------------

**ProfileType** represents the overarching category or classification of a
profile. It defines the primary characteristics and settings that apply to
the profile as a whole. Understanding the structure and purpose of each
field helps in efficiently configuring and managing profile types in the
application.

The PostgreSQL table **ProfileType** consists of the following fields:

* ``id`` (Integer):
      The unique identifier for the profile type. It is used as the primary
      key to uniquely identify each profile type within the table.

      **Example**: ``1``, ``2``, ``3``, etc.

* ``type`` (String):
      The name or designation of the profile type. It serves as a label to
      easily identify the profile type. It is often used as the abbreviation
      or short form of the profile type.

      **Examples**: ``biodata``, ``dtol``, ``asg``, ``erga`` etc.

* ``description`` (String):
     A detailed description of the profile type. It provides a comprehensive
     understanding of what the profile type represents and its scope.

     **Examples**:

        * ``Aquatic Symbiosis Genomics (ASG)``: A profile related to the
          :abbr:`ASG (Aquatic Symbiosis Genomics)` project.

        * ``Biodata``: A profile that operates independently. It was
          previously known as *Genomics*.

        * ``Darwin Tree of Life (DTOL)``: A profile related to the
          :abbr:`DToL (Darwin Tree of Life)` project.

        * ``Darwin Tree of Life Environmental Samples (DTOLENV)``: A profile
          for environmental samples within the
          :abbr:`DTOLENV (Darwin Tree of Life Environmental Samples)` project.

        * ``Genomics``: A profile that operates independently. It has been
          renamed *Biodata*.

        * ``European Reference Genome Atlas (ERGA)``: A profile related to the
          :abbr:`ERGA (European Reference Genome Atlas)` project.

        * ``Earlham Data Portal (EDP)``: A profile related to the Earlham Data
          Portal project.

* ``widget_colour`` (String):
      The colour associated with the profile type, used for UI elements. It
      enhances the visual distinction and user interface by providing a
      specific colour for each profile type.

      **Examples**:

        * ``#5cbce8`` (blue)
        * ``#4db8a8`` (cyan)
        * ``#4cc86c`` (green)
        * ``#f0a44a`` (orange)
        * ``#8060d0`` (purple)
        * ``#e25098`` (magenta)
        * ``#FF0000`` (red)

* ``is_dtol_profile`` (Boolean):
      Indicates whether the profile type belongs to a
      :abbr:`ToL (Tree of Life)` project. Despite its name, it is not limited
      to the :abbr:`DToL (Darwin Tree of Life)` project.

      **Examples**:

        * ``t`` (true): The profile is a Tree of Life profile i.e. ``asg``,
          ``dtol``, ``dtolenv`` or ``erga``.
        * ``f`` (false): The profile is not a Tree of Life profile e.g.
          ``biodata``.

* ``is_permission_required`` (Boolean):
      Indicates whether permissions are required to access this profile type.
      It ensures that sensitive or restricted profiles are only accessible by
      authorised users.

      **Examples**:

        * ``t`` (true): Permissions are required to access the profile
        * ``f`` (false): No special permissions are required to access the
          profile

* ``is_sample_released_on_submission`` (Boolean):
      Indicates whether samples are made public immediately after they are
      submitted, without a review or a separate publish step.

* ``is_deprecated`` (Boolean):
      Indicates whether the profile type is no longer in use. For example,
      ``genomics`` is deprecated because it was replaced by ``biodata``.

* ``pre_save_action``, ``post_save_action`` and ``post_delete_action`` (String):
      The dotted paths of the functions that run before a profile is saved,
      after it is saved and after it is deleted, if any.

      **Example**:
      ``src.apps.copo_profile.utils.profile_utils.post_save_dtol_profile``

* ``tour_id`` (String):
      The identifiers of the quick tour steps associated with the profile type.

* ``associated_profile_types`` (Many-to-many):
      The associated profile types, such as ``BGE``, that can be chosen for
      the profile type.

* ``components`` (Many-to-many):
      The :ref:`components <profile-setup-component>` that are available in the
      profile type.

* ``action_buttons`` (Many-to-many):
      The :ref:`record action buttons <profile-setup-record-action-button>`
      that are shown on a profile of the profile type.

The many-to-many fields are stored in separate tables so they are not shown in
the records below.

.. hint::

   Click the |collapsible-item-arrow| button below to view the contents

.. collapse:: ProfileType database fields and records

   .. code-block:: console

       id | type     | description                                                                                          | widget_colour | is_dtol_profile | is_permission_required | is_sample_released_on_submission | is_deprecated | pre_save_action                                                 | post_save_action                                                 | post_delete_action                                      | tour_id
      ----+----------+------------------------------------------------------------------------------------------------------+---------------+-----------------+------------------------+----------------------------------+---------------+-----------------------------------------------------------------+------------------------------------------------------------------+---------------------------------------------------------+-------------------------------
        1 | asg      | Aquatic Symbiosis Genomics (ASG) — sequencing genomes of aquatic symbiotic organisms                 | #8060d0       | t               | t                      | f                                | f             |                                                                 | src.apps.copo_profile.utils.profile_utils.post_save_dtol_profile |                                                         | profile_title publish_profile
        2 | biodata  | Biodata — general-purpose profiles for biological data submissions                                   | #5cbce8       | f               | f                      | f                                | f             |                                                                 |                                                                  |                                                         | profile_title
        3 | dtol     | Darwin Tree of Life (DTOL) — sequencing all eukaryotic species in Britain and Ireland                | #4cc86c       | t               | t                      | f                                | f             |                                                                 | src.apps.copo_profile.utils.profile_utils.post_save_dtol_profile |                                                         | profile_title publish_profile
        4 | dtolenv  | Darwin Tree of Life Environmental Samples (DTOLENV) — environmental and metagenomic samples for DToL | #f0a44a       | t               | t                      | f                                | f             |                                                                 |                                                                  |                                                         | profile_title publish_profile
        5 | ei_edp   | Earlham Data Portal (EDP)                                                                            | #FF0000       | f               | t                      | t                                | f             | src.apps.ei_edp.utils.edp_utils.pre_save_edp_profile            | src.apps.ei_edp.utils.edp_utils.post_save_edp_profile            | src.apps.ei_edp.utils.edp_utils.post_delete_edp_profile | profile_title
        6 | erga     | European Reference Genome Atlas (ERGA) — generating reference genomes for European biodiversity      | #e25098       | t               | t                      | f                                | f             | src.apps.copo_profile.utils.profile_utils.pre_save_erga_profile | src.apps.copo_profile.utils.profile_utils.post_save_dtol_profile |                                                         | profile_title publish_profile
        7 | genomics | Genomics — standalone genomics profiles for general submissions                                      | #4db8a8       | f               | f                      | f                                | t             |                                                                 |                                                                  |                                                         |

.. raw:: html

   <hr>

Usage of ProfileType
---------------------

A profile type determines who can create a profile, what the profile contains
and what happens when it is saved, submitted or deleted.

Where Profile Types are Used
""""""""""""""""""""""""""""

.. list-table::
   :header-rows: 1
   :widths: 35 65

   * - Part of COPO
     - How the profile type is used
   * - Profile type dropdown menu on the **Work profiles** page
     - Lists the profile types that the user can create. Deprecated profile
       types are not listed. If ``is_permission_required`` is true, the user
       must belong to the Django group, ``<type>_users`` e.g. ``erga_users``.
   * - Profile on the **Work profiles** page
     - Displays the colour, component buttons and action buttons that are
       assigned to the profile type.
   * - Shared profiles
     - If ``is_permission_required`` is true, a shared profile is only
       displayed to users who belong to the ``<type>_users`` group.
   * - Saving or deleting a profile
     - Runs the functions set in ``pre_save_action``, ``post_save_action`` and
       ``post_delete_action``. The profile is not saved if the pre-save
       function returns a status other than ``success``.
   * - Sample submission
     - Releases samples publicly on submission if
       ``is_sample_released_on_submission`` is true.

Adding a Profile Type
"""""""""""""""""""""

Profile types are created in the
:ref:`setup_profile_types.py <creating-setup-profile-python-command>` Django
command.

#. Create the profile type:

   .. code-block:: python
      :caption: src/apps/copo_core/management/commands/setup_profile_types.py

      my_type = ProfileType().create_profile_type(
          type="my_type",
          description="My profile type",
          widget_colour="#5cbce8",
          is_dtol_profile=False,
          is_permission_required=True,
          is_sample_released_on_submission=False,
          tour_id="profile_title",
      )

#. Assign components, record action buttons and, if applicable, associated
   profile types to it:

   .. code-block:: python
      :caption: src/apps/copo_core/management/commands/setup_profile_types.py

      my_type.components.set([files, general_sample, accessions_schema])
      my_type.action_buttons.set([releasestudy])
      my_type.associated_profile_types.set([at_bge])

   The components, buttons and associated profile types must already be defined
   in the command.

#. If ``is_permission_required`` is true, create its group in the
   ``setup_groups.py`` Django command:

   .. code-block:: python
      :caption: src/apps/copo_core/management/commands/setup_groups.py

      Group.objects.get_or_create(name='my_type_users')

#. If the profile form needs different fields for the profile type, edit
   ``properties`` in the ``copo_profile.json`` file:

   * **Use an existing field**: Add the profile type to the field's
     ``specifications`` list. A field without ``specifications`` is shown for
     each profile type.

   * **Add a new field**: Add an entry for it. For example:

     .. code-block:: json
        :caption: common/schemas/copo/uimodels/mappings/copo_mappings/copo_profile.json

        {
          "help_tip": "Please input the name of the project lead",
          "required": "true",
          "default_value": "",
          "control_meta": {},
          "versions": ["my_type"],
          "specifications": ["my_type"],
          "ref": "",
          "deprecated": false,
          "hidden": "false",
          "label": "Project lead",
          "show_in_form": true,
          "id": "copo.profile.project_lead",
          "type": "string",
          "show_in_table": true,
          "control": "text"
        }

     The last part of the ``id``, ``project_lead``, is the name that the value
     is saved under in the profile record.

   * **Let users choose associated profile types**: Copy the ``erga`` entry
     for ``copo.profile.associated_type``. Then, replace ``erga`` with the new
     profile type in both ``specifications`` and the ``profile_type``
     parameter under ``option_values``.

#. Run the commands. ``setup_form_schemas`` is only needed if you edited
   ``copo_profile.json``:

   .. code-block:: bash

      python manage.py setup_groups
      python manage.py setup_profile_types
      python manage.py setup_form_schemas

#. Add users to the ``my_type_users`` group in the Django Admin interface so
   that they can create profiles of that type.

.. warning::

   ``setup_profile_types`` deletes and recreates each profile type. Make
   permanent changes in the command, not only in the Django Admin interface.

Using a Profile Type in Code
""""""""""""""""""""""""""""

Use the ``type`` field to retrieve a profile type:

.. code-block:: python

   from src.apps.copo_core.models import ProfileType

   profile_type = ProfileType.objects.get(type='biodata')

   # Names of the components in the profile type
   profile_type.components.values_list('name', flat=True)

   # Tree of Life profile types
   ProfileType.objects.filter(is_dtol_profile=True)

To change how shared pages or tasks behave for one profile type, use profile
type hooks instead of checking the profile type in shared code. See **Step 7**
in :ref:`add-schema-based-component`.

.. raw:: html

   <hr>

.. _visual-representation-profile-type:

Visualisation of ProfileType in Project
----------------------------------------

.. figure:: /assets/images/django-admin-interface/profile/profile-type/visual-display-profile-types-without-dropdown-menu.png
   :alt: Work profiles page where a profile type can be chosen to be created
         from the dropdown menu
   :align: center
   :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/django-admin-interface/profile/profile-type/visual-display-profile-types-without-dropdown-menu.png
   :class: with-shadow with-border

   **Work profiles page: Dropdown menu where a profile type can be chosen to
   be created**

.. figure:: /assets/images/django-admin-interface/profile/profile-type/visual-display-profile-types-with-dropdown-menu.png
   :alt: Profile types shown as dropdown menu options on the Work profiles page
   :align: center
   :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/django-admin-interface/profile/profile-type/visual-display-profile-types-with-dropdown-menu.png
   :class: with-shadow with-border

   **Work profiles page: Dropdown menu options of profile types that can be
   created**

.. figure:: /assets/images/django-admin-interface/profile/profile-type/visual-display-profile-types-created-profiles.png
   :alt: A grid of created profiles on the Work profiles page
   :align: center
   :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/django-admin-interface/profile/profile-type/visual-display-profile-types-created-profiles.png
   :class: with-shadow with-border

   **Work profiles page: A grid of created profiles**

.. raw:: html

   <hr>

Related Topics
---------------

.. seealso::

   * :ref:`Defining ProfileType Django model <django-model-definition>`
   * :ref:`Component structure <profile-setup-component>`
   * :ref:`RecordActionButton structure <profile-setup-record-action-button>`
   * :ref:`TitleButton structure <profile-setup-title-button>`

.. raw:: html

   <hr>

..
    Images declaration
..

.. |collapsible-item-arrow| image:: /assets/images/icons/arrow-right.png
   :height: 2ex
   :class: no-scaled-link

..
    Unicode declaration
..

.. |section| unicode:: U+1F4D6
