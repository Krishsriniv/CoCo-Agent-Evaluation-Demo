# CoCo Steps for the Returns Desk agent

Run 01\_setup.sql in a Snowsight SQL sheet first. Then open CoCo and follow the steps below in order. Run 02\_eval\_dataset.sql in a SQL sheet at Step 3, once the agent exists. The blog step for each prompt is shown in brackets.

## Step 1. Semantic view (blog Step 2)

Create a semantic view on RETURNS\_DESK\_DB.DEMO.ORDERS for Cortex Analyst. Treat STATUS and CATEGORY as dimensions, AMOUNT as a measure, and add a metric for the number of returned orders.

## Step 2. Agent, first draft (blog Step 3)

Create a Cortex Agent named RETURNS\_DESK\_AGENT in RETURNS\_DESK\_DB.DEMO with one Cortex Analyst tool that uses the semantic view from the previous step. Keep the instructions to one sentence, for example You answer questions about orders and returns.

## Step 3. Load the test set (blog Step 5)- Run this in a sql sheet

Run 02\_eval\_dataset.sql in a SQL sheet, not from CoCo. It creates RETURNS\_DESK\_DB.DEMO.AGENT\_EVALUATION\_DATA. Confirm that it has five rows.

SELECT \* FROM RETURNS\_DESK\_DB.DEMO.AGENT\_EVALUATION\_DATA;

Do not tune the agent yet. Run the evaluation first so that v1 is an honest baseline.

## Step 4. Evaluate the first draft (blog Step 6)

Evaluate RETURNS\_DESK\_DB.DEMO.RETURNS\_DESK\_AGENT against RETURNS\_DESK\_DB.DEMO.AGENT\_EVALUATION\_DATA using answer correctness and logical consistency. Name the run v1\_baseline\_strict.

## Step 5. Improve (blog Step 7)

Show me the questions that scored lowest in v1\_baseline\_strict and explain why. Then update the agent instructions so that revenue counts delivered orders only and questions outside orders and returns are declined.

## Step 6. Evaluate the tuned agent (blog Step 7)

Run the same evaluation again and name the run v1\_tuned. Compare it with v1\_baseline\_strict in a table.

