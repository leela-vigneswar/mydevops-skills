# Template: group_vars/all/all.yaml

Example file to imitate. It is reference text and the plugin does not run it.

```
MONGODB_HOST: mongodb-{{ env }}.<DOMAIN_NAME>
REDIS_HOST: redis-{{ env }}.<DOMAIN_NAME>
MYSQL_HOST: mysql-{{ env }}.<DOMAIN_NAME> 
RABBITMQ_HOST: rabbitmq-{{ env }}.<DOMAIN_NAME> 
CATALOGUE_HOST: catalogue.backend-alb-{{ env }}.<DOMAIN_NAME>
USER_HOST: user.backend-alb-{{ env }}.<DOMAIN_NAME>
CART_HOST: cart.backend-alb-{{ env }}.<DOMAIN_NAME>
SHIPPING_HOST: shipping.backend-alb-{{ env }}.<DOMAIN_NAME>
PAYMENT_HOST: payment.backend-alb-{{ env }}.<DOMAIN_NAME>
```
