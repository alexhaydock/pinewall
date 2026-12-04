set ignore-comments

### General usage #############################################################

# Build config and run our VM using the `config/example`
# directory if we haven't overridden the variable
run config_dir='example':
    just efivars {{config_dir}}
    just qemu {{config_dir}}

# Update Pinewall EFI image on-disk
upgrade:
    just update

update:
    ./scripts/update.sh

efivars config_dir='example':
    ./scripts/efivars.sh "{{config_dir}}"

qemu config_dir='example':
    ./scripts/qemu.sh "{{config_dir}}"


### Local maintenance #########################################################

# Roll back if required
rollback:
    cp -fv pinewall-latest_uki_prev.efi pinewall-latest_uki.efi
    cp -fv pinewall-latest_vars_prev.json pinewall-latest_vars.json

# Clean out dead screen sessions
# These might be listed as (Remote or dead) and can persist
# across reboots if they've died unexpectedly
screenclean:
    rm -fv ~/.screen/*

# Sync this directory to router
sync:
    rsync -avsh --delete --chown=0:0 --exclude=.git/ ./ root@cursedrouter.infected.systems:/opt/pinewall/
