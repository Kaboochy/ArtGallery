# Art Gallery – Selenium Tests

Browser tests for the Art Gallery site, made the same way as the Task 4D lab:
a **Selenium IDE** project (`artGallery.side`) run in **Firefox**.
Every test and what it checks is listed in [testCases.md](testCases.md).

## Files

| File | What it is |
|---|---|
| `artGallery.side` | The Selenium IDE project: <mark>162 tests</mark> in 14 suites (one test per TC ID in testCases.md, plus Clean Up) |
| `testCases.md` | All test cases: ID, what is checked, expected result, status |

## Before running

1. Start **Apache** and **MySQL** in XAMPP. The site has to open at http://localhost/artwork/artMain.php
2. **setupUsers.php** has to have been opened once (it makes user1–user4 as admins and client1 as a user).

## Running in Selenium IDE (Firefox)

1. Open **Firefox** and click the **Selenium IDE** icon in the toolbar.
2. Click **Open an existing project** and pick `testing/artGallery.side`.
3. At the top left, switch the dropdown from **Tests** to **Test suites**.
4. Click a suite (like **1 Log In**), then click **Run all tests in suite**.
   To run everything, use **Run all** with all the suites showing.
5. Each command turns green when it passes. The **Log** at the bottom ends with
   `'<test name>' completed successfully` or shows the red command that failed.
   Take screenshots of the suite and the log for the report, like in Task 4D.

Run **14 Clean Up** last. It deletes any test accounts and test paintings that are still there.

## How the tests are written

- Boxes are filled with `click` + `executeScript`, because `type` is broken in the Firefox extension (same as Task 4D).
- **Client** tests click the real button so formCheck.js shows its red note under the box (task 7a).
- **Server** tests send the form straight to PHP with `executeScript`, so formCheck.js can't stop it (task 7b).
- Upload tests put a file into the upload box with `executeScript`, because the IDE can't use the file picker.
- Phone and tablet tests show the page in a frame that is 390 px or 820 px wide.
- Tests make their own throwaway data through the site (**Selenium Test …** paintings,
  **seleniumtest…** accounts) and delete it at the end, like Add Book / Delete Book in the lab.
- <mark>A variable inside quotes in `executeScript` does not work: the IDE swaps `${stamp}` for the text
  `arguments[0]`, so `'Selenium Test ${stamp}'` becomes "Selenium Test arguments[0]". Write it outside the
  quotes instead: `'Selenium Test ' + ${stamp}`. Inside a nested function (like `.then(function (picture) {…})`),
  copy it first: `var stamp = ${stamp};`.</mark>

<mark>**14 Clean Up** also deletes the **Zz Seleniumtest…** artists, using the new Delete artist button.</mark>
The site can't delete picture files, so each full run leaves a few **seleniumtest….jpg** files in
`images/art/works/square-medium`. Don't commit those pictures. To tidy up, delete the `seleniumtest….jpg`
files from that folder.

## Known failures (problems in the site, not the tests)

- <mark>~~**TC-PAGE-09** – the login page has no tab bar.~~ Fixed: the tab bar is back on artLogin.php.</mark>
- **TC-RESP-04** – the Artworks page is a little wider than a phone screen.
