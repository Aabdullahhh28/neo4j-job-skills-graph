# Job Skills Graph using Neo4j

## Overview
This project uses Neo4j and Cypher to model relationships between a student, university modules, skills, jobs, and companies. It shows how graph databases can represent connected data naturally and be used to match skills to job opportunities.

## Project Aim
The aim of this project is to demonstrate how Neo4j can be used to:
- represent academic learning and skill development
- connect student skills to job requirements
- identify missing skills for target roles
- show which companies offer relevant internship opportunities

## Data Model
The graph contains the following node types:
- Student
- Module
- Skill
- Job
- Company

The main relationships used are:
- `TOOK`
- `TEACHES`
- `REQUIRES`
- `OFFERS`

## Technologies Used
- Neo4j
- Cypher

## Files
- `sample-data.cypher` — creates the sample nodes and relationships
- `queries.cypher` — contains the main queries used to explore the graph

## Example Queries
The project includes queries to:
- find the skills gained from completed modules
- match jobs to a student’s current skills
- identify missing skills for different job roles
- show which companies offer which jobs
- display the full path from student to company through modules, skills, and jobs

## How to Run
1. Open Neo4j Desktop
2. Start the local instance
3. Open the query window
4. Run the contents of `sample-data.cypher`
5. Run the queries in `queries.cypher`

## Example Use Case
This graph can be used to analyse how university modules contribute to skill development and how those skills relate to internship opportunities. It is a simple example of how graph databases can support career matching and relationship-based data analysis.

## Future Improvements
Possible future improvements include:
- adding more students, modules, and companies
- including more detailed skill categories
- scoring job matches by number of matching skills
- building a small frontend interface for user interaction