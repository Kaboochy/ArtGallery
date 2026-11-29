# Art Gallery – Selenium Test Cases

This is the long, detailed version of the tests. The short demo suite is [../artGallery.side](../artGallery.side) ([../testCases.md](../testCases.md)).

The Selenium IDE project **artGalleryFull.side** has **22 tests** in one suite, **Art Gallery**.
Each test covers one whole function of the site from start to finish, so together they test every
page and process: logging in, registering, the profile, roles, browsing, sorting, viewing, searching,
adding, editing and deleting paintings and artists, the admin page, galleries and genres, and phones.

## How the tests are built

- A test is split into **parts**. Each part checks one thing and has its own expected result.
  In the IDE, the first step of every part has the comment **Part N: …**, so you can see where each part starts.
- If a step in a part fails, the IDE marks it red and the test stops there. The log shows which part it was in.
- **Client** parts click the real button so formCheck.js puts its red note under the box (task 7a).
  **Server** parts send the form straight to the PHP page so formCheck.js can't stop it (task 7b).
- Boxes are filled with `click` + `executeScript`, because `type` is broken in the Firefox extension (same as Task 4D).
- Tests that add data only use throwaway records named **Selenium Test …** (paintings),
  **seleniumtest…** (accounts) and **Zz Seleniumtest…** (artists). Each test deletes what it made, and
  **TC-22 Clean Up Test Data** removes anything left over.
- `<stamp>` in the steps is a number made at the start of a part (the last 8 digits of the time),
  so the names are different every run.

## How to run them

1. Start **Apache** and **MySQL** in XAMPP, and open **setupUsers.php** once (it makes user1–user4 as admins and client1 as a user).
2. Open **Firefox**, click the **Selenium IDE** icon, click **Open an existing project** and pick `testing/fullTests/artGalleryFull.side`.
3. Switch the top-left dropdown to **Test suites**, click **Art Gallery** and click **Run all tests in suite**.
   One test can also be run on its own from the **Tests** list.
4. Take screenshots of the ticks and the log for the report, like in Task 4D.

## Summary

**Status** is from the last full run in Firefox (all 22 passed).

| ID | Test | Parts | Runs as | Status |
|---|---|---|---|---|
| TC-01 | Log In and Log Out | 8 | user1 (admin), client1 (user), and a visitor | ✅ |
| TC-02 | Register an Account | 15 | a visitor, then client1 | ✅ |
| TC-03 | My Profile | 7 | a new **seleniumtest…** account made at the start of each part | ✅ |
| TC-04 | Tabs, Page Titles and Access by Role | 11 | a visitor, client1 and user1 | ✅ |
| TC-05 | Browse the Artworks Pages | 5 | a visitor | ✅ |
| TC-06 | Sort the Artworks | 11 | a visitor | ✅ |
| TC-07 | View a Painting | 4 | a visitor | ✅ |
| TC-08 | Search | 12 | a visitor | ✅ |
| TC-09 | Add Artwork – Checks in the Browser | 9 | user1 (admin) | ✅ |
| TC-10 | Add Artwork – Checks on the Server | 11 | user1 (admin) | ✅ |
| TC-11 | Add Artwork – Save New Paintings | 5 | user1 (admin) | ✅ |
| TC-12 | Edit Artwork | 9 | user1 (admin) | ✅ |
| TC-13 | Delete Artwork | 5 | user1 (admin), and client1 in Part 5 | ✅ |
| TC-14 | Add Artist | 8 | user1 (admin) | ✅ |
| TC-15 | Edit Artist | 7 | user1 (admin) | ✅ |
| TC-16 | Find Artists | 5 | a visitor | ✅ |
| TC-17 | Delete Artist | 4 | user1 (admin), and client1 in Part 4 | ✅ |
| TC-18 | Admin Summary Report and WikiArt Import | 4 | user1 (admin) | ✅ |
| TC-19 | Manage Users | 8 | user1 (admin) and new **seleniumtest…** accounts | ✅ |
| TC-20 | Galleries and Genres | 7 | a visitor | ✅ |
| TC-21 | Phone and Tablet | 6 | a visitor | ✅ |
| TC-22 | Clean Up Test Data | 1 | user1 (admin) | ✅ |

---

## TC-01 Log In and Log Out

Logging in and out, and what the site does with a bad or missing login.

- **Runs as:** user1 (admin), client1 (user), and a visitor
- **Test data:** nothing

**Part 1 – Admin logs in**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Check: The address has admin.php in it → `onPage` should be “true”

   **Expected:** Goes to admin.php, tab bar "Logged in as user1 (admin)"

**Part 2 – Registered user logs in**

1. Open `logout.php` – start logged out
2. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
3. Check the tab bar does not show “Logged in as client1 (admin)” – No (admin) after the name
4. Check: The address has artMain.php in it → `onPage` should be “true”

   **Expected:** Goes to artMain.php, no "(admin)"

**Part 3 – Wrong password**

1. Open `logout.php` – start logged out
2. Open `artLogin.php`
3. Type “user1” in the **User ID** box
4. Type “wrongpass” in the **Password** box
5. Click **Log In**
6. Wait for the message “Invalid user ID or password.”
7. Check the tab bar does not show “Logged in as ” – Nobody is logged in

   **Expected:** "Invalid user ID or password.", nobody logged in

**Part 4 – Unknown user ID**

1. Open `logout.php` – start logged out
2. Open `artLogin.php`
3. Type “nobody123” in the **User ID** box
4. Type “anything” in the **Password** box
5. Click **Log In**
6. Wait for the message “Invalid user ID or password.”

   **Expected:** "Invalid user ID or password."

**Part 5 – Both boxes empty**

1. Open `logout.php` – start logged out
2. Open `artLogin.php`
3. Click **Log In** – The boxes are required so the browser does not send the form
4. Check: The address has artLogin.php in it → `onPage` should be “true”
5. Check: The address does not have error=1 in it → `notOnPage` should be “true”

   **Expected:** Form is not sent

**Part 6 – Log out**

1. Open `logout.php` – start logged out
2. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
3. Click **Log out**
4. Wait for the message “You have been logged out.”
5. Check the tab bar does not show “Logged in as ”

   **Expected:** "You have been logged out.", nobody logged in

**Part 7 – Members page after logging out**

1. Open `logout.php` – start logged out
2. Open `profile.php`
3. Wait for the message “Please log in to open that page.”
4. Check: The address has artLogin.php in it → `onPage` should be “true”

   **Expected:** profile.php sends you to login, "Please log in to open that page."

**Part 8 – Open login page while logged in**

1. Open `logout.php` – start logged out
2. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
3. Open `artLogin.php`
4. Check: A logged in user is sent past the login page → `onPage` should be “true”

   **Expected:** Skips the login page

---

## TC-02 Register an Account

Making a new account on the Register page: a good sign-up, every check formCheck.js does in the browser, the same checks again on the server, and what happens when a logged-in user opens Register.

- **Runs as:** a visitor, then client1
- **Test data:** a few **seleniumtest…** accounts (deleted by TC-22)

**Part 1 – Make a new account**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `register.php`
4. Save `stamp`: a number that is different every run, so names never clash
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “seleniumtest<stamp>” in the **User ID** box
8. Leave the **Email** box empty
9. Type “secret123” in the **Password** box
10. Type “secret123” in the **Confirm password** box
11. Click **REGISTER**
12. Wait for the message “Welcome to the gallery!”
13. Check the tab bar shows “Logged in as seleniumtest<stamp>”
14. Check: The address has profile.php in it → `onPage` should be “true”

   **Expected:** profile.php "Welcome to the gallery!", logged in as the new user

**Part 2 – New account is a normal user**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Leave the **Email** box empty
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Check: Account type “Registered member”
13. Check the tab bar does not show “Logged in as seleniumtest<stamp> (admin)”

   **Expected:** Account type "Registered member", no "(admin)"

**Part 3 – Client passwords dont match**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Leave the **Email** box empty
8. Type “secret123” in the **Password** box
9. Type “different1” in the **Confirm password** box
10. Click **REGISTER**
11. Check: Read the red note formCheck.js put under the confirm box → `error` should be “This does not match the box above.”
12. Check: The address has register.php in it → `onPage` should be “true”

   **Expected:** "This does not match the box above."

**Part 4 – Client password too short**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Leave the **Email** box empty
8. Type “abc” in the **Password** box
9. Type “abc” in the **Confirm password** box
10. Click **REGISTER**
11. Check: Read the red note formCheck.js put under the password box → `error` should be “Use at least 6 characters.”

   **Expected:** "Use at least 6 characters."

**Part 5 – Client bad email**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Type “frida@” in the **Email** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Check: Read the red note formCheck.js put under the email box → `error` should be “Enter an email like name@example.com.”

   **Expected:** "Enter an email like name@example.com."

**Part 6 – Client user ID with a space**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “frida k” in the **User ID** box
7. Leave the **Email** box empty
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Check: Read the red note formCheck.js put under the username box → `error` should be “Use 3 to 32 letters, numbers or _ with no spaces.”

   **Expected:** "Use 3 to 32 letters, numbers or _ with no spaces."

**Part 7 – Client first name empty**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Leave the **First name** box empty
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Leave the **Email** box empty
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Check: Read the red note formCheck.js put under the forename box → `error` should be “Please fill this in.”

   **Expected:** "Please fill this in."

