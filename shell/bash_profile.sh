# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/brewadmin/.docker/bin"
# End of Docker Desktop section.

# shellcheck shell=bash
#
# ------------------------------------------------------------------------------
# HOW IT WORKS:
#
#                                         START SHELL
#                                              |
#                    +-------------------------+-------------------------+
#                    |                         |                         |
#             [ LOGIN SHELL ]         [ INTERACTIVE SHELL ]     [ NON-INTERACTIVE SHELL ]
#          (e.g. SSH, Terminal          (e.g. Opening a new       (e.g. scp, rsync, cron,
#           Startup/Login)                 Terminal tab)             automated scripts)
#                    |                         |                         |
#                    v                         v                         v
#             Reads: .bash_profile      Reads: .bashrc            Reads: (Nothing, usually)
#                    |                         |                         |
#                    +------------+------------+                         |
#                                 |                                      |
#                                 v                                      v
#                           [ EXIT SHELL ] <-----------------------------+
#
#
# WHY WE DO IT LIKE THIS:
#
#         .bash_profile                                .bashrc
#         (The Entry Point)                          (The Engine Room)
#     +-----------------------+              +---------------------------------------+
#     |                       |              |  1. INTERACTIVE GUARD                 |
#     |  1. Minimal logic     |              |     (Exit early if not interactive)   |
#     |                       |              |     [[ $- != *i* ]] && return         |
#     |  2. Source .bashrc    |----------->  |                                       |
#     |     if it exists      |              |  2. SET PATH & ENVIRONMENT            |
#     |                       |              |                                       |
#     +-----------------------+              |  3. SOURCE COMPONENTS                 |
#                                            |     - .aliases, .functions, etc.      |
#                                            |                                       |
#                                            |  4. SHELL INTEGRATIONS                |
#                                            |     - prompt, fzf, etc.               |
#                                            +---------------------------------------+
# ------------------------------------------------------------------------------

# .bash_profile is executed for LOGIN shells.
# We keep it minimal and just source .bashrc where all the configuration lives.

# Load common stuff for a login shell.
[ -r ~/.profile ] && . ~/.profile

if [ -f ~/.bashrc ]; then
   . ~/.bashrc
fi


##
# Your previous /Users/brewadmin/.bash_profile file was backed up as /Users/brewadmin/.bash_profile.macports-saved_2026-12-12_at_18:03:56
##

# MacPorts Installer addition on 2026-12-12_at_18:03:56: adding an appropriate PATH variable for use with MacPorts.
export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
# Finished adapting your PATH environment variable for use with MacPorts.


# Setting PATH for Python 3.15
# The original version is saved in .bash_profile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.15/bin:${PATH}"
export PATH

# Setting PATH for Python 3.15
# The original version is saved in .bash_profile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.15/bin:${PATH}"
export PATH

# Setting PATH for Python 3.15
# The original version is saved in .bash_profile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.15/bin:${PATH}"
export PATH
. "$HOME/.cargo/env"
