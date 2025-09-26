if [ -d "miniforge3" ]; then
    export PATH="$(pwd)/miniforge3/bin:$PATH"
    source miniforge3/etc/profile.d/conda.sh    
    conda activate
    source chipyard/env.sh
else
    # Install and set up environment
    wget -O Miniforge3.sh "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-$(uname)-$(uname -m).sh"
    bash Miniforge3.sh -b -p "$(pwd)/miniforge3"
    export PATH="$(pwd)/miniforge3/bin:$PATH"
    source miniforge3/etc/profile.d/conda.sh    
    conda activate
fi
