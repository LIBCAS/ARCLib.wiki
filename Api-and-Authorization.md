* The API is accessible at *host:port***/api**. The port may be configured in **application.yml** file

## Authorization
- The requests require JWT authorization:
    - Authorization token is obtained in the response header of a successful login request.

    - Authorization header format: 'Authorization:Bearer _authorization-token_'

    - See `@RolesAllowed` annotation from classes in `cz.cas.lib.arclib.api` package for up-to-date information about roles which are allowed to call the particular endpoint.

## Swagger Documentation

- The Swagger documentation is accessible at: *host:port***/swagger-ui.html**

- Use login method from **user-api** to obtain the authorization token. The login method uses **basic authorization**: fill `Authorization:Basic *base64(username:password)*` into the swagger Authorization header field of the login endpoint. After that, copy the JWT token from response header and use it for JWT authorization in swagger Authorization fields of other requests.

- The Swagger download link used to download object during object retrieval request is broken. Use other tool, e.g. *Postman* or *cURL* to call the object retrieval endpoints. Due to the need of authorization header it is not possible to call the endpoint just by pasting the URL to the address bar.

### Roles
| Role | Description|
| -------- | -------- |
| **ROLE\_ARCHIVIST** | triggers ingest processes |
| **ROLE\_ADMIN** | administers system in scope of the respective producer: configures sip, validation and producer profiles etc.|
| **ROLE\_SUPER\_ADMIN** | administers all data of all producers, configures system on the ground level |
| **ROLE\_ANALYST** | resolves problems during ingest process | updates metadata of AIP |
| **ROLE\_EDITOR** | updates metadata of AIP |
| **ROLE\_DELETION\_ACKNOWLEDGE** | acknowledges deletion of AIP packages |
| **ROLE\_JOB** | receives notifications about scheduled job results |

## Adding new user

New ARCLib user can be added in two ways:

Login first:
1) Responsible person creates LDAP account on a LDAP server connected to ARCLib*
2) User logs in (with the username/password obtained from LDAP admin) and see an information that he/she has to wait for ARCLib admin to assign him/her with permissions
3) All ARCLib users with SUPERADMIN role are notified by email
4) Any ARCLib user with SUPERADMIN role find user in the ARCLib GUI and assign him/her with roles

Create user first:
1) (or 2.) ARCLib user with SUPERADMIN role (admin) creates new user in the User section of ARCLib GUI. Admin can also assign roles to the created user straight away. The username filled when creating the user must match the username/id under which the user is looked up in the LDAP (see LDAP section of application.yml file: https://github.com/LIBCAS/ARCLib/wiki/Custom-settings).
2) (or 1.) Responsible person creates LDAP account on LDAP server connected to ARCLib*
3) User logs in

*The domain name must match the pattern of the organisation running the ARCLib instance. The pattern is configured in LDAP section of the application.yml file: https://github.com/LIBCAS/ARCLib/wiki/Custom-settings