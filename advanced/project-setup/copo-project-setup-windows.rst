.. _project-setup-windows:

Set Up COPO Project on Windows without Docker
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Option 1: Using Ubuntu Terminal (Recommended)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Windows Subsystem for Linux (WSL) runs Ubuntu on Windows so that the Linux
guide can be followed. It requires Windows 11 or Windows 10 version 2004 and
later.

#. Right-click the **Start** button and open **Terminal (Admin)** or
   **Windows PowerShell (Admin)**

#. Install WSL and Ubuntu:

   .. code-block:: powershell

      wsl --install -d Ubuntu-24.04

#. Restart your computer

#. Open **Ubuntu** from the **Start** menu

#. Follow the steps in the :ref:`Linux guide <copo-project-setup-linux>` in
   the Ubuntu terminal

.. note::

   The first time that the Linux environment is launched, one is prompted to
   enter a UNIX username and password.

   These don't have to match your Windows username and password, but will be
   used within the Linux environment.

.. hint::

   In the Ubuntu terminal (which can be found in the Microsoft Store or from
   the **Start** menu or by searching for **Ubuntu** using the search bar):

   * To copy text: highlight text then, ``right-click``
   * To paste text: ``right-click``

.. warning::

   * **Error #1**: 0x800701bc WSL 2 requires an update to its kernel component.

     **Solution**: Run ``wsl --update`` in PowerShell then, open Ubuntu again.

   * **Error #2**: WslRegisterDistribution failed with error: 0x80370102. The
     virtual machine could not be started because a required feature is not
     installed.

     **Solution**: Run the following command in PowerShell as an administrator
     then, restart your computer. Virtualisation must also be enabled in your
     computer's BIOS or UEFI settings.

     .. code-block:: powershell

        Enable-WindowsOptionalFeature -Online -FeatureName VirtualMachinePlatform

.. raw:: html

   <hr>

Option 2: Using Windows Terminal
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. warning::

   This option is limited. Redis does not provide an official version for
   Windows and Supervisor, which runs the Celery workers, does not support
   Windows. Use it only to edit the project or if you have access to a Redis
   server. Otherwise, use Option 1.

.. hint::

   * To open the command prompt in Windows, open the **Start** menu and search
     for ``cmd``. Press **Enter** or click the result to open a command
     window or ``right-click`` the option to run it as an administrator
   * To view all environment variables, run the command, ``set``

#. Install the following applications:

   * `Python 3.12 <https://www.python.org/downloads/windows>`__
   * `Git <https://git-scm.com/downloads/win>`__
   * `PostgreSQL <https://www.postgresql.org/download/windows>`__
   * `MongoDB Community Server 8.0
     <https://www.mongodb.com/try/download/community>`__ and `MongoDB Shell
     <https://www.mongodb.com/try/download/shell>`__
   * `PyCharm <https://www.jetbrains.com/pycharm/download/?section=windows>`__
     or `VS Code <https://code.visualstudio.com/download>`__

#. Clone the COPO project, create a virtual environment and install the Python
   packages in the command prompt:

   .. code-block:: bat

      git clone https://github.com/EarlhamInst/COPO-production.git
      cd COPO-production
      py -3.12 -m venv venv
      venv\Scripts\activate
      python -m pip install --upgrade pip
      pip install --use-deprecated=legacy-resolver -r requirements/dev.txt

#. Set the environment variables that are described in the **Declare
   Environment Variables** section of the
   :ref:`Linux guide <copo-project-setup-linux>`:

   * Search for **Edit the system environment variables** in the **Start**
     menu and open it
   * On the **Advanced** tab, click **Environment Variables**
   * Click **New** to create a new environment variable or **Edit** to modify
     an existing one
   * Click **OK** to save the change then, open a new command prompt

   Alternatively, set a variable for the current command prompt only. Do not
   put quotes around the value:

   .. code-block:: bat

      set ENVIRONMENT_TYPE=local

#. Create the MongoDB and PostgreSQL users and databases. See the
   **Set Up Mongo Database in COPO Project** and **Set Up PostgreSQL Database
   in COPO Project** sections of the
   :ref:`Linux guide <copo-project-setup-linux>` for their names and
   permissions.

#. Set up the database tables and data then, launch the website:

   .. code-block:: bat

      python manage.py setup_all
      python manage.py runserver

If using PyCharm, open the cloned project and add a new configuration by
navigating to Add Configurations --> Add new --> Django Server. Declare the
environment variables in the places listed in the
:ref:`Linux guide <copo-project-setup-linux>`.
