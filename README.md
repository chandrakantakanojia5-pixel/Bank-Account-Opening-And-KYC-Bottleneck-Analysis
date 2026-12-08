# Bank-Account-Opening-And-KYC-Bottleneck-Analysis
SQL Based Project on bank account opening and KYC Bottleneck Analysis to identify KYC bottlenecks, rejection reasons, and branch performance.
# Bank Account Opening & KYC Bottleneck Analysis (MySQL)

## Project Overview
Analyzed bank account opening applications and KYC processes using MySQL to identify operational bottlenecks, document rejection patterns, and branch performance.

## Business Problem
The bank was experiencing delays in account opening and KYC verification. The objective was to identify stages causing delays, understand common rejection reasons, and evaluate branch processing capacity.

## Tools & Technologies
- MySQL
- MySQL Workbench
- SQL Joins
- Subqueries
- Aggregate Functions
- Window Functions

## Key Findings
- Application Review had the highest pending workload, with 120 applications, followed by Document Collection with 82.
- Expired documents (75) were the leading rejection reason, followed by blurred images (67).
- Name mismatch and address mismatch accounted for 63 rejections each.
- All branches were operating below 50% of their processing capacity.

## Business Recommendations
- Improve application review and document collection processes to reduce pending applications.
- Provide clear document submission guidelines to minimize rejections.
- Review branch-level resource allocation to improve processing efficiency.

## Project Files
- `Bank_Account_KYC_Analysis.sql` – SQL queries used for data analysis.
- Project Presentation (`.pptx`) – Project methodology, analysis, and findings.

## Conclusion
The analysis identified key KYC processing bottlenecks and document-related rejection patterns, providing insights that can help improve operational efficiency and account opening turnaround time.
