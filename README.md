<p align="center"><img src="images/logo.png" alt="Log Simulator logo" width="520"></p>

# Log Simulator

**Makes realistic fake security logs for a pretend company, so you can test and train log tools without touching real data.**

> **SIMULATED DATA.** Every log this program makes is invented. The people, computers, addresses and attacks do not exist. It is for lab and training use only.

![How Log Simulator fits: the simulator makes logs for a pretend company and hands them to the tool you are testing, by files, push or mock API, inside your local network only](images/how-it-fits.svg)

## What it is

Log Simulator is one program, for Windows or Linux. It invents a company (people, computers, servers, cloud accounts) and writes the logs that company's products would write over a day, a week or longer: Windows, Linux, firewalls, cloud, sign-in services, endpoint protection, vulnerability scanners and more.

Inside that normal activity it can hide pretend attacks, such as a password spray or an SQL injection. It keeps an answer key of exactly which records belong to each attack, so you can check what your tool found and what it missed.

It gets the logs to your tool in the three ways real products do:

| Way | What happens |
| --- | --- |
| **Files** | The simulator writes the same files you would collect from the product. |
| **Push** | The simulator sends the logs to your tool. |
| **Mock API** | Your tool signs in and fetches the logs, the way it would from the vendor's own service. |

## What it is for

- **Testing a log collector, SIEM or dashboard** before it is pointed at real systems.
- **Training an AI agent or an analyst** to read logs, tell the story of what happened and write a report, with a known right answer to grade against.
- **Checking detections**: does the tool raise an alert on the attack, on a disguised version of it, and stay quiet on a harmless look-alike?
- **Trying an API connection** (address, key, paging, schedule) without an account at the vendor.
- **Demos and classes** where real logs cannot be shown.

## What it is not

