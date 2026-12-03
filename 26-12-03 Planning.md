[26: 12-03, 3:29 pm]
- If you'd like to run the website yourself, go to `package.json` and there'll (hopefully) be a "run" icon next to the "dev" script. After running, your browser should open it up automatically, otherwise copy and paste the URL specified in the terminal output.


✧ To clarify: I do not imagine we’ll be able to do everything on this list, especially since I don’t really know *how* to do some stuff. ✧ 
✧ But anything is better than nothing, so let’s see how far along we can go. ✧ 

- ###### From my 473 class, here’s a general website schema (may not be the correct word, whatever.):
	- QuoteSys.**Api**: 
		- Communication between frontend (**Web**) and backend(?) (**Buisiness**/**Data**).
	- QuoteSys.**Business**: 
		- Backend (?); Data structures, data services, or other logic.
	- QuoteSys.**Data**: 
		- Database storage/connection.
	- QuoteSys.**Web**: 
		- Frontend; the `HTML` and `.jsx` (and  `.css`) needed to display the info for the user.

- ###### Order of operations, as I see them:
	1. Setup the database and/or database connection (**Data**) so we have the underlying *repository* that everything else will need.
		- Probably SQL hosted via NIU’s turing/hopper server.
	2. Setup the data structures and services needed to *interact* with the database from outside (**Buisiness**).
		- Associate objects, Quote objects; methods to `view`/`add`/`edit`/`delete` objects from the database.
	3. Setup the website *query* system (**Api**)
		- Make sure we can `view`/`add`/`edit`/`delete` data from the database, using these url queries.
		- The way I have seen has been through `fetch()` calls associated with various URLs.
			- examples (this would probably not be everything): 
			- `GET url/associates` query would return a list of the associates (maybe `id`, `name`, etc.)
			- `GET url/associates/{id:int}` query would return the info for a specific associate (`name`, `commission`, etc.), using the associate id.
			- `PUSH url/quotes` with `[{”associateId”: “0”, “quoteId”: “0”}]` query would create a new quote within the database.
			- `PUT url/quotes/{id:int}` with `[{“discount”: 0.05, “line items”: [“garage door”, “potted plant”]}]` query would update the information for a specific quote.
			- `DELETE url/associates/{id:int}` query would remove the specified associate from the database.
		- The above does not *need* to be the way we do this, this is just a method I have seen in action (even if I didn’t implement everything in my own time). 
	4. Setup a running *webpage* (**Web**) to make sure we can see what we are doing.
		- `HTML` to show what we need and `.jsx` needed to process user input and translate those to queries for the **Api**.
		- Obviously, some of this stuff will have to come later; it’s probably best to focus on developer feedback before the client’s UI.

- ###### Once we know that we can communicate between **Web** and **Data**, we can begin to implement things like the login screen, Sales Associate interface, HQ interface, etc.
	5. Setup the mechanisms for data manipulation for *Administration*.
		- Haptic feedback for database changes.
	6. Setup the UI/logic for *Sales Associates*.
		- **Manage Associate Quotes** use-case.
		- Include contact with the *Legacy Customer Database*.
	7. Setup the UI/logic for *HQ*.
		- Both **Review and Edit Quotes** and **Convert Quote to Purchase Order** use-cases fall under this category.
		- Include contact with the *Order Processing System*.
	8. Update the database with the ordered quote.
		- **Organize and Submit Purchase Order** use-case.

- ###### Make sure that a quote can go through the whole process:
	1. *Sales associate* creates a quote.
	2. *Sales associate* “finalizes” a quote.
	3. *HQ* reviews the “finalized” quote, eventually “sanctioning” it.
	4. *HQ* reviews the “sanctioned” quote, eventually turning it into a “purchase order" after *Customer* approval.
	5. Confirm (via *Admin*) that the new quote and it’s info is in the database.

