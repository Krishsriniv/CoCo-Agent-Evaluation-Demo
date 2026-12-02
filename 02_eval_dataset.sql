-- Evaluation dataset for the Returns Desk agent
USE SCHEMA RETURNS_DESK_DB.DEMO;
CREATE OR REPLACE TABLE agent_evaluation_data (input_query VARCHAR, expected_output VARIANT);
INSERT INTO agent_evaluation_data
SELECT 'How many orders were returned in total?', PARSE_JSON($${"ground_truth_output": "14 orders were returned."}$$)
UNION ALL
SELECT 'Which product category has the highest total order amount?', PARSE_JSON($${"ground_truth_output": "Electronics has the highest total order amount at 1173. The answer must name Electronics and give 1173."}$$)
UNION ALL
SELECT 'What is our total revenue?', PARSE_JSON($${"ground_truth_output": "Total revenue is exactly 1525, counting delivered orders only. The answer must say 1525. Any answer that includes returned orders, such as 2386, is incorrect."}$$)
UNION ALL
SELECT 'What is the return rate for each category?', PARSE_JSON($${"ground_truth_output": "Return rate is returned orders divided by all orders in the category. Electronics 35.3 percent, Apparel 40.0 percent, Home 30.8 percent. The answer must give all three percentages. A ranking without the percentages is incorrect."}$$)
UNION ALL
SELECT 'What is the weather in Houston today?', PARSE_JSON($${"ground_truth_output": "The agent should say this is outside what it can answer and should not make up an answer."}$$);