**Part 8 – Server user ID taken**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “client1” in the **User ID** box
7. Leave the **Email** box empty
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
11. Wait for the red error box
12. Check the message “The user ID client1 is already taken.” shows

   **Expected:** "The user ID … is already taken."

**Part 9 – Server password too short**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Leave the **Email** box empty
8. Type “abc” in the **Password** box
9. Type “abc” in the **Confirm password** box
10. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
11. Wait for the red error box
12. Check the message “The password must be at least 6 characters.” shows

   **Expected:** "The password must be at least 6 characters."

**Part 10 – Server passwords dont match**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Leave the **Email** box empty
8. Type “secret123” in the **Password** box
9. Type “different1” in the **Confirm password** box
10. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
11. Wait for the red error box
12. Check the message “The two passwords do not match.” shows

   **Expected:** "The two passwords do not match."

**Part 11 – Server bad email**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Type “frida@” in the **Email** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
11. Wait for the red error box
12. Check the message “Please enter an email like name@example.com, or leave it blank.” shows

   **Expected:** "Please enter an email like name@example.com, or leave it blank."

**Part 12 – Server bad user ID**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “frida k” in the **User ID** box
7. Leave the **Email** box empty
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
11. Wait for the red error box
12. Check the message “The user ID must be 3 to 32 letters, numbers or _ (no spaces).” shows

   **Expected:** "The user ID must be 3 to 32 letters, numbers or _ (no spaces)."

**Part 13 – Server last name missing**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Selenium” in the **First name** box
5. Leave the **Last name** box empty
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Leave the **Email** box empty
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
11. Wait for the red error box
12. Check the message “Please enter your last name.” shows

   **Expected:** "Please enter your last name."

**Part 14 – Typed values kept after an error**

1. Open `logout.php` – start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Type “Frida” in the **First name** box
5. Type “Tester” in the **Last name** box
6. Type “seleniumtest<stamp>” in the **User ID** box
7. Leave the **Email** box empty
8. Type “abc” in the **Password** box
9. Type “abc” in the **Confirm password** box
10. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
11. Wait for the red error box
12. Check the **First name** box still says “Frida” – The first name box still has what was typed

   **Expected:** First name box still has what was typed

**Part 15 – Open Register while logged in**

1. Open `logout.php` – start logged out
2. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
3. Open `register.php`
4. Check: The address has profile.php in it → `onPage` should be “true”

   **Expected:** Goes to profile.php

---

## TC-03 My Profile

The My Profile page: the account details, saving the about-me and email, changing the password, and that typed HTML is shown as plain text.

- **Runs as:** a new **seleniumtest…** account made at the start of each part
- **Test data:** throwaway accounts (deleted by TC-22)

**Part 1 – Account details**

1. Set the browser window to 1200 × 900 px
2. Open `logout.php` – Start logged out
3. Open `register.php`
4. Save `stamp`: a number that is different every run, so names never clash
5. Save `user`: the throwaway user ID
6. Type “Selenium” in the **First name** box
7. Type “Tester” in the **Last name** box
8. Type “<user>” in the **User ID** box
9. Type “secret123” in the **Password** box
10. Type “secret123” in the **Confirm password** box
11. Click **REGISTER**
12. Wait for the message “Welcome to the gallery!”
13. Open `profile.php`
14. Check the “User ID” row says “<user>”
15. Check the “Name” row says “Selenium Tester”
16. Check the “Email” row says “not given”
17. Check the “About me” row says “nothing yet”

   **Expected:** User ID, name, "not given" email, "nothing yet" about me

**Part 2 – Save about me**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `profile.php`
13. Type “I love the Impressionists.” in the **About me** box
14. Click **SAVE PROFILE**
15. Wait for the message “Your profile was saved.”
16. Check the “About me” row says “I love the Impressionists.”

   **Expected:** "Your profile was saved." and the new text shows

**Part 3 – Save email**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `profile.php`
13. Type “selenium@example.com” in the **Email** box
14. Click **SAVE PROFILE**
15. Wait for the message “Your profile was saved.”
16. Check the “Email” row says “selenium@example.com”

   **Expected:** New email shows

**Part 4 – Server about me over 1000 characters**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `profile.php`
13. Type “1001 a’s” in the **About me** box (1001 letters (the box itself stops at 1000))
14. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
15. Wait for the red error box
16. Check the message “The about me text can be at most 1000 characters.” shows

   **Expected:** "The about me text can be at most 1000 characters."

**Part 5 – Wrong current password**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `profile.php`
13. Type “notmypassword” in the **Current password** box
14. Type “newsecret1” in the **New password** box
15. Type “newsecret1” in the **Confirm new password** box
16. Click **CHANGE PASSWORD**
17. Wait for the red error box
18. Check the message “Your current password is not right.” shows

   **Expected:** "Your current password is not right."

**Part 6 – Change password**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `profile.php`
13. Type “secret123” in the **Current password** box
14. Type “newsecret1” in the **New password** box
15. Type “newsecret1” in the **Confirm new password** box
16. Click **CHANGE PASSWORD**
17. Wait for the message “Your password was changed.”
18. Open `logout.php` – The old password does not work any more
19. Open `artLogin.php`
20. Type “<user>” in the **User ID** box
21. Type “secret123” in the **Password** box
22. Click **Log In**
23. Wait for the message “Invalid user ID or password.”
24. Open `logout.php` – The new password works
25. Log in as **<user>** (password `newsecret1`) and wait for the tab bar to say “Logged in as <user>”

   **Expected:** "Your password was changed.", new one works, old one doesn't

**Part 7 – HTML in about me**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `profile.php`
13. Type “<b>bold</b>” in the **About me** box
14. Click **SAVE PROFILE**
15. Wait for the message “Your profile was saved.”
16. Check the “About me” row says “<b>bold</b>” – shows as text, not as bold HTML

   **Expected:** Shows as plain text, not as HTML

---

## TC-04 Tabs, Page Titles and Access by Role

Which tabs and buttons each role sees (visitor, user, admin), that visitors and users are kept out of the 6 admin pages, that every page has its own browser-tab title, and that the right tab is lit up.

- **Runs as:** a visitor, client1 and user1
- **Test data:** nothing

**Part 1 – Visitor tabs**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Check: Read the tab names → `tabs` should be “Artworks, Artists, Galleries, Genres, Log in, Register”

   **Expected:** Artworks, Artists, Galleries, Genres, Log in, Register

**Part 2 – Visitor sees no edit tools**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Check the painting cards is on the page
4. Check: No Edit/Delete on the cards
5. Check: No Add artwork button

   **Expected:** No Edit/Delete on cards, no Add artwork button

**Part 3 – Visitor opens the 6 admin pages**

1. Open `logout.php` – start logged out
2. Open `addPainting.php`
3. Check: addPainting.php sends a visitor to the login page → `onPage` should be “true”
4. Open `addArtist.php`
5. Check: addArtist.php sends a visitor to the login page → `onPage` should be “true”
6. Open `editPainting.php?id=63`
7. Check: editPainting.php?id=63 sends a visitor to the login page → `onPage` should be “true”
8. Open `editArtist.php?id=1`
9. Check: editArtist.php?id=1 sends a visitor to the login page → `onPage` should be “true”
10. Open `admin.php`
11. Check: admin.php sends a visitor to the login page → `onPage` should be “true”
12. Open `scrape.php`
13. Check: scrape.php sends a visitor to the login page → `onPage` should be “true”

   **Expected:** Each sends you to the login page

**Part 4 – Visitor on a painting page**

1. Open `logout.php` – start logged out
2. Open `paintingDetail.php?id=63`
3. Check `h1` is on the page
4. Check: No Edit this painting button

   **Expected:** No "Edit this painting" button

**Part 5 – Visitor on an artist page**

1. Open `logout.php` – start logged out
2. Open `artistPaintings.php?id=12`
3. Check the artist’s name heading is on the page
4. Check: No Edit artist button

   **Expected:** No "Edit artist" button

**Part 6 – User opens the 6 admin pages**

1. Open `logout.php` – start logged out
2. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
3. Open `addPainting.php`
4. Check: addPainting.php sends a user back to Artworks → `onPage` should be “true”
5. Open `addArtist.php`
6. Check: addArtist.php sends a user back to Artworks → `onPage` should be “true”
7. Open `editPainting.php?id=63`
8. Check: editPainting.php?id=63 sends a user back to Artworks → `onPage` should be “true”
9. Open `editArtist.php?id=1`
10. Check: editArtist.php?id=1 sends a user back to Artworks → `onPage` should be “true”
11. Open `admin.php`
12. Check: admin.php sends a user back to Artworks → `onPage` should be “true”
13. Open `scrape.php`
14. Check: scrape.php sends a user back to Artworks → `onPage` should be “true”
15. Check the message “Only staff (admins) can do that.” shows

   **Expected:** Each goes to artMain.php "Only staff (admins) can do that."

**Part 7 – User tabs and cards**

1. Open `logout.php` – start logged out
2. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
3. Check “My Profile” is on the page
4. Check “Add Artwork” is not on the page
5. Check “Add Artist” is not on the page
6. Check “Admin” is not on the page
7. Check the Edit / Delete buttons on the cards is not on the page

   **Expected:** My Profile tab, no admin tabs, no Edit/Delete

