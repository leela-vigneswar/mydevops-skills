# Template: roles/redis/tasks/main.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
- name: enable redis 7
  command: dnf module enable redis:7 -y
- name: install redis
  package:
    name: redis
    state: present
- name: allow remote connections
  replace:
    path: /etc/redis/redis.conf
    regexp: '127.0.0.1'
    replace: '0.0.0.0'
- name: change protected mode
  lineinfile:
    path: /etc/redis/redis.conf
    regexp: 'protected-mode'
    line: 'protected-mode no'
- name: start and enable redis
  service:
    name: redis 
    state: started
    enabled: yes
```
