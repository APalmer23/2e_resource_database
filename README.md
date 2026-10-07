# The purpose of this project is to provide a collaborative resource database for students, parents, and educators, to access vetted sources about Twice-Exceptionality (2e). Resources include accomodation strategies, identification and testing guidance, local support programs, and recommended reading.

## Use Cases
* As a user, I need to be able to identify myself as a student, parent, or educator.
* As a user, I need to be able to filter resources by category, tag, district, role relevance, and keyword.
* As a user, I need to be able to sort resources by date.
* As a user, I need to be able to see relevant information about resources when selected.
* As a user, I need to be able to submit new resources.
* As a user, I need to be able to save resources.
* As a user, I need to see the status of submitted resources.
* As a user, I need to be able to contact/give feedback to admin.
* As an admin, I need to be able to view feedback from users.
* As an admin, I need to be able to approve, edit, and reject pending submissions.
* As an admin, I need to be able to see analytics involving views, resources, users, and submissions.
* As an admin, I need to be able to manage filter conditions.
* As an admin, I need to be able to update resources.

## Business Rules
* One user may save multiple resources
* One resource may have multiple tabs
* One resource may have many views
* Every user has exactly one role (student, parent, educator, or admin)
* Only admin can access analytics
* Only admin can approve/reject and edit resources
* Any user can submit a resource
* Every submission defaults to pending
* Only approved submissions are visible to search
* Resources cannot be edited by non-admin after submission
* Every resource must have one category which exists in Categories
* Every resource must have a valid link or file

## Data Dictionary
### 1. `users`
Stores user profile information, authentication constraints, and system roles.

| Column Name | Data Type | Constraints / Attributes | Description |
| :--- | :--- | :--- | :--- |
| **id** | `integer` | Primary Key, Auto-increment | Unique identifier for each user. |
| **name** | `varchar(100)` | Not Null | Full name of the user. |
| **email** | `varchar(255)` | Not Null, Unique, Regex Check | User's email address. |
| **user_role** | `varchar(8)` | Not Null, Case-insensitive Check | System permissions. Must be: `student`, `parent`, `educator`, or `admin`. |
| **district** | `varchar(64)` | Nullable | School district associated with the user, if applicable. |
| **date_joined**| `timestamp` | Not Null, Default: `now()` | The date and time the user account was created. |

### 2. `categories`
Broad classifications used to organize the uploaded resources.

| Column Name | Data Type | Constraints / Attributes | Description |
| :--- | :--- | :--- | :--- |
| **id** | `integer` | Primary Key, Auto-increment | Unique identifier for the category. |
| **name** | `varchar(100)` | Not Null, Unique | The descriptive name of the category (e.g., "IEP/504 Strategies"). |

### 3. `tags`
Granular keywords used for filtering and searching resources.

| Column Name | Data Type | Constraints / Attributes | Description |
| :--- | :--- | :--- | :--- |
| **id** | `integer` | Primary Key, Auto-increment | Unique identifier for the tag. |
| **name** | `varchar(50)` | Not Null, Unique | Tag label (e.g., "executive function"). |

### 4. `resources`
The core educational assets submitted to the platform.

| Column Name | Data Type | Constraints / Attributes | Description |
| :--- | :--- | :--- | :--- |
| **id** | `integer` | Primary Key, Auto-increment | Unique identifier for the resource. |
| **title** | `varchar(60)` | Not Null | Title or headline of the resource. |
| **description**| `text` | Not Null | Summary of the resource. |
| **link** | `varchar(512)` | Not Null, Regex Check | URL to the resource. Validates standard HTTP/HTTPS link formats. |
| **category_id**| `integer` | Not Null, Foreign Key | References `categories(id)`. Category this resource belongs to. |
| **submitted_by**| `integer` | Not Null, Foreign Key | References `users(id)`. User who submitted the resource. |
| **district** | `varchar(64)` | Nullable | Targets the resource to a specific school district, if applicable. |
| **status** | `varchar(8)` | Not Null, Default: `pending` | Content moderation status. Allowed: `pending`, `approved`, `rejected`. |
| **date_added** | `timestamp` | Not Null, Default: `now()` | The date and time the resource was uploaded. |
| **views** | `integer` | Not Null, Default: `0` | All-time view count tracker for basic analytics. |

### 5. `feedback`
Stores textual user evaluations or reviews for admin left on specific resources.

| Column Name | Data Type | Constraints / Attributes | Description |
| :--- | :--- | :--- | :--- |
| **id** | `integer` | Primary Key, Auto-increment | Unique identifier for the feedback entry. |
| **user_id** | `integer` | Not Null, Foreign Key | References `users(id)`. The user providing the review. |
| **resource_id**| `integer` | Not Null, Foreign Key | References `resources(id)`. The resource being evaluated. |
| **feedback** | `text` | Not Null | Text content of the comment or review. |
| **date_submitted**| `timestamp`| Not Null, Default: `now()` | Date and time the review was posted. |
| **status** | `boolean` | Nullable | Flag indicating moderation status (e.g., adressed/not adressed). |

### 6. `resource_views`
Granular historical logs mapping every instance of a user viewing a resource.

| Column Name | Data Type | Constraints / Attributes | Description |
| :--- | :--- | :--- | :--- |
| **id** | `integer` | Primary Key, Auto-increment | Unique identifier for the resource view. |
| **resource_id**| `integer` | Not Null, Foreign Key | References `resources(id)`. The viewed resource. |
| **date_viewed** | `timestamp` | Not Null, Default: `now()` | Exact timestamp of the view. |
| **user_role** | `varchar(10)` | Not Null, Check Constraint | Role of the viewer: `student`, `parent`, `educator`, `admin`, or `anonymous`. |

### 7. `resource_tags`
Junction table managing the many-to-many relationship between resources and tags.

| Column Name | Data Type | Constraints / Attributes | Description |
| :--- | :--- | :--- | :--- |
| **resource_id**| `integer` | Composite PK, Foreign Key | References `resources(id)`. |
| **tag_id** | `integer` | Composite PK, Foreign Key | References `tags(id)`. |

### 8. `saved_resources`
Tracks instances where users save a resource for later access.

| Column Name | Data Type | Constraints / Attributes | Description |
| :--- | :--- | :--- | :--- |
| **save_id** | `integer` | Primary Key, Auto-increment | Unique identifier for the saved resource. |
| **user_id** | `integer` | Not Null, Foreign Key | References `users(id)`. The user who saved it. |
| **resource_id**| `integer` | Not Null, Foreign Key | References `resources(id)`. The saved resource. |
| **date_saved** | `timestamp` | Not Null, Default: `now()` | The timestamp indicating when it was saved. |

## Entity Relationship Diagram

![](2e_ERD.png)
