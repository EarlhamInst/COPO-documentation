.. _reads-submission-tol:

Tree of Life Profile Reads Submission
-------------------------------------

.. _reads-submission-tol-note:

Prerequisites & Notes
~~~~~~~~~~~~~~~~~~~~~

.. important::

   * This section applies if you are submitting reads to a Tree of Life
     profile (ToL) [#f1]_. For reads submissions under Biodata
     profiles [#f2]_, see :ref:`reads-submission-biodata` section.

   * .. include:: /submissions/shared/profile-needed.inc

.. include:: /submissions/shared/reads-prerequisites.inc

.. raw:: html

   <hr>

.. _accessing-reads-page-tol:

Accessing the Reads Page
~~~~~~~~~~~~~~~~~~~~~~~~

.. include:: /submissions/shared/reads-access-overview.inc

.. _accessing-reads-page-via-components-button-tol:

.. include:: /submissions/shared/reads-components-button.inc

.. figure:: /assets/images/reads/tol/buttons/reads-button-pointer-tol.png
   :alt: Reads profile component button
   :align: center
   :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/buttons/reads-button-pointer-tol.png
   :class: with-shadow with-border
   :height: 300px

   **Reads component button (located under Tree of Life profiles)**

.. raw:: html

   <br>

Using the Components Icon Navigation Pane
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. include:: /profile/components/navigation-pane-overview.rst

.. figure:: /assets/images/reads/tol/icons/reads-icon-pointer-tol.png
   :alt: Reads profile component icon
   :align: center
   :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/icons/reads-icon-pointer-tol.png
   :class: with-shadow with-border
   :height: 120px

   **Navigation pane showing the Reads component icon**

.. raw:: html

   <hr>

.. _submit-manifest-reads-tol:

Upload Reads
~~~~~~~~~~~~

1. Click the dropdown menu to choose a checklist [#checklist]_.

   Currently, only one option is available.

   .. figure:: /assets/images/reads/tol/ui/reads-pointer-to-dropdown-menu-tol.png
      :alt: Pointer to Reads checklist dropdown menu
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/ui/reads-pointer-to-dropdown-menu-tol.png
      :class: with-shadow with-border

      **Pointer to dropdown menu for reads**

   .. raw:: html

      <br>

   Hover over each option to view its description.

   .. raw:: html

      <br>

   .. figure:: /assets/images/reads/tol/ui/reads-with-checklist-dropdown-list-tol.png
      :alt: Available reads checklist options within a Tree of Life profile
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/ui/reads-with-checklist-dropdown-list-tol.png
      :class: with-shadow with-border

      **Checklist options for read submissions**

   .. raw:: html

      <br>

2. .. include:: /submissions/shared/download-manifest-step.inc

3. .. include:: /submissions/shared/upload-manifest-step.inc

   .. warning::

      If you are submitting a **Reads** manifest that includes the column,
      ``Sample``, please ensure that the sample alias (i.e. sample name or
      accession number) is accurate. Once submitted, the value **cannot** be
      changed. Reads uploaded to COPO will also be sent to
      :abbr:`ENA (European Nucleotide Archive)`.

   .. note::

      * The colour of the |add-manifest-button| button is based on
        the type of profile that you are making a submission to.

        See the :ref:`profile-types-legend` section regarding the colour code
        for the various types of project profiles on COPO.

      * .. include:: /submissions/shared/checklist-match.inc

   .. tip::

      For guidance on how to fill in the **Reads** manifest to submit *paired*
      reads, please see the
      :ref:`Reads manifest for paired reads <faq-reads-manifest-paired-reads>`
      :abbr:`FAQ (Frequently Asked Question)`.


   .. figure:: /assets/images/reads/tol/ui/reads-pointer-to-add-manifest-button-tol.png
      :alt: Pointer to 'Add study from spreadsheet' button
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/ui/reads-pointer-to-add-manifest-button-tol.png
      :class: with-shadow with-border

      **Click "Add study from spreadsheet" button to open an upload dialogue**

   .. raw:: html

      <br>

4. .. include:: /submissions/shared/choose-spreadsheet-step.inc

   .. figure:: /assets/images/reads/tol/modals/reads-upload-spreadsheet-dialogue-tol.png
      :alt: Upload Reads spreadsheet dialogue
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/modals/reads-upload-spreadsheet-dialogue-tol.png
      :class: with-shadow with-border
      :height: 300px

      **Click 'Upload manifest' button**

   .. raw:: html

      <br>

5. .. include:: /submissions/shared/preview-step.inc

   .. figure:: /assets/images/reads/tol/modals/reads-dialogue-with-uploaded-data-tol.png
      :alt: Dialogue with uploaded Reads data
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/modals/reads-dialogue-with-uploaded-data-tol.png
      :class: with-shadow with-border
      :height: 400px

      **Reads upload preview**

   .. raw:: html

      <br>

6. .. include:: /submissions/shared/uploaded-data-step.inc

   .. figure:: /assets/images/reads/tol/ui/reads-page-with-uploaded-data-tol.png
      :alt: Reads data uploaded
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/ui/reads-page-with-uploaded-data-tol.png
      :class: with-shadow with-border

      **Reads page showing the uploaded data**

   .. raw:: html

      <br>

Submit Reads
~~~~~~~~~~~~

.. note::

   * .. include:: /submissions/shared/submit-prerequisite.inc

   * The following repositories are supported for Reads submissions:

     * European Nucleotide Archive (ENA) via |submit-record-button| button

7. After uploading data, select a row in the data table.

   Then, click the |submit-record-button| button to submit the selected
   record to European Nucleotide Archive (ENA).

   .. note::

      .. include:: /submissions/shared/selected-record.inc

   .. figure:: /assets/images/reads/tol/ui/reads-pointer-to-submit-reads-button-tol.png
      :alt: Reads data uploaded
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/reads/tol/ui/reads-pointer-to-submit-reads-button-tol.png
      :class: with-shadow with-border

      **Click** ``Submit`` **buton**

   .. raw:: html

      <br>

8. .. include:: /submissions/shared/wait-for-submission-step.inc

.. _reads-submission-make-public-tol:

Make Data Public
~~~~~~~~~~~~~~~~

9. .. include:: /submissions/shared/make-public-step.inc

.. raw:: html

   <hr>

.. _reads-submission-status-tol:

View Submission Status
~~~~~~~~~~~~~~~~~~~~~~

.. include:: /submissions/shared/status-legend.inc

.. include:: /submissions/shared/submission-scheduled.inc

.. include:: /submissions/shared/failed-submission.inc

* **STATUS** - Displays the European Nucleotide Archive (ENA) status assigned
  to the project
* **ENA FILE UPLOAD STATUS** - Displays the
  :abbr:`ENA (European Nucleotide Archive )` status assigned to the uploaded
  data files
* **ENA FILE PROCESSING STATUS** - Displays the outcome after
  :abbr:`ENA (European Nucleotide Archive )` has verified and validated the
  uploaded data files.

  Refer to the :ref:`files-ena-file-processing-status`
  :abbr:`FAQ (Frequently Asked Question)` for more details

.. raw:: html

   <hr>

.. _reads-submission-accessions-tol:

View Accessions
~~~~~~~~~~~~~~~

.. include:: /submissions/shared/accession-definition.inc

The accession columns are:

* **STUDY ACCESSION** - Displays the project accession assigned by
  European Nucleotide Archive (ENA)
* **RUN ACCESSION** - Displays the accession assigned to the submitted reads
  by :abbr:`ENA (European Nucleotide Archive )`
* **EXPERIMENT ACCESSION** - Displays the experiment accession assigned to the
  project by :abbr:`ENA (European Nucleotide Archive )`

.. include:: /submissions/shared/view-accession-records.inc

.. raw:: html

   <hr>

Related Topics
~~~~~~~~~~~~~~

.. include:: /submissions/shared/reads-related-topics.inc

.. raw:: html

   <br>

.. rubric:: Footnotes

.. [#f1] See term: :term:`Tree of Life profile <ToL profile>`.
.. [#f2] See term: :term:`Biodata profile`.
.. [#f3] See: :term:`Reads`.
.. [#checklist] See term: :term:`Checklist`.
.. [#manifest] See term: :term:`Manifest`.

..
    Images declaration
..

.. include:: /submissions/shared/image-declarations.inc

.. |reads-component-button| image:: /assets/images/reads/buttons/components-reads-button.png
   :height: 4ex
   :class: no-scaled-link

.. |manifest-upload-button| image:: /assets/images/reads/tol/buttons/reads-upload-button-tol.png
   :height: 4ex
   :class: no-scaled-link

.. |submit-record-button| image:: /assets/images/buttons/submit-record-button.png
   :height: 3.5ex
   :class: no-scaled-link

..
    Page-specific text used by the files in /submissions/shared
..

.. |data-type| replace:: reads
.. |submission-page| replace:: **Reads**
.. |profile-type| replace:: Tree of Life
.. |profile-steps-link| replace:: :ref:`Steps to Create a Tree of Life Profile
   <profile-walkthrough-tol>`
.. |samples-steps-link| replace:: :ref:`Samples submission <samples-submission-tol>`
.. |upload-steps-link| replace:: :ref:`submit-manifest-reads-tol`
.. |publishing-steps-link| replace:: :ref:`publishing-data-from-profile-level`
.. |submit-record-buttons| replace:: |submit-record-button|
