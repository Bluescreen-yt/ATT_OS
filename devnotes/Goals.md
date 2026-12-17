## Goals
- [ ] Be Able to detect and interact with any type of peripherals
    - [ ] peripheral detection
    - [ ] peripheral wrapping (drivers)
    - [ ] flexability with peripherals (regristy)
- [ ] Be able to have a CLI (Command line interface)
    - [ ] read and interperate keyboard inputs
    - [ ] commands
        - [ ] run commands
        - [ ] allow for flexability (regristy)
        - [ ] permitions
- [ ] Be avle to have a config
- [ ] automatic updates (app?)
    - [ ] update manager
    - [ ] wget
- [ ] eventully GUI with windows and other stuff
- [ ] graphics via graphics mod?
- [ ] events and listeners


## Notes
- Monolithic Kernel

## Steps
0. [ ] prjct structure
1. [ ] base Kernel
    - [ ] entriey point
    - [ ] Kernel init sys
    - [ ] base logging system
        - log levels (log, warn, error, debug)
        - log formating
        - log storage
    - [ ] module loader
        - load Kernel subsystems
        - init order
        - error handling
        - modual dependencies
2. [ ] base config
    - [ ] config mngr
    - [ ] file format
    - [ ] default config
    - [ ] load on startup
    - [ ] save config changes
    - [ ] runtime api
3. [ ] 