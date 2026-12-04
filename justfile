set ignore-comments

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

# Roll back if required
rollback:
    cp -fv pinewall-latest_uki_prev.efi pinewall-latest_uki.efi
    cp -fv pinewall-latest_vars_prev.json pinewall-latest_vars.json

efivars config_dir='example':
    ./scripts/efivars.sh "{{config_dir}}"

qemu config_dir='example':
    ./scripts/qemu.sh "{{config_dir}}"
