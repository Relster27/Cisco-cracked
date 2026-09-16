#!/bin/bash
##########################################################
# Builds PTNA GUI application
# Will setup NodeJS as needed 
# Designed to run from a Git For Windows shell 
# 

script_dir=$(cd `dirname $0` && pwd)
cur_dir=$(pwd)

node_version=v12.16.2
node_dir="$HOME/AppData/Local/nodejs4ptna-$node_version"
node_package_name=node-${node_version}-win-x64
node_package_dir="$node_dir/$node_package_name"
nodejs="$node_package_dir"/node
npm="$node_package_dir"/npm

# process script args  

opt_upload=""
opt_upload_mode="remote"

for opt in "$@" ; do
    case "$opt" in 
    -u|--upload) 
        echo Upload option: $opt
        opt_upload="1"
        ;;
    --local) 
        echo Upload mode option: $opt
        opt_upload_mode="local"
        ;;
    --remote) 
        echo Upload mode option: $opt
        opt_upload_mode="remote"
        ;;
    *)
        echo Unknown option: $opt
        exit 1
        ;;
    esac
done 

source "$script_dir/git4build.sh"
git="git4build $opt_upload_mode "
git_push="git4build_push $opt_upload_mode "


# build

function cleanup 
{
    echo Running cleanup
    cd "$cur_dir"
}

trap cleanup EXIT

function check
{
    for i in "$@" ; do
        if ! ( $i --version > /dev/null ) ; then  
            echo Failed to detect: $i 
            return 1
        fi
    done
    return 0
}

function check_nodejs
{
    check "$npm" "$nodejs" 
}

function install_nodejs
{
    local download=$node_dir/temp.zip 
    rm -r "$node_dir"
    mkdir $node_dir
    curl  https://nodejs.org/download/release/$node_version/${node_package_name}.zip --output $download
    unzip "$node_dir/temp.zip" -d "$node_dir"  > /dev/null
    rm $download 

    check_nodejs
}

function main 
{
    echo Script  dir: $script_dir
    echo Current dir: $cur_dir

    echo Check Nix environment

    if ! ( check uname id git curl rm mkdir ) ; then
        echo Failed Nix environment check
        exit 1
    fi

    echo Check NodeJS 

    if ! ( check_nodejs ) ; then
        echo Installing NodeJS
        if ! ( install_nodejs) ; then
            echo Failed to install NodeJS 
            exit 1
        fi
    fi

    export PATH="$node_package_dir":$PATH

    local netcon_gui_dir="$script_dir"
    local netcon_api_dir="$netcon_gui_dir"/../../../engine/algorithms/netcon/swagger/generated/netcon-js-client
    

    cd "$netcon_gui_dir"

    $git checkout -- ./build 

    echo Build PTNA GUI applicaton 

    echo ... begin setup in GUI location
    $npm install

    pushd "$netcon_api_dir"
        echo ... begin setup in API location

        $npm install
        $npm link

        echo ... end setup in API location
    popd

    echo ... end setup in GUI location 

    $npm link "cisco_packet_tracer_northbound_api_for_network_controller_device"
    cp ./scripts/webpack.config.js ./node_modules/react-scripts/config/webpack.config.js

    echo ... begin build GUI app 

    if ! ( $npm run build ) ; then
        echo Failed to build PTNA GUI application
        exit 1
    fi

    echo ... end build GUI app 

    $git status -uno

    if [ -n "$opt_upload" ] ; then
        echo Uploading  
        $git add -u -- ./build
        if ( $git commit -m "\"* automated PTNA GUI build update\"" ) ; then
            echo Pushing results
            if ! ( $git_push ) ; then
                echo Failed to push results
                exit 1
            fi
        else 
            echo Nothing to push 
        fi
    else 
        $git checkout -- ./build
    fi

    return 0
}

main 

