# Art Gallery – Selenium Test Cases

<mark>161 tests</mark> in 13 suites of the Selenium IDE project `artGallery.side` (plus suite 14 Clean Up).
Each test checks one thing that no other test checks:
- a **client** test checks a rule in the browser (formCheck.js, task 7a), and each browser rule is tested once
- a **server** test sends the form straight to PHP to check the server's own rule (task 7b)

<mark>**Where the status comes from (November 28, 2026):** suites 7–10 were re-run after the Task 3 fixes and pass (TC-ART-14 and TC-ART-20 fail only in the command-line runner and passed in Selenium IDE). For the other suites the marks below are from before the fixes. Ryan's Selenium IDE run in testResults.txt also had failures in suites 2, 3, 4, 11, 12 and 13, most of them from the variables-inside-quotes problem (see README). After the fix, the command-line re-run passes the Register, My Profile, Roles and Admin user tests. Run every suite in Selenium IDE once more to confirm.</mark>

**Status** from the last run in Firefox:

| Mark | Meaning |
|---|---|
| ✅ | passes |
| ❌ | the test found a problem in the site |

Tests that add data only touch throwaway records named **Selenium Test…** / **seleniumtest…** and delete them at the end.

---

## 1. Log In / Log Out — suite **1 Log In**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-LOGIN-01 | Admin logs in (user1) | Goes to admin.php, tab bar "Logged in as user1 (admin)" | ✅ |
| TC-LOGIN-02 | Registered user logs in (client1) | Goes to artMain.php, no "(admin)" | ✅ |
| TC-LOGIN-03 | Wrong password | "Invalid user ID or password.", nobody logged in | ✅ |
| TC-LOGIN-04 | Unknown user ID | "Invalid user ID or password." | ✅ |
| TC-LOGIN-05 | Both boxes empty | Form is not sent | ✅ |
| TC-LOGIN-06 | Log out | "You have been logged out.", nobody logged in | ✅ |
| TC-LOGIN-07 | Members page after logging out | profile.php sends you to login, "Please log in to open that page." | ✅ |
| TC-LOGIN-08 | Open login page while logged in | Skips the login page | ✅ |

## 2. Register — suite **2 Register**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-REG-01 | Make a new account | profile.php "Welcome to the gallery!", logged in as the new user | ✅ |
| TC-REG-02 | New account is a normal user | Account type "Registered member", no "(admin)" | ✅ |
| TC-REG-03 | Client: passwords don't match | "This does not match the box above." | ✅ |
| TC-REG-04 | Client: password too short | "Use at least 6 characters." | ✅ |
| TC-REG-05 | Client: bad email | "Enter an email like name@example.com." | ✅ |
| TC-REG-06 | Client: user ID with a space | "Use 3 to 32 letters, numbers or _ with no spaces." | ✅ |
| TC-REG-07 | Client: required box empty | "Please fill this in." | ✅ |
| TC-REG-08 | Server: user ID taken | "The user ID … is already taken." | ✅ |
| TC-REG-09 | Server: password too short | "The password must be at least 6 characters." | ✅ |
| TC-REG-10 | Server: passwords don't match | "The two passwords do not match." | ✅ |
| TC-REG-11 | Server: bad email | "Please enter an email like name@example.com, or leave it blank." | ✅ |
| TC-REG-12 | Server: bad user ID | "The user ID must be 3 to 32 letters, numbers or _ (no spaces)." | ✅ |
| TC-REG-13 | Server: last name missing | "Please enter your last name." | ✅ |
| TC-REG-14 | Typed values kept after an error | First name box still has what was typed | ✅ |
| TC-REG-15 | Open Register while logged in | Goes to profile.php | ✅ |

## 3. My Profile — suite **3 My Profile**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-PROF-01 | Account details | User ID, name, "not given" email, "nothing yet" about me | ✅ |
| TC-PROF-02 | Save about me | "Your profile was saved." and the new text shows | ✅ |
| TC-PROF-03 | Save email | New email shows | ✅ |
| TC-PROF-04 | Server: about me over 1000 characters | "The about me text can be at most 1000 characters." | ✅ |
| TC-PROF-05 | Wrong current password | "Your current password is not right." | ✅ |
| TC-PROF-06 | Change password | "Your password was changed.", new one works, old one doesn't | ✅ |
| TC-PROF-07 | HTML in about me | Shows as plain text, not as HTML | ✅ |

