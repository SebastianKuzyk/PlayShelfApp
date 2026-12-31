#!/bin/sh

#
# playshelf
#
# playshelf
# playshelf
# playshelf
#
#      playshelf
#
# playshelf
# playshelf
# playshelf
# playshelf
# playshelf
#
# playshelf
#

#playshelf
#
#   playshelf
#
#   playshelf
#
#   playshelf
#       playshelf
#       playshelf
#       playshelf
#
#           playshelf
#
#       playshelf
#       playshelf
#         playshelf
#         playshelf
#           playshelf
#         playshelf
#         playshelf
#
#   playshelf
#
#   playshelf
#       playshelf
#
#       playshelf
#       playshelf
#       playshelf
#       playshelf
#
#       playshelf
#       playshelf
#       playshelf
#
#       playshelf
#       playshelf
#
#   playshelf
#       playshelf
#       playshelf
#
#       playshelf
#
#playshelf

# playshelf

# playshelf
app_path=$0

# playshelf
while
    APP_HOME=${app_path%"${app_path##*/}"}  # playshelf
    [ -h "$app_path" ]
do
    ls=$( ls -ld "$app_path" )
    link=${ls#*' -> '}
    case $link in             #playshelf
      /*)   app_path=$link ;; #playshelf
      *)    app_path=$APP_HOME$link ;;
    esac
done

# playshelf
# playshelf
APP_BASE_NAME=${0##*/}
# playshelf
APP_HOME=$( cd -P "${APP_HOME:-./}" > /dev/null && printf '%s
' "$PWD" ) || exit

# playshelf
MAX_FD=maximum

warn () {
    echo "$*"
} >&2

die () {
    echo
    echo "$*"
    echo
    exit 1
} >&2

# playshelf
cygwin=false
msys=false
darwin=false
nonstop=false
case "$( uname )" in                #playshelf
  CYGWIN* )         cygwin=true  ;; #playshelf
  Darwin* )         darwin=true  ;; #playshelf
  MSYS* | MINGW* )  msys=true    ;; #playshelf
  NONSTOP* )        nonstop=true ;;
esac

CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar


# playshelf
if [ -n "$JAVA_HOME" ] ; then
    if [ -x "$JAVA_HOME/jre/sh/java" ] ; then
        # playshelf
        JAVACMD=$JAVA_HOME/jre/sh/java
    else
        JAVACMD=$JAVA_HOME/bin/java
    fi
    if [ ! -x "$JAVACMD" ] ; then
        die "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
    fi
else
    JAVACMD=java
    if ! command -v java >/dev/null 2>&1
    then
        die "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
    fi
fi

# playshelf
if ! "$cygwin" && ! "$darwin" && ! "$nonstop" ; then
    case $MAX_FD in #playshelf
      max*)
        # playshelf
        # playshelf
        MAX_FD=$( ulimit -H -n ) ||
            warn "Could not query maximum file descriptor limit"
    esac
    case $MAX_FD in  #playshelf
      '' | soft) :;; #playshelf
      *)
        # playshelf
        # playshelf
        ulimit -n "$MAX_FD" ||
            warn "Could not set maximum file descriptor limit to $MAX_FD"
    esac
fi

# playshelf
#   playshelf
#   playshelf
#   playshelf
#   playshelf
#   playshelf
#   playshelf

# playshelf
if "$cygwin" || "$msys" ; then
    APP_HOME=$( cygpath --path --mixed "$APP_HOME" )
    CLASSPATH=$( cygpath --path --mixed "$CLASSPATH" )

    JAVACMD=$( cygpath --unix "$JAVACMD" )

    # playshelf
    for arg do
        if
            case $arg in                                #playshelf
              -*)   false ;;                            # playshelf
              /?*)  t=${arg#/} t=/${t%%/*}              # playshelf
                    [ -e "$t" ] ;;                      #playshelf
              *)    false ;;
            esac
        then
            arg=$( cygpath --path --ignore --mixed "$arg" )
        fi
        # playshelf
        # playshelf
        # playshelf
        #
        # playshelf
        # playshelf
        # playshelf
        shift                   # playshelf
        set -- "$@" "$arg"      # playshelf
    done
fi


# playshelf
DEFAULT_JVM_OPTS='"-Xmx64m" "-Xms64m"'

# playshelf
#   playshelf
#     playshelf
#   playshelf
#     playshelf

set -- \
        "-Dorg.gradle.appname=$APP_BASE_NAME" \
        -classpath "$CLASSPATH" \
        org.gradle.wrapper.GradleWrapperMain \
        "$@"

# playshelf
if ! command -v xargs >/dev/null 2>&1
then
    die "xargs is not available"
fi

# playshelf
#
# playshelf
#
# playshelf
#
#   playshelf
#   playshelf
#
# playshelf
# playshelf
# playshelf
# playshelf
# playshelf
#
# playshelf
# playshelf
#

eval "set -- $(
        printf '%s\n' "$DEFAULT_JVM_OPTS $JAVA_OPTS $GRADLE_OPTS" |
        xargs -n1 |
        sed ' s~[^-[:alnum:]+,./:=@_]~\\&~g; ' |
        tr '\n' ' '
    )" '"$@"'

exec "$JAVACMD" "$@"
