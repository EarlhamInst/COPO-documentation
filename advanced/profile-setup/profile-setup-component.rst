.. _profile-setup-component:

Component
~~~~~~~~~

Components [#f1]_ are individual elements or modules that make up the profile.
These can include various functionalities or data points that contribute to
the profile's overall purpose.

.. raw:: html

   <hr>

Component Database Table Structure
-----------------------------------

Each component that make up a profile has specific settings and
functionalities that contribute to the profile's overall purpose.

The PostgreSQL table **Component** consists of the following fields:

* ``id`` (Integer): The unique identifier for the component
* ``name`` (String): The name of the component
* ``title`` (String): The display title of the component
* ``widget_icon`` (String): The icon associated with the component
* ``widget_colour`` (String): The colour associated with the component, used
  for UI elements
* ``widget_icon_class`` (String): The :abbr:`CSS (Cascading Style Sheets)`
  class for the icon
* ``table_id`` (String): The identifier for the associated table
* ``reverse_url`` (String): The URL used for reversing the component
* ``subtitle`` (String): The subtitle of the component, providing additional
  context
* ``button_label`` (String): The label for the button associated with the
  component.
* ``schema_name`` (String): The name of the schema associated with the
  component, if applicable
* ``base_component`` (String): The base component that the current component
  is derived from. It is the component's name by default. Schema-based
  components use ``schema_records``.
* ``group_name`` (String): The name of the group that the component belongs to,
  if applicable
* ``material_icon`` (String): The name of the Material icon associated with the
  component
* ``upload_folder`` (String): The name of the folder that local file uploads for
  the component are stored in
* ``show_count`` (Boolean): Indicates whether the number of records is shown on
  the component's button on the **Work profiles** page
* ``description`` (String): The HTML shown in the **Getting started** section of
  the component's page
* ``tour_config`` (JSON): The quick tour configuration of the component's page
* ``recordaction_buttons`` (Many-to-many): The
  :ref:`record action buttons <profile-setup-record-action-button>` of the
  component
* ``title_buttons`` (Many-to-many): The
  :ref:`title buttons <profile-setup-title-button>` of the component

.. hint::

   Click the |collapsible-item-arrow| button below to view the contents

.. collapse:: Component database fields

   .. code-block:: console

       id | name              | title                   | button_label    | widget_icon    | widget_colour | widget_icon_class    | material_icon | table_id                | reverse_url                                        | subtitle            | base_component    | schema_name         | upload_folder | show_count
      ----+-------------------+-------------------------+-----------------+----------------+---------------+----------------------+---------------+-------------------------+----------------------------------------------------+---------------------+-------------------+---------------------+---------------+------------
        1 | accessions        | Accessions              | Accessions      | database       | pink          | fa fa-database       | storage       | accessions_table        | copo_accession:copo_accessions                     |                     | accessions        |                     |               | f
        2 | accessions_schema | Accessions              | Accessions      | database       | pink          | fa fa-database       | storage       | accessions_schema_table | copo_accessions_schema:copo_accessions_schema      | #component_subtitle | accessions_schema |                     |               | f
        3 | assembly          | Assemblies              | Assemblies      | puzzle piece   | violet        | fa fa-layer-group    | layers        | assembly_table          | copo_assembly_submission:copo_assembly             |                     | assembly          |                     |               | t
        4 | files             | Data files              | Data files      | file           | blue          | fa fa-folder-open    | folder_open   | files_table             | copo_file:copo_files                               |                     | files             |                     |               | t
        5 | general_sample    | Samples                 | Samples         | lab            | olive         | fa fa-vial           | labs          | sample_table            | copo_sample:copo_general_samples                   | #component_subtitle | general_sample    |                     |               | t
        6 | lims_integration  | LIMS integration        | LIMS            | clipboard list | grey          | fa fa-clipboard-list | lab_profile   | schema_records_table    | copo_schema_submission:copo_schema_component       | #component_subtitle | schema_records    | EI_EDP              | lims          | t
        7 | profile           | Work profiles           | Work profiles   |                |               |                      |               | copo_profiles_table     |                                                    | #component_subtitle | profile           |                     |               | f
        8 | read              | Reads                   | Reads           | dna            | orange        | fa fa-microscope     | genetics      | read_table              | copo_read_submission:copo_reads                    | #component_subtitle | read              |                     |               | t
        9 | reads_schema      | Reads                   | Reads           | dna            | orange        | fa fa-microscope     | genetics      | schema_records_table    | copo_schema_submission:copo_schema_component       | #component_subtitle | schema_records    | COPO_READ           | read          | t
       10 | rembi             | Images                  | Images          | image          | teal          | fa fa-images         | photo_library | schema_records_table    | copo_schema_submission:copo_schema_component       | #component_subtitle | schema_records    | COPO_IMAGE_REMBI    | images        | t
       11 | sample            | Samples                 | Samples         | lab            | olive         | fa fa-vial           | labs          | sample_table            | copo_sample:copo_samples                           |                     | sample            |                     |               | t
       12 | seqannotation     | Annotations             | Annotations     | tag            | yellow        | fa fa-file-lines     | edit_note     | seqannotation_table     | copo_seq_annotation_submission:copo_seq_annotation |                     | seqannotation     |                     |               | t
       13 | singlecell        | Single-cell             | Single-cell     | microscope     | green         | fa fa-microscope     | microbiology  | schema_records_table    | copo_schema_submission:copo_schema_component       | #component_subtitle | schema_records    | COPO_SINGLE_CELL    | singlecell    | t
       14 | stx_fish          | Spatial Transcriptomics | Spatial (image) | image          | violet        | fa fa-flask          | biotech       | schema_records_table    | copo_schema_submission:copo_schema_component       | #component_subtitle | schema_records    | COPO_IMAGE_STX_FISH | images        | t
       15 | taggedseq         | Barcoding manifests     | Barcoding       | barcode        | red           | fa fa-barcode        | barcode       | tagged_seq_table        | copo_barcoding_submission:copo_taggedseq           | #component_subtitle | taggedseq         |                     |               | t


.. raw:: html

   <br><br>

.. collapse:: Description of each Component record

   .. raw:: html

      <br>

   * **accessions** and **accessions_schema**:

         Both relate to the accessions component. The accessions component
         provides a platform for retrieving and analysing biological samples
         that have biosample accession, SRA accession and submission
         accession associated with them as part of a project after the samples
         have been accepted. **accessions_schema** is used for Biodata and EDP
         profiles.

   * **assembly**: Assembly component

         The assembly component provides a platform for aligning and merging
         fragments of a Deoxyribonucleic acid (DNA) sequence to reconstruct
         the original structure of the DNA.

   * **files**: Data files component
         With this component, data files can be uploaded from a cluster or from
         one's local (computer) system.

   * **lims_integration**: LIMS integration component
         This component is used in Earlham Data Portal (EDP) profiles to submit
         records to a Laboratory Information Management System (LIMS).

   * **profile**: Work profiles component
         The first step to getting work done in COPO is to create a work
         profile. A profile is a collection of 'research objects' or
         components that form part of one's research project or study.

   * **read** and **reads_schema**: Reads component

         Raw sequencing read files and the metadata that describes how they
         were produced can be submitted using this component.
         **reads_schema** is used for Biodata profiles.

   * **rembi**: General images component
         Images based on Recommended Metadata for Biological
         Images (REMBI) standard can be uploaded using this component.

   * **sample** and **general_sample**: Samples component

         Biological samples, obtained as part of a project, are described and
         managed in this component.

   * **seqannotation**: Annotations component

         Specific features, in this component, are marked in a Deoxyribonucleic
         acid (DNA), Ribonucleic acid (RNA) or protein sequence with
         descriptive information about structure or function. Sequence
         annotations are usually done after a genome is sequenced and
         assembled.

   * **singlecell**: Single-cell component

         Single-cell data can be managed using this component.

   * **stx_fish**: Spatial Transcriptomics images component
         Spatial Transcriptomics images can be uploaded via this component.

   * **taggedseq**: Barcoding Manifests component

         This component provides a platform for submitting assembled and
         annotated sequences representing interesting features or gene regions.

.. raw:: html

   <hr>

.. _profile-setup-component-creation:

Creation of Component
----------------------

.. note::

   * This section assumes that you have installed Django, Python and created a
     Django project.

   * The migrations folder is automatically created within your app directory
     when you create your app. It contains database migration files.

.. seealso::

   * :ref:`Django application structure <project-application-structure>` for
     a snapshot of a Django application's structure

.. important::

   A component whose metadata is defined by a schema spreadsheet usually does
   **not** need a new Django application. See :ref:`add-schema-based-component`
   instead.

To create any other component in the project, a Django application has to be
created for the component. Then, the component has to be associated with a profile
type defined in the :ref:`ProfileType structure <profile-setup-profile-type>`
section. This association will allow the component to be accessible and
visible on the **Work profiles** page.

Explore the implementation details of each component of the Django application
used in the COPO project through the links provided below:

* `Accessions component Django application \
  <copo-github-accession-app_>`__ |external-link-icon|

* `Assembly component Django application \
  <copo-github-assembly-app_>`__ |external-link-icon|

* `Barcoding component Django application \
  <copo-github-barcoding-app_>`__ |external-link-icon|

* `Data files component Django application \
  <copo-github-files-app_>`__ |external-link-icon|

* `Reads component Django application \
  <copo-github-reads-app_>`__ |external-link-icon|

* `Samples component Django application \
  <copo-github-samples-app_>`__ |external-link-icon|

* `Annotations component Django application \
  <copo-github-sequence-annotation-app_>`__ |external-link-icon|

Other Django applications created in the COPO project can be found in the
``src/apps`` folder of the `COPO GitHub repository <copo-github-apps_>`__.

.. raw:: html

   <hr>

.. code-block:: bash
   :caption: Navigate to the project directory

   cd <path-to-project>/COPO-production

.. code-block:: bash
   :caption: Create a new Django application using the startapp command

   mkdir src/apps/myapp
   python manage.py startapp myapp src/apps/myapp

.. code-block:: python
   :caption: Register app by adding it to the PROJECT_APPS list in
             src/main_config/settings/base.py

   PROJECT_APPS = [
        # ... other project apps,
        'src.apps.myapp',
   ]

.. code-block:: bash
   :caption: Create a static folder inside the app directory to store static
             files like CSS, JavaScript and images:

   mkdir src/apps/myapp/static

.. code-block:: bash
   :caption: Create a css folder inside the static folder in the app directory
             to store CSS files

   mkdir -p src/apps/myapp/static/myapp/css
   touch src/apps/myapp/static/myapp/css/myapp.css

.. code-block:: bash
   :caption: Create a JavaScript (js) folder inside the static folder in the
             app directory to store JavaScript files

   mkdir -p src/apps/myapp/static/myapp/js
   touch src/apps/myapp/static/myapp/js/myapp.js

.. code-block:: bash
   :caption: Create a templates folder inside the app directory to store HTML
             templates

   mkdir -p src/apps/myapp/templates/myapp

.. code-block:: python
   :caption: Set up the configuration of the app in an apps.py file inside
             the app directory

   from django.apps import AppConfig

   class MyappConfig(AppConfig):
       default_auto_field = 'django.db.models.BigAutoField'
       name = 'src.apps.myapp'


.. code-block:: python
   :caption: Define URL routes in the urls.py file inside the app directory

   from django.urls import path
   from . import views

   urlpatterns = [
      path('', views.index, name='index')
   ]

.. code-block:: python
   :caption: Define view functions in the views.py file inside the app
             directory

   from django.shortcuts import render
   from .models import Component, ProfileType, RecordActionButton

   def index(request):
       profile_type_models = ProfileType.objects.all()
       component_models = Component.objects.all()
       record_action_button_models = RecordActionButton.objects.all()

       return render(
           request,
           'myapp/component.html',
           {
               'profile_type_def': profile_type_models,
               'component_def': component_models,
               'record_action_button_def': record_action_button_models,
           },
       )

.. raw:: html

   <hr>

* Create a ``component.html`` file inside
  ``src/apps/myapp/templates/myapp``:

.. collapse:: Component example template

   .. literalinclude:: /assets/files/setup/profile/component.html
      :language: html

.. raw:: html

   <hr>

Create the following files in the application directory:

* ``admin.py`` - to register models with the Django admin site. See the
  :ref:`Registering Django models <profile-setup-register-django-model>`
  section for more information.

* ``models.py`` - to define database models. See the :ref:`Defining Django
  models <django-model-definition>` section for more information.

* ``tests.py`` - to write tests for the Django application.

.. raw:: html

   <hr>

.. _visual-representation-component:

Visualisation of Created Component
-----------------------------------

.. grid::
   :gutter: 2

   .. grid-item::
      :columns: 6

      .. figure:: /assets/images/django-admin-interface/profile/component/visualisation-component-button-tol-profile-components.png
         :alt: Viewing components associated with a Tree of Life (ToL) profile
               on the 'Work profiles' page
         :align: center
         :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/django-admin-interface/profile/component/visualisation-component-button-tol-profile-components.png
         :class: with-shadow with-border

         **Tree of Life (ToL) profile** [#f2]_

   .. grid-item::
      :columns: 6

      .. figure:: /assets/images/django-admin-interface/profile/component/visualisation-component-button-biodata-profile-components.png
         :alt: Viewing components associated with a Biodata profile
               on the 'Work profiles' page
         :align: center
         :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/django-admin-interface/profile/component/visualisation-component-button-biodata-profile-components.png
         :class: with-shadow with-border
         :height: 270px

         **Biodata profile** [#f3]_

.. raw:: html

   <br>

.. grid::
   :gutter: 2

   .. grid-item::
      :columns: 6

      * |files-component-button|
      * |samples-component-button|
      * |reads-component-button|
      * |assembly-component-button|
      * |annotations-component-button|
      * |barcoding-manifest-component-button|
      * |accessions-component-button|

      **Components that make up Tree of Life (ToL) profiles**

   .. grid-item::
      :columns: 6

      * |files-component-button|
      * |samples-component-button|
      * |reads-component-button|
      * |single-cell-component-button|
      * |accessions-component-button|
      * |images-component-button|

      **Components that make up Biodata profiles**

Each profile will have a set of components that are associated with it. These
components will be displayed on a profile on the **Work profiles** page.

Components will also appear to the top-right of pages for easy navigation to
them, depending on the component that is being viewed. For example,the
**Reads** component leads to the **Reads** page and the other components are
displayed as indicated by the arrows in the image below:

.. figure:: /assets/images/django-admin-interface/profile/component/visualisation-component-button-on-specific-web-page.png
   :alt: Profile types page
   :align: center
   :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/django-admin-interface/profile/component/visualisation-component-button-on-specific-web-page.png
   :class: with-shadow with-border
   :height: 300px

   **Reads page: Other components are displayed at the top-right of the screen
   and can be clicked for easy navigation**

If the current page is not the **Reads** page, the **Reads** component icon,
|reads-icon|, will be displayed in the navigation pane.

.. raw:: html

   <hr>

Related Topics
--------------

.. seealso::

   * :ref:`Defining Component Django model <django-model-definition>`
   * :ref:`ProfileType structure <profile-setup-profile-type>`
   * :ref:`RecordActionButton structure <profile-setup-record-action-button>`
   * :ref:`TitleButton structure <profile-setup-title-button>`

   * :ref:`biodata-profile-components`
   * :ref:`tol-profile-components`
   * :ref:`accessions`

.. raw:: html

   <hr>

.. rubric:: Footnotes

.. [#f1] Also known as profile component. See term: :term:`Profile component`.

         Research objects refer to files, reads, assemblies, samples,
         barcodes (also known as targeted sequences in European Nucleotide
         Archive (ENA)) and annotations.

         Both Tree of Life (ToL) profile and Biodata profile are considered as
         *project* or *study* research objects.

.. [#f2] See term: :term:`Tree of Life profile <ToL profile>`.
.. [#f3] See term: :term:`Biodata profile`.

..
    Images declaration
..

.. |collapsible-item-arrow| image:: /assets/images/icons/arrow-right.png
   :height: 2ex
   :class: no-scaled-link

.. |accessions-component-button| image:: /assets/images/accessions/buttons/components-accessions-button.png
   :height: 4ex
   :class: no-scaled-link

.. |assembly-component-button| image:: /assets/images/assemblies/buttons/components-assembly-button.png
   :height: 4ex
   :class: no-scaled-link

.. |barcoding-manifest-component-button| image:: /assets/images/barcoding/buttons/components-barcoding-manifest-button.png
   :height: 5ex
   :class: no-scaled-link

.. |external-link-icon| image:: /assets/images/icons/external-link-icon.png
   :height: 2ex
   :width: 2ex
   :class: no-scaled-link

.. |files-component-button| image:: /assets/images/files/buttons/components-files-button.png
   :height: 4ex
   :class: no-scaled-link

.. |images-component-button| image:: /assets/images/images-comp/buttons/components-images-button.png
   :height: 4ex
   :class: no-scaled-link

.. |reads-component-button| image:: /assets/images/reads/buttons/components-reads-button.png
   :height: 4ex
   :class: no-scaled-link

.. |reads-icon| image:: /assets/images/reads/icons/reads-icon.png
   :height: 3ex
   :class: no-scaled-link

.. |samples-component-button| image:: /assets/images/samples/buttons/components-samples-button.png
   :height: 5.5ex
   :class: no-scaled-link

.. |annotations-component-button| image:: /assets/images/annotations/buttons/components-annotations-button.png
   :height: 5ex
   :class: no-scaled-link

.. |single-cell-component-button| image:: /assets/images/single-cell/buttons/components-single-cell-button.png
   :height: 4ex
   :class: no-scaled-link

..
    Unicode declaration
..

.. |section| unicode:: U+1F4D6

..
    Link declaration
..

.. _copo-github-accession-app: https://github.com/EarlhamInst/COPO-production/tree/main/src/apps/copo_accession
.. _copo-github-assembly-app: https://github.com/EarlhamInst/COPO-production/tree/main/src/apps/copo_assembly_submission
.. _copo-github-barcoding-app: https://github.com/EarlhamInst/COPO-production/tree/main/src/apps/copo_barcoding_submission
.. _copo-github-files-app: https://github.com/EarlhamInst/COPO-production/tree/main/src/apps/copo_file
.. _copo-github-reads-app: https://github.com/EarlhamInst/COPO-production/tree/main/src/apps/copo_read_submission
.. _copo-github-samples-app: https://github.com/EarlhamInst/COPO-production/tree/main/src/apps/copo_sample
.. _copo-github-sequence-annotation-app: https://github.com/EarlhamInst/COPO-production/tree/main/src/apps/copo_seq_annotation_submission
.. _copo-github-apps: https://github.com/EarlhamInst/COPO-production/tree/main/src/apps
