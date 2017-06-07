This page will be used to document the different aspects of the system.
The aim is to break the system down into tasks that individuals can work on.

## Questions Functionality
### Requirements
- The client needs to be able to edit the questions independently and ship it with their next cycle

### Functions
- Convert client documents into format that can be easily parsed (Markdown)
- Load questions from disk
- Display questions on GUI
    - Define format for the data on disk (Need to create the GUI based on these files)
- Define how to link user responses with the data. (If bob enters text for Question A, next time we need to be able to load his response and display it under Question A)

## User Data
### Requirements
- User data needs to be persistent

### Functions
- Load user data from disk
- Save user data to disk
- User data needs to be linked to the GUI elements (What data belongs to which question?)
