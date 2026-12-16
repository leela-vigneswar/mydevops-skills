# Template: roboshop.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
# ansible-playbook roboshop.yaml -e "component=mongodb"
- name: configure "{{ component }}" server
  hosts: "{{ component }}"
  connection: local
  become: yes
  roles:
  - "{{ component }}"
```
