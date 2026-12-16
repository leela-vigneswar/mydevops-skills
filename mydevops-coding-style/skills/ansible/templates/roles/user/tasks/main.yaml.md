# Template: roles/user/tasks/main.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
- name: app setup
  import_role:
    name: common
    tasks_from: app-setup

- name: noedjs setup
  import_role:
    name: common
    tasks_from: nodejs

- name:  systemd setup
  import_role:
    name: common
    tasks_from: systemd-setup

- name: enable and restart
  service:
    name: user
    enabled: yes
    state: restarted
```
