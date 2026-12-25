# npwd_qbx_garages

A garage app for the [npwd](https://github.com/project-error/npwd) phone. Players see where their vehicles are and what condition they are in, and can mark them on the map.

## Dependencies
- [qbx_core](https://github.com/Qbox-project/qbx_core)
- [qbx_garages](https://github.com/Qbox-project/qbx_garages)
- [ox_lib](https://github.com/overextended/ox_lib)
- [oxmysql](https://github.com/overextended/oxmysql)
- [npwd](https://github.com/project-error/npwd)

## Installation
The Qbox txAdmin recipes already install this app. Follow these steps to add it to an existing server.

1. Download `npwd_qbx_garages.zip` from the [latest release](https://github.com/Qbox-project/npwd_qbx_garages/releases/latest) and place the `npwd_qbx_garages` folder in the `resources` directory. The app is ready to use, you don't have to build it. The folder must keep its name
2. Add the app to the `apps` list in the `config.json` of npwd:
    ```json
    "apps": ["npwd_qbx_garages"]
    ```
3. Start the app in your `server.cfg`, after `qbx_garages` and before `npwd`:
    ```cfg
    ensure npwd_qbx_garages
    ensure npwd
    ```

## Development
This repository contains only the source code of the app. Install [Node.js](https://nodejs.org) 24 and build the app into `web/dist`:

```sh
git clone https://github.com/Qbox-project/npwd_qbx_garages.git
cd npwd_qbx_garages
npx pnpm@8 install
npx pnpm@8 build
```

Keep MUI at 5.15.5, newer versions crash with the phone's theme.

## Screenshots
![dark](https://github.com/Qbox-project/npwd_qbx_garages/assets/7904473/0c67b147-ae82-47f4-acaf-83cd7c283e46) ![light](https://github.com/Qbox-project/npwd_qbx_garages/assets/7904473/ff44f9b4-7c63-41c0-8201-8b6d7a993446)
