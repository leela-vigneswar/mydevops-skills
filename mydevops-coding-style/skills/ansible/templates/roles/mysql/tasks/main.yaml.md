# Template: roles/mysql/tasks/main.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
#   debug:

# - name: print root password
#   debug:
- name: install mysql server
  package:
    name: mysql-server
    state: present
- name: install boto3 botocore
  pip:
    name:
    - boto3
    - botocore
    executable: pip3.9
- name: start and enable mysql server
  service:
    state: started
    enabled: yes
    name: mysqld
- name: setup root password
  command: mysql_secure_installation --set-root-pass "{{ mysql_root_password }}"
```