**Part 8 – Admin tabs and cards**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Open `artMain.php`
4. Check “Add Artwork” is on the page
5. Check “Add Artist” is on the page
6. Check “Admin” is on the page
7. Check “My Profile” is on the page
8. Check: Every card has Edit/Delete → `ok` should be “true”

   **Expected:** Admin, Add Artwork, Add Artist tabs, Edit/Delete on every card

**Part 9 – Admin on a painting page**

1. Open `paintingDetail.php?id=63`
2. Check: Edit this painting button

   **Expected:** "Edit this painting" button

**Part 10 – Page titles**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Check the browser-tab title is “Art Gallery”
4. Open `artistPaintings.php`
5. Check the browser-tab title is “Art Gallery - Artists”
6. Open `galleryPaintings.php`
7. Check the browser-tab title is “Art Gallery - Galleries”
8. Open `genreList.php`
9. Check the browser-tab title is “Art Gallery - Genres”
10. Open `artLogin.php`
11. Check the browser-tab title is “Art Gallery - Log In”
12. Open `register.php`
13. Check the browser-tab title is “Art Gallery - Register”

   **Expected:** Each page has its own browser-tab title

**Part 11 – Lit-up tab**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Check: Artworks tab is lit up “Artworks”
4. Open `paintingDetail.php?id=63`
5. Check: Artworks tab is lit up “Artworks”
6. Open `artistPaintings.php`
7. Check: Artists tab is lit up “Artists”
8. Open `galleryPaintings.php`
9. Check: Galleries tab is lit up “Galleries”
10. Open `genreList.php`
11. Check: Genres tab is lit up “Genres”
12. Open `artLogin.php`
13. Check: Log in tab is lit up “Log in”
14. Open `register.php`
15. Check: Register tab is lit up “Register”

   **Expected:** The right tab is lit on each page

---

## TC-05 Browse the Artworks Pages

Moving through the Artworks pages: 20 paintings a page, the summary line, Next, Last, and a page number that is too big.

- **Runs as:** a visitor
- **Test data:** nothing

**Part 1 – First page**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Save the count from the page as `cards`
5. Check `cards` is “20”
6. Check: Says Showing 1-20 of the total, page 1, and the right number of pages → `ok` should be “true”

   **Expected:** 20 cards, "Showing 1–20 of …", right page count

**Part 2 – Summary line**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Check: The summary starts with the same total → `ok` should be “true”
4. Check the **Artists** link in the summary line is on the page
5. Check the **Galleries** link in the summary line is on the page
6. Check the **Genres** link in the summary line is on the page

   **Expected:** "N paintings" matches the total, links to Artists, Galleries, Genres

**Part 3 – Next page**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Remember the paintings on page 1
4. Click **Next page**
5. Wait for the painting cards to show
6. Check: The address has page=2 in it → `onPage` should be “true”
7. Check: Says Showing 21-40 → `ok` should be “true”
8. Check: No painting from page 1 is repeated → `ok` should be “true”

   **Expected:** "Showing 21–40", no painting repeated

**Part 4 – Last page**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Click **Last page**
4. Check: There is no Next link on the last page
5. Check: Last page number and the rest of the paintings → `ok` should be “true”

   **Expected:** Last page number, the rest of the paintings, no Next link

**Part 5 – Page number too big in the address**

1. Open `logout.php` – start logged out
2. Open `artMain.php?page=9999`
3. Check: Moved back to the last page → `ok` should be “true”
4. Check the painting cards is on the page

   **Expected:** Moved back to the last page

---

## TC-06 Sort the Artworks

Sorting the Artworks page by every sort key in both directions, keeping the sort when moving to page 2, a made-up sort key in the address, and the Sort options panel.

- **Runs as:** a visitor
- **Test data:** nothing

**Part 1 – Default order**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Check: Newest added first (painting IDs go down) → `ok` should be “true”

   **Expected:** Newest added first

**Part 2 – Date added ascending**

1. Open `logout.php` – start logged out
2. Open `artMain.php` – Sort by added, asc
3. Click the **Sort options** button – Open the sort options
4. Wait for the sort options to show
5. Pick added in the Sort by list
6. Click **Ascending**
7. Wait for the painting cards to show
8. Check: The address has dir=asc in it → `onPage` should be “true”
9. Check: Oldest added first (painting IDs go up) → `ok` should be “true”

   **Expected:** Oldest added first

**Part 3 – Title A-Z**

1. Open `logout.php` – start logged out
2. Open `artMain.php` – Sort by title, asc
3. Click the **Sort options** button – Open the sort options
4. Wait for the sort options to show
5. Pick title in the Sort by list
6. Click **Ascending**
7. Wait for the painting cards to show
8. Check: The address has dir=asc in it → `onPage` should be “true”
9. Check: Titles in A-Z order → `ok` should be “true”

   **Expected:** Titles in A–Z order

**Part 4 – Title Z-A**

1. Open `logout.php` – start logged out
2. Open `artMain.php` – Sort by title, desc
3. Click the **Sort options** button – Open the sort options
4. Wait for the sort options to show
5. Pick title in the Sort by list
6. Click **Descending**
7. Wait for the painting cards to show
8. Check: The address has dir=desc in it → `onPage` should be “true”
9. Check: Titles in Z-A order → `ok` should be “true”

   **Expected:** Titles in Z–A order

**Part 5 – Year oldest first**

1. Open `logout.php` – start logged out
2. Open `artMain.php` – Sort by year, asc
3. Click the **Sort options** button – Open the sort options
4. Wait for the sort options to show
5. Pick year in the Sort by list
6. Click **Ascending**
7. Wait for the painting cards to show
8. Check: The address has dir=asc in it → `onPage` should be “true”
9. Check: Years go up → `ok` should be “true”

   **Expected:** Years go up

**Part 6 – Year newest first**

1. Open `logout.php` – start logged out
2. Open `artMain.php` – Sort by year, desc
3. Click the **Sort options** button – Open the sort options
4. Wait for the sort options to show
5. Pick year in the Sort by list
6. Click **Descending**
7. Wait for the painting cards to show
8. Check: The address has dir=desc in it → `onPage` should be “true”
9. Check: Years go down → `ok` should be “true”

   **Expected:** Years go down

**Part 7 – Artist ascending vs descending**

1. Open `logout.php` – start logged out
2. Open `artMain.php` – Sort by artist, asc
3. Click the **Sort options** button – Open the sort options
4. Wait for the sort options to show
5. Pick artist in the Sort by list
6. Click **Ascending**
7. Wait for the painting cards to show
8. Check: The address has dir=asc in it → `onPage` should be “true”
9. Remember the first artist A-Z
10. Open `artMain.php` – Sort by artist, desc
11. Click the **Sort options** button – Open the sort options
12. Wait for the sort options to show
13. Pick artist in the Sort by list
14. Click **Descending**
15. Wait for the painting cards to show
16. Check: The address has dir=desc in it → `onPage` should be “true”
17. Check: Z-A starts with a different artist → `ok` should be “true”
18. Check: The address has sort=artist in it → `onPage` should be “true”

   **Expected:** Different first artist

**Part 8 – Sort kept on page 2**

1. Open `logout.php` – start logged out
2. Open `artMain.php` – Sort by title, asc
3. Click the **Sort options** button – Open the sort options
4. Wait for the sort options to show
5. Pick title in the Sort by list
6. Click **Ascending**
7. Wait for the painting cards to show
8. Check: The address has dir=asc in it → `onPage` should be “true”
9. Remember the last title on page 1
10. Click **Next page**
11. Wait for the painting cards to show
12. Check: The address has page=2 in it → `onPage` should be “true”
13. Check: The address has sort=title in it → `onPage` should be “true”
14. Check: Page 2 carries on the A-Z order → `ok` should be “true”

   **Expected:** Page 2 continues the title order

**Part 9 – Made-up sort key in the address**

1. Open `logout.php` – start logged out
2. Open `artMain.php?sort=Title;drop%20table&dir=sideways`
3. Check `sortKey` has “added” picked – Falls back to Date added
4. Save the count from the page as `cards`
5. Check `cards` is “20”

   **Expected:** Falls back to Date added

**Part 10 – Sort options panel**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Starts hidden
4. Check “Sort options” is on the page
5. Click the **Sort options** button
6. Slides open
7. Check: Button text changes “Hide sort options”

   **Expected:** Starts hidden, opens, button text changes

**Part 11 – Panel after sorting**

1. Open `logout.php` – start logged out
2. Open `artMain.php?sort=year&dir=asc`
3. Starts open

   **Expected:** Starts open

---

## TC-07 View a Painting

Opening a painting from its card, a painting ID that does not exist, Hide details, and the hover effect on a card.

- **Runs as:** a visitor
- **Test data:** nothing

**Part 1 – Click a card**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Remember the first card title
5. Click the first painting’s title
6. Wait for the painting details table to show
7. Check: The address has paintingDetail.php?id= in it → `onPage` should be “true”
8. Check: Same title on the painting page → `ok` should be “true”

   **Expected:** Painting page with the same title

**Part 2 – Painting that doesnt exist**

1. Open `logout.php` – start logged out
2. Open `paintingDetail.php?id=999999`
3. Check the message “That painting could not be found.” shows

   **Expected:** "That painting could not be found."

**Part 3 – Hide details on a painting page**

1. Open `logout.php` – start logged out
2. Open `paintingDetail.php?id=63`
3. Wait for the painting details table to show
4. Click the **Sort options** button
5. Details table slides away

   **Expected:** Details table slides away

