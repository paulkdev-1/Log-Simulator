LOG SIMULATOR v0.14.0 (Windows, 64-bit)
=======================================

Makes realistic FAKE logs from a pretend company, so you can test a log tool
(the AI Smart Logger, Splunk, Elastic...) without any real data.
Every name, address and key it makes is invented.

This is the WINDOWS version. For Linux use the file that ends in
_linux.tar.gz instead.

START
-----
1. Double-click LogSimulator.exe.
   Windows may say "Windows protected your PC" because the program is not
   signed yet: click "More info", then "Run anyway".
2. A small black window opens and your browser opens the control page.
   Keep the black window open while you use the simulator.
   (If the browser does not open, copy the address shown in the black window.
   It ends in #t=... : that part is a one-time key for this session.)
3. The page opens on Home. Press "Carry on with ..." and go through the
   numbered steps at the top: Company, Products, Attacks, How logs arrive.
   Each is already filled in. Change what you like and press the green
   button to approve it. Then press "Start run" on step 5.
   "Advanced", under the steps, shows the detailed settings of a step and,
   on step 5, the exact log lines your tool should find.
4. To stop: press Close on the page, or close the black window. Runs that
   are going are stopped first, so their files and answer keys are complete.
   If a simulation is on, Close asks whether to keep it running.
5. The black window ends with a menu: 1 Pause, 2 Quit, 3 Run in background.
   Type the number and press Enter. "Run in background" hides the window
   and keeps everything running. To bring it back, start Log Simulator
   again, or open a terminal and type  logsimulator  (after installing).

INSTALL (optional)
------------------
  You can skip this and just double-click LogSimulator.exe.
  Unzip the whole zip first; Install.cmd does not work from inside the zip.
  - Install.cmd     copies the program to
                    %LOCALAPPDATA%\Programs\Log Simulator and adds
                    "Log Simulator" to the Start menu. No administrator
                    rights are needed.
  - Uninstall.cmd   (in that folder after installing) removes the program and
                    the Start menu entry, then asks whether to delete your
                    settings, keys and runs as well. A week of logs is close
                    to 1 GB, so say yes if you want the space back.

WHERE THINGS GO
---------------
  %LOCALAPPDATA%\LogSimulator\runs\r-YYYYMMDD-HHMMSS\
      out\               the log files
      injection_log.jsonl  one line per hidden attack record, written the
                           moment it is handed over (follow it live, or
                           download it from the Run page)
      answer_key.jsonl   everything that was hidden, step by step (written at
                           the end, for scoring)
      scenario.json      the blueprint of the run
      assets.csv, identities.csv
  %LOCALAPPDATA%\LogSimulator\samples\   recorded attacks you imported
  %LOCALAPPDATA%\LogSimulator\ca\ca.pem   the certificate your tool must trust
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
  LogSimulator.exe -port 9700 -api-port 9701   use other ports
  LogSimulator.exe -data D:\simdata            keep data somewhere else
  LogSimulator.exe -no-browser                 don't open the browser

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

NEW IN 0.14.0
-------------
  - Simple / Advanced now stands right under the steps, beside what it
    changes, and says what Advanced adds. Steps with nothing more to set
    (How logs arrive, Score) do not show it. What Advanced adds has a
    coloured edge on the page itself.
  - Company, Advanced: time zone, sites, hours, live mode, the seed and the
    people, on the same page.
  - Products, Advanced: how each ticked product writes, on its own card.
  - Attacks, Advanced: exact day and time, number of targets, which forms and
    ways, one more time, quiet days, sealed exam and test set.
  - Review, Advanced: THE EXACT LOG LINES. For every attack and step, the very
    line that was written or sent, the file and line number it stands on, the
    words to search for marked, and a search to copy. Harmless look-alikes
    have their own list. For a sealed exam the answers stay covered until you
    ask for them.
  - Deleting a simulation asks what to do with its log files: download them
    all as a zip first, keep them in their folder, or delete them too.
  - injection_log.jsonl now names the file and line of every hidden record.

NEW IN 0.13.1
-------------
  Corrections, found by feeding the logs to a real log tool:
  - Ordinary Windows days now use about 50 different programs instead of 9,
    and servers run other ones than workstations. With so few, every other
    program looked rare to a tool that learns.
  - A database or website that starts a program on Linux now shows in the
    audit log under the service's own account.
  - "SSH from one Linux computer to the next" now really goes from one to the
    next, with the same stolen key.
  - New files in the Linux audit log say CREATE, not NORMAL.
  - One person keeps the same Linux user number, and a Windows program keeps
    the same hash in Sysmon.
  The same setup therefore gives other log lines than 0.13.0. Which ways are
  sealed for an exam does not change.

NEW IN 0.13.0
-------------
  FOR A TOOL OR AN AI THAT LEARNS: a new box on step 3 with three choices.
  They work with any log tool (Splunk and others). Everything else is as it
  was; leave them alone if you do not need them.
  - Quiet days first: none, 7 or 14 days with nothing hidden, so that your
    tool can learn what is normal. The period is made longer for it.
  - Which ways of attacking. Practice keeps a quarter of the new ways of
    each attack type out (110 of 517). Sealed exam uses only those. This way
    a test shows how your AI does on attacks it has never seen. Which ways
    are sealed is decided by a key made on your computer, and nobody is told.
    Practice is the normal choice from now on.
    Single attacks, stories and recorded attacks are never sealed.
  - Scored test set: writes a folder "test_set" in the run's folder,
    beside the normal logs: one file per source and day, the list of
    computers and people, and an answer key with the file and line of every
    hidden record. Any tool can be checked against it. The AI Smart Logger's
    own scorer (scripts/score_demo.py) reads it as it is.
    README.txt in that folder says how to start the scorer.
  Do not train on a sealed exam. Once your AI has seen it, it is an ordinary
  test. A run's folder (scenario.json, evidence log) shows what was used.

NEW IN 0.12.0
-------------
  ATTACK TYPES. Step 3 has a new first tab. An attack type is one goal, such
  as "Stealing passwords", with many ways of reaching it: 28 types with 517
  ways. Every time a type happens, one way is picked, and none comes back
  before the others have had their turn.
  - "Show the ways" lists them. Untick a way to keep it out.
  - Only ways that the products you ticked can show are picked.
  - The tab "Single attacks" (General before) and the tabs Cloud and Stories
    are still there, for when you want exactly that one.
  - Every one of the 76 products can now show an attack; 33 could not.
  - The ways cover 142 of the 152 current attack techniques in Splunk's
    attack_data catalogue. The others are retired or leave nothing in a
    company's own logs.

  EVIDENCE LOG. The answers to a run: for every attack, when it happened, how
  it was done, how your tool should have found it (with a search), and how it
  could have been blocked. Harmless look-alikes are listed too. Find it on the
  Home page under Simulations when a run has ended, and on steps 5 and 6.
  - Read or print it as a page.
  - Save it as a table for Excel (evidence_log.csv).
  - Save the answers for a tool or an AI (evidence_answers.jsonl), one line
    per attack, to teach it or to check what it found.
  All three are also in the folder of the run. Keep them away from whoever is
  being tested until they are done.

  NOTE: the searches are written in Splunk's style and use words that stand in
  the log lines. The advice on blocking is general; check it against your own
  systems first.

NEW IN 0.11.0
-------------
  Every attack can now be random, not only the stories. On step 3, choose
  for all attacks at once, or for one attack:
  - Once, at a random time: as before. All its forms are written that once.
  - Random: the attack comes back during the whole run, at any time and
    against different people and computers. Each time it takes one of its
    forms: plain, disguised, or only a harmless look-alike. The page does
    not know when; the answer key tells you after the run.
    In a week each attack comes back about 3 to 10 times, mostly 5 to 7.
    The same setup gives the same sequence again; "Pick other times" gives
    a new one.
  - Log4Shell: its scan findings now carry the form of the attack that
    follows them, and no longer appear with the harmless look-alike alone.

NEW IN 0.10.0
-------------
  Attack stories can now play out in three ways, chosen per story or for
  all of them at once:
  - Short: the whole story within two hours, as before.
  - Long: the same steps spread over about five days. This is how careful
    intruders work, and a rule that only looks at one hour will miss it.
    It needs a period of a week; the page says so when yours is shorter.
    Short and Long can both be on.
  - Random: the story comes back during the whole run, at any time,
    sometimes short and sometimes long, against different people. The page
    does not know when. The answer key tells you after the run.
    In a week each story comes back about 4 to 12 times, mostly 5 to 8.
    The same setup gives the same sequence again; "Pick other times" gives
    a new one.

NEW IN 0.9.0
------------
  Attack stories: a third tab on step 3. A story follows one intruder
  through several products. No single line gives it away; your tool has to
  join the steps together.
  - The leaked cloud key: GitHub, CloudTrail, VPC flow logs, GuardDuty.
    The order follows the BOTS v3 recording: the key is tried, making
    users is refused, server starts are hammered until limits are hit.
  - From one email to ransomware: Proofpoint, Windows Security, PAN-OS,
    Defender.
  - The taken-over mailbox: Proofpoint, Entra ID
    sign-in, Microsoft 365.
  - The leaving employee (no outsider, no malware): VPN, Microsoft 365,
    GitHub, web proxy, PAN-OS, Windows Security.
  - From the website to every virtual machine: web server, auditd, Linux
    sign-in, vCenter, ESXi.
  Each story shows its steps with the time and the product, and has a
  "near-miss" your tool should stay quiet on. The checklist has a line for
  every step, and says which steps should raise an alert.
  - Stories last from 40 minutes to 2 hours. The page warns when your
    period is shorter, and starts them early enough to finish.
  - CloudTrail can now record refused calls (errorCode, errorMessage).
  72 attacks in all, 5 of them stories.

NEW IN 0.8.0
------------
  27 new attacks, 67 in all. Their steps and record layouts were modelled
  on published recordings of real attacks (Splunk attack_data and
  EVTX-to-MITRE-Attack). No recorded line is copied: every name, address
  and value is still invented.
  - Windows and Active Directory: BitLocker COM hijack; BitLocker turned
    against its owner; Group Policy switched off; Group Policy given a new
    extension; passwords taken from memory (LSASS); the domain's password
    database copied; DCSync; AS-REP roasting; Remote Desktop from computer
    to computer; commands run through WMI; Defender switched off; Windows
    told to stop recording; a program set to start at every sign-in.
  - Linux and VMware: files searched for passwords; an account gives itself
    root; a hidden cron job; the firewall switched off; an ESXi host opened
    up and every virtual machine killed.
  - Sign-in, email and code: Okta approval flooding; an Okta administrator
    account misused; mail forwarded outside; every mailbox searched and
    exported; an app given access to everybody's mail; GitHub repositories
    deleted.
  - In a cloud: AWS disk copy shared outside; AWS stored passwords read in
    bulk; Entra ID approval flooding.
  Every new attack has a "near-miss" your tool should stay quiet on.
  - The General tab on step 3 is sorted under four headings.
  - Four attacks (passwords from memory, Run key, WMI, scheduled task) show
    up in record kinds that are off in a product's normal setup. The page
    now says so, with a button that switches them on.
  - The attacks write 23 more kinds of record that appear only when such an
    attack is on (for example 5136, 4662, 4657 and 1102 in the Windows
    Security log).

NEW IN 0.7.2
------------
  - Step 3 (Attacks) has two tabs. "General" holds the attacks on
    computers, servers, sign-ins, websites and the network. "Cloud" holds
    the attacks that happen inside a cloud, and shows only the ones for
    the cloud this company uses (AWS, Azure, Google Cloud; more than one
    if the company has more than one). A company without a cloud is told
    so, with a button to step 1. A cloud attack that is switched on for a
    cloud the company does not have is listed apart.
  - 13 new cloud attacks, 40 attacks in all (17 of them in a cloud):
      AWS: CloudTrail logging switched off; a user gives itself
        administrator rights; stolen key starts crypto-mining servers;
        firewall (security group) opened to the internet; a bucket's
        files copied out.
      Azure: Key Vault secrets read in bulk; firewall (NSG) rule opens
        Remote Desktop to the internet; a secret added to an app, then
        wide permissions; command run on a virtual machine through Azure;
        logging switched off, then virtual machines deleted.
      Google Cloud: firewall rule opens SSH to the internet; an outside
        account made Owner; the export of logs deleted; stolen login
        starts crypto-mining servers.
    Most have an "evasive" form your tool should still catch and a
    "near-miss" your tool should stay quiet on. All are in the checklist.
  - These attacks write nine kinds of record that did not exist before
    (for example StopLogging and RunInstances in CloudTrail). They appear
    only when such an attack is on, never in the normal activity.
  NOT DONE: the general attacks were not reworked in this version.

NEW IN 0.7.1
------------
  - The program window now ends with a small menu. Type a number and
    press Enter:
      1  Pause (or Resume)    the simulations stop making logs until you
                              resume
      2  Quit                 turns everything off and closes Log Simulator
      3  Run in background    hides the window; everything keeps running
    To bring the window back: start Log Simulator again (Start menu or
    desktop shortcut), or open a terminal and type  logsimulator
  - The same two things are on the page, under More: "Run in background"
    and "Show the program window". Close > "Keep them running in the
    background" now hides the window as well.
  - Windows: the installer makes "logsimulator" a command in terminals (it
    adds the program folder to your own search path; the uninstaller takes
    it out again). Open a NEW terminal after installing.
  - Linux: a terminal window belongs to the desktop, so the program cannot
    hide it. Choosing 3 means the terminal can be closed and the program
    keeps running. Typing logsimulator again then gives the same menu.
  - Log Simulator has a logo and an icon: on the program file, on the Start
    menu and desktop shortcuts, in the Linux menu entry, and on the page.
  NOTE: when the window is hidden, nothing on screen shows that Log
  Simulator is running. Start it again to see it; there is no tray icon.

NEW IN 0.7.0
------------
  The pages were redesigned. Everything the program could do before is
  still there.
  - Home page, and numbered steps across the top: Company, Products,
    Attacks, How logs arrive, Review and run, Score. Each step is already
    filled in. You look at it, change what you like and approve it. Start
    run becomes available when all four are approved, and a step you change
    afterwards has to be approved again.
  - Simple / Advanced switch at the top. Simple shows what most people need.
    Advanced adds every detailed page under the step it belongs to: all
    company fields, source settings, event types, faults, the attack library
    with exact times, recorded attacks, targets, API connections, run
    details, packs.
  - Starts dark. Light / Dark is a button at the top.
  - Company: where it runs (on-premises, hybrid or cloud only), which cloud
    (AWS, Azure, Google Cloud), and servers split into physical, virtual
    and cloud, for Windows and Linux. "Invent another company" picks these
    at random too. assets.csv has a new last column, platform.
  - Products are grouped by what their logs are for, each kind explained
    with the question it lets you answer. Every product has a one-line
    description and a "Full information" pop-up. The products that fit the
    company are ticked for you, with the reason. "Pick for me" ticks what
    fits, one of each kind at random, or everything that fits.
  - A product that does not fit the company (for example AWS CloudTrail for
    a company that is not on AWS) is marked as a conflict, with a button
    that changes step 1 to fit and a button that unticks it.
  - Attacks are switched on and happen at a random time inside the period.
    "Pick other times" draws again; "Pick for me" chooses three at random,
    or all that fit. An attack whose products are not ticked is marked,
    with a button that adds the product.
  - How logs arrive is one question: files, sent to your tool, or fetched
    by your tool. Missing API keys can be made there in one go.
  - "What your tool should find": a checklist on the review step, built
    from the attacks you chose, to tick off and to print or download.
  - Simulations: up to 10 saved pretend companies, each with its own
    products, attacks and delivery. Each can be switched on or off, and
    several can be on at once. Only one at a time can be fetched through
    the mock APIs, because one address can stand for only one company.
  - Close asks, when a simulation is on: keep them running in the
    background, or turn everything off. With no answer in 30 seconds
    everything is turned off. "In the background" means the page closes
    and the Log Simulator window stays open; there is no tray icon yet.
    Starting Log Simulator again reopens the page.
  NOT DONE YET: the scope of the company shapes the list of computers and
  which products are suggested. It does not yet change what the log lines
  themselves say (a cloud server's logs look like any Linux server's).

NEW IN 0.6.10
-------------
  Company page, the box at the top (it was called "Quick start"):
  - Picking a ready-made company now fills in the fields at once. Before,
    nothing happened until "Use preset" was pressed, and the list then
    jumped back to "Choose a preset".
  - The list shows which ready-made company is in use, and a line below
    says whether the company is ready-made, invented or your own.
  - Before a company you invented or changed by hand is replaced, the
    program asks first.
  - Clearer names: "Start from a ready-made company" and "Invent a new
    company".

NEW IN 0.6.9
------------
  - The installer asks whether to put a shortcut on the desktop as well
    (Enter means yes). Uninstall removes that shortcut too.
  - Installing no longer refuses because a copy of the program is running
    from another folder; only the installed copy has to be closed first.
  - The program itself is unchanged.

NEW IN 0.6.8
------------
  - Install.cmd and Uninstall.cmd always keep their window open until you
    press Enter, and say what they did and where the program went. Opening
    Install.cmd from inside the zip now explains that the zip must be
    unzipped first, instead of the window flashing and closing.
  - The Linux install.sh and uninstall.sh also wait for Enter, and refuse to
    run on a computer that is not Linux (on a Windows PC with Git installed
    a double-click used to copy the Linux program into the user folder,
    where it cannot run).
  - The program itself is unchanged.

NEW IN 0.6.7
------------
  Found by testing on a Linux desktop:
  - Linux: closing the terminal window now stops a run cleanly, so its files
    and answer key are complete (before, the program was cut off at once).
  - The top bar now fits in Firefox on a 1366-wide screen; the Quit button
    was pushed off the edge.
  - install.sh: tidier menu entry and a clearer note about typing the
    program's name.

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
