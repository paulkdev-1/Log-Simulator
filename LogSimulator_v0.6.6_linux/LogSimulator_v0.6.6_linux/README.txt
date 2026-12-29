LOG SIMULATOR v0.6.6 (Linux, 64-bit Intel/AMD)
==============================================

Makes realistic FAKE logs from a pretend company, so you can test a log tool
(the AI Smart Logger, Splunk, Elastic...) without any real data.
Every name, address and key it makes is invented.

START
-----
1. Unpack the archive:   tar -xzf LogSimulator_v0.6.6_linux.tar.gz
2. Either run it where it is:   ./logsimulator
   or install it for your user:   sh install.sh
   (it goes to ~/.local/bin and gets an entry in the applications menu;
   no root rights are needed, and it should not be run as root).
3. A terminal shows the program's messages and your browser opens the control
   page. Keep the terminal open while you use the simulator.
   (If the browser does not open, copy the address shown in the terminal.
   It ends in #t=... : that part is a one-time key for this session.)
4. Press "Start run" at the top to make a week of logs for the demo company,
   or change things page by page first. Each page explains itself at the top.
5. To stop: press Quit on the page, or press Ctrl+C in the terminal. A run
   that is going is stopped first, so its files and answer key are complete.

UNINSTALL
---------
  sh ~/.local/share/log-simulator/uninstall.sh
  It removes the program and the menu entry, then asks whether to delete your
  settings, keys and runs as well (--keep-data or --delete-data answer for
  you). A week of logs is close to 1 GB.

TESTED ON
---------
  This Linux build was tested on Ubuntu running inside Windows (WSL): install,
  a full week of logs, the mock API, stopping and uninstall. It has not been
  tried on a Linux desktop, so the menu entry and the browser opening by
  itself are untested there.

WHERE THINGS GO
---------------
  ~/.log-simulator/runs/r-YYYYMMDD-HHMMSS/
      out/               the log files
      injection_log.jsonl  one line per hidden attack record, written the
                           moment it is handed over (follow it live, or
                           download it from the Run page)
      answer_key.jsonl   everything that was hidden, step by step (written at
                           the end, for scoring)
      scenario.json      the blueprint of the run
      assets.csv, identities.csv
  ~/.log-simulator/samples/   recorded attacks you imported
  ~/.log-simulator/ca/ca.pem   the certificate your tool must trust
                                           to use the mock APIs (also on the
                                           API connections page)

Note: a realistic week for the 48-person demo company is about 2 million
records (about 1.2 GB) now that the web logs are included. Shorten the dates or pick "Small" for quick tests.

PORTS (this computer only, unless you change it on Settings)
-----
  http://127.0.0.1:9600   the control page
  https://127.0.0.1:9601  the mock APIs (Okta, GitHub, Microsoft 365, Splunk
                          search, Splunk HEC receive, Elastic _bulk receive)

OPTIONS (from a command prompt)
-------
  logsimulator -port 9700 -api-port 9701   use other ports
  logsimulator -data /srv/simdata         keep data somewhere else
  logsimulator -no-browser                 don't open the browser

IN THIS VERSION
---------------
  The first 15 products: Windows Security, Sysmon, Linux auth, Palo Alto traffic,
  Zeek conn + dns, AWS CloudTrail, Okta, Microsoft 365 audit, GitHub audit,
  nginx/Apache access log, IIS W3C log, AWS WAF log (new in 0.2),
  CrowdStrike FDR (grade C), Claude audit (grade C).
  9 attack playbooks with exact / evasive / near-miss forms.
  Delivery: files (vendor export formats), push (Splunk HEC, syslog TLS/TCP,
  webhook, Elastic _bulk), and mock APIs your tool polls.
  Faults, pause/stop, scoring from an alerts CSV, save/load settings.

RECORDED ATTACKS (new in 0.3)
-----------------------------
  Have log files that show a real attack (your own, or from public datasets
  such as OTRF Security-Datasets)? Import them on the "Recorded attacks" page
  and say what they show. When planted in a scenario, every record is moved
  to the date you pick, the original machines, people, domains, SIDs, cloud
  account numbers and addresses are swapped for the pretend company's, and
  the records are delivered with the normal traffic. They appear in the
  injection log and answer key, and the Score page grades them.
  Reads: Windows events saved as XML (Event Viewer: Save All Events As, XML),
  Windows events as JSON (Security-Datasets, Winlogbeat, NXLog), CloudTrail,
  Okta, Microsoft 365, GitHub, AWS WAF JSON, Zeek conn/dns, IIS, access logs,
  auth.log, PAN-OS, and .zip / .gz files of these.
  Binary .evtx files must be saved as XML in Event Viewer first.