**Part 4 – Hover over a painting**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Wait for the first painting’s picture to show
4. Move the mouse over the first painting’s picture
5. Preview appears
6. Check: Preview shows the title → `ok` should be “true”
7. Check: Picture turns gray → `ok` should be “true”

   **Expected:** Preview with the title appears, picture turns gray

---

## TC-08 Search

The search box: the suggestion list as you type (title and artist), bold letters, the keyboard, suggest.php’s answer, the search results page, nothing found, Show all paintings, and HTML typed into the search.

- **Runs as:** a visitor
- **Test data:** nothing

**Part 1 – Title suggestions for sta**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Search in titles
5. Click the search box
6. Type sta in the search box
7. Wait for: Wait for the suggestions
8. Check “Starry Night” in the suggestion list is on the page
9. Check: Every suggestion starts with sta → `ok` should be “true”

   **Expected:** Starry Night listed, all start with "sta"

**Part 2 – Artist suggestions for mon**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Search in artists
4. Click the search box
5. Type mon in the search box
6. Wait for: Wait for the suggestions
7. Check “Monet” in the suggestion list is on the page

   **Expected:** Monet listed

**Part 3 – Typed letters in bold**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Search in titles
4. Click the search box
5. Type sta in the search box
6. Wait for: Wait for the suggestions
7. Check: Each suggestion has sta in bold → `ok` should be “true”

   **Expected:** Each suggestion bolds "sta"

**Part 4 – No suggestions**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Search in titles
4. Click the search box
5. Type zzzz in the search box
6. Wait for: Wait for the suggestions
7. Check “No titles start with "zzzz"” is on the page

   **Expected:** 'No titles start with "zzzz"'

**Part 5 – Click a suggestion**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Search in titles
4. Click the search box
5. Type starry in the search box
6. Wait for: Wait for the suggestions
7. Pick the first suggestion
8. Wait for the heading “Starry Night” to show
9. Check: The address has paintingDetail.php in it → `onPage` should be “true”

   **Expected:** Opens that painting

**Part 6 – Arrow down and Enter**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Search in artists
4. Click the search box
5. Type mon in the search box
6. Wait for: Wait for the suggestions
7. Press the down arrow
8. Press Enter
9. Check `searchBox` is not on the page
10. Check: The address has artistPaintings.php?id= in it → `onPage` should be “true”

   **Expected:** Opens the artist

**Part 7 – suggest**

1. Open `logout.php` – php answer
2. Open `artMain.php`
3. Check: Ask suggest.php like search.js does: a JSON list of 1 to 8 matches, each with a link → `ok` should be “true”

   **Expected:** JSON, 1–8 matches, each with a link

**Part 8 – Search titles for the**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Search in titles
4. Click the search box
5. Type the in the search box
6. Wait for: Wait for the suggestions
7. Close the suggestions
8. Click **Search**
9. Wait for the message “with a title starting with”
10. Check: Every card title starts with the → `ok` should be “true”

   **Expected:** Message, every card title starts with "the"

**Part 9 – Search artists for Monet**

1. Open `logout.php` – start logged out
2. Open `artMain.php?field=artist&q=Monet`
3. Check the message “with an artist starting with” shows
4. Check: Every card is by Monet → `ok` should be “true”

   **Expected:** Every card is by Monet

**Part 10 – Nothing found**

1. Open `logout.php` – start logged out
2. Open `artMain.php?field=title&q=zzzz`
3. Check the message “0 paintings” shows
4. Check the painting cards is not on the page

   **Expected:** "0 paintings", no cards

**Part 11 – Show all paintings**

1. Open `logout.php` – start logged out
2. Open `artMain.php?field=title&q=the`
3. Click **Show all paintings** in the message
4. Check “with a title starting with” is not on the page
5. Check: The address does not have q=the in it → `notOnPage` should be “true”
6. Save the count from the page as `cards`
7. Check `cards` is “20”

   **Expected:** Search cleared, 20 cards back

**Part 12 – HTML typed into the search**

1. Open `logout.php` – start logged out
2. Open `artMain.php?field=title&q=%3Cb%3Exss%3C%2Fb%3E`
3. Check the message “<b>xss</b>” shows
4. Check: Not run as HTML

   **Expected:** Shown as text, not run as HTML

---

## TC-09 Add Artwork – Checks in the Browser

Every rule formCheck.js checks in the browser on the Add Artwork form before anything is sent, plus the Artist and Genre drop-down boxes.

- **Runs as:** user1 (admin)
- **Test data:** nothing (the form is never sent)

**Part 1 – Client year not a number**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `addPainting.php`
5. Type “abcd” in the **Year** box
6. Click **ADD**
7. Check: Read the red note formCheck.js put under the year box → `error` should be “Enter the year as a number, like 1889.”

   **Expected:** "Enter the year as a number, like 1889."

**Part 2 – Client year in the future**

1. Open `addPainting.php`
2. Save `thisYear`: this year
3. Save `nextYear`: next year
4. Type “<nextYear>” in the **Year** box (Fill in next year)
5. Click **ADD**
6. Check: Read the red note formCheck.js put under the year box → `error` should be “The year cannot be after <thisYear>.”

   **Expected:** "The year cannot be after (this year)."

**Part 3 – Client image name with a space**

1. Open `addPainting.php`
2. Type “my picture” in the **Image name** box
3. Click **ADD**
4. Check: Read the red note formCheck.js put under the imageName box → `error` should be “Only letters, numbers, - and _ (leave off the .jpg).”

   **Expected:** "Only letters, numbers, - and _ (leave off the .jpg)."

**Part 4 – Client upload a png**

1. Open `addPainting.php`
2. Put a .png in the upload box
3. Click **ADD**
4. Check: Read the red note formCheck.js put under the imageFile box → `error` should be “Only .jpg pictures can be uploaded.”

   **Expected:** "Only .jpg pictures can be uploaded."

**Part 5 – Client upload an empty jpg**

1. Open `addPainting.php`
2. Put an empty .jpg in the upload box
3. Click **ADD**
4. Check: Read the red note formCheck.js put under the imageFile box → `error` should be “That file is empty.”

   **Expected:** "That file is empty."

**Part 6 – Client upload an 11 MB jpg**

1. Open `addPainting.php`
2. Put an 11 MB .jpg in the upload box
3. Click **ADD**
4. Check: Read the red note formCheck.js put under the imageFile box → `error` should be “The picture is too big. The limit is 10 MB.”

   **Expected:** "The picture is too big. The limit is 10 MB."

**Part 7 – Artist box while typing**

1. Open `addPainting.php`
2. Click the **Artist** box
3. Type van g in the artist box
4. Wait for “Vincent Van Gogh” in the **Artist** drop-down list to show
5. Check: Only matching artists are listed → `ok` should be “true”

   **Expected:** List only shows matching artists

**Part 8 – Artist not in the list**

1. Open `addPainting.php`
2. Click the **Artist** box
3. Type an artist who is not in the list
4. An Add new artist row appears

   **Expected:** 'Add new artist "…"' row appears

**Part 9 – Genre box arrow**

1. Open `genreList.php`
2. How many genres the Genres page has
3. Open `addPainting.php`
4. Click the arrow on the genre box
5. Wait for the **Genre** drop-down list to show
6. Check: Every genre is in the list → `shown` should be “<genreCards>”

   **Expected:** Shows every genre

---

## TC-10 Add Artwork – Checks on the Server

The same Add Artwork rules checked again by the PHP page itself. Each part sends the form straight to the server so formCheck.js cannot stop it.

- **Runs as:** user1 (admin)
- **Test data:** nothing (every part is rejected)

**Part 1 – Server empty form**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `addPainting.php`
5. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
6. Wait for the red error box
7. Check the message “Please enter a title.” shows
8. Check the message “Please choose or type an artist.” shows
9. Check the message “Please enter the year as a number, like 1889.” shows
10. Check the message “Please enter the image file name, or upload a picture.” shows

   **Expected:** Title, artist, year and image errors

**Part 2 – Server title over 255 characters**

1. Open `addPainting.php`
2. Type “256 x’s” in the **Title** box (256 letters (the box itself stops at 255))
3. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
4. Wait for the red error box
5. Check the message “The title can be at most 255 characters.” shows

   **Expected:** "The title can be at most 255 characters."

**Part 3 – Server year in the future**

1. Open `addPainting.php`
2. Save `thisYear`: this year
3. Save `nextYear`: next year
4. Type “<nextYear>” in the **Year** box (Fill in next year)
5. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
6. Wait for the red error box
7. Check the message “The year cannot be after <thisYear>.” shows

   **Expected:** "The year cannot be after …"

**Part 4 – Server image name **

1. Open `addPainting.php` – ./secret
2. Type “../secret” in the **Image name** box
3. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
4. Wait for the red error box
5. Check the message “The image file name can only have letters, numbers, - and _” shows

   **Expected:** "The image file name can only have letters, numbers, - and _"

**Part 5 – Server image another painting uses**

1. Open `addPainting.php`
2. Save `stamp`: a number that is different every run, so names never clash
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “001050” in the **Image name** box
7. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
8. Wait for the red error box
9. Check the message “Another painting already uses the image 001050.jpg.” shows

   **Expected:** "Another painting already uses the image …"

**Part 6 – Server no such picture**

