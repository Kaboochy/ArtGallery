# Art Gallery – Selenium Test Cases

The Selenium IDE project **artGallery.side** has **18 short tests** in one suite, **Art Gallery**.
Each test shows that one major task of the site works, so the whole suite runs in a few minutes and is
easy to follow in a presentation. A test only takes 10–40 steps.

The longer, detailed version (22 tests with every edge case, about 150 checks) is in
[fullTests/](fullTests/) if it's ever needed.

## How to run them

1. Start **Apache** and **MySQL** in XAMPP, and open **setupUsers.php** once (it makes user1–user4 as admins and client1 as a user).
2. Open **Firefox**, click the **Selenium IDE** icon, click **Open an existing project** and pick `testing/artGallery.side`.
3. Switch the top-left dropdown to **Test suites**, click **Art Gallery** and click **Run all tests in suite**.
   To show one task, switch back to **Tests**, click that test and click **Run current test**.
4. Every step turns green, and the log ends each test with `'<test name>' completed successfully`.

Notes:
- Boxes are filled with `click` + `executeScript`, because `type` is broken in the Firefox extension (same as Task 4D).
- Test data uses throwaway names: **Selenium Test …** paintings, **seleniumtest…** accounts and the artist **Zz Seleniumtest**.
  TC-18 deletes anything left. Each run of TC-06 leaves one **seleniumtest….jpg** in `images/art/works/square-medium`
  (the site can't delete picture files), so delete those before committing.
- `<stamp>` in the steps is a number made during the test (the last 8 digits of the time), so names are new every run.

## Summary

**Status** is from the last run in Firefox (all 18 passed).

| ID | Test | Shows | Status |
|---|---|---|---|
| TC-01 | Log In and Log Out | Logging in and out works, and a wrong password is turned away. | ✅ |
| TC-02 | Register and Edit Profile | A visitor can make an account, is logged in straight away as a normal member, and can edit their profile. | ✅ |
| TC-03 | Visitors Are Kept Out of Admin Pages | A visitor only sees the public parts of the site and is sent to the login page if they open an admin page. | ✅ |
| TC-04 | Browse, Sort and View a Painting | Browsing the paintings 20 at a time, sorting them, and opening one. | ✅ |
| TC-05 | Search | The search box suggests paintings while you type and finds paintings by artist. | ✅ |
| TC-06 | Add a Painting | An admin adds a new painting with an uploaded picture. | ✅ |
| TC-07 | Edit a Painting | An admin edits a painting. Uses the painting from TC-06, or adds one first if it is not there. | ✅ |
| TC-08 | Delete a Painting | An admin deletes a painting, with Cancel and then OK in the popup. Uses the painting from TC-06, or adds one first. | ✅ |
| TC-09 | Artwork Form Checks in the Browser and on the Server | The Add Artwork form is checked twice: by formCheck.js in the browser (task 7a) and again by the PHP page (task 7b). | ✅ |
| TC-10 | Add an Artist | An admin adds a new artist. | ✅ |
| TC-11 | Edit an Artist | An admin edits an artist. Uses the artist from TC-10, or adds it first. | ✅ |
| TC-12 | Delete an Artist | An admin deletes an artist, with Cancel and then OK in the popup. Uses the artist from TC-10, or adds it first. | ✅ |
| TC-13 | Artist Form Checks in the Browser and on the Server | Wrong artist input is refused: in the browser by formCheck.js (task 7a) and on the server by addArtist.php and editArtist.php (task 7b). | ✅ |
| TC-14 | Find Artists | Anyone can see the full artist list and find an artist. | ✅ |
| TC-15 | Admin Page and Manage Users | The admin page: the summary report is right, and an admin can change a user’s role and delete an account. | ✅ |
| TC-16 | Galleries and Genres | The Galleries and Genres pages. | ✅ |
| TC-17 | Phone and Tablet | The site works on a phone and a tablet (task 5). | ✅ |
| TC-18 | Clean Up Test Data | Removes any test data that is still there (test paintings, seleniumtest accounts, Zz Seleniumtest artists). Runs last. | ✅ |

---

## TC-01 Log In and Log Out

Logging in and out works, and a wrong password is turned away.

- **Runs as:** user1 (admin), then client1 (user)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artLogin.php` – Wrong password first
4. Type “user1” in the **User ID** box
5. Type “wrongpass” in the **Password** box
6. Click **Log In**
7. Wait for the message “Invalid user ID or password.”
8. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
9. Check: An admin lands on the admin page → `onPage` should be “true”
10. Click **Log out** – Log out
11. Wait for the message “You have been logged out.”
12. Check the tab bar does not show “Logged in as ” – Nobody is logged in
13. Log in as **client1** (password `client1`) and wait for the tab bar to say “Logged in as client1”
14. Check the tab bar does not show “Logged in as client1 (admin)” – A normal user has no (admin) after the name
15. Check: A normal user lands on the Artworks page → `onPage` should be “true”

**Expected:** Wrong password → “Invalid user ID or password.” The admin lands on admin.php, Log out says “You have been logged out.”, and client1 lands on the Artworks page without “(admin)”.

---

## TC-02 Register and Edit Profile

A visitor can make an account, is logged in straight away as a normal member, and can edit their profile.

- **Runs as:** a new **seleniumtest…** account

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `register.php` – Make a new account
4. Save `stamp`: a number that is different every run, so names never clash
5. Save `user`: the throwaway user ID
6. Type “Selenium” in the **First name** box
7. Type “Tester” in the **Last name** box
8. Type “<user>” in the **User ID** box
9. Type “secret123” in the **Password** box
10. Type “secret123” in the **Confirm password** box
11. Click **REGISTER**
12. Wait for the message “Welcome to the gallery!”
13. Check the tab bar shows “Logged in as <user>” – The new account is logged in straight away
14. Check: It is a normal member, not an admin “Registered member”
15. Open `profile.php` – Edit the profile
16. Type “I love the Impressionists.” in the **About me** box
17. Click **SAVE PROFILE**
18. Wait for the message “Your profile was saved.”
19. Check the “About me” row says “I love the Impressionists.” – the new About me shows

**Expected:** “Welcome to the gallery!”, the tab bar shows the new user, the account is a “Registered member”, and the saved About me shows on the profile.

---

## TC-03 Visitors Are Kept Out of Admin Pages

A visitor only sees the public parts of the site and is sent to the login page if they open an admin page.

- **Runs as:** a visitor

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Check: A visitor only sees the public tabs → `tabs` should be “Artworks, Artists, Galleries, Genres, Log in, Register”
5. Check: No Edit or Delete buttons on the cards
6. Open `addPainting.php` – Try to open an admin page
7. Check: The visitor is sent to the login page → `onPage` should be “true”
8. Open `admin.php` – Try the admin page too
9. Check: Sent to the login page again → `onPage` should be “true”

**Expected:** Tabs are Artworks, Artists, Galleries, Genres, Log in, Register. No Edit/Delete buttons. addPainting.php and admin.php both go to the login page.

---

## TC-04 Browse, Sort and View a Painting

Browsing the paintings 20 at a time, sorting them, and opening one.

- **Runs as:** a visitor

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php` – The Artworks page
4. Save the count from the page as `cards`
5. Check `cards` is “20” – 20 paintings on a page
6. Click **Next page** – Go to the next page
7. Wait for the painting cards to show
8. Check: The address has page=2 in it → `onPage` should be “true”
9. Click the **Sort options** button – Open the sort options
10. Wait for the sort options to show
11. Sort by title
12. Click **Ascending** – Ascending
13. Wait for the painting cards to show
14. Check: The titles are in A-Z order → `ok` should be “true”
15. Remember the first title
16. Click the first painting’s title – Open the first painting
17. Wait for: The painting page with its details
18. Check: It is the painting that was clicked → `ok` should be “true”

**Expected:** 20 cards on a page, Next goes to page 2, Title ascending puts the titles in A–Z order, and clicking a card opens that painting’s details.

---

## TC-05 Search

The search box suggests paintings while you type and finds paintings by artist.

- **Runs as:** a visitor

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Search in titles
5. Click the search box
6. Type starry in the search box
7. Wait for: Suggestions show up while typing
8. Check: The Starry Night is suggested
9. Pick the first suggestion
10. Wait for: It opens The Starry Night
11. Open `artMain.php?field=artist&q=Monet` – Search the artists for Monet
12. Check: Every painting found is by Monet → `ok` should be “true”

**Expected:** “The Starry Night” is suggested for “starry” and picking it opens it. Searching artists for Monet only shows Monet’s paintings.

---

## TC-06 Add a Painting

An admin adds a new painting with an uploaded picture.

- **Runs as:** user1 (admin)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Save `stamp`: a number that is different every run, so names never clash
5. Open `addPainting.php` – Add a painting with an uploaded picture
6. Type “Selenium Test <stamp>” in the **Title** box
7. Type “Vincent Van Gogh” in the **Artist** box
8. Type “1889” in the **Year** box
9. Put a real .jpg named seleniumtest<stamp>.jpg in the upload box (the IDE cannot use the file picker)
10. Click **ADD**
11. Wait for the message “The new painting was added.”
12. Check: The new painting is the first card “Selenium Test <stamp>”
13. Check: The card shows the uploaded picture

**Expected:** “The new painting was added.” and it is the first card, showing the uploaded picture.

---

## TC-07 Edit a Painting

An admin edits a painting. Uses the painting from TC-06, or adds one first if it is not there.

- **Runs as:** user1 (admin)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `artMain.php?field=title&q=Selenium%20Test` – Find a test painting
5. If needed: none there yet (Add a Painting was not run first), so add one
6. Open `artMain.php?field=title&q=Selenium%20Test` – Search for the test painting
7. Wait for the painting cards to show
8. Click `(//div[contains(@class,'admin-buttons')]/a[starts-with(@href,'editPainting.php')])[1]` – Click Edit on the test painting
9. Wait for the edit form (the ID box is read-only)
10. Check the read-only ID box cannot be changed – The painting ID cannot be changed
11. Type “Selenium on canvas” in the **Medium** box
12. Click **SAVE CHANGES**
13. Wait for the message “The changes to this painting were saved.”
14. Check the “Medium” row says “Selenium on canvas” – the new medium shows

**Expected:** The form is filled in with the ID read-only, and after saving “The changes to this painting were saved.” with the new medium showing.

---

## TC-08 Delete a Painting

An admin deletes a painting, with Cancel and then OK in the popup. Uses the painting from TC-06, or adds one first.

- **Runs as:** user1 (admin)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `artMain.php?field=title&q=Selenium%20Test` – Find a test painting
5. If needed: none there yet (Add a Painting was not run first), so add one
6. Open `artMain.php?field=title&q=Selenium%20Test` – Search for the test painting
7. Wait for the painting cards to show
8. Count: how many test paintings there are (saved as `before`)
9. Click **Delete**; the popup asks “Delete this painting and everything related to it?”; click **Cancel**
10. Save the count from the page as `after`
11. Check `after` is “<before>” – Cancel kept the painting
12. Click **Delete** and click **OK** in the popup
13. Wait for the message “were deleted.”
14. Save `left`: one less than before
15. Open `artMain.php?field=title&q=Selenium%20Test` – Search again
16. Save the count from the page as `now`
17. Check `now` is “<left>” – The deleted painting is gone

**Expected:** The popup asks “Delete this painting and everything related to it?”. Cancel keeps it; OK deletes it and it is gone from the search.

---

## TC-09 Artwork Form Checks in the Browser and on the Server

The forms are checked twice: by formCheck.js in the browser (task 7a) and again by the PHP page (task 7b).

- **Runs as:** user1 (admin)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `addPainting.php` – A year in the future is not allowed
5. Save `thisYear`: this year
6. Save `nextYear`: next year
7. Type “<nextYear>” in the **Year** box (Fill in next year)
8. Click **ADD** – Click ADD: formCheck.js stops the form in the browser (task 7a)
9. Check: Read the red note under the year box → `error` should be “The year cannot be after <thisYear>.”
10. Send the form straight to the PHP page, so formCheck.js cannot stop it (tests the server’s own check)
11. Wait for the red error box
12. Check the message “The year cannot be after <thisYear>.” shows

**Expected:** A year in the future gets the red note “The year cannot be after <this year>.” in the browser, and the same error from the server when the form is sent straight to PHP.

---

## TC-10 Add an Artist

An admin adds a new artist.

- **Runs as:** user1 (admin)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Remove the test artist if an earlier run left it
5. If it is there, delete it first (Delete artist, then OK)
6. Open `addArtist.php` – Add the artist Zz Seleniumtest
7. Type “Zz” in the **First name** box
8. Type “Seleniumtest” in the **Last name** box
9. Type “France” in the **Nationality** box
10. Type “1900” in the **Year of birth** box
11. Type “1950” in the **Year of death** box
12. Click **ADD ARTIST**
13. Wait for the message “The new artist was added.”
14. Check: The new artist’s page opens “Zz Seleniumtest”

**Expected:** “The new artist was added.” and the page for **Zz Seleniumtest** opens.

---

## TC-11 Edit an Artist

An admin edits an artist. Uses the artist from TC-10, or adds it first.

- **Runs as:** user1 (admin)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist Zz Seleniumtest
5. If needed: not there yet (Add an Artist was not run first), so add it
6. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Open the test artist
7. Wait for **Edit artist** to show
8. Click **Edit artist** – Click Edit artist
9. Wait for the edit form (the ID box is read-only)
10. Check the **Last name** box still says “Seleniumtest” – It has the artist’s name
11. Save `stamp`: a number that is different every run, so names never clash
12. Type “Mexico <stamp>” in the **Nationality** box (Change the nationality)
13. Click **SAVE CHANGES**
14. Wait for the message “The changes to this artist were saved.”
15. Check: The new nationality shows

**Expected:** The form is filled in, and after saving “The changes to this artist were saved.” with the new nationality showing.

---

## TC-12 Delete an Artist

An admin deletes an artist, with Cancel and then OK in the popup. Uses the artist from TC-10, or adds it first.

- **Runs as:** user1 (admin)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist Zz Seleniumtest
5. If needed: not there yet (Add an Artist was not run first), so add it
6. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Open the test artist
7. Wait for **Edit artist** to show
8. Click **Delete artist**; the popup asks “Delete this artist?”; click **Cancel**
9. Check: Cancel kept the artist “Zz Seleniumtest”
10. Click **Delete artist** and click **OK** in the popup
11. Wait for the message “The artist was deleted.”
12. Check: The artist is gone from the list

**Expected:** The popup asks “Delete this artist?”. Cancel keeps the artist; OK shows “The artist was deleted.” and it is gone from the list.

---

## TC-13 Artist Form Checks in the Browser and on the Server

Wrong input on the Add Artist and Edit Artist forms is refused with the right message: in the browser by formCheck.js (task 7a) and again on the server by addArtist.php and editArtist.php (task 7b).

- **Runs as:** user1 (admin)

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
4. Open `addArtist.php` – Death before birth: formCheck.js stops it in the browser (task 7a)
5. Save `stamp`: a number that is different every run, so names never clash
6. Type “Seleniumtest<stamp>” in the **Last name** box
7. Type “1954” in the **Year of birth** box
8. Type “1907” in the **Year of death** box (a year of death before the year of birth)
9. Click **ADD ARTIST**
10. Check: Read the red note under the year of death box → `error` should be “This cannot be before the year of birth (1954).”
11. Send the same form straight to the PHP page, so formCheck.js cannot stop it (task 7b)
12. Wait for the red error box
13. Check the message “The year of death cannot be before the year of birth.” shows – the server checked the years too
14. Open `addArtist.php` – Last name missing (server check)
15. Type “Frida” in the **First name** box
16. Send the form with no last name straight to the PHP page
17. Wait for the red error box
18. Check the message “Please enter a last name (for one-name artists like Rembrandt, put it here).” shows
19. Open `addArtist.php` – Year of birth in the future (server check)
20. Save `thisYear`: this year, and `nextYear`: next year
21. Type “Seleniumtest<stamp>” in the **Last name** box
22. Type “<nextYear>” in the **Year of birth** box
23. Send the form straight to the PHP page
24. Wait for the red error box
25. Check the message “The year of birth cannot be after <thisYear>.” shows
26. Open `addArtist.php` – An artist who is already there
27. Type “Vincent” in the **First name** box and “Van Gogh” in the **Last name** box
28. Click **ADD ARTIST**
29. Wait for the red error box
30. Check the message “…is already in the artists list.” shows – the same artist cannot be added twice
31. Open `artistPaintings.php?artist=Zz%20Seleniumtest` – Find the test artist (add it first if it is not there)
32. Click **Edit artist** – Edit form: rename the test artist to an artist who is already there
33. Type “Vincent” in the **First name** box and “Van Gogh” in the **Last name** box
34. Send the edit form straight to the PHP page
35. Wait for the red error box
36. Check the message “…is already another artist in the list.” shows – two artists cannot have the same name

**Expected:** Browser: the red note “This cannot be before the year of birth (1954).” Server: “The year of death cannot be before the year of birth.”, “Please enter a last name…”, “The year of birth cannot be after <this year>.”, “Vincent Van Gogh is already in the artists list.” and, on the Edit form, “…is already another artist in the list.” Nothing is saved.

---

## TC-14 Find Artists

Anyone can see the full artist list and find an artist.

- **Runs as:** a visitor

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artistPaintings.php` – The Artists page
4. Save the count from the page as `listed`
5. Check: The whole artist list shows (over 50 names, not just the first 30) → `ok` should be “true”
6. Type “Vincent Van Gogh” in the **Artist** box (Type Vincent Van Gogh in the find box)
7. Click **FIND ARTIST**
8. Wait for: His page opens “Vincent Van Gogh”
9. Check: with his paintings

**Expected:** Over 50 artists are listed, and finding Vincent Van Gogh opens his page with his paintings.

---

## TC-15 Admin Page and Manage Users

The admin page: the summary report is right, and an admin can change a user’s role and delete an account.

- **Runs as:** user1 (admin) and a new **seleniumtest…** account

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `register.php` – Make a throwaway account to manage
4. Save `stamp`: a number that is different every run, so names never clash
5. Save `user`: the throwaway user ID
6. Type “Selenium” in the **First name** box
7. Type “Tester” in the **Last name** box
8. Type “<user>” in the **User ID** box
9. Type “secret123” in the **Password** box
10. Type “secret123” in the **Confirm password** box
11. Click **REGISTER**
12. Wait for the message “Welcome to the gallery!”
13. Open `logout.php` – start logged out
14. Log in as **user1** (password `pass1`) and wait for the tab bar to say “Logged in as user1 (admin)”
15. Open `admin.php` – The summary report
16. Save `adminPaintings`: paintings count on the admin page
17. Open `artMain.php`
18. Check: Total on the Artworks page → `artworkPaintings` should be “<adminPaintings>”
19. Open `admin.php` – Manage users
20. Click **Make admin** in the test user’s row – Make the new account an admin
21. Wait for the message “The user's role was changed.”
22. Check: Its role is Admin now “<user>”
23. Click **Make user** in the test user’s row – Make it a normal user again
24. Wait for the message “The user's role was changed.”
25. Check: Its role is User again “<user>”
26. Click **Delete** and click **OK** in the popup
27. Wait for the message “The account was deleted.”
28. Check: It is gone from the table

**Expected:** The paintings count matches the Artworks page. Make admin / Make user change the role (“The user’s role was changed.”), and Delete + OK removes the account (“The account was deleted.”).

---

## TC-16 Galleries and Genres

The Galleries and Genres pages.

- **Runs as:** a visitor

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `galleryPaintings.php` – The Galleries page
4. Save `galleryId`: pick Musée d'Orsay
5. Click **Submit**
6. Wait for: Its paintings show
7. Open `genreList.php` – The Genres page
8. Wait for: A card for each genre
9. Click the first genre
10. Wait for the blue button to show
11. Check: The genre page shows its name → `ok` should be “true”

**Expected:** Picking Musée d’Orsay shows its paintings, the Genres page has a card per genre, and clicking one opens that genre’s page.

---

## TC-17 Phone and Tablet

The site works on a phone and a tablet (task 5).

- **Runs as:** a visitor

**Steps**

1. Open `logout.php` – Start logged out
2. Set the browser window to 1200 × 900 px
3. Open `artMain.php`
4. Show the page in a 390 px wide frame, the size of the screen, and wait for it to load
5. Check: Phone: one painting per row → `perRow` should be “1”
6. Check: Phone: no sideways scrolling → `ok` should be “true”
7. Open `artMain.php`
8. Show the page in a 820 px wide frame, the size of the screen, and wait for it to load
9. Check: Tablet: two paintings per row → `perRow` should be “2”

**Expected:** Phone (390 px): one painting per row and no sideways scrolling. Tablet (820 px): two paintings per row.

---

## TC-18 Clean Up Test Data

Removes any test data that is still there (test paintings, seleniumtest accounts, Zz Seleniumtest artists). Runs last.

- **Runs as:** user1 (admin)

**Steps**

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

**Expected:** No test data is left.
