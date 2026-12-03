

High-level activities:
- [ ] Requirements
	- 4.13 Functional and non-functional requirements 
	- 4.27 Requirements engineering processes
	- 4.30 Requirements elicitation
	- 4.49 Requirements specification 
	- 4.70 Requirements validation
	- 4.74 Requirements change
- [ ] Development
	- 05 — System Modeling
	- 08 — Architectural Design
		- 8.10 architectural design decisions
		- 8.15 architectural views
		- 8.18 architectural patterns
		- 8.36 application architectures
	- 09 — Implementation
- [ ] Validation
	- 10 — Testing
- [ ] Evolution(?)
	- 11 — Evolution

- **software process model**: ~~?~~
[26-12-03, 12:34 am] -- Nick
- Given the nature of the assignment and the imminent due date, (agile) waterfall development is probably what this would be categorized under.

- **app type:** interactive transaction-based app
	- applications that execute on a remote computer and are accessed by users from their own PCs or terminals. these include web applications such as e-commerce applications
- **architectural design**: repository
	- all data in a system is managed in a central repository that is accessible to all system components. components do not interact directly, only through the repository

- **rationale**: 
	- Each interface interacts with the associate and quote database, so we should square that one away first.
	- Once we have the data structures in place, we should design the various methods that we will use to manipulate that data.

##### Associate and Quote Database
Tables:
- **Quote**(<u>QuoteId</u>, <u>AssociateId</u>, <u>CustomerId</u>, <u>LineItemId</u>, <u>SecretNoteId</u>, IsPercent, Discount, Status)
- **Associate**(<u>AssociateId</u>, Name, Passwd, Addr, Commission)
- **LineItem**(<u>LineItemId</u>, Description, Amount)
	- Holds all Line Item information; each Quote has its own LineItemId to differentiate.
- **SecretNote**(<u>SecretNoteId</u>, Description)
	- Holds all Secret Note descriptions; each Quote has its own SecretNoteId to differentiate.

##### Pre-Existing Systems
- Legacy Customer Database
	- An SQL relational database that we’ll need to query for customer information.
	- The `customers` table holds 5 columns, displayed below.
	- When we display customer information, we’ll use `id` as unique identifier and we’ll have to query for `name`, `city`, `street`, and `contact`.
```sql
 use csci467;
 create table customers (
    id int,
    name varchar(50),
    city varchar(50),
    street varchar(50),
    contact varchar(50)
 );
```
- Order Processing System
	- A RESTful webservice

## I’m a programmer, I can’t delete EVERYTHING
###### Options for Software Process Model (from Lecture 02)
- **the waterfall model**:
	- plan-driven model. separate and distinct phases of specification and development 
- **incremental development**:
	- specification, development, and validation are interleaved. may be plan-driven or agile 
- **integration and configuration**:
	- the system is assembled from existing configurable components. may be plan-driven or agile 
###### Options for App Type (from Lecture 01)
- **Stand-alone apps**
	- these are application systems that run on a local computer, such as a PC. they include all necessary functionality and do not need to be connected to a network
- **Interactive transaction-based apps**
	- applications that execute on a remote computer and are accessed by users from their own PCs or terminals. these include web applications such as e-commerce applications
- **Embedded control systems**
	- these are software control systems that control and manage hardware devices. numerically , there are probably more embedded systems than any other type of system
- **Batch processing systems**
	- these are business systems that are designed to process data in large batches. they process large numbers of individual inputs to create corresponding outputs. 
- **Entertainment systems**
	- these are systems that are primarily for personal use and which are intended to entertain the user
- **Systems for modeling and simulation**
	- these are systems that are developed by scientists and engineers to model physical processes or situations, which include many, separate, interacting objects 
- **Data collection systems**
	- these are systems that collect data from their environment using a set of sensors and send that data to other systems for processing
- **Systems of systems**
	- these are systems that are composed of a number of other software systems 
###### Options for architectural design patterns (from Lecture 08):
- **MVC**: 
	- separates presentation and interaction from the system data. the system is structured into 3 logical components that interact with each other. 
		- the *Model* component **manages the system data** and **associated operations** on that data. 
		- the *View* component defines and manages **how the data is presented to the user**. 
		- the *Controller* component manages **user interaction** (e.g., key presses, mouse clicks, etc.) and **passes these interactions** to the *View* and the *Model*
- **Layered**: 
	- organizes the system into layers with related functionality associated with each layer. a layer provides services to the layer above it so the lowest-level layers represent core services that are likely to be used throughout the system 
- **Repository**: 
	- all data in a system is managed in a central repository that is accessible to all system components. components do not interact directly, only through the repository
- **Client-Server**: 
	- in a client-server architecture, the functionality of the system is organized into services, with each service delivered from a separate server. clients are users of these services and access servers to make use of them
- **Pipe-and-Filter**: 
	- the processing of the data in a system is organized so that each processing component (filter) is discrete and carries out one type of data transformation. the data flows (as in a pipe) from one component to another for processing
###### Initial model for Associate and Quote Database:
Objects: 
- Associate
	- \*\*<u>AssociateId</u>\*\*
	- **Name** — string
	- **Passwd** — string
	- Addr — string
	- Commission — double
- Customer — class
	- \*\*<u>CustomerId</u>\*\* — int
	- **Name** — string (50 char limit)
	- Contact — string (50 char limit)
	- Street — string (50 char limit)
	- City — string (50 char limit)
- Quote — class
	- \*\*<u>QuoteId</u>
	- **AssociateId**
	- **CusomerId**
	- LineItems — struct
		- LineDescription — string
		- Amount — double
	- SecretNotes — array
		- NoteDescription — string
	- Discount — struct
		- IsPercent — bool
		- Discount — double
		- Amount — double, related to LineItems->Amount
	- Status
		- either: open, finalized, sanctioned, or ordered
	- Date — time
Methods:
- Add/Edit/Delete/View Associate
- View Customer
- Add/Edit/Delete/View Quote

### 4.27 Requirements Engineering Processes

The requirements engineering process for our Quote System includes the following activities:

- **Requirements Elicitation:** Understand what sales associates, company employees, and administrators need from the system.
- **Requirements Analysis:** Review the requirements and identify what the system needs to do.
- **Requirements Specification:** Document the system's functional and non-functional requirements.
- **Requirements Validation:** Make sure the requirements match the project problem statement and meet the users' needs.
- **Requirements Management:** Update the requirements when changes are needed during development.
