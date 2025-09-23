# Flutter Framework Core

[![License: BSD-3-Clause](https://img.shields.io/badge/license-BSD--3--Clause-blue?style=flat-square)](https://opensource.org/license/bsd-3-clause)

A responsive and module-based framework for starting a new FLUTTER app.
Built as a desktop app, but with all devices in mind.

**NOTE: To use the `Flutter Framework Core` as a web app, some JSON files must be moved to a proper database (see below).**

## Features

- Responsive design for mobile devices and wide screens alike.
- Splash screen with custom app logo while initializing data.
- A module-bar to the left with support for multiple main modules and their sub modules.
- Each main module displays a custom icon in the module bar.
- Module template with a setup README provided.
- Login feature and permission roles per module.
- Global permission settings, where app administrators can define users as administrator for a specific module.
- Module permission settings, where module administrators can assign module roles to users, giving them access to that module.
- Module permission settings, where module administrators can create and manage module roles (default roles already provided).
- Localization support for multiple languages (English and German already provided).
- Brightness switch for light and dark mode.
- Separate customizable themes for light and dark mode.
- Separate changelogs for the whole app and each module in their respective 'about' pages.
- License details of used packages are visible in the apps 'about' page.
- Used packages can be added easily with their license details (several common licenses already provided).
- A modular popup that can be used to display messages *(e.g. info, error, etc.)*, a dynamic loading message or even a whole Flutter widget.
- A local cache class to store information locally, like the user's language and app brightness. 
- A helper class with some handy methods/functions, like generating UUIDs.
- Several unit tests for the critical components of the app.
- Each file and class is very well commented.

There are two users to test with from the start:
- Arthur Dent (arthur.dent@megadodo.pub | password) as Administrator.
- Ford Prefect (ford.prefect@megadodo.pub | password) as Member.

## Setup for testing

Just clone the repo, run `flutter pub get` and then `flutter run -d windows` to start testing.

## Setup your new app

`Flutter Framework Core` is intended as a starting point. Just clone the repo, copy all necessary files to your own fresh repo and start tinkering immediately.

**Prerequisites:**
- Basic understanding of git commands, at least `git clone`.
- Installed Flutter SDK and necessary extensions. For more details, see `https://docs.flutter.dev/get-started/install`.

For this guide we set up the `Flutter Framework Core` as a new app called `My Flutter App`, step-by-step.

1. Clone the `flutter_framework_core` repo to your computer.
    - Copy the HTTPS web URL from its GitHub repo.
    - In the terminal, run `git clone <webURL>`.

- **NOTE: Steps 2, 3 and 13 are optional. Instead, you can also just create a new `my_flutter_app` folder and use that one. But then it won't be connected to a GitHub repository from the start.**

2. **(Optional)** Create a new repo in your GitHub account called `my_flutter_app`.
    - Go to `https://github.com/new` and fill out the form.

3. **(Optional)** Clone your new `my_flutter_app` repo to your computer as well.
    - Copy the HTTPS web URL from your GitHub repo.
    - In the terminal, run `git clone <webURL>`.

4. Open your IDE of choice *(e.g. VisualStudio Code)* and open your new `my_flutter_app` folder.

5. Within this folder, create a new Flutter project with the name of your new app.
    - In the terminal, run `flutter create . --project-name my_flutter_app`.

6. Within this folder, delete the following data:
    - The whole `lib` folder.
    - The whole `test` folder.
    - The `pubspec.yaml` file.

7. From the `flutter_framework_core` folder, copy the following data:
    - The whole `assets` folder.
    - The whole `lib` folder.
    - The whole `test` folder.
    - The `pubspec.yaml` file.

8. Paste the copied data into the `my_flutter_app` folder.

9. Open the `pubspec.yaml` file and change the following lines:
    - The first line to `name: my_flutter_app`.
    - The second line, starting with `description:`, to whatever you seem fit.

10. Do the following global 'find & replace' *(in VisualStudio Code it would be CTRL+SHIFT+H)*:
    - Replace `package:flutter_framework_core` with `package:my_flutter_app`.
    - Replace `Flutter Framework Core` with `My Flutter App`.
    - *HINT: These will also replace within all the `README.md` files, just so you know.*

11. Get the Flutter dependencies for the new `my_flutter_app` app.
    - In the terminal, run `flutter pub get`.

12. Build the app and test it.
    - In the terminal, run `flutter run -d windows`.
    - **NOTE: It won't work for browsers for now, because a proper database needs to be set in place beforehand (see below).**
    - *HINT: There are already two users available to test with (see above).*

13. **(Optional)** Upload the new app to your `my_flutter_app` repo.
    - In the terminal, run `git add .`.
    - In the terminal, run `git commit -m 'Initial commit with FLUTTER_FRAMEWORK_CORE'`.
    - In the terminal, run `git push origin HEAD`.

## Add new modules or pages

New custom modules, sub modules and pages for these can be added easily. There's a template for each to help setting them up.

Check the `lib/modules/template/README.md` file for a detailed step-by-step guide.

## Extend your app

You can do whatever you please with the `Flutter Framework Core`. It is licensed under the `BSD-3-Clause` (see below).

The code in general is very well commented. Additionally, you will find several comments starting with `// DEV:`. These are intended to help you, the developer, with crutial information. Also there are several `README.md` files scattered around with even more and detailed information.

## Data sources (database)

All data sources (for modules, users, roles, etc.) within this `Flutter Framework Core` are JSON files for simplicity. You can change that to any database *(e.g. SQL, Firebase, AWS, etc.)* as you please.

**NOTE: Because browsers cannot access local storage, these JSON files cannot be written to. Please set up a proper database to use the `Flutter Framework Core` as a web app. Other devices are able to use these JSON files as 'database' though.**

The following JSON files should be moved to a proper database:
- **(Optional)** Languages: `lib/app/localization/data/languages.json`
- Main modules: `lib/app/modules/data/main_modules.json`
- Sub modules: `lib/app/modules/data/sub_modules.json`
- User roles: `lib/app/roles/data/roles.json`
- Users: `lib/app/user/data/users.json`

All other JSON files *(e.g. localization, changelog, etc.)* are read only and should stay where they are.

## BSD-3-Clause license

A license notice for `Flutter Framework Core` is already implemented in the app's about page, so you don't have to add another license notice elsewhere.
