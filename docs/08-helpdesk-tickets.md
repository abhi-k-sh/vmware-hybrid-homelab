# 8. Helpdesk tickets

I created each fault on purpose, then solved it: **ask, check, fix, test, record**.

## Ticket 1. "I can't sign in"
- **Cause:** The account was disabled in Active Directory.
- **Fix:** Enabled the account.

![Ticket screenshot 56](../screenshots/56-ticket1-error.png)
![Ticket screenshot 57](../screenshots/57-ticket1-fixed.png)

## Ticket 2. "I forgot my password"
- **Cause:** User forgot the password.
- **Fix:** Reset it, with change at next sign-in.
- **Tested:** User signed in successfully.

![Ticket screenshot 58](../screenshots/58-ticket2-reset.png)

## Ticket 3. "My H: drive does not open"
- **Cause:** User had been removed from Lab-Helpdesk.
- **Fix:** Added the user back; signed out and in.
- **Tested:** H: opens.

![Ticket screenshot 59](../screenshots/59-ticket3-missing.png)
![Ticket screenshot 60](../screenshots/60-ticket3-fixed.png)

## Ticket 4. "My computer can't find the server"
- **Cause:** Wrong DNS server address (192.168.50.99). Ping by number worked, ping by name failed.
- **Fix:** Set DNS back to 192.168.50.10.
- **Tested:** ping dc01.homelab.internal works.

![Ticket screenshot 61](../screenshots/61-ticket4-error.png)
![Ticket screenshot 62](../screenshots/62-ticket4-fixed.png)

## Ticket 5. "I can't run admin commands" (Linux)
- **Cause:** User was not in the sudo group.
- **Fix:** sudo usermod -aG sudo helpdesk1
- **Tested:** sudo whoami returned root.

![Ticket screenshot 63](../screenshots/63-ticket5-error.png)
![Ticket screenshot 64](../screenshots/64-ticket5-fixed.png)
