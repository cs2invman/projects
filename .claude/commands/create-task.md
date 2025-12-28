You are helping create a task template for the Scout project task management system.

**CRITICAL: Focus on WHAT, not HOW**
This task describes WHAT needs to be built from a product/business perspective. DO NOT include technical implementation details, architecture decisions, or specific files/code. The development team will determine HOW to implement it.

**Instructions:**
1. Use the AskUserQuestion tool to interactively gather the following information:
   - Feature/Task Name
   - What problem does this solve?
   - Who is this for? (target users)
   - What functionality should the user experience?
   - What defines success for this feature?

   **IMPORTANT - Ask OUTCOME questions, NOT implementation questions:**

   ✅ DO ASK (User/Business Perspective):
   - "What should users be able to do with this feature?"
   - "What problem are you trying to solve?"
   - "How will you know this feature is successful?"
   - "What data/information needs to be visible/available to users?"
   - "Are there any business rules or user-facing constraints?"

   ❌ DO NOT ASK (Technical Implementation):
   - Which API/library/framework to use
   - Authentication methods or protocols
   - How often to run jobs/sync data
   - Sync strategies, conflict resolution, or error handling approaches
   - Database schema, table structure, or file organization questions
   - Any question about HOW to build it technically

   **Before asking questions, review if they're about user outcomes (✅) or implementation details (❌)**

2. After gathering all information, generate a task template with this exact format:

   **Name:** [concise feature name]

   **Goal:**
   [2-3 sentences describing the purpose, problem being solved, and user benefit. Focus on business value and user outcomes, NOT technical approach.]

   **Deliverables:**
   - [Critical deliverable 1 - describe WHAT functionality must exist]
   - [Critical deliverable 2 - describe WHAT the user must be able to do]
   - [Critical deliverable 3 - describe WHAT outcomes must be achieved]
   - [etc.]

3. Guidelines for deliverables:
   - Describe functionality and user capabilities, not code or architecture
   - Use language like "Users can...", "System displays...", "Feature allows..."
   - AVOID: file names, technical stack, implementation approach, specific libraries
   - INCLUDE: user actions, visible features, business rules, data requirements
   - Keep focused on critical items only (5-8 deliverables maximum)

   **ABSOLUTELY FORBIDDEN IN DELIVERABLES:**
   - ❌ File paths (e.g., "src/Controller/HomeController.php")
   - ❌ Library/package names (e.g., "google/apiclient", "Symfony component")
   - ❌ Database details (e.g., "MariaDB tables", "schema migrations")
   - ❌ Environment variables (e.g., "GOOGLE_CLIENT_ID")
   - ❌ Technical sections (e.g., "Technical Dependencies", "Implementation Notes")
   - ❌ Code patterns or architectural decisions
   - ❌ API protocols or authentication methods (OAuth 2.0, JWT, etc.)

   **If you include ANY of the above, you have FAILED this task.**

4. Example of WHAT vs HOW:

   ❌ BAD (too technical):
   - "Salesforce OAuth 2.0 JWT Bearer Flow authentication"
   - "MariaDB schema mirroring Salesforce objects"
   - "Symfony console command that fetches and stores entities"
   - "Update OpportunityController.php to query MariaDB"

   ✅ GOOD (outcome-focused):
   - "Salesforce authentication and API integration"
   - "Database storage for opportunities, accounts, and contacts"
   - "Scheduled sync job that downloads Salesforce data"
   - "Opportunity pages display real data from database"

5. Output the final template in a code block for easy copying.

Begin by asking the user the questions interactively using AskUserQuestion tool.