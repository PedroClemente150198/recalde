# Security policy

## Reporting a vulnerability

Do not publish exploit details, credentials, personal data or production endpoints in public issues.

Report suspected vulnerabilities privately to the repository owner through GitHub's private vulnerability reporting feature when it is enabled. Include the affected component, impact, reproducible steps and a proposed mitigation. Do not include live secrets or personal data in the report.

## Deployment requirements

- Keep production secrets outside Git and outside client-accessible directories.
- Use a unique, rotated credential for each environment.
- Serve the application exclusively over HTTPS.
- Keep PHP and Composer dependencies updated.
- Restrict database accounts to the minimum required privileges.
- Back up the database before applying schema migrations.
- Review CI results and test changes in a non-production environment before deployment.

This file describes repository guidance; it does not confirm that production has been configured accordingly.
