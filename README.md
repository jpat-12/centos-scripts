# centos-scripts

> **Deprecated: don't use these for a new server.** They install TAK Server 4.8 on CentOS 7, which reached end of life
> on June 30, 2024 and no longer gets security updates. Use
> [infra-TAK](https://github.com/takwerx/infra-TAK) instead: it installs TAK Server on current Ubuntu and Rocky
> Linux and renews its Let's Encrypt certificate.

This repository is kept for reference: for people who already run a server that these scripts set up.

**What is TAK Server?** TAK (Team Awareness Kit) is a family of map apps that show a team where everyone is. TAK
Server is the program that connects those apps to each other. You download it from [tak.gov](https://tak.gov). It isn't
in this repository.

## What each script does

| Script | Purpose |
|---|---|
| `Centos7_tak4.9_install.sh` | Installs TAK Server and its database, opens the firewall, then starts the certificate script. Despite the file name, it installs version **4.8** (`takserver-4.8-RELEASE31.noarch.rpm`) |
| `createTakCerts.sh` | Asks for your organization's details and creates the server's certificates. It asks before deleting existing ones |
| `takUserCreateCerts_doNotRunAsRoot.sh` | Run by the script above. Don't start it yourself |
| `takserver_createLECerts.sh` | Gets a free Let's Encrypt certificate, so browsers and phones trust the server |
| `takserver_renewLECerts.sh` | Renews that certificate. First replace `PUT_DOMAIN_HERE` in the file with your domain |

The Let's Encrypt scripts need a public IP address, a domain name with an `A` record that points at the server, and
port 80 open. Without all three they fail.

## Read the scripts

```bash
git clone https://github.com/jpat-12/centos-scripts.git
cd centos-scripts
```

Read a script before you run it. They change the firewall, the database and `/opt/tak`.

## Already running a server from these scripts?

Plan a move to a supported system. Back up `/opt/tak` first, above all `/opt/tak/certs`: without those certificates,
every user has to be set up again.

Scripts by Ryan Schilder, 2023.
