# Template: roles/common/tasks/python.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
- name: install python
  package:
    name: "{{ item }}"
    state: present
  loop:
  - python3 
  - gcc 
  - python3-devel

- name: install dependencies
  pip: 
    requirements: requirements.txt
    executable: pip3.9
  args:
    chdir: /app
```
