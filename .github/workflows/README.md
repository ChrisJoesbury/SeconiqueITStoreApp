# GitHub Actions

`tests.yml` is the continuous integration workflow. It runs on every push and every pull request.

Two jobs run on Ubuntu:

- **Django test suite** checks out the repository, installs Python 3.14 and `requirements.txt`, then runs `python manage.py test stockroom.tests`.
- **Trivy scan** checks the repository for high or critical vulnerabilities, misconfigurations, and secrets. The Render disk rule in `policy/render_disk.rego` is included in that scan.

The workflow does not deploy the application.