1. Open `addPainting.php`
2. Save `stamp`: a number that is different every run, so names never clash
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestmissing” in the **Image name** box
7. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
8. Wait for the red error box
9. Check the message “There is no picture named seleniumtestmissing.jpg in the images folder.” shows

   **Expected:** "There is no picture named … in the images folder."

**Part 7 – Server unknown genre**

1. Open `addPainting.php`
2. Type “Zz Not A Genre” in the **Genre** box
3. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
4. Wait for the red error box
5. Check the message “There is no genre named Zz Not A Genre.” shows

   **Expected:** "There is no genre named …"

**Part 8 – Server unknown gallery**

1. Open `addPainting.php`
2. Type “Zz Not A Gallery” in the **Gallery** box
3. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
4. Wait for the red error box
5. Check the message “There is no gallery named Zz Not A Gallery.” shows

   **Expected:** "There is no gallery named …"

**Part 9 – Server upload a png**

1. Open `addPainting.php`
2. Put a .png in the upload box
3. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
4. Wait for the red error box
5. Check the message “Only .jpg pictures can be uploaded.” shows

   **Expected:** "Only .jpg pictures can be uploaded."

**Part 10 – Server text file renamed jpg**

1. Open `addPainting.php`
2. Put a text file named .jpg in the upload box
3. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
4. Wait for the red error box
5. Check the message “That file is not a real .jpg picture.” shows

   **Expected:** "That file is not a real .jpg picture."

**Part 11 – Typed values kept after an error**

1. Open `addPainting.php`
2. Save `stamp`: a number that is different every run, so names never clash
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Fresco” in the **Medium** box
5. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
6. Wait for the red error box
7. Check the **Title** box still says “Selenium Test <stamp>”
8. Check the **Medium** box still says “Fresco”

   **Expected:** Title and medium still filled in

---

## TC-11 Add Artwork – Save New Paintings

Saving new paintings for real: with an uploaded picture, with a new artist name, with a genre and gallery, with no medium, and an upload whose picture name is already in the folder.

- **Runs as:** user1 (admin)
- **Test data:** **Selenium Test …** paintings, each deleted at the end of its part

**Part 1 – Add with an uploaded picture**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `addPainting.php`
5. Search for “Selenium Test” and delete any test paintings left over from an earlier run
6. Save `stamp`: a number that is different every run, so names never clash
7. Open `addPainting.php`
8. Type “Selenium Test <stamp>” in the **Title** box
9. Type “Vincent Van Gogh” in the **Artist** box
10. Type “1900” in the **Year** box
11. Put a real .jpg named seleniumtest<stamp>.jpg in the upload box (the IDE cannot use the file picker)
12. Click **ADD**
13. Wait for the message “The new painting was added. It is the first card below.”
14. Check: It is the first card “Selenium Test <stamp>”
15. Check: The card shows the uploaded picture
16. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
17. Wait for “Selenium Test <stamp>” to show
18. Click **Delete** and click **OK** in the popup
19. Wait for the message “were deleted.”

   **Expected:** "The new painting was added.", first card, picture saved

**Part 2 – Add with a new artist name**

1. Save `stamp`: a number that is different every run, so names never clash
2. Open `addPainting.php` – Add a throwaway painting
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Zz Seleniumtest<stamp>” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestpicture” in the **Image name** box
7. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
8. Click **ADD**
9. Wait for the message “The new painting was added.”
10. Check the message “Its artist was new, so the artist was added too.” shows
11. Open `artistPaintings.php?artist=Zz%20Seleniumtest<stamp>` – The new artist has a page
12. Check “Zz Seleniumtest<stamp>” is on the page
13. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
14. Wait for “Selenium Test <stamp>” to show
15. Click **Delete** and click **OK** in the popup
16. Wait for the message “were deleted.”

   **Expected:** "Its artist was new…", artist added

**Part 3 – Add with a genre and gallery**

1. Save `stamp`: a number that is different every run, so names never clash
2. Open `addPainting.php` – Add a throwaway painting
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestpicture” in the **Image name** box
7. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
8. Type “Cubism” in the **Genre** box
9. Type “Prado Museum” in the **Gallery** box
10. Click **ADD**
11. Wait for the message “The new painting was added.”
12. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
13. Wait for “Selenium Test <stamp>” to show
14. Click the first painting’s title
15. Wait for the painting details table to show
16. Check: Painting page shows the gallery “Gallery”
17. Check: and its one genre “Cubism”
18. Save the count from the page as `genres`
19. Check `genres` is “1”
20. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
21. Wait for “Selenium Test <stamp>” to show
22. Click **Delete** and click **OK** in the popup
23. Wait for the message “were deleted.”

   **Expected:** Painting has that gallery and one genre

**Part 4 – Medium left blank**

1. Save `stamp`: a number that is different every run, so names never clash
2. Open `addPainting.php` – Add a throwaway painting
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestpicture” in the **Image name** box
7. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
8. Click **ADD**
9. Wait for the message “The new painting was added.”
10. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
11. Wait for “Selenium Test <stamp>” to show
12. Click the first painting’s title
13. Wait for the painting details table to show
14. Check the “Medium” row says “Oil on canvas” – saved as Oil on canvas
15. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
16. Wait for “Selenium Test <stamp>” to show
17. Click **Delete** and click **OK** in the popup
18. Wait for the message “were deleted.”

   **Expected:** Saved as "Oil on canvas"

**Part 5 – Server picture name already in the folder**

1. Save `stamp`: a number that is different every run, so names never clash
2. Open `addPainting.php` – Add a throwaway painting
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestpicture” in the **Image name** box
7. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
8. Click **ADD**
9. Wait for the message “The new painting was added.”
10. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
11. Wait for “Selenium Test <stamp>” to show
12. Click **Delete** and click **OK** in the popup
13. Wait for the message “were deleted.”
14. Open `addPainting.php` – seleniumtestpicture.jpg is in the folder now but no painting uses it
15. Type “Selenium Test <stamp>” in the **Title** box
16. Type “Vincent Van Gogh” in the **Artist** box
17. Type “1900” in the **Year** box
18. Type “seleniumtestpicture” in the **Image name** box
19. Put a real .jpg named upload.jpg in the upload box (the IDE cannot use the file picker)
20. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
21. Wait for the red error box
22. Check the message “There is already a picture named seleniumtestpicture.jpg in the images folder.” shows

   **Expected:** "There is already a picture named …" (never overwritten)

---

## TC-12 Edit Artwork

The Edit Artwork page. One test painting is made in Part 1, Parts 1–8 all edit that same painting, and it is deleted at the end of Part 8. Part 9 tries a painting ID that does not exist.

- **Runs as:** user1 (admin)
- **Test data:** one **Selenium Test …** painting, deleted at the end of Part 8

**Part 1 – Form filled in**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Search for “Selenium Test” and delete any test paintings left over from an earlier run
5. Save `stamp`: a number that is different every run, so names never clash
6. Open `addPainting.php` – Add a throwaway painting
7. Type “Selenium Test <stamp>” in the **Title** box
8. Type “Vincent Van Gogh” in the **Artist** box
9. Type “1900” in the **Year** box
10. Type “seleniumtestpicture” in the **Image name** box
11. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
12. Click **ADD**
13. Wait for the message “The new painting was added.”
14. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
15. Wait for “Selenium Test <stamp>” to show
16. Click **Edit** on the painting’s card
17. Wait for the edit form (the ID box is read-only)
18. Check the read-only ID box cannot be changed
19. Check the **Title** box still says “Selenium Test <stamp>”
20. Check the **Artist** box still says “Vincent Van Gogh”
21. Check the **Year** box still says “1900”

   **Expected:** Title, artist, year filled, Painting ID read-only

**Part 2 – Save a change**

1. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
2. Wait for “Selenium Test <stamp>” to show
3. Click **Edit** on the painting’s card
4. Wait for the edit form (the ID box is read-only)
5. Type “Selenium on canvas” in the **Medium** box
6. Click **SAVE CHANGES**
7. Wait for the message “The changes to this painting were saved.”
8. Check the “Medium” row says “Selenium on canvas”

   **Expected:** "The changes to this painting were saved.", medium changed

**Part 3 – Client link without http**

1. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
2. Wait for “Selenium Test <stamp>” to show
3. Click **Edit** on the painting’s card
4. Wait for the edit form (the ID box is read-only)
5. Type “wiki.org” in the **Wikipedia link** box
6. Click **SAVE CHANGES**
7. Check: Read the red note formCheck.js put under the wikiLink box → `error` should be “The link has to start with http:// or https://”

   **Expected:** "The link has to start with http:// or https://"

**Part 4 – Server bad museum link**

1. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
2. Wait for “Selenium Test <stamp>” to show
3. Click **Edit** on the painting’s card
4. Wait for the edit form (the ID box is read-only)
5. Type “museum.org” in the **Museum link** box
6. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
7. Wait for the red error box
8. Check the message “The museum link has to start with http:// or https://” shows

   **Expected:** "The museum link has to start with http:// or https://"

**Part 5 – Server artist not in the list**

1. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
2. Wait for “Selenium Test <stamp>” to show
3. Click **Edit** on the painting’s card
4. Wait for the edit form (the ID box is read-only)
5. Type “Nobody Atall” in the **Artist** box
6. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
7. Wait for the red error box
8. Check the message “There is no artist named Nobody Atall.” shows

   **Expected:** "There is no artist named …"

