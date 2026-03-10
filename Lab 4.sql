--Pa+Grt-A 

--1. Write a scalar function to print "Welcome to DBMS Lab". 
	CREATE OR ALTER FUNCTION FN_PRINT_MSG()
	RETURNS VARCHAR(20)
	AS
	BEGIN
	 RETURN 'WELCOME TO DBMS LAB'
	END
	SELECT DBO.FN_PRINT_MSG()

--2. Write a scalar function to calculate simple interest.  
	CREATE OR ALTER FUNCTION FN_SI(@N INT,@P INT ,@R DECIMAL(3,2))
	RETURNS DECIMAL(6,2)
	AS
	BEGIN
		RETURN (@P+@N+@R)/100
	END
	SELECT DBO.FN_SI(500,2,3) AS SIMPLE_INTEREST

--3. Function to Get Difference in Days Between Two Given Dates 
	CREATE OR ALTER FUNCTION FN_DAY_DIFF(@D1 DATE,@D2 DATE)
	RETURNS INT
	AS
	BEGIN
		RETURN DATEDIFF(DAY,@D1,@D2)
	END
	SELECT DBO.FN_DAY_DIFF('2025-12-30','2025-12-31')

--4. Write a scalar function which returns the sum of Credits for two given CourseIDs. 
	CREATE OR ALTER FUNCTION FN_SUM_CREDIT(@C1 VARCHAR(5),@C2 VARCHAR(5))
	RETURNS INT
	AS
	BEGIN
		DECLARE @SUM INT
		SET @SUM = (SELECT SUM(COURSECREDITS)
			FROM COURSE
			WHERE COURSEID IN (@C1,@C2))
			RETURN @SUM
	END
	SELECT DBO.FN_SUM_CREDIT('CS101','CS201') AS SUM_CREDIT

--5. Write a function to check whether the given number is ODD or EVEN. 
	CREATE OR ALTER FUNCTION FN_CHECK_NUMBER(@NUM INT)
	RETURNS VARCHAR(15)
	AS
	BEGIN
		IF @NUM%2=0
			RETURN 'EVEN'
		RETURN 'ODD'
	END
	SELECT DBO.FN_CHECK_NUMBER(4) AS ANS

--6. Write a function to print number from 1 to N. (Using while loop) 
	CREATE OR ALTER FUNCTION FN_PRINT_1_TO_N(@N INT)
	RETURNS VARCHAR(50)
	AS
	BEGIN
		DECLARE @MSG VARCHAR(50),@I INT
		SET @I=1
		SET @MSG=''
		WHILE (@I<=@N)
			BEGIN
				SET @MSG = @MSG+' '+CAST(@I AS VARCHAR)
				SET @I=@I+1
			END
		RETURN @MSG
	END
	SELECT DBO.FN_PRINT_1_TO_N(10) 

--7. Write a scalar function to calculate factorial of total credits for a given CourseID. 
	CREATE OR ALTER FUNCTION FN_FACTORIAL_COURSECREDIT(@CID VARCHAR(5))
	RETURNS INT
	AS
	BEGIN 
		DECLARE @ANS INT,@N INT,@I INT
			SET @N = (SELECT COURSECREDITS FROM COURSE WHERE COURSEID = @CID)
			SET @ANS = 1
			SET @I=1
			WHILE(@I<=@N)
			BEGIN
				SET @ANS = @ANS * @I
				SET @I=@I+1
			END
		RETURN @ANS
	END
	SELECT DBO. FN_FACTORIAL_COURSECREDIT('CS101') AS FACTORIAL

--8. Write a scalar function to check whether a given EnrollmentYear is in the past, current or future (Case statement)  
	CREATE OR ALTER FUNCTION FN_CHECK_YEAR(@YEAR INT)
	RETURNS VARCHAR(20)
	AS
	BEGIN
	DECLARE @RESULT VARCHAR(200)
		SET @RESULT= CASE
					WHEN @YEAR > YEAR(GETDATE()) THEN 'FUTURE YEAR'
					WHEN @YEAR = YEAR(GETDATE()) THEN 'CURRENT YEAR'
					ELSE 'PAST YEAR'
			END
			RETURN @RESULT
	END
	SELECT DBO.FN_CHECK_YEAR(2024) 