NEW IN 0.6.6
------------
  - Install and uninstall scripts. Installing is optional: the program still
    runs from wherever you unzip it. Uninstall asks before it deletes your
    settings and runs.
  - A Linux build (64-bit Intel/AMD) with install.sh and uninstall.sh.
  - The program itself is unchanged, apart from one line of start-up text.

NEW IN 0.6.5
------------
  The license now names its owner. The program itself is unchanged.

NEW IN 0.6.4
------------
  The license now comes with the program (LICENSE.txt): free to use and
  the source is open to read, but it may not be changed or passed on,
  and it comes with no warranty. The program itself is unchanged.

NEW IN 0.6.3
------------
  Wording only: the help text on the API connections page now names
  CrowdStrike, Qualys and Cisco Duo with the other vendor APIs.

NEW IN 0.6.2
------------
  Three more vendor-shaped APIs (17 APIs in all):
  - CrowdStrike Falcon: OAuth2 token, then the Event Streams feed (find the
    feed, read it with its session token, carry on from the last offset).
  - Qualys VMDR: host list detection, in XML, with Basic sign-in, the
    X-Requested-With header and "next batch" addresses.
  - Duo Admin API: authentication logs v2, with Duo's signed requests
    (integration key, secret key, Date header).
  The clients of these three take a host name and add the path themselves,
  so each is served both under its prefix (/crowdstrike, /qualys, /duo) and
  at the vendor's own path with no prefix.
  The Duo secret key is kept readable on this computer (api_signing_keys.json
  in the data folder), because it is needed to check each call's signature.

  "What it can simulate" page (under Library): every product, every kind of
  record it writes and every attack, grouped by type, with a search box.
  Search by everyday words too: firewall, antivirus, sign-in, vm, plc.

  Two more products (76 in all):
  - Windows Firewall log (pfirewall.log): the host-based firewall, with its
    #Fields header.
  - Wireshark packet list export (CSV). This is the text export. The
    simulator does not write capture files (.pcap) that Wireshark opens.
  Both are grade C.