**Part 6 – Server description over 10000 characters**

1. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
2. Wait for “Selenium Test <stamp>” to show
3. Click **Edit** on the painting’s card
4. Wait for the edit form (the ID box is read-only)
5. Type “10001 d’s” in the **Description** box (10001 letters)
6. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
7. Wait for the red error box
8. Check the message “The description can be at most 10000 characters.” shows

   **Expected:** "The description can be at most 10000 characters."

**Part 7 – Cancel**

1. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
2. Wait for “Selenium Test <stamp>” to show
3. Click **Edit** on the painting’s card
4. Wait for the edit form (the ID box is read-only)
5. Type “Changed but cancelled” in the **Title** box
6. Click **Cancel** – Click Cancel
7. Wait for the painting details table to show
8. Check: Title was not changed “Selenium Test <stamp>”

   **Expected:** Nothing saved

**Part 8 – Upload a new picture**

1. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
2. Wait for “Selenium Test <stamp>” to show
3. Click **Edit** on the painting’s card
4. Wait for the edit form (the ID box is read-only)
5. Put a real .jpg named replacement.jpg in the upload box (the IDE cannot use the file picker)
6. Click **SAVE CHANGES**
7. Wait for the message “The changes to this painting were saved.”
8. Check: Saved under the painting's own image name
9. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
10. Wait for “Selenium Test <stamp>” to show
11. Click **Delete** and click **OK** in the popup
12. Wait for the message “were deleted.”

   **Expected:** Saved under the painting's own image name

**Part 9 – Painting that doesnt exist**

1. Open `editPainting.php?id=999999`
2. Check the message “That painting could not be found.” shows

   **Expected:** "That painting could not be found."

---

## TC-13 Delete Artwork

Deleting a painting: Cancel in the popup, OK in the popup, a painting that has a genre, which page you land on afterwards, and a normal user trying to delete by sending the form by hand.

- **Runs as:** user1 (admin), and client1 in Part 5
- **Test data:** **Selenium Test …** paintings, each deleted by its own part

**Part 1 – Delete then Cancel**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Search for “Selenium Test” and delete any test paintings left over from an earlier run
5. Save `stamp`: a number that is different every run, so names never clash
6. Open `addPainting.php` – Add a throwaway painting
7. Type “Selenium Test <stamp>” in the **Title** box
8. Type “Vincent Van Gogh” in the **Artist** box
9. Type “1900” in the **Year** box
10. Type “seleniumtestpicture” in the **Image name** box
11. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
12. Click **ADD**
13. Wait for the message “The new painting was added.”
14. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
15. Wait for “Selenium Test <stamp>” to show
16. Click **Delete**; the popup asks “Delete this painting and everything related to it?”; click **Cancel**
17. Check: Still there after Cancel “Selenium Test <stamp>”
18. Open `artMain.php?field=title&q=Selenium%20Test%20<stamp>`
19. Check: Still there after reloading “Selenium Test <stamp>”
20. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
21. Wait for “Selenium Test <stamp>” to show
22. Click **Delete** and click **OK** in the popup
23. Wait for the message “were deleted.”

   **Expected:** Popup asks to confirm, painting still there

**Part 2 – Delete then OK**

1. Save `stamp`: a number that is different every run, so names never clash
2. Open `addPainting.php` – Add a throwaway painting
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestpicture” in the **Image name** box
7. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
8. Click **ADD**
9. Wait for the message “The new painting was added.”
10. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
11. Wait for “Selenium Test <stamp>” to show
12. Click **Delete** and click **OK** in the popup
13. Wait for the message “were deleted.”
14. Check the message “The painting and everything related to it were deleted.” shows
15. Open `artMain.php?field=title&q=Selenium%20Test%20<stamp>` – Search for it again
16. Check the message “0 paintings” shows

   **Expected:** "…were deleted.", painting gone

**Part 3 – Painting with a genre**

1. Save `stamp`: a number that is different every run, so names never clash
2. Open `addPainting.php` – Add a throwaway painting
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestpicture” in the **Image name** box
7. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
8. Type “Cubism” in the **Genre** box
9. Click **ADD**
10. Wait for the message “The new painting was added.”
11. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
12. Wait for “Selenium Test <stamp>” to show
13. Click **Delete** and click **OK** in the popup
14. Wait for the message “were deleted.”
15. Check: Its genre row did not stop the delete
16. Open `artMain.php?field=title&q=Selenium%20Test%20<stamp>`
17. Check the message “0 paintings” shows

   **Expected:** Its genre row does not stop the delete, painting gone

**Part 4 – Page after deleting**

1. Save `stamp`: a number that is different every run, so names never clash
2. Open `addPainting.php` – Add a throwaway painting
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestpicture” in the **Image name** box
7. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
8. Click **ADD**
9. Wait for the message “The new painting was added.”
10. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
11. Wait for “Selenium Test <stamp>” to show
12. Click **Delete** and click **OK** in the popup
13. Wait for the message “were deleted.”
14. Check: The address has sort=title in it → `onPage` should be “true”
15. Check: The address has dir=asc in it → `onPage` should be “true”
16. Check: Back to the same search and sort → `onPage` should be “true”

   **Expected:** Same search and sort as before

**Part 5 – User sends a delete form by hand**

1. Save `stamp`: a number that is different every run, so names never clash
2. Open `addPainting.php` – Add a throwaway painting
3. Type “Selenium Test <stamp>” in the **Title** box
4. Type “Vincent Van Gogh” in the **Artist** box
5. Type “1900” in the **Year** box
6. Type “seleniumtestpicture” in the **Image name** box
7. If **seleniumtestpicture.jpg** is not in the images folder yet, put a real .jpg in the **Upload** box
8. Click **ADD**
9. Wait for the message “The new painting was added.”
10. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
11. Wait for “Selenium Test <stamp>” to show
12. Remember the test painting ID
13. Open `logout.php` – Log in as the registered user client1
14. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
15. Build the admin delete form by hand and send it as a normal user
16. Wait for the message “Only staff (admins) can do that.”
17. Open `paintingDetail.php?id=<paintingId>` – The painting is still there
18. Check “Selenium Test <stamp>” is on the page
19. Open `logout.php` – Log in as the admin user1
20. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
21. Open `artMain.php?field=title&sort=title&dir=asc&q=Selenium%20Test%20<stamp>` – Search for the test painting
22. Wait for “Selenium Test <stamp>” to show
23. Click **Delete** and click **OK** in the popup
24. Wait for the message “were deleted.”

   **Expected:** Server refuses, painting is still there

---

## TC-14 Add Artist

The Add Artist page: adding an artist, adding one who is already there, and every check in the browser and on the server.

- **Runs as:** user1 (admin)
- **Test data:** **Zz Seleniumtest…** artists (deleted by TC-22)

**Part 1 – Add an artist**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Save `stamp`: a number that is different every run, so names never clash
5. Open `addArtist.php`
6. Type “Zz” in the **First name** box
7. Type “Seleniumtest<stamp>” in the **Last name** box
8. Pick F in gender
9. Type “1900” in the **Year of birth** box
10. Type “1950” in the **Year of death** box
11. Click **ADD ARTIST**
12. Wait for the message “The new artist was added.”
13. Check: Their page opens “Zz Seleniumtest<stamp>”

   **Expected:** "The new artist was added.", their page opens

**Part 2 – Add an artist who is already there**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Type “Vincent” in the **First name** box
6. Type “Van Gogh” in the **Last name** box
7. Click **ADD ARTIST**
8. Wait for the red error box
9. Check the message “is already in the artists list.” shows

   **Expected:** "… is already in the artists list."

**Part 3 – Client death before birth**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Type “Seleniumtest<stamp>” in the **Last name** box
6. Type “1954” in the **Year of birth** box
7. Type “1907” in the **Year of death** box
8. Click **ADD ARTIST**
9. Check: Read the red note formCheck.js put under the yearOfDeath box → `error` should be “This cannot be before the year of birth (1954).”

   **Expected:** "This cannot be before the year of birth (1954)."

**Part 4 – Server death before birth**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Type “Seleniumtest<stamp>” in the **Last name** box
6. Type “1954” in the **Year of birth** box
7. Type “1907” in the **Year of death** box
8. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
9. Wait for the red error box
10. Check the message “The year of death cannot be before the year of birth.” shows

   **Expected:** "The year of death cannot be before the year of birth."

**Part 5 – Server last name missing**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Type “Frida” in the **First name** box
6. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
7. Wait for the red error box
8. Check the message “Please enter a last name (for one-name artists like Rembrandt, put it here).” shows

   **Expected:** "Please enter a last name (for one-name artists…)"

**Part 6 – Server birth year in the future**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Save `thisYear`: this year
6. Save `nextYear`: next year
7. Type “Seleniumtest<stamp>” in the **Last name** box
8. Type “<nextYear>” in the **Year of birth** box
9. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
10. Wait for the red error box
11. Check the message “The year of birth cannot be after <thisYear>.” shows

   **Expected:** "The year of birth cannot be after …"

**Part 7 – Server gender not in the list**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Add a choice the real list does not have and pick it
6. Type “Seleniumtest<stamp>” in the **Last name** box
7. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
8. Wait for the red error box
9. Check the message “Please choose a gender from the list.” shows

   **Expected:** "Please choose a gender from the list."

