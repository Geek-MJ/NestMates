const fs = require('fs');
db.getSiblingDB('nestmates').createUser({
 user: 'nestmates',
 pwd: fs.readFileSync('/run/secrets/mongo_app_password', 'utf8').trim(),
 roles: [{role: 'readWrite', db: 'nestmates'}]
});