NEW IN 0.6.1
------------
  Two computers on the same network. The simulator can run on one computer
  and the tool that collects the logs on another:
  1. On the simulator's computer: Settings > "Listen on" > all network cards,
     then restart the program.
  2. If Windows Firewall asks when it starts, allow it on Private networks.
  3. The black window and the "API connections" page now list the addresses
     to use from the other computer (for example https://192.168.0.75:9601).
  4. Copy sim-ca.pem to the other computer so it trusts the certificate. The
     certificate now carries this computer's network addresses and its name
     by itself; nothing has to be typed in.
  Everything on one computer still works as before (https://127.0.0.1:9601).
  Callers from outside private local networks are still always refused.

NEW IN 0.6.0
------------
  LOCAL NETWORKS ONLY. The mock APIs answer only this computer and private
  local networks (10.x, 172.16-31.x, 192.168.x). A caller from anywhere else
  is refused. Logs are pushed only to addresses on this computer or a private
  network, even if another address is put on the safe list. Nothing this
  program makes can leave the local network.

  A mock API for every product. A tool (Splunk, a reporting or storytelling
  tool, your own product) can now fetch any product's logs as it would from
  the real service. Set a source's delivery to "Mock API", then see the
  "API connections" page for the address, the key and a ready command.
  - The vendor's own API shape: Tenable (export, status, chunks), SentinelOne
    (threats, activities), Defender for Endpoint (alerts), Microsoft Graph
    (sign-ins, directory audits), Proofpoint TAP (SIEM API), Slack (audit
    logs), Google Workspace (Reports API). Okta, GitHub, Microsoft 365 and
    Splunk search were there before.
  - Every other product: one general API, /logs/v1/sources/<name>/records.
    This one is the simulator's own, not a vendor's.
  Several APIs run at once; each has its own address, key, schedule and limit.

  Schedules. Each API can be open only on chosen days and hours (for example
  Tenable on Tuesday 13:00 to 15:00, another on Wednesday), read from this
  computer's own clock. A call outside those times gets
      403 {"error":"not_scheduled","message":"Not scheduled: Tenable hands
           out its logs Tuesday, 13:00 to 15:00. Next: Tuesday 29 December
           at 13:00.","next_available":"..."}
  and a Retry-After header. There is a note field per API to write down how
  the other product is set up; it is shown on the API's card.

  Limits and picking up where it left off. Each API can be given the most
  records it hands out in one call (for example 10,000). When there are more,
  the answer carries a marker (cursor, next link or page token); send it back
  to carry on exactly where the last call stopped. The general API also takes
  new=1: it then remembers by itself what it has already handed out and gives
  only what is new.

  Grades explained on the page. Wherever a product is picked there is now a
  box that says what its grade (A best, C lowest) means and how its layout
  was checked. The product library page has the full legend.

  Windows note: the built-in curl needs --ssl-no-revoke with the simulator's
  private certificate.

NEW IN 0.5.0
------------
  Checked against real sample logs. 45 of the products added in 0.4 were
  compared, field by field, with real sample logs of the same products (the
  test samples in the Elastic integrations repository) and corrected where
  they differed. Those are now grade B. Only the layout was taken from the
  samples (field names, nesting, value formats); no sample data was copied,
  every value is still invented.
  Corrected most: SentinelOne, CrowdStrike detections, Defender for Endpoint,
  Tenable, Qualys, Entra sign-in and audit, GuardDuty, Google Cloud flow logs,
  Duo, Proofpoint, Mimecast, Jamf, Intune, vCenter, Exchange message tracking,
  FortiGate (quoting), Check Point (header), Meraki.

  Still grade C (no real sample was available, or not yet compared):
    NetFlow / IPFIX Flow records, Microsoft Azure Key Vault diagnostic
    log, VMware ESXi host logs, Microsoft Hyper-V, Docker Engine events,
    Microsoft Windows System log, Microsoft Windows Application log,
    Microsoft PowerShell operational log, Microsoft Defender Antivirus
    operational log, Microsoft Windows DNS Server debug log, Linux syslog
    / journal, Oracle Database unified audit trail, Apple macOS unified
    log, Industrial and IoT devices Device syslog

  5 plant-floor network products, 74 in all: Zeek logs for Modbus, DNP3,
  Siemens S7, EtherNet/IP (CIP) and BACnet, with the columns of the Zeek
  ICSNPP parsers (the logs Malcolm reads). The "PLC stopped and reprogrammed"
  attack now also shows in the S7 and Modbus logs when a scenario has them.

NEW IN 0.4.0
------------
  ALL OF THIS IS SIMULATED. Every log this program makes is invented, for
  laboratory, testing and training use only. That is now said in four places:
  - a banner on every page of the program;
  - a file SIMULATED_DATA_README.txt in every run folder (and so in every
    downloaded bundle), next to the answer key;
  - a header X-Simulated-Data on every answer of the mock APIs;
  - a "simulated" field next to every record pushed to Splunk HEC, a webhook,
    Elastic or syslog (beside the record, never inside it).
  The log lines themselves are NOT stamped, so they still look exactly like
  the product's own logs and a tool's parsers are tested for real. Names end
  in .example and addresses are from the documentation ranges, as before.

  54 more products (69 in all). In 0.4.0 all of them were grade C; see
  "New in 0.5.0" above for the ones checked since.
  Endpoint security:
    SentinelOne Singularity, CrowdStrike Falcon detections, Microsoft
    Defender for Endpoint alerts, Microsoft Defender Antivirus operational
    log
  Vulnerability:
    Tenable Vulnerability Management, Qualys VMDR host detections
  Network security:
    Suricata IDS
  Network:
    Fortinet FortiGate traffic and UTM, Cisco ASA / Secure Firewall syslog,
    Check Point Security Gateway log, Netgate pfSense firewall, Palo Alto
    Networks PAN-OS threat and URL log, Squid Web proxy access log, NetFlow
    / IPFIX Flow records, Cisco IOS switch and router syslog, Cisco Meraki
    Wireless and security events
  Cloud:
    Google Cloud Cloud Audit Logs, Google Cloud VPC flow logs, Microsoft
    Azure Activity log, Microsoft Azure Key Vault diagnostic log, AWS VPC
    flow logs, AWS GuardDuty findings, AWS S3 server access log
  Identity:
    Microsoft Entra ID Sign-in logs, Microsoft Entra ID Audit logs, Cisco
    Duo Authentication log, Ping Identity PingOne audit activities
  Web:
    AWS Application Load Balancer access log, Apache Tomcat
  Virtualization:
    VMware vCenter Server events, VMware ESXi host logs, Microsoft Hyper-V
  Containers:
    Kubernetes API server audit log, Docker Engine events
  Endpoint:
    Microsoft Windows System log, Microsoft Windows Application log,
    Microsoft PowerShell operational log, Apple macOS unified log
  Server:
    Microsoft Windows DNS Server debug log, Microsoft Windows DHCP Server
    audit log, Linux auditd, Linux syslog / journal
  SaaS:
    Google Workspace Reports API activities, Slack Audit Logs API
  Mail:
    Microsoft Exchange message tracking log, Proofpoint Targeted Attack
    Protection, Mimecast Email security logs
  Database:
    Microsoft SQL Server error log and audit, PostgreSQL Server log, MySQL
    Enterprise Audit log, Oracle Database unified audit trail
  Device management:
    Jamf Jamf Pro events, Microsoft Intune audit and device compliance
  OT / IoT:
    Industrial and IoT devices Device syslog

  Vulnerability findings: the Tenable and Qualys products report real,
  well-known CVE numbers (Log4Shell, EternalBlue, BlueKeep, Zerologon and
  others) against the pretend machines. A machine keeps the same findings
  from scan to scan, so a report can follow one from "found" to "fixed".
  No machine is really vulnerable.

  17 more attacks (26 in all), most with exact / evasive / near-miss forms:
  - SQL injection against the customer portal
  - Path traversal on the download page
  - Vulnerability scanner sweeps the website
  - Known vulnerability found, then exploited (Log4Shell)
  - Web shell uploaded to the IIS site
  - Malware on a workstation, found by endpoint protection
  - Ransomware preparation: backups and recovery destroyed
  - Windows event logs cleared
  - Sign-in from another country minutes after one from the office
  - Azure: Owner role given to an account
  - Google Cloud: service account key made, then a bucket opened to everyone
  - Kubernetes: privileged pod, shell inside it, secrets read
  - Port scan from the internet
  - SQL Server: sa password guessed, then commands run
  - Phishing email delivered and clicked
  - vCenter: virtual machines shut down and deleted
  - Plant floor: PLC stopped and reprogrammed at night
  An attack adds records to every product it touches that the scenario has.
  For example "Known vulnerability found, then exploited" puts the scanner
  finding, the web request, the web firewall verdict, the IDS alert and the
  Linux audit lines in their own logs, minutes apart, so a tool or an AI
  agent can be asked to tell the whole story and be scored on it.

FIXED IN 0.3.3
--------------
  - On Windows the company's time zone was not known, so every run used UTC
    (working hours, file dates and attack times were hours off). The time
    zones are now built into the program.

FIXED IN 0.3.2
--------------
  - Syslog files without a year (auth.log) that run from December into
    January are imported, and replayed, in the right order.
  - The checks warn before a run when a mock API source would make more
    than the 2 million records a mock API keeps.
  - Settings are read safely while they are being saved.

FIXED IN 0.3.1
--------------
  Wrong results
  - Two machines no longer get the same address.
  - A "cut short" record no longer breaks a whole mock API page or a whole
    JSON file: it is given as one text item, the rest stays readable.
  - "Live, real speed" starts at the present moment, not at the top of the
    hour.
  - "Goes quiet" is 13:00 to 16:00 in the company's own time on day 4.
  - Scoring: an alert must name a record, machine, account or address of the
    step. A group or domain name alone, or a name such as SYSTEM, no longer
    counts. Scoring a run that has no answer key gives a message, not an
    empty report.
  - The record estimate is right for fixed records/second and GB/day.
  Crashes and lost data
  - The Splunk HEC and Elastic receivers are safe with many senders at once.
  - Importing a recording with an empty {} entry, or whose first record has
    no time, works.
  - Closing the window, Ctrl+C and Quit finish the run's files first.
  Safety
  - Run and recording names in requests can no longer reach other folders.
  - Source names are letters, digits, - and _ only.
  - Push targets do not follow redirects: enter the final address.
  - A settings file that cannot be read is kept as "...damaged-<date>" and a
    note is shown, instead of being replaced without a word.
  Smaller
  - Renaming a source keeps its faults.
  - Microsoft 365 mock: an hour's blob is listed once the hour is over and
    does not change afterwards; late records are in a later blob.
  - GitHub mock: pages no longer repeat records while a run is going.
  - A target whose address changes loses its old "tested" mark.
  - UTF-16 files: correct XML header, no broken characters.
  - assets.csv and identities.csv are proper CSV (commas in names).
  - The Targets page no longer looks up every name on each refresh.

KNOWN LIMITS
------------
  - A mock API source keeps at most 2 million records. The checks warn
    beforehand and the run log says when it is reached.
  - Since 0.3.1 the same blueprint and seed give other machine addresses
    than 0.3.0 did.

NOT YET: the learning brain, reading binary .evtx files directly, writing
.pcap capture files, and the vendor-shaped APIs of AWS and Claude (their
logs can be fetched through the general API).
