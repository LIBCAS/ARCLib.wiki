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