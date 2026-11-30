# Use Case

This document describes the main use cases of the Campus Onboarding Game.
Each use case represents an interaction between the player and the system.

![Use Case Diagram](diagrams/use-case-diagram.png)

### Use Case: Explore Campus

| Field | Description |
|------|-------------|
| Use Case Name | Explore Campus |
| Actor | Player |
| Description | Player moves around the campus map to discover locations and interactable elements |
| Preconditions | Game has started |
| Postconditions | Player reaches new locations or interaction points |
| Main Flow | 1. Player uses movement keys<br>2. Character moves on map<br>3. Player encounters NPCs or buildings |
| Alternative Flow | Player remains idle |

### Use Case: Enter Building

| Field | Description |
|------|-------------|
| Use Case Name | Enter Building |
| Actor | Player |
| Description | Player enters a building to access indoor scenes |
| Preconditions | Player is near a building entrance |
| Postconditions | Interior scene is loaded |
| Main Flow | 1. Player approaches entrance<br>2. Player presses interact key<br>3. Scene transitions to interior |
| Alternative Flow | Player does not press interact and remains outside |

### Use Case: Talk to NPC

| Field | Description |
|------|-------------|
| Use Case Name | Talk to NPC |
| Actor | Player |
| Description | Player interacts with an NPC to receive information or tasks |
| Preconditions | Player is near an NPC |
| Postconditions | Dialogue is displayed |
| Main Flow | 1. Player approaches NPC<br>2. Player presses interact key<br>3. Dialogue appears |
| Alternative Flow | Player is out of range → no interaction occurs |

### Use Case: Accept Task

| Field | Description |
|------|-------------|
| Use Case Name | Accept Task |
| Actor | Player |
| Description | Player accepts a task offered by an NPC |
| Preconditions | Player is in an active dialogue with an NPC |
| Postconditions | Task is added to the player's objectives |
| Main Flow | 1. NPC presents a task<br>2. Player selects "Accept"<br>3. Task is added to task list |
| Alternative Flow | Player selects "Decline" → no task is assigned |

### Use Case: Complete Task

| Field | Description |
|------|-------------|
| Use Case Name | Complete Task |
| Actor | Player |
| Description | Player fulfills the requirements of a task |
| Preconditions | Task is active |
| Postconditions | Task is marked as completed |
| Main Flow | 1. Player performs required actions<br>2. Player returns to NPC or trigger point<br>3. Task is completed |
| Alternative Flow | Player does not complete requirements → task remains active |

### Use Case: Receive Feedback

| Field | Description |
|------|-------------|
| Use Case Name | Receive Feedback |
| Actor | Player |
| Description | Player receives feedback after completing a task |
| Preconditions | Task has been completed |
| Postconditions | Player is informed about the outcome |
| Main Flow | 1. System evaluates task completion<br>2. Feedback is displayed to player |
| Alternative Flow | Neutral feedback is shown if no clear outcome |

### Use Case: Progress Game

| Field | Description |
|------|-------------|
| Use Case Name | Progress Game |
| Actor | Player |
| Description | Player advances through the onboarding experience by completing tasks |
| Preconditions | One or more tasks are completed |
| Postconditions | New tasks or areas are unlocked |
| Main Flow | 1. Player completes a task<br>2. System unlocks next objective or area |
| Alternative Flow | Player stops playing → no progression |