.. _annotations:

===============================
Submitting Annotations
===============================

There are two types of annotation submissions: 

* Sequence annotations [#f1]_ which are associated with samples, 
  reads and experiments
 
* Decoupled annotations [#f2]_ which require any publicly available 
  assemblies and facilitate GFF3 [#f3]_ data file submissions

.. note::

  * Data files and reads must be uploaded before annotations can
    be submitted.

.. raw:: html

   <hr>

Accessing the Annotations Page
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The **Annotations** page can be accessed from the
**Components** button associated with a profile [#f4]_.

.. raw:: html

   <hr>

Using the Components Button
"""""""""""""""""""""""""""

Click the |annotations-component-button| component button in the
**Components** section as shown below:

.. figure:: /assets/images/annotations/ui/annotations-button-pointer-biodata.png
   :alt: Annotations profile component button
   :align: center
   :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/ui/annotations-button-pointer-biodata.png
   :class: with-shadow with-border
   :height: 300px

   **Annotations component button**

.. raw:: html

   <br>

Using the Components Icon Navigation Pane
"""""""""""""""""""""""""""""""""""""""""

.. include:: /profile/components/navigation-pane-overview.rst

.. figure:: /assets/images/annotations/icons/annotations-icon-pointer.png
   :alt: Samples profile component icon
   :align: center
   :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/icons/annotations-icon-pointer.png
   :class: with-shadow with-border
   :height: 120px

   **Navigation pane showing the Annotations component icon**

.. raw:: html

   <hr>

.. _annotations-submission-section:

.. _annotations-submission-section-sequence:

Submit Sequence Annotations
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#. .. include:: /submissions/shared/annotation-add-record-pointer.inc

   .. raw:: html

      <br>

#. Provide the details in the form. ``Sequence annotation`` 
   is set as the **ANNOTATION TYPE** dropdown menu option by default.

   Select a sample accession from the **SAMPLE** dropdown menu. This
   dropdown menu displays the reads that were previously uploaded.

   Then, click the **Submit annotation** button.

   .. figure:: /assets/images/annotations/modals/annotations-add-sequence-annotation-dialogue1.png
      :alt: Add Annotation dialogue with no sample accession chosen
            from SAMPLE dropdown menu
      :align: center
      :height: 70ex
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/modals/annotations-add-sequence-annotation-dialogue1.png
      :class: with-shadow with-border

      **Annotation form with no
      sample accession chosen from SAMPLE dropdown menu**

   .. raw:: html

      <br>

   .. figure:: /assets/images/annotations/modals/annotations-add-sequence-annotation-dialogue2.png
      :alt: Add Annotation dialogue with sample accession chosen from
            SAMPLE dropdown menu
      :align: center
      :height: 70ex
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/modals/annotations-add-sequence-annotation-dialogue2.png
      :class: with-shadow with-border

      **Annotation form with a sample accession chosen from
      SAMPLE dropdown menu**

   .. raw:: html

      <br>

#. The new annotations will be displayed on the
   **Annotations** page after a successful upload.

   .. figure:: /assets/images/annotations/ui/annotations-sequence-uploaded1.png
      :alt: Annotations pending submission
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/ui/annotations-sequence-uploaded1.png
      :class: with-shadow with-border
      
      **Annotations page displaying
      the (pending) uploaded annotations**

   .. raw:: html

      <br>

   .. figure:: /assets/images/annotations/ui/annotations-sequence-uploaded2.png
      :alt: Annotations submitted
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/ui/annotations-sequence-uploaded2.png
      :class: with-shadow with-border

      **Annotations page displaying the submitted annotations**

.. raw:: html

   <hr>

.. _annotations-submission-section-decoupled:

Submit Decoupled Annotations
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

#. .. include:: /submissions/shared/annotation-add-record-pointer.inc

   .. raw:: html

      <br>

#. Select the ``Decoupled annotation`` option from the **ANNOTATION TYPE** 
   dropdown menu in the dialogue that appears.
   
   Provide the details that the form requests then, click the 
   **Submit annotation** button.

   Enter a publicly available assembly accession in the
   **PRIMARY ID** field.

   The **STUDY** accession will be assigned after the annotation has been 
   submitted if the profile has no study accessions.

   .. figure:: /assets/images/annotations/modals/annotations-add-decoupled-annotation-dialogue.png
      :alt: Add annotation form with decoupled
            annotation details
      :align: center
      :height: 70ex
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/modals/annotations-add-decoupled-annotation-dialogue.png
      :class: with-shadow with-border

      **Annotation form with decoupled
      annotation details**

   .. raw:: html

      <br>

#. The new annotations will be displayed on the
   **Annotations** page after a successful upload.

   .. figure:: /assets/images/annotations/ui/annotations-decoupled-uploaded1.png
      :alt: Annotations pending submission
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/ui/annotations-decoupled-uploaded1.png
      :class: with-shadow with-border

      **Annotations page displaying the (pending) uploaded annotation**

   .. raw:: html

      <br>

   .. figure:: /assets/images/annotations/ui/annotations-decoupled-uploaded2.png
      :alt: Annotations submitted
      :align: center
      :target: https://raw.githubusercontent.com/EarlhamInst/COPO-documentation/main/assets/images/annotations/ui/annotations-decoupled-uploaded2.png
      :class: with-shadow with-border

      **Annotations page displaying the submitted annotation**

   Notice that the data table displays the assigned **STUDY** accession.

.. raw:: html

   <hr>

Related Topics
~~~~~~~~~~~~~~

* :ref:`data-updates`
* :ref:`data-deletion`
* :ref:`How to check if data files for annotation submissions have
  been processed after upload to ENA <files-ena-file-processing-status>`
* :ref:`reads`
* :ref:`files`
* :ref:`accessions`

.. raw:: html

   <br>

.. rubric:: Footnotes

.. [#f1] See: :term:`Sequence Annotation`.
.. [#f2] See: :term:`Decoupled Annotation`.
.. [#f3] See term: :term:`GFF3`.
.. [#f4] Also known as COPO profile. See:
   :term:`COPO profile or work profile<COPO profile>`.

..
    Images declaration
..

.. |add-annotations-button| image:: /assets/images/buttons/add-button.png
   :height: 4ex
   :class: no-scaled-link

.. |annotations-component-button| image:: /assets/images/annotations/buttons/components-annotations-button.png
   :height: 4ex
   :class: no-scaled-link
