SELECT 
    e.First_Name || ' ' || e.Last_Name AS Employee_Full_Name,
    e.Title AS Employee_Job_title,
    DATE_PART('year', AGE(e.Hire_Date, e.Birth_Date)) AS Age,
    m.First_Name || ' ' || m.Last_Name AS Manager_Full_Name,
    m.Title AS Manager_Job_Title
FROM Employees e
LEFT JOIN Employees m
    ON e.Reports_To = m.Employee_ID
ORDER BY Age ASC, Employee_Full_Name ASC;