--9. Write a table-valued function that returns details of students whose names start with a given letter. 
	CREATE OR ALTER FUNCTION FN_NAME(@LETTER VARCHAR(3))
	RETURNS TABLE
	AS
		RETURN(SELECT *
				FROM STUDENT
				WHERE STUNAME LIKE @LETTER  + '%')
SELECT * FROM DBO.FN_NAME('R')

--10. Write a table-valued function that returns unique department names from the STUDENT table. 
CREATE OR ALTER FUNCTION FN_DEPARTMENT()
	RETURNS TABLE
	AS
		RETURN(SELECT DISTINCT STUDEPARTMENT
				FROM STUDENT)
SELECT * FROM DBO.FN_DEPARTMENT()

--Part-B 

--11. Write a scalar function that calculates age in years given a DateOfBirth. 
	CREATE OR ALTER FUNCTION FN_AGE(@D1 DATE)
	RETURNS INT
	AS
	BEGIN
		RETURN DATEDIFF(YEAR,@D1,GETDATE())
	END
	SELECT DBO.FN_AGE('2006-03-24') AS AGE

--12. Write a scalar function to check whether given number is palindrome or not. 
	CREATE OR ALTER FUNCTION FN_PALINDROME(@N INT)
	RETURNS VARCHAR(15)
	AS
	BEGIN
		DECLARE @TEMP INT,@REV INT , @SUM INT
		SET @TEMP = @N
		SET @SUM = 0
		WHILE(@N>0)
			BEGIN
			SET	@REV = @N%10
			SET @SUM = (@SUM*10) + @REV
			SET @N=@N/10
			END
		IF (@SUM=@TEMP)
			RETURN 'PALINDROME'
		RETURN 'NOT PALINDROME'
	END
	SELECT DBO.FN_PALINDROME(121)

--13. Write a scalar function to calculate the sum of Credits for all courses in the 'CSE' department. 
	CREATE OR ALTER FUNCTION FN_SUM_CREDITS()
	RETURNS INT
	AS
	BEGIN
	DECLARE @ANS INT
	SET @ANS =(SELECT SUM(COURSECREDITS) FROM COURSE WHERE COURSEDEPARTMENT='CSE')
	RETURN @ANS
	END
	SELECT DBO.FN_SUM_CREDITS() AS SUM_CREDIT

--14. Write a table-valued function that returns all courses taught by faculty with a specific designation. 
	CREATE OR ALTER FUNCTION FN_FAC_COURSE()
	RETURNS TABLE
	AS
	 RETURN(SELECT COURSENAME,FACULTYDESIGNATION 
		FROM COURSE_ASSIGNMENT CA 
		JOIN COURSE C
		ON C.COURSEID=CA.COURSEID 
		JOIN FACULTY F 
		ON F.FACULTYID=CA.FACULTYID 
		GROUP BY FACULTYDESIGNATION,C.COURSENAME)

		SELECT * FROM DBO.FN_FAC_COURSE()

--Part - C 

--15. Write a scalar function that accepts StudentID and returns their total enrolled credits (sum of credits from all active enrollments). 
	CREATE OR ALTER FUNCTION FN_TOTAL_ENROLL(@ID INT)
	RETURNS TABLE
	AS
		RETURN(SELECT SUM(C.COURSECREDITS) AS SUM_COURSE_CREDIT FROM COURSE C
			JOIN ENROLLMENT E
			ON E.COURSEID=C.COURSEID
			WHERE E.STUDENTID=@ID AND E.ENROLLMENTSTATUS='ACTIVE'
			)
			SELECT * FROM DBO.FN_TOTAL_ENROLL(1)
		
--16. Write a scalar function that accepts two dates (joining date range) and returns the count of faculty who joined in that period.
	CREATE OR ALTER FUNCTION FN_COUNT_FAC_DATE_RANGE(@D1 DATE,@D2 DATE)
	RETURNS INT
	AS
	BEGIN
	DECLARE @SUM INT
	SET @SUM = (SELECT COUNT(FACULTYID) FROM FACULTY WHERE FACULTYJOININGDATE BETWEEN @D1 AND @D2)
	RETURN @SUM
	END

	SELECT DBO.FN_COUNT_FAC_DATE_RANGE('2008-01-01','2010-12-31') AS COUNT_FAC_RANGE