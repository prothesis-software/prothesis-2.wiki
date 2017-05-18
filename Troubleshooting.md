## ESLint couldn't find a configuration file

### Solution
Unknown

<details>
<summary>Error Log</summary>

```
> electron@1.6.8 postinstall /home/evert/github/prothesis-2/node_modules/electron
> node install.js


> prosthesis-2@0.0.0 postinstall /home/evert/github/prothesis-2
> npm run lint:fix && cd app && npm install


> prosthesis-2@0.0.0 lint:fix /home/evert/github/prothesis-2
> eslint --ext .js,.vue -f ./node_modules/eslint-friendly-formatter --fix app test


Oops! Something went wrong! :(

ESLint couldn't find a configuration file. To set up a configuration file for this project, please run:

    eslint --init

ESLint looked for configuration files in /home/evert/github/prothesis-2/app/src/main and its ancestors.

If you think you already have a configuration file or if you need more help, please stop by the ESLint chat room: https://gitter.im/eslint/eslint

npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! prosthesis-2@0.0.0 lint:fix: `eslint --ext .js,.vue -f ./node_modules/eslint-friendly-formatter --fix app test`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the prosthesis-2@0.0.0 lint:fix script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /home/evert/.npm/_logs/2017-05-18T09_24_20_825Z-debug.log
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: fsevents@^1.0.0 (node_modules/chokidar/node_modules/fsevents):
npm WARN notsup SKIPPING OPTIONAL DEPENDENCY: Unsupported platform for fsevents@1.1.1: wanted {"os":"darwin","arch":"any"} (current: {"os":"linux","arch":"x64"})
npm WARN prosthesis-2@0.0.0 No repository field.
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! prosthesis-2@0.0.0 postinstall: `npm run lint:fix && cd app && npm install`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the prosthesis-2@0.0.0 postinstall script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /home/evert/.npm/_logs/2017-05-18T09_24_21_170Z-debug.log
```
</details>

## Failed at the electron@1.6.8 postinstall script 'node install.js'.
### Solution
- Update npm
    - `sudo npm i -g npm`

<details>
<summary>Error Log</summary>

```
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: fsevents@^1.0.0 (node_modules/chokidar/node_modules/fsevents):
npm WARN notsup SKIPPING OPTIONAL DEPENDENCY: Unsupported platform for fsevents@1.1.1: wanted {"os":"darwin","arch":"any"} (current: {"os":"linux","arch":"x64"})
npm WARN prosthesis-2@0.0.0 No repository field.
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! electron@1.6.8 postinstall: `node install.js`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the electron@1.6.8 postinstall script 'node install.js'.
npm ERR! Make sure you have the latest version of node.js and npm installed.
npm ERR! If you do, this is most likely a problem with the electron package,
npm ERR! not with npm itself.
npm ERR! Tell the author that this fails on your system:
npm ERR!     node install.js
npm ERR! You can get information on how to open an issue for this project with:
npm ERR!     npm bugs electron
npm ERR! Or if that isn't available, you can get their info via:
npm ERR!     npm owner ls electron
npm ERR! There is likely additional logging output above.
```

</details>