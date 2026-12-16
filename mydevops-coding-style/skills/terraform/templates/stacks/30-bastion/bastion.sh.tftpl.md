# Template: stacks/30-bastion/bastion.sh.tftpl

Example file to imitate. It is reference text and the plugin does not run it.

```
#!/bin/bash

growpart /dev/nvme0n1 ${partition_number}
lvextend -r -L +${extend_size}G /dev/mapper/RootVG-homeVol
xfs_growfs /home
```