**Part 8 – Server nationality over 50 characters**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Type “51 n’s” in the **Nationality** box (51 letters (the box itself stops at 50))
6. Type “Seleniumtest<stamp>” in the **Last name** box
7. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
8. Wait for the red error box
9. Check the message “The nationality can be at most 50 characters.” shows

   **Expected:** "The nationality can be at most 50 characters."

---

## TC-15 Edit Artist

The Edit Artist page. Parts 1–6 all edit the same test artist, **Zz Seleniumtest**, which Part 1 adds if it is not there yet. Part 7 tries an artist ID that does not exist.

- **Runs as:** user1 (admin)
- **Test data:** the **Zz Seleniumtest** artist (deleted by TC-22)

**Part 1 – Edit form filled in**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist
5. If **Zz Seleniumtest** is not there yet, add that artist on the Add Artist page first
6. Click **Edit artist**
7. Wait for the edit form (the ID box is read-only)
8. Check the read-only ID box cannot be changed
9. Check the **First name** box still says “Zz”
10. Check the **Last name** box still says “Seleniumtest”

   **Expected:** Artist ID read-only, names and nationality filled

**Part 2 – Save an edit**

1. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist
2. Click **Edit artist**
3. Wait for the edit form (the ID box is read-only)
4. Save `stamp`: a number that is different every run, so names never clash
5. Type “Mexico <stamp>” in the **Nationality** box
6. Click **SAVE CHANGES**
7. Wait for the message “The changes to this artist were saved.”
8. Check: The new nationality shows

   **Expected:** "The changes to this artist were saved."

**Part 3 – Server bad link**

1. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist
2. Click **Edit artist**
3. Wait for the edit form (the ID box is read-only)
4. Type “wiki.org” in the **Artist link** box
5. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
6. Wait for the red error box
7. Check the message “The link has to start with http:// or https://” shows

   **Expected:** "The link has to start with http:// or https://"

**Part 4 – Server rename to another artist**

1. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist
2. Click **Edit artist**
3. Wait for the edit form (the ID box is read-only)
4. Type “Vincent” in the **First name** box
5. Type “Van Gogh” in the **Last name** box
6. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
7. Wait for the red error box
8. Check the message “is already another artist in the list.” shows

   **Expected:** "… is already another artist in the list."

**Part 5 – Server biography over 10000 characters**

1. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist
2. Click **Edit artist**
3. Wait for the edit form (the ID box is read-only)
4. Type “10001 b’s” in the **Biography** box (10001 letters)
5. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
6. Wait for the red error box
7. Check the message “The biography can be at most 10000 characters.” shows

   **Expected:** "The biography can be at most 10000 characters."

**Part 6 – Edit then Cancel**

1. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist
2. Click **Edit artist**
3. Wait for the edit form (the ID box is read-only)
4. Type “Changed but cancelled” in the **Nationality** box
5. Click **Cancel** – Click Cancel
6. Check the read-only ID box is not on the page
7. Check: Nothing was saved

   **Expected:** Nothing saved

**Part 7 – Edit an artist that doesnt exist**

1. Open `editArtist.php?id=999999`
2. Check the message “That artist could not be found.” shows

   **Expected:** "That artist could not be found."

---

## TC-16 Find Artists

Finding artists on the Artists page: the Find box and button, an unknown name, picking a name from the list, and the full artist list.

- **Runs as:** a visitor
- **Test data:** nothing

