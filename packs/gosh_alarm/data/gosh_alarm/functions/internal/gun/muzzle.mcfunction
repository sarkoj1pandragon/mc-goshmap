# 配装枪与彩蛋枪共用消音器清单。只要手中枪实际装了其中之一，就不报告枪声。
execute if data storage gosh_alarm:runtime gun.held.tag.AttachmentMUZZLE.tag{AttachmentId:"tacz:muzzle_silencer_phantom_s1"} run data modify storage gosh_alarm:runtime gun.held.quiet set value 1b
execute if data storage gosh_alarm:runtime gun.held.tag.AttachmentMUZZLE.tag{AttachmentId:"tacz:muzzle_silencer_wraith"} run data modify storage gosh_alarm:runtime gun.held.quiet set value 1b
execute if data storage gosh_alarm:runtime gun.held.tag.AttachmentMUZZLE.tag{AttachmentId:"tacz:muzzle_silencer_ursus"} run data modify storage gosh_alarm:runtime gun.held.quiet set value 1b
execute if data storage gosh_alarm:runtime gun.held.tag.AttachmentMUZZLE.tag{AttachmentId:"tacz:muzzle_silencer_sg"} run data modify storage gosh_alarm:runtime gun.held.quiet set value 1b
execute if data storage gosh_alarm:runtime gun.held.tag.AttachmentMUZZLE.tag{AttachmentId:"tacz:muzzle_silencer_socom_rc1"} run data modify storage gosh_alarm:runtime gun.held.quiet set value 1b
