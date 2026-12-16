# Template: roles/common/tasks/restart.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
- name: enable and restart
  service:
    name: "{{ component }}"
    enabled: yes
    state: restarted
```
