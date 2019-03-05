* **Accessible to:** ROLE.SUPER_ADMIN, ROLE.ADMIN
* **Usecase:** Administration of user accounts

| Action | Description|
| -------- | -------- |
| **Create** | From the dashboard user creates a new user without roles. Username field has to be filled with the LDAP username of the new user. It is not allowed to create a user with the name of an existing user. Admin with ROLE_SUPER_ADMIN can assign a producer to the user from the list of all available producers. If the admin has only ROLE.ADMIN the producer of the new user will be the same as the producer of the admin. |
| **Edit** | From the dashboard user clicks on one user from list. On the user detail page, user with ROLE.ADMIN may assign roles to a user except the ROLE.SUPER_ADMIN. User with ROLE.SUPER_ADMIN can assign ROLE.SUPER_ADMIN and also can change the producer of the user. |