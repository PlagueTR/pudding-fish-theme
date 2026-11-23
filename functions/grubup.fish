# from CachyOS fish config
function grubup --description 'alias grubup sudo grub-mkconfig -o /boot/grub/grub.cfg'
    sudo grub-mkconfig -o /boot/grub/grub.cfg
end