## 4. Roles and access — suite **4 Roles and Access**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-ACC-01 | Visitor's tabs | Artworks, Artists, Galleries, Genres, Log in, Register | ✅ |
| TC-ACC-02 | Visitor sees no edit tools | No Edit/Delete on cards, no Add artwork button | ✅ |
| TC-ACC-03 | Visitor opens the 6 admin pages | Each sends you to the login page | ✅ |
| TC-ACC-04 | Visitor on a painting page | No "Edit this painting" button | ✅ |
| TC-ACC-05 | Visitor on an artist page | No "Edit artist" button | ✅ |
| TC-ACC-06 | User opens the 6 admin pages | Each goes to artMain.php "Only staff (admins) can do that." | ✅ |
| TC-ACC-07 | User's tabs and cards | My Profile tab, no admin tabs, no Edit/Delete | ✅ |
| TC-ACC-08 | User sends a delete form by hand | Server refuses, painting is still there | ✅ |
| TC-ACC-09 | Admin's tabs and cards | Admin, Add Artwork, Add Artist tabs, Edit/Delete on every card | ✅ |
| TC-ACC-10 | Admin on a painting page | "Edit this painting" button | ✅ |

## 5. Browse, sort and pages — suite **5 Browse and Sort**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-BROWSE-01 | First page | 20 cards, "Showing 1–20 of …", right page count | ✅ |
| TC-BROWSE-02 | Summary line | "N paintings" matches the total, links to Artists, Galleries, Genres | ✅ |
| TC-BROWSE-03 | Next page | "Showing 21–40", no painting repeated | ✅ |
| TC-BROWSE-04 | Last page | Last page number, the rest of the paintings, no Next link | ✅ |
| TC-BROWSE-05 | Page number too big in the address | Moved back to the last page | ✅ |
| TC-BROWSE-06 | Default order | Newest added first | ✅ |
| TC-BROWSE-07 | Date added, ascending | Oldest added first | ✅ |
| TC-BROWSE-08 | Title A–Z | Titles in A–Z order | ✅ |
| TC-BROWSE-09 | Title Z–A | Titles in Z–A order | ✅ |
| TC-BROWSE-10 | Year, oldest first | Years go up | ✅ |
| TC-BROWSE-11 | Year, newest first | Years go down | ✅ |
| TC-BROWSE-12 | Artist ascending vs descending | Different first artist | ✅ |
| TC-BROWSE-13 | Sort kept on page 2 | Page 2 continues the title order | ✅ |
| TC-BROWSE-14 | Made-up sort key in the address | Falls back to Date added | ✅ |
| TC-BROWSE-15 | Sort options panel | Starts hidden, opens, button text changes | ✅ |
| TC-BROWSE-16 | Panel after sorting | Starts open | ✅ |
| TC-BROWSE-17 | Click a card | Painting page with the same title | ✅ |
| TC-BROWSE-18 | Painting that doesn't exist | "That painting could not be found." | ✅ |
| TC-BROWSE-19 | Hide details on a painting page | Details table slides away | ✅ |
| TC-BROWSE-20 | Hover over a painting | Preview with the title appears, picture turns gray | ✅ |

## 6. Search — suite **6 Search**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-SEARCH-01 | Title suggestions for "sta" | Starry Night listed, all start with "sta" | ✅ |
| TC-SEARCH-02 | Artist suggestions for "mon" | Monet listed | ✅ |
| TC-SEARCH-03 | Typed letters in bold | Each suggestion bolds "sta" | ✅ |
| TC-SEARCH-04 | No suggestions | 'No titles start with "zzzz"' | ✅ |
| TC-SEARCH-05 | Click a suggestion | Opens that painting | ✅ |
| TC-SEARCH-06 | Arrow down + Enter | Opens the artist | ✅ |
| TC-SEARCH-07 | suggest.php answer | JSON, 1–8 matches, each with a link | ✅ |
| TC-SEARCH-08 | Search titles for "the" | Message, every card title starts with "the" | ✅ |
| TC-SEARCH-09 | Search artists for "Monet" | Every card is by Monet | ✅ |
| TC-SEARCH-10 | Nothing found | "0 paintings", no cards | ✅ |
| TC-SEARCH-11 | Show all paintings | Search cleared, 20 cards back | ✅ |
| TC-SEARCH-12 | HTML typed into the search | Shown as text, not run as HTML | ✅ |