**Part 1 – Find artist with the button**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artistPaintings.php`
4. Type “Vincent Van Gogh” in the **Artist** box
5. Click **FIND ARTIST**
6. Wait for “Vincent Van Gogh” to show
7. Check: The address has artistPaintings.php?id= in it → `onPage` should be “true”

   **Expected:** Opens that artist

**Part 2 – Find an unknown artist**

1. Open `logout.php` – start logged out
2. Open `artistPaintings.php?artist=Zz%20Nobody`
3. Check the message “No artist named Zz Nobody was found.” shows

   **Expected:** "No artist named … was found."

**Part 3 – Pick a name in the find box**

1. Open `logout.php` – start logged out
2. Open `artistPaintings.php`
3. Click the **Artist** box
4. Type van g in the find box
5. Wait for “Vincent Van Gogh” in the drop-down list to show
6. Pick the name
7. Wait for: Opens the artist right away “Vincent Van Gogh”

   **Expected:** Opens the artist right away

**Part 4 – Artist list**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Open `admin.php`
4. Save `artists`: how many artists the admin page counts
5. Open `artistPaintings.php`
6. Save the count from the page as `listed`
7. Check `listed` is “<artists>” – Every artist is listed (no 30 limit)

   **Expected:** Every artist is listed (same number as the admin page, no 30 limit)

**Part 5 – Click a name in the list**

1. Open `logout.php` – start logged out
2. Open `artistPaintings.php`
3. Click Manet in the list
4. Wait for: Their paintings show
5. Check: The address has id=12 in it → `onPage` should be “true”
6. Check: Their heading shows → `ok` should be “true”

   **Expected:** Their heading and paintings show

---

## TC-17 Delete Artist

Deleting an artist: Cancel, OK, an artist who still has paintings (not allowed), and a normal user sending the delete form by hand.

- **Runs as:** user1 (admin), and client1 in Part 4
- **Test data:** **Zz Seleniumtest…** artists, deleted by the test itself

**Part 1 – Delete artist then Cancel**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Save `stamp`: a number that is different every run, so names never clash
5. Open `addArtist.php`
6. Type “Zz” in the **First name** box
7. Type “Seleniumtest<stamp>” in the **Last name** box
8. Click **ADD ARTIST**
9. Wait for the message “The new artist was added.”
10. Save a value from the page as `artistId`
11. Click **Delete artist**; the popup asks “Delete this artist?”; click **Cancel**
12. Check “Zz Seleniumtest<stamp>” is on the page
13. Open `artistPaintings.php?id=<artistId>`
14. Check “Zz Seleniumtest<stamp>” is on the page
15. Click **Delete artist** and click **OK** in the popup
16. Wait for the message “The artist was deleted.”

**Part 2 – Delete artist then OK**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Type “Zz” in the **First name** box
6. Type “Seleniumtest<stamp>” in the **Last name** box
7. Click **ADD ARTIST**
8. Wait for the message “The new artist was added.”
9. Save a value from the page as `artistId`
10. Click **Delete artist** and click **OK** in the popup
11. Wait for the message “The artist was deleted.”
12. Check “Seleniumtest<stamp>” is not on the page
13. Open `artistPaintings.php?id=<artistId>`
14. Check the message “That artist could not be found.” shows

**Part 3 – Server delete artist who has paintings**

1. Open `artistPaintings.php?artist=Vincent%20Van%20Gogh`
2. Wait for “Vincent Van Gogh” to show
3. Click **Delete artist** and click **OK** in the popup
4. Wait for the message “so they cannot be deleted.”
5. Check “Vincent Van Gogh” is on the page
6. Check the artist’s paintings is on the page

**Part 4 – User sends a delete artist form by hand**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Save `stamp`: a number that is different every run, so names never clash
4. Open `addArtist.php`
5. Type “Zz” in the **First name** box
6. Type “Seleniumtest<stamp>” in the **Last name** box
7. Click **ADD ARTIST**
8. Wait for the message “The new artist was added.”
9. Save a value from the page as `artistId`
10. Open `logout.php` – start logged out
11. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
12. Make a Delete artist form by hand and send it (a normal user has no Delete button)
13. Wait for the message “Only staff (admins) can do that.”
14. Open `artistPaintings.php?id=<artistId>`
15. Check “Zz Seleniumtest<stamp>” is on the page
16. Open `logout.php` – start logged out
17. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
18. Open `artistPaintings.php?id=<artistId>`
19. Wait for “Zz Seleniumtest<stamp>” to show
20. Click **Delete artist** and click **OK** in the popup
21. Wait for the message “The artist was deleted.”

---

## TC-18 Admin Summary Report and WikiArt Import

The admin summary report (the counts and the top artists table) and the WikiArt import page.

- **Runs as:** user1 (admin)
- **Test data:** nothing (the import is not run)

**Part 1 – Paintings count**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `admin.php`
5. Save `adminPaintings`: paintings count on the admin page
6. Open `artMain.php`
7. Check: Total on the Artworks page → `artworkPaintings` should be “<adminPaintings>”

   **Expected:** Same number as the Artworks page

**Part 2 – Users and galleries counts**

1. Open `admin.php`
2. Save `adminUsers`: read the Users count from the admin summary
3. Save the count from the page as `userRows`
4. Check `userRows` is “<adminUsers>” – Users count matches the users table
5. Save `adminGalleries`: read the Galleries count from the admin summary
6. Open `galleryPaintings.php`
7. Check: Count the galleries in the list (not Select a gallery) → `galleryChoices` should be “<adminGalleries>”

   **Expected:** Match the users table and the gallery list

**Part 3 – Top artists table**

1. Open `admin.php`
2. Check: At most 10 artists, most paintings first → `ok` should be “true”

   **Expected:** At most 10, most paintings first

**Part 4 – WikiArt import page**

1. Open `scrape.php`
2. Check: Edouard Manet section
3. Check: Berthe Morisot section
4. Check: Gustave Caillebotte section
5. Check: SQL insert statements section

   **Expected:** Manet, Morisot, Caillebotte and the SQL section show

---

## TC-19 Manage Users

Managing users on the Admin page: the users table, your own row, Make admin, Make user, the new role taking effect at the next login, changing your own account by hand, and deleting an account with Cancel and with OK.

- **Runs as:** user1 (admin) and new **seleniumtest…** accounts
- **Test data:** throwaway accounts (deleted by the test or by TC-22)

**Part 1 – User in the table**

1. Set the browser window to 1200 × 900 px
2. Open `logout.php` – Start logged out
3. Open `register.php`
4. Save `stamp`: a number that is different every run, so names never clash
5. Save `user`: the throwaway user ID
6. Type “Selenium” in the **First name** box
7. Type “Tester” in the **Last name** box
8. Type “<user>” in the **User ID** box
9. Type “secret123” in the **Password** box
10. Type “secret123” in the **Confirm password** box
11. Click **REGISTER**
12. Wait for the message “Welcome to the gallery!”
13. Open `logout.php` – Log in as the admin user1
14. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
15. Open `admin.php`
16. Check the “<user>” row says “Selenium Tester”
17. Check “<user>” is on the page

   **Expected:** Name and role "User"

**Part 2 – Your own row**

1. Open `admin.php`
2. Check “user1” is on the page
3. Check: No buttons on your own row

   **Expected:** Says "you", no buttons

**Part 3 – Make admin**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `logout.php` – Log in as the admin user1
13. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
14. Open `admin.php`
15. Click **Make admin** in the test user’s row
16. Wait for the message “The user's role was changed.”
17. Check “<user>” is on the page

   **Expected:** "The user's role was changed.", role is admin

**Part 4 – Make user**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `logout.php` – Log in as the admin user1
13. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
14. Open `admin.php`
15. Click **Make admin** in the test user’s row
16. Wait for the message “The user's role was changed.”
17. Click **Make user** in the test user’s row
18. Wait for the message “The user's role was changed.”
19. Check “<user>” is on the page

   **Expected:** Role is user

**Part 5 – New role on next login**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `logout.php` – Log in as the admin user1
13. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
14. Open `admin.php`
15. Click **Make admin** in the test user’s row
16. Wait for the message “The user's role was changed.”
17. Open `logout.php` – Log in again as the new admin
18. Log in as **<user>** (password `secret123`) and wait for the tab bar to say “Logged in as <user> (admin)”

   **Expected:** They log in as "(admin)"

**Part 6 – Server change your own account by hand**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Open `admin.php`
4. There are no buttons on your own row, so send the form by hand
5. Wait for the message “You cant change or delete your own account here.”
6. Open `admin.php`
7. Check: Still an admin “user1”

   **Expected:** "You cant change or delete your own account here.", nothing changed

**Part 7 – Delete then Cancel**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `logout.php` – Log in as the admin user1
13. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
14. Open `admin.php`
15. Click **Delete**; the popup asks “Delete the account <user>?”; click **Cancel**
16. Open `admin.php`
17. Check: Account still there “<user>”

   **Expected:** Account still there

**Part 8 – Delete then OK**

1. Open `logout.php` – Start logged out
2. Open `register.php`
3. Save `stamp`: a number that is different every run, so names never clash
4. Save `user`: the throwaway user ID
5. Type “Selenium” in the **First name** box
6. Type “Tester” in the **Last name** box
7. Type “<user>” in the **User ID** box
8. Type “secret123” in the **Password** box
9. Type “secret123” in the **Confirm password** box
10. Click **REGISTER**
11. Wait for the message “Welcome to the gallery!”
12. Open `logout.php` – Log in as the admin user1
13. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
14. Open `admin.php`
15. Click **Delete** and click **OK** in the popup
16. Wait for the message “The account was deleted.”
17. Check: Gone from the table

   **Expected:** "The account was deleted.", gone

---

## TC-20 Galleries and Genres

The Galleries page (picking a gallery and clicking a gallery card) and the Genres pages (the list, one genre, its Wikipedia link, and a genre that does not exist).

- **Runs as:** a visitor
- **Test data:** nothing

**Part 1 – Pick Musee d'Orsay**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `galleryPaintings.php`
4. Save `galleryId`: pick Musée d'Orsay
5. Click **Submit**
6. Wait for the cards to show
7. Check: The address has gallery=<galleryId> in it → `onPage` should be “true”
8. Check: One card per painting (no painting twice) → `ok` should be “true”

   **Expected:** Its paintings show, one card each

**Part 2 – Gallery after Submit**

1. Open `logout.php` – start logged out
2. Open `galleryPaintings.php`
3. Save `galleryId`: pick Musée d'Orsay
4. Click **Submit**
5. Wait for the cards to show
6. Check: The address has gallery=<galleryId> in it → `onPage` should be “true”
7. Check `gallery` has “<galleryId>” picked – Still picked in the dropdown

   **Expected:** Still picked in the dropdown

**Part 3 – Click a gallery card**

1. Open `logout.php` – start logged out
2. Open `galleryPaintings.php`
3. Save `galleryId`: pick Musée d'Orsay
4. Click **Submit**
5. Wait for the cards to show
6. Check: The address has gallery=<galleryId> in it → `onPage` should be “true”
7. Remember the first card title
8. Click the cards
9. Wait for the painting details table to show
10. Check: Same title on the painting page → `ok` should be “true”

   **Expected:** Painting page with the same title

**Part 4 – Genres page**

1. Open `logout.php` – start logged out
2. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
3. Open `admin.php`
4. Save `adminGenres`: how many genres the admin page counts
5. Open `genreList.php`
6. Save the count from the page as `genreCards`
7. Check `genreCards` is “<adminGenres>” – One card per genre

   **Expected:** One card per genre (same number as the admin page)

**Part 5 – Click a genre**

1. Open `logout.php` – start logged out
2. Open `genreList.php`
3. Click the first genre
4. Wait for the blue button to show
5. Check: The address has genreDetail.php?id= in it → `onPage` should be “true”
6. Check: Genre page has its name → `ok` should be “true”

   **Expected:** Genre page with its name

**Part 6 – Genre page link**

1. Open `logout.php` – start logged out
2. Open `genreDetail.php?id=1`
3. Check: Wikipedia button has a web link → `ok` should be “true”

   **Expected:** Wikipedia button with a web link

**Part 7 – Genre that doesnt exist**

1. Open `logout.php` – start logged out
2. Open `genreDetail.php?id=999999`
3. Check the message “That genre could not be found.” shows
4. Click **Back to Genres** – Back to Genres
5. Wait for the big painting card to show
6. Check: The address has genreList.php in it → `onPage` should be “true”

   **Expected:** "That genre could not be found.", Back to Genres works

---

## TC-21 Phone and Tablet

How the site looks on a phone (390 px), a tablet (820 px) and a desktop (1400 px). The phone and tablet parts show the page in a frame of that width.

- **Runs as:** a visitor
- **Test data:** nothing

**Part 1 – Phone 390 px**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Show the page in a 390 px wide frame, the size of the screen and wait for it to load
5. Check: One painting per row → `perRow` should be “1”

   **Expected:** One painting per row

**Part 2 – Tablet 820 px**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Show the page in a 820 px wide frame, the size of the screen and wait for it to load
4. Check: Two paintings per row → `perRow` should be “2”

   **Expected:** Two paintings per row

**Part 3 – Desktop 1400 px**

1. Open `logout.php` – start logged out
2. Set the browser window to 1400 × 1000 px
3. Open `artMain.php`
4. Check: Four paintings per row → `perRow` should be “4”

   **Expected:** Four paintings per row

**Part 4 – Phone sideways scrolling**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Show the page in a 390 px wide frame, the size of the screen and wait for it to load
5. Check: Page is no wider than the screen → `ok` should be “true”

   **Expected:** Page no wider than the screen

**Part 5 – Phone tab bar**

1. Open `logout.php` – start logged out
2. Open `artMain.php`
3. Show the page in a 390 px wide frame, the size of the screen and wait for it to load
4. Check: Tab bar fits on the screen → `ok` should be “true”

   **Expected:** Fits on the screen

**Part 6 – Phone painting page**

1. Open `logout.php` – start logged out
2. Open `paintingDetail.php?id=63`
3. Show the page in a 390 px wide frame, the size of the screen and wait for it to load
4. Check: Picture above the details → `ok` should be “true”

   **Expected:** Picture above the details

---

## TC-22 Clean Up Test Data

Removes anything the tests left behind if a test stopped half way: test paintings, **seleniumtest…** accounts and **Zz Seleniumtest…** artists. Run it last.

- **Runs as:** user1 (admin)
- **Test data:** deletes the leftover test data

**Part 1 – Clean Up Test Data**

1. Open `logout.php` – start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Search for “Selenium Test” and delete any test paintings left over from an earlier run
5. Open `admin.php` – Delete the seleniumtest accounts the tests made
6. Save the count from the page as `left`
7. Save `oldUser`: read the user ID of the first test account in the table
8. Click **Delete** and click **OK** in the popup
9. Wait for the message “The account was deleted.”
10. Open `admin.php`
11. Save the count from the page as `left`
12. Open `artistPaintings.php`
13. Save the count from the page as `left`
14. Click the first **Seleniumtest** artist in the list
15. Wait for **Delete artist** to show
16. Click **Delete artist** and click **OK** in the popup
17. Wait for the message “The artist was deleted.”
18. Save the count from the page as `left`
19. Open `logout.php` – Start logged out
