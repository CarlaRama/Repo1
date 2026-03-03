-- Clausula FROM

SELECT *
FROM Person.Person

SELECT
	FirstName,
	LastName
FROM Person.Person

-- ALIAS
SELECT
	FirstName AS Nombre,
	LastName AS Apellido
FROM Person.Person

-- DISTINCT
SELECT DISTINCT
	LastName AS Apellido
FROM Person.Person

-- WHERE
SELECT *
FROM HumanResources.Employee
WHERE NationalIDNumber = 295847284

SELECT *
FROM HumanResources.Employee
WHERE 
	MaritalStatus = 'S' AND
	Gender = 'M'

/*
S + M -> SI
S + F -> NO
M + M -> NO
M + F -> NO
*/

SELECT *
FROM HumanResources.Employee
WHERE 
	MaritalStatus = 'S' OR
	Gender = 'M'
/*
S + M -> SI
S + F -> SI
M + M -> SI
M + F -> NO
*/

SELECT *
FROM HumanResources.Employee
WHERE 
	(MaritalStatus = 'S' AND Gender = 'M') OR
	OrganizationLevel = 1

SELECT *
FROM HumanResources.Employee
WHERE VacationHours > 95

SELECT *
FROM HumanResources.Employee
WHERE 
	VacationHours >= 60 AND 
	VacationHours <= 62

SELECT *
FROM HumanResources.Employee
WHERE 
	VacationHours BETWEEN 60 AND 62

SELECT *
FROM HumanResources.Employee
WHERE NationalIDNumber = 295847284 OR NationalIDNumber = 245797967 OR NationalIDNumber = 509647174

SELECT *
FROM HumanResources.Employee
WHERE NationalIDNumber IN (295847284, 245797967, 509647174)

SELECT *
FROM HumanResources.Employee
WHERE NationalIDNumber NOT IN (295847284, 245797967, 509647174)

SELECT *
FROM HumanResources.Employee
WHERE 
	NationalIDNumber != 295847284 AND 
	NationalIDNumber != 245797967 AND 
	NationalIDNumber != 509647174

SELECT *
FROM HumanResources.Employee
WHERE BirthDate >= '1990-01-01'

SELECT *
FROM HumanResources.Employee
WHERE JobTitle = 'Senior Tool Designer'

SELECT *
FROM HumanResources.Employee
WHERE JobTitle LIKE 'S%'

SELECT *
FROM HumanResources.Employee
WHERE JobTitle LIKE '%S'

SELECT *
FROM HumanResources.Employee
WHERE JobTitle LIKE '%Designer%'

-- El primer caracter del apellido de las personas sea A, B o C
SELECT 
	FirstName,
	LastName
FROM Person.Person
WHERE LastName LIKE '[ABC]%'

-- El primer caracter del apellido de las personas sea A, B, C, D o E
SELECT 
	FirstName,
	LastName
FROM Person.Person
WHERE LastName LIKE '[A-E]%'

-- El primer caracter del apellido de las personas que no sea A, B, C, D o E
SELECT 
	FirstName,
	LastName
FROM Person.Person
WHERE LastName LIKE '[^A-E]%'

SELECT 
	FirstName,
	LastName
FROM Person.Person
WHERE FirstName LIKE '_e%'

SELECT DISTINCT
	FirstName,
	LastName
FROM Person.Person
WHERE FirstName LIKE '_e_e'

-- ORDER BY
SELECT 
	FirstName,
	LastName
FROM Person.Person
ORDER BY FirstName ASC

SELECT 
	FirstName,
	LastName
FROM Person.Person
ORDER BY FirstName DESC

SELECT 
	FirstName,
	LastName
FROM Person.Person
ORDER BY 
	FirstName ASC, 
	LastName ASC

-- TOP
SELECT TOP 5 *
FROM Person.Person

SELECT TOP 10 PERCENT *
FROM Person.Person

-- CASE

SELECT
	NationalIDNumber AS DNI,
	JobTitle AS TituloTrabajo,
	Gender AS Genero,
	CASE
		WHEN Gender = 'M' THEN 'Masculino'
		WHEN Gender = 'F' THEN 'Femenino'
		ELSE 'Otro'
	END AS Sexo
FROM HumanResources.Employee

-- NULLS
SELECT *
FROM Person.Person
WHERE Title IS NULL

SELECT *
FROM Person.Person
WHERE 
	Title IS NOT NULL AND 
	MiddleName IS NULL