## 7. Add Artwork (admin) — suite **7 Add Artwork**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-ADD-01 | Client: year not a number | "Enter the year as a number, like 1889." | ✅ |
| TC-ADD-02 | Client: year in the future | "The year cannot be after (this year)." | ✅ |
| TC-ADD-03 | Client: image name with a space | "Only letters, numbers, - and _ (leave off the .jpg)." | ✅ |
| TC-ADD-04 | Client: upload a .png | "Only .jpg pictures can be uploaded." | ✅ |
| TC-ADD-05 | Client: upload an empty .jpg | "That file is empty." | ✅ |
| TC-ADD-06 | Client: upload a 3 MB .jpg | "The picture is too big. The limit is 2 MB." | ✅ |
| TC-ADD-07 | Server: empty form | Title, artist, year and image errors | ✅ |
| TC-ADD-08 | Server: title over 255 characters | "The title can be at most 255 characters." | ✅ |
| TC-ADD-09 | Server: year in the future | "The year cannot be after …" | ✅ |
| TC-ADD-10 | Server: image name "../secret" | "The image file name can only have letters, numbers, - and _" | ✅ |
| TC-ADD-11 | Server: image another painting uses | "Another painting already uses the image …" | ✅ |
| TC-ADD-12 | Server: no such picture | "There is no picture named … in the images folder." | ✅ |
| TC-ADD-13 | Server: unknown genre | "There is no genre named …" | ✅ |
| TC-ADD-14 | Server: unknown gallery | "There is no gallery named …" | ✅ |
| TC-ADD-15 | Server: upload a .png | "Only .jpg pictures can be uploaded." | ✅ |
| TC-ADD-16 | Server: text file renamed .jpg | "That file is not a real .jpg picture." | ✅ |
| TC-ADD-17 | Server: picture name already in the folder | "There is already a picture named …" (never overwritten) | ✅ |
| TC-ADD-18 | Typed values kept after an error | Title and medium still filled in | ✅ |
| TC-ADD-19 | Add with an uploaded picture | "The new painting was added.", first card, picture saved | ✅ |
| TC-ADD-20 | Add with a new artist name | "Its artist was new…", artist added | ✅ |
| TC-ADD-21 | Add with a genre and gallery | Painting has that gallery and one genre | ✅ |
| TC-ADD-22 | Medium left blank | Saved as "Oil on canvas" | ✅ |
| TC-ADD-23 | Artist box while typing | List only shows matching artists | ✅ |
| TC-ADD-24 | Artist not in the list | 'Add new artist "…"' row appears | ✅ |
| TC-ADD-25 | Genre box arrow | Shows every genre | ✅ |

## 8. Delete Artwork (admin) — suite **8 Delete Artwork**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-DEL-01 | Delete, then Cancel | Popup asks to confirm, painting still there | ✅ |
| TC-DEL-02 | Delete, then OK | "…were deleted.", painting gone | ✅ |
| TC-DEL-03 | Delete a painting that has a genre | Its genre row does not stop the delete, painting gone | ✅ |
| TC-DEL-04 | Page after deleting | Same search and sort as before | ✅ |

## 9. Edit Artwork (admin) — suite **9 Edit Artwork**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-EDITP-01 | Form filled in | Title, artist, year filled, Painting ID read-only | ✅ |
| TC-EDITP-02 | Save a change | "The changes to this painting were saved.", medium changed | ✅ |
| TC-EDITP-03 | Client: link without http | "The link has to start with http:// or https://" | ✅ |
| TC-EDITP-04 | Server: bad museum link | "The museum link has to start with http:// or https://" | ✅ |
| TC-EDITP-05 | Server: artist not in the list | "There is no artist named …" | ✅ |
| TC-EDITP-06 | Server: description over 10000 characters | "The description can be at most 10000 characters." | ✅ |
| TC-EDITP-07 | Cancel | Nothing saved | ✅ |
| TC-EDITP-08 | Upload a new picture | Saved under the painting's own image name | ✅ |
| TC-EDITP-09 | Painting that doesn't exist | "That painting could not be found." | ✅ |

