#!/bin/bash

##########################################################################################
# Wraps up call to git on a remote server using packettracer.key key for git access or 
#   regular git call. 
# Modes: 
#   remote - assumes key-based git access (build machine)
#            doesn't need git user configured
#   local  - assumes regular git setup (developer machine) 
#            does requite git user configured
#

# Example:
# git4build remote status -uno
# git4build local fetch 
# git4build local commit ...
# git4build remote pull --no-edit 

function git4build
{
    local remote=$1
    shift
    # echo git arguments: "$*"
    local re_mode="(local|remote)"
    if ! [[ "$remote" =~ $re_mode ]] ; then
        # echo 'Must be given remote|local' as first parameter 
        return 1
    else
        if [[ "$remote" == "remote" ]] ; then
            local git_config="-c user.name=vpjenkins -c user.email=vpjenkin@vitapoly.com"
            local ssh_config='ssh -i /c/Users/cisco/packettracer.key -o IdentitiesOnly=yes'
            GIT_SSH_COMMAND="$ssh_config" git $git_config "$@" 
        else
            git "$@" 
        fi
    fi
}

# Example:
# git4build_push <remote|local> 
# Can push from detached heads (jenkins builds)
# Modes:
#   remote - can only push to M_SGME_ or T_SGME_ prefixed branches
#   local  - complimentary to remote mode above 

function git4build_push
{
    local upload_mode=$1
    local ref_name=$( git4build local name-rev --name-only "$( git4build local rev-parse --verify HEAD )" )
    IFS='/' read -r -a ref_parts <<< "$ref_name" 
    local branch_name="${ref_parts[-1]}"
    local origin="origin"
    local is_sgme_branch="no"

    if [[ "$branch_name" =~ (M_|T_)SGME ]] ; then 
        unset branch_name
        local is_sgme_branch="yes"
    fi

    echo Destination branch name: $branch_name
    echo Is SGME branch: "$is_sgme_branch"
    echo Upload mode: "$upload_mode"

    if [[ "$upload_mode" == "remote" ]] ; then 
        unset origin
        origin="git@github.com:vitapolyinc/packettracer.git"

        if [[ "$is_sgme_branch" == "no" ]] ; then
            echo Failed - can only push into M_SGME_ or T_SGME_ branches
            return 1
        fi
    elif [[ "$upload_mode" == "local" ]] ; then
        if [[ "$is_sgme_branch" == "yes" ]] ; then
            echo Failed - can not push into M_SGME_ or T_SGME_ branches
            return 1
        fi
    echo ""
    fi

    echo Destination repo: "$origin"

    git4build $upload_mode push $origin HEAD:refs/heads/$branch_name
}

