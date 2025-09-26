# copied from 240 setup script

# Setup Synopsys
export SYNOPSYS_HOME=/afs/ece.cmu.edu/support/synopsys/synopsys.release/T-Foundation
if [ -z $LM_LICENSE_FILE ]; then
    export LM_LICENSE_FILE=/afs/ece.cmu.edu/support/synopsys/license.dat
else
    export LM_LICENSE_FILE=$LM_LICENSE_FILE:/afs/ece.cmu.edu/support/synopsys/license.dat
fi

# Setup VCS
export VCS_HOME=${SYNOPSYS_HOME}/vcs/T-2022.06
export PATH=${PATH}:${VCS_HOME}/bin
export VCS_ARCH_OVERRIDE=linux
export VCS_TARGET_ARCH=amd64
export VCS_MODE_FLAG=64
export MANPATH=$MANPATH:$VCS_HOME/doc/man
export VCS_LIC_EXPIRE_WARNING=0

# Setup DC
export SYN_DIR=$SYNOPSYS/syn/T-2022.03-SP2
export DC_HOME=$SYN_DIR/
export PATH=$PATH:$DC_HOME/bin
export MANPATH=$MANPATH:$SYN_DIR/doc/syn/man
