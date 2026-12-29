.. _copo-project-setup-linux:

Set Up COPO Project on Linux without Docker
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

.. note::

   If you are using a different :abbr:`OS (Operating system)` other than
   Ubuntu, you can skip this step. See
   :ref:`COPO project guidelines for Windows users <project-setup-windows>`
   if Windows is your preferred OS.

These steps are for Ubuntu 22.04 and 24.04. Follow them in order as the Django
commands need the databases and environment variables to be set up first.

.. raw:: html

   <hr>

Download COPO Project
^^^^^^^^^^^^^^^^^^^^^

.. code-block:: bash
   :caption: Clone the COPO project and navigate to its root directory

   sudo apt update
   sudo apt -y install git
   git clone https://github.com/EarlhamInst/COPO-production.git
   cd COPO-production

Run the commands in the rest of this guide from this directory.

.. raw:: html

   <hr>

Install Python
^^^^^^^^^^^^^^

COPO uses Python 3.12. It is the default version on Ubuntu 24.04. On
Ubuntu 22.04, add the ``deadsnakes`` repository first:

.. code-block:: bash
   :caption: Ubuntu 22.04 only

   sudo apt -y install software-properties-common
   sudo add-apt-repository ppa:deadsnakes/ppa
   sudo apt update

.. code-block:: bash
   :caption: Install Python and its development tools

   sudo apt -y install python3.12 python3.12-dev python3.12-venv

.. raw:: html

   <hr>

Install Required Packages
^^^^^^^^^^^^^^^^^^^^^^^^^

.. code-block:: bash
   :caption: Install system packages

   sudo apt -y install build-essential curl default-jre gnupg libffi-dev \
     libssl-dev libxml2-dev libxslt1-dev lsb-release poppler-utils ruby-dev \
     rubygems
   sudo gem install sass

.. code-block:: bash
   :caption: Install PostgreSQL and Redis and start them on boot

   sudo apt -y install postgresql redis-server
   sudo systemctl enable --now postgresql redis-server

.. code-block:: bash
   :caption: Install MongoDB 8.0 and start it on boot

   curl -fsSL https://www.mongodb.org/static/pgp/server-8.0.asc | \
     sudo gpg --dearmor -o /usr/share/keyrings/mongodb-server-8.0.gpg
   echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-8.0.gpg ] https://repo.mongodb.org/apt/ubuntu $(lsb_release -sc)/mongodb-org/8.0 multiverse" | \
     sudo tee /etc/apt/sources.list.d/mongodb-org-8.0.list
   sudo apt update
   sudo apt -y install mongodb-org
   sudo systemctl enable --now mongod

See the `MongoDB installation guide
<https://www.mongodb.com/docs/manual/tutorial/install-mongodb-on-ubuntu/>`__
for other versions of Ubuntu.

.. code-block:: bash
   :caption: Download the ENA Webin command line tool, which is used to
             submit data to ENA

   mkdir -p tools/reposit/ena_cli
   curl -fsSL -o tools/reposit/ena_cli/webin-cli.jar \
     https://github.com/enasequence/webin-cli/releases/download/11.0.0/webin-cli-11.0.0.jar

.. raw:: html

   <hr>

Install Integrated Development Environment (IDE)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Any :abbr:`IDE (Integrated Development Environment)` can be used to work on
the project. However, we recommend using one of the following IDEs:

**PyCharm Professional**

A cross-platform IDE that provides consistent experience on the Windows, macOS
and Linux operating systems.

.. code-block:: bash

   sudo snap install pycharm-professional --classic

.. centered:: **OR**

Visit `PyCharm website <https://www.jetbrains.com/pycharm/download>`__ to
download an appropriate version for your :abbr:`OS (Operating system)` or
download it from the
`Ubuntu Software Centre <https://snapcraft.io/pycharm-professional>`__.

.. raw:: html

   <br>

**Visual Studio Code**

