# Template: roles/common/tasks/systemd-setup.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
- name: "copy {{ component }} service"
  template:
    src: "{{ component }}.service.j2"
    dest: "/etc/systemd/system/{{ component }}.service"
- name: deamon reload
  systemd_service:
    name: "{{ component }}"
    daemon_reload: true
```