- **Not real logs.** Nothing comes from a real company, person or machine. Do not present its output as evidence of a real event.
- **Not an attack tool.** It attacks nothing and scans nothing. It only writes the log lines an attack would leave behind.
- **Not for sending fake alerts to other people.** It works on your own computer and your local network only, and every run is marked as simulated.
- **Not a SIEM.** It makes logs. It does not store, search or analyse them.
- **Not the vendors' products.** It is not made by, connected to or approved by any company whose log layout it copies. The mock API keys work only on the simulator. Product names belong to their owners.
- **Not a perfect copy.** Each product has a grade for how close its layout is to the real thing (see [Grades](#grades)). No product is grade A yet.

## What it looks like

The page starts dark; Light and Dark are a button at the top. Under the steps you choose **Simple** or **Advanced**. Simple shows what most people need; Advanced adds the detailed settings of that step, on the same page. A step with nothing more to set does not show the choice.

### Home: your simulations

Up to 10 pretend companies can be kept, each with its own products, attacks and delivery. Each one is switched on or off, and several can be on at once.

![The Home page: three ways to begin, and the list of simulations with an on/off switch for each](images/1-home.png)

Deleting a simulation asks what should happen to its log files: download them all as one zip first, keep them in their folder, or delete them too.

![The delete window with its three choices](images/9-delete.png)

### Step 1: the pretend company

Where it runs (on-premises, hybrid or cloud only), which cloud, and how many computers of each kind, with servers split into physical, virtual and cloud. Keep the one filled in, change any number, or have a new one invented.

![The Company step: scope buttons, groups of numbers for people, computers, servers on site, cloud servers and network devices, and a green button to approve the step](images/2-company.png)

### Step 2: the products, grouped by what their logs are for

Each kind is explained, with the question it lets you answer in your tool. The products that fit the company are ticked for you with the reason. A product that does not fit is marked as a conflict with step 1.

![The Products step: product cards with a one-line description each, grouped under headings such as Windows and Mac computers](images/3-products.png)

### Step 3: the attacks, at random times

Switch on the ones you want. Each happens at a random moment inside the period; the picture shows where they landed. The **Attack types** tab holds goals such as "Stealing passwords", each with many ways of reaching them; every time, another way is picked. The **Single attacks** tab holds single attacks on computers, servers, sign-ins, websites and the network. The **Cloud** tab shows only the attacks for the cloud the company uses. With **Random**, an attack comes back during the whole run at times the page does not tell you, sometimes plain, sometimes disguised and sometimes only a harmless look-alike.

![The Attacks step: a list of attacks with switches, and a timeline showing when each one happens](images/4-attacks.png)

**Advanced** adds the exact day and time, how many targets, which forms and ways, and your own recorded attacks.

![The Attacks step in Advanced: day and time, number of targets and forms under each attack](images/4a-attacks-advanced.png)

![The Cloud tab: only the attacks for the cloud this company uses](images/4b-cloud-attacks.png)

The **Stories** tab holds attacks that run across several products, such as one email that ends in ransomware. No single line gives them away: the tool has to join the steps together. A story can be **short** (within two hours), **long** (spread over about five days), or **random**: it comes back during the whole run, short or long, at times the page does not tell you.

![The Stories tab: each step with its time and the product it shows up in](images/4c-stories.png)

### Step 5: review and run

Every step has to be approved before Start run becomes available.

![The Review step: the four sections marked Approved, the checks before starting, and the Start button](images/5-review.png)

### The exact lines your tool should find

Review in **Advanced** shows, for every attack and step, the very log line that was written or sent, the file and line number it stands on, the words to search for, and a search to copy. The harmless look-alikes have their own list.

![One attack opened: each step with its raw log line, the telling words marked, and the file and line number](images/6c-exact-lines.png)

### The checklist: what your tool should find

Built from the attacks you chose. Each line says whether your tool should raise an alert or stay quiet, and which product's logs to look in.

![The checklist: one line per form of each attack, with a box to tick](images/6-checklist.png)

### For a tool or an AI that learns

Three extras on the Attacks step, in Advanced, that work with any log tool:

- **Quiet days first**: 7 or 14 days with nothing hidden, so that the tool can learn what is normal.
- **Practice and sealed exam**: a quarter of the ways of attacking are kept out of practice runs and used only for an exam. Which ones is decided on your own computer.
- **Scored test set**: the logs by day, the asset list, and an answer key that names the file and line of every hidden record.

![The box for tools that learn: quiet days, practice or sealed exam, and the scored test set](images/4d-learning.png)

### The evidence log: the answers

When a run has ended, the evidence log lists everything that was hidden: when it happened, how it was done, how the tool should have found it (with a search), and how it could have been blocked. Read or print it, save it as a table for Excel, or save it as an answers file for a tool or an AI that hunts for attacks.

![The evidence log: one card per attack with when, how, how to find it and how to block it](images/8-evidence-log.png)

### Everything it can make

One page lists every product, every kind of record and every attack, with a search box.

![The What it can simulate page: products grouped by type, each with its grade and its kinds of record](images/7-what-it-can-simulate.png)

## What it can simulate

Version 0.14.0 has **76 products**, **456 kinds of record**, **28 attack types** with **517 ways** of doing them, 5 attack stories that run across several products and **17 mock APIs**.

| Type | Products |
| --- | --- |
| Endpoint | Windows Security, System, Application and PowerShell logs, Sysmon, Windows Firewall log, CrowdStrike Falcon Data Replicator, macOS unified log |
| Endpoint security | SentinelOne, CrowdStrike Falcon detections, Microsoft Defender for Endpoint, Defender Antivirus |
| Server | Linux auth.log, auditd and syslog, Windows DNS Server, Windows DHCP Server |
| Network | Palo Alto PAN-OS, FortiGate, Cisco ASA, Check Point, pfSense, Zeek, web proxy, flow records, Cisco IOS, wireless, Suricata, Wireshark packet list (CSV) |
| Cloud | AWS CloudTrail, VPC flow logs, GuardDuty and S3 access logs, Azure Activity log and Key Vault, Google Cloud Audit Logs and VPC flow logs |
| Identity | Okta, Microsoft Entra ID sign-in and audit logs, Cisco Duo, PingOne |
| Business services | Microsoft 365, GitHub, Google Workspace, Slack, Claude enterprise audit |
| Web | Apache or nginx access log, IIS, AWS WAF, AWS load balancer, Tomcat |
| Mail | Exchange message tracking, Proofpoint, Mimecast |
| Database | SQL Server, PostgreSQL, MySQL, Oracle |
| Vulnerability | Tenable findings, Qualys host detections |
| Virtual machines and containers | VMware vCenter and ESXi, Hyper-V, Kubernetes audit log, Docker events |
| Device management | Jamf Pro, Microsoft Intune |
| Plant floor and building control | Device syslog, Zeek logs for Modbus, DNP3, Siemens S7, EtherNet/IP and BACnet |

The attacks include a password spray, encoded PowerShell, Kerberoasting, SSH brute force, SQL injection, path traversal, Log4Shell, a web shell, malware on a workstation, ransomware preparation, cleared event logs, impossible travel, cloud role and key abuse, a privileged Kubernetes pod, a port scan, phishing, deleted virtual machines and a PLC stopped at night.

### Mock APIs

Copies of the vendor's own API for Okta, GitHub, Microsoft 365, Microsoft Graph, Microsoft Defender, Splunk, Tenable, SentinelOne, CrowdStrike, Qualys, Cisco Duo, Proofpoint, Slack and Google Workspace. One general API serves every other product. The simulator can also receive logs as if it were Splunk HEC or Elasticsearch.

Each API can have:

- **A schedule.** For example, Tuesdays at 13:00 only. A call at any other time is refused with a message that says when the logs are given. The time comes from the computer's own clock.
- **A limit per call.** For example, 10,000 records. The tool picks up where it left off on its next call.
- **Only what is new.** A tool that comes back gets the records made since its last call.
- **A note**, so you remember how you set it up in the other product.

## Grades

Every product has a grade for how true its layout is to the real product's logs. The contents are invented in every grade.

| Grade | Meaning | Products in 0.14.0 |
| --- | --- | --- |
| **A** | Checked against the real product itself. | 0 |
| **B** | Built from the vendor's field-by-field documentation or compared with real sample logs. Field names, order and formats match. Rare or optional fields may be missing. | 58 |
| **C** | Built from general knowledge of the format. Good for practice, not for proving a parser is correct. | 18 |

## Safety limits built in

- **Local network only.** The mock APIs answer the computer itself and computers on the same local network. Calls from anywhere else are refused. Push sends only to addresses on a safe list of local addresses.
- **Marked as simulated.** The page carries an orange notice, every run folder has a `SIMULATED_DATA_README.txt`, and every API answer carries an `X-Simulated-Data` header.
- **The control page is private.** It opens on the computer itself only (`127.0.0.1`), with a one-time key made at each start.
- **The keys are pretend.** They work on the simulator only and talk to no real service.

## Getting started

### Windows

1. Unzip `LogSimulator_v0.14.0_windows.zip`.
2. Double-click `LogSimulator.exe`. It runs from wherever you unzipped it and does not need administrator rights.
3. Your browser opens the control page on **Home**. An example company is ready as the first simulation.
4. Go through the numbered steps at the top: **Company**, **Products**, **Attacks**, **How logs arrive**. Each is already filled in. Change what you like and press the green button to approve it.
5. On step 5, **Review and run**, press **Start run**. When it finishes, open its folder for the logs and the answer key, tick off the checklist, or go to **Score** to compare with your tool's alerts.

Installing is optional. `Install.cmd` copies the program to `%LOCALAPPDATA%\Programs\Log Simulator` and adds it to the Start menu, asks whether you also want a desktop shortcut, and its window says where everything went and stays open until you press Enter. Unzip the whole zip first: it does not work from inside the zip. `Uninstall.cmd` removes it again and asks before deleting your settings and runs.

### Linux (64-bit Intel/AMD)

```
tar -xzf LogSimulator_v0.14.0_linux.tar.gz
cd LogSimulator_v0.14.0_linux
./logsimulator
```

Installing is optional here too. `sh install.sh` puts the program in `~/.local/bin` and adds a menu entry, without root rights, and asks whether you also want a desktop shortcut. It is for Linux only and refuses to run on Windows, where `Install.cmd` from the Windows zip is the one to use. `sh ~/.local/share/log-simulator/uninstall.sh` removes it and asks before deleting your settings and runs.

### Where your data is kept

Settings, keys and runs are kept in `%LOCALAPPDATA%\LogSimulator` on Windows and `~/.log-simulator` on Linux. A week of logs for the example company is close to 1 GB. Uninstalling offers to delete this folder; deleting only the program does not.

### Using a mock API

Open **API connections**, pick a service, press **Create API key**, and download `sim-ca.pem` so the other program trusts the simulator's HTTPS certificate.

## Building from source

Go 1.24 or newer. No other libraries are needed.

```
go test ./...
go build -trimpath -ldflags "-s -w" -o LogSimulator.exe .
```

## Known limits

- The ways of the attack types write the steps an attack would leave behind; most write the usual few lines, not everything a real attack might. The advice on finding and blocking is general and should be checked against your own systems.

- The attacks added in 0.8.0 were modelled on published recordings: [Splunk attack_data](https://github.com/splunk/attack_data) and [EVTX-to-MITRE-Attack](https://github.com/mdecrevoisier/EVTX-to-MITRE-Attack). The order of the leaked-key story follows [BOTS v3](https://github.com/splunk/botsv3). No recorded line is included. The Google Cloud and Azure Key Vault attacks could not be compared with a recording.

- The company's scope (on-premises, hybrid, cloud) and the split into physical, virtual and cloud servers shape the list of computers (`assets.csv`) and which products are suggested. They do not yet change what the log lines themselves say.
- Several simulations can be on at once, but only one at a time can be fetched through the mock APIs.
- "Run in background" hides the program's window on Windows. Nothing on screen then shows that it is running: start Log Simulator again, or type `logsimulator` in a terminal, to bring it back. There is no tray icon. On Linux the terminal cannot be hidden by the program; it can be closed and the program keeps running.
- The menu in the program window (1 Pause, 2 Quit, 3 Run in background) was tested on Windows 11 with Windows Terminal, and in a Linux terminal. It was not tested with the older Windows console window.
- The new pages were tested in Chrome on Windows. The Linux build was built and passes the program tests but was not run on a Linux desktop again.

- The Linux build was tested on a Debian 12 desktop (Xfce, Firefox) running in a container on a Windows PC: install, starting from the applications menu, the browser opening by itself, a full week of logs, Quit, closing the terminal during a run, and uninstall. It has not been tried on other desktops (GNOME, KDE) or on a computer with Linux installed directly on it. There is no Mac build.
- The mock APIs have been tested with plain web calls, not with each vendor's own client software.
- Use from a second computer on the network has been tested by address and by computer name from the same PC, not yet from a second physical computer. Windows Firewall may ask to allow the program the first time.
- The Wireshark product is the text packet list (CSV). The simulator does not write `.pcap` capture files.
- Not included yet: Carbon Black, Sophos, Trend Micro, Rapid7, Zscaler, Cloudflare, Salesforce, Zoom, SAP.

## License

Log Simulator is **free to use and its source is open to read, but it is not open source**. All rights are reserved.

- **You may:** download it, run it and read the source, free of charge, as a person or an organization, for lab, testing, teaching and training.
- **You may not:** change it, share or re-host copies, sell it, or present its output as real logs.
- **No warranty:** it is provided as is. The owner is not responsible for any problem or damage that comes from using it.
- **Reports are welcome:** if something is wrong, open an issue and include an example. Do not send real logs.

The full terms are in [LICENSE](LICENSE).