:abbr:`VS Code (Visual Studio Code)` is a lightweight but powerful source code
editor which runs on your desktop and is available on Windows, macOS and Linux.

It comes with built-in support for JavaScript (JS), TypeScript and Node.js and
has a rich ecosystem of extensions for
other languages (such as C++, C#, Java, Python, PHP, Go) and runtimes (such as
.NET and Unity).

Visit `VS Code website <https://code.visualstudio.com/download>`__ to download
an appropriate version for your :abbr:`OS (Operating system)` or download it
from the `Ubuntu Software Center <https://snapcraft.io/code>`__

.. raw:: html

   <hr>

Configure IDE
^^^^^^^^^^^^^

PyCharm
"""""""

.. note::

   If using VS Code IDE, you can skip this step.

.. warning::

    If you encounter the error,
    ``Error: Please enable Django support for the project``, navigate to
    File --> Settings --> Languages & Frameworks --> Django -->
    Enable Django to enable Django support for the project.


If using PyCharm IDE, add a new configuration by following the steps below:

#. Navigate to Add New Configuration
#. Select **Django server**
#. Click **Save**

Visit `Run/debug configurations
<https://www.jetbrains.com/help/pycharm/run-debug-configuration.html>`__ to
learn how to create a configuration in PyCharm.

.. raw:: html

   <hr>

VS Code
""""""""

If using VS Code IDE, add a new configuration by following the steps below:

#. Navigate to Run --> Add Configuration
#. Edit the **launch.json** file that is created with the following file
   contents:

.. literalinclude:: /assets/files/setup/project/launch.json
   :language: json
   :caption: VS Code **launch.json** configuration file contents

.. raw:: html

   <hr>

Declare Environment Variables
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

COPO reads its settings and secrets from environment variables. They are
listed under ``environment`` for the ``copo_web`` service in the
`Linux Docker compose file <copo-linux-compose-file_>`__.

#. Add each variable to the **.bashrc** file in your home directory in the
   format, ``export NAME="value"``.

#. Replace each ``${vault_...}`` value with your own secret.

#. Use the following values instead of those in the compose file as the
   services are not running in Docker:

   .. code-block:: bash

      export MONGO_HOST="localhost"
      export POSTGRES_SERVICE="localhost"
      export REDIS_HOST="localhost"

#. Set ``ASPERA_PATH`` and ``B2DROP_PERMITS`` to directories on your machine.

#. Generate a value for ``CREDENTIAL_ENCRYPTION_KEY`` after you have installed
   the Python packages in the next section:

   .. code-block:: bash

      python -c "from cryptography.fernet import Fernet; print(Fernet.generate_key().decode())"

#. Run ``source ~/.bashrc`` to load the variables. Then, reactivate the
   virtual environment if you have created it.

If using PyCharm IDE, declare the environment variables in the following
places:

* Edit Configurations > Environment variables
* File --> Settings --> Build, Execution, Deployment --> Console -->
  Python console
* File --> Settings --> Build, Execution, Deployment --> Console -->
  Django console
* File --> Settings --> Languages & Frameworks --> Django --> Enable Django

.. raw:: html

   <hr>

Set up Python Virtual Environment
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. code-block:: bash
   :caption: Create a virtual environment and install the Python packages

   python3.12 -m venv venv
   source venv/bin/activate
   pip install --upgrade pip
   pip install --use-deprecated=legacy-resolver -r requirements/dev.txt

.. note::

   The **launch.json** file uses the Python interpreter in the Docker
   container, ``/opt/venv/bin/python``. If you use the file without Docker,
   replace it with ``${workspaceFolder}/venv/bin/python``.

.. raw:: html

   <hr>

Set Up Mongo Database in COPO Project
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. note::

   The username and password in the script and commands below must match the
   ``MONGO_USER`` and ``MONGO_USER_PASSWORD`` environment variables.

Run the `mongoDB_setup.sh <copo-mongodb-setup-script_>`__ script to create the
MongoDB users. Then, create the text index that is used to search samples.

