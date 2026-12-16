# Template: debug/Dockerfile

Example file to imitate. It is reference text and the plugin does not run it.

```
FROM almalinux:9
RUN dnf install telnet -y
RUN dnf install iputils -y
CMD ["sleep", "10000"]
```