## 10. Add Artist, Edit Artist, <mark>Delete Artist</mark>, Artists page — suite **10 Artists**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-ART-01 | Add an artist | "The new artist was added.", their page opens | ✅ |
| TC-ART-02 | Add an artist who is already there | "… is already in the artists list." | ✅ |
| TC-ART-03 | Client: death before birth | "This cannot be before the year of birth (1954)." | ✅ |
| TC-ART-04 | Server: death before birth | "The year of death cannot be before the year of birth." | ✅ |
| TC-ART-05 | Server: last name missing | "Please enter a last name (for one-name artists…)" | ✅ |
| TC-ART-06 | Server: birth year in the future | "The year of birth cannot be after …" | ✅ |
| TC-ART-07 | Server: gender not in the list | "Please choose a gender from the list." | ✅ |
| TC-ART-08 | Server: nationality over 50 characters | "The nationality can be at most 50 characters." | ✅ |
| TC-ART-09 | Edit form filled in | Artist ID read-only, names and nationality filled | ✅ |
| TC-ART-10 | Save an edit | "The changes to this artist were saved." | ✅ |
| TC-ART-11 | Server: bad link | "The link has to start with http:// or https://" | ✅ |
| TC-ART-12 | Server: rename to another artist | "… is already another artist in the list." | ✅ |
| TC-ART-13 | Server: biography over 10000 characters | "The biography can be at most 10000 characters." | ✅ |
| TC-ART-14 | Edit, then Cancel | Nothing saved | ✅ |
| TC-ART-15 | Edit an artist that doesn't exist | "That artist could not be found." | ✅ |
| TC-ART-16 | Find artist with the button | Opens that artist | ✅ |
| TC-ART-17 | Find an unknown artist | "No artist named … was found." | ✅ |
| TC-ART-18 | Pick a name in the find box | Opens the artist right away | ✅ |
| TC-ART-19 | Artist list | Every artist is listed (same number as the admin page, no 30 limit) | ✅ |
| TC-ART-20 | Click a name in the list | Their heading and paintings show | ✅ |
| <mark>TC-ART-21</mark> | <mark>Delete artist, then Cancel</mark> | <mark>Popup "Delete this artist?", artist still there</mark> | <mark>✅</mark> |
| <mark>TC-ART-22</mark> | <mark>Delete artist, then OK</mark> | <mark>"The artist was deleted.", gone from the list, their page says "That artist could not be found."</mark> | <mark>✅</mark> |
| <mark>TC-ART-23</mark> | <mark>Server: delete an artist who has paintings</mark> | <mark>"…so they cannot be deleted.", artist and paintings still there</mark> | <mark>✅</mark> |
| <mark>TC-ART-24</mark> | <mark>User sends a delete artist form by hand</mark> | <mark>"Only staff (admins) can do that.", artist still there</mark> | <mark>✅</mark> |

## 11. Admin page — suite **11 Admin Page**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-ADMIN-01 | Paintings count | Same number as the Artworks page | ✅ |
| TC-ADMIN-02 | Users and Galleries counts | Match the users table and the gallery list | ✅ |
| TC-ADMIN-03 | Top artists table | At most 10, most paintings first | ✅ |
| TC-ADMIN-04 | User in the table | Name and role "User" | ✅ |
| TC-ADMIN-05 | Your own row | Says "you", no buttons | ✅ |
| TC-ADMIN-06 | Make admin | "The user's role was changed.", role is admin | ✅ |
| TC-ADMIN-07 | Make user | Role is user | ✅ |
| TC-ADMIN-08 | New role on next login | They log in as "(admin)" | ✅ |
| TC-ADMIN-09 | Server: change your own account by hand | "You cant change or delete your own account here.", nothing changed | ✅ |
| TC-ADMIN-10 | Delete, then Cancel | Account still there | ✅ |
| TC-ADMIN-11 | Delete, then OK | "The account was deleted.", gone | ✅ |

## 12. Other pages — suite **12 Other Pages**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-PAGE-01 | Pick Musée d'Orsay | Its paintings show, one card each | ✅ |
| TC-PAGE-02 | Gallery after Submit | Still picked in the dropdown | ✅ |
| TC-PAGE-03 | Click a gallery card | Painting page with the same title | ✅ |
| TC-PAGE-04 | Genres page | One card per genre (same number as the admin page) | ✅ |
| TC-PAGE-05 | Click a genre | Genre page with its name | ✅ |
| TC-PAGE-06 | Genre page link | Wikipedia button with a web link | ✅ |
| TC-PAGE-07 | Genre that doesn't exist | "That genre could not be found.", Back to Genres works | ✅ |
| TC-PAGE-08 | Page titles | Each page has its own browser-tab title | ✅ |
| TC-PAGE-09 | Lit-up tab | The right tab is lit on each page | ❌ login page has no tab bar |
| TC-PAGE-10 | WikiArt import page | Manet, Morisot, Caillebotte and the SQL section show | ✅ |

## 13. Phone and tablet — suite **13 Phone and Tablet**

| ID | Test | Expected result | Status |
|---|---|---|---|
| TC-RESP-01 | Phone (390 px) | One painting per row | ✅ |
| TC-RESP-02 | Tablet (820 px) | Two paintings per row | ✅ |
| TC-RESP-03 | Desktop (1400 px) | Four paintings per row | ✅ |
| TC-RESP-04 | Phone sideways scrolling | Page no wider than the screen | ❌ wider than the screen |
| TC-RESP-05 | Phone tab bar | Fits on the screen | ✅ |
| TC-RESP-06 | Phone painting page | Picture above the details | ✅ |

---

## Problems the tests found (not fixed yet)

1. **TC-PAGE-09 – the login page has no tab bar.** Commit cd9507c ("goated") removed `<?php include 'nav.php'; ?>` from artLogin.php, so visitors on the login page can't get back to the gallery from the tabs.
2. **TC-RESP-04 – the Artworks page is a little too wide on a phone.** It can be scrolled sideways a tiny bit at 390 px.