.. code-block:: bash
   :caption: Create the MongoDB users and text index

   bash shared_tools/scripts/setup/mongoDB_setup.sh
   mongosh "mongodb://copo_user:password@localhost:27017/copo_mongo?authSource=admin" \
     --eval 'db.SampleCollection.createIndex({ "$**": "text" })'

If the error, ``text index required for $text query``, is displayed when you
use COPO, the text index has not been created.

Set up MongoDB in Studio3T
""""""""""""""""""""""""""""

.. note::

   Replace the ``<username>`` and ``<password>`` for MongoDB with your MongoDB
   username and password.

   By default, the username for MongoDB is ``copo_user``. The hostname,
   ``localhost``, can also be substituted with the IP address of
   ``127.0.0.1``.

Create a new MongoDB connection manually with the following details:

* **Connection Name**: ``copo_mongo``
* **Connection Type**: ``Standalone Connection``
* **Hostname**: ``localhost``
* **Port**: ``27017``
* **Authentication**: Username and Password
* **Username**: ``copo_user``
* **Password**: ``<password>``
* **Authentication Database**: ``admin``

.. centered:: OR

**MongoDB URI**::

   mongodb://copo_user:<password>@localhost:27017/?retryWrites=true&loadBalanced=false&serverSelectionTimeoutMS=5000&connectTimeoutMS=10000&authSource=admin

.. raw:: html

   <hr>

Set Up PostgreSQL Database in COPO Project
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. note::

   The username, password and database name below must match the
   ``POSTGRES_USER``, ``POSTGRES_PASSWORD`` and ``POSTGRES_DB`` environment
   variables.

.. code-block:: bash
   :caption: Create the PostgreSQL user and database

   sudo -u postgres createuser -s copo_user
   sudo -u postgres createdb copo
   sudo -u postgres psql -c "ALTER USER copo_user WITH ENCRYPTED PASSWORD 'password';"

These commands are from the `postgresqlDB_setup.sh
<copo-postgresql-setup-script_>`__ script. The script also runs the Django
commands in the next section so do not run both.

.. raw:: html

   <hr>

Run Django and Celery Commands
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. code-block:: bash
   :caption: Set up the database tables and data and create an admin user

   python manage.py setup_all

The command runs each setup command in the correct order. For example,
``setup_associated_profile_types`` must run before ``setup_profile_types``. It
also prompts you to create a Django admin user. A step that fails is shown as
skipped so check the output before you continue.

.. code-block:: bash
   :caption: Start the Celery workers and scheduler in the background

   supervisord -c src/celery.conf
   supervisorctl -c src/celery.conf status

.. code-block:: bash
   :caption: Load the schemas and ENA checklists

   celery -A src call src.apps.copo_core.tasks.update_manifest_schemas
   celery -A src call src.apps.copo_core.tasks.update_ena_read_checklist
   celery -A src call src.apps.copo_core.tasks.update_ena_checklist
   celery -A src call src.apps.copo_core.tasks.update_ena_read_platform

.. raw:: html

   <hr>

Launch COPO Website
^^^^^^^^^^^^^^^^^^^

.. code-block:: bash
   :caption: Launch COPO website using the following command

   python manage.py runserver

Then, navigate to http://127.0.0.1:8000 in your web browser.

Alternatively, click the **Run** button (i.e. the green play button) on the
top-right corner of the PyCharm IDE to launch the website.

..
    Link declaration
..

.. _copo-linux-compose-file: https://github.com/EarlhamInst/COPO-production/blob/main/deployment/local.copo.compose.linux.yaml
.. _copo-mongodb-setup-script: https://raw.githubusercontent.com/EarlhamInst/COPO-production/refs/heads/main/shared_tools/scripts/setup/mongoDB_setup.sh
.. _copo-postgresql-setup-script: https://raw.githubusercontent.com/EarlhamInst/COPO-production/refs/heads/main/shared_tools/scripts/setup/postgresqlDB_setup.sh
