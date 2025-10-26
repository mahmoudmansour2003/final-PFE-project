@echo off
echo ========================================
echo    HORIZOP ENERGY - USER CREATION TEST
echo ========================================
echo.

REM Set the API base URL
set API_URL=http://localhost:8082

REM Check if backend is running
echo [1/4] Checking if backend is running...
curl -s -o nul -w "%%{http_code}" %API_URL%/api/health > temp_status.txt 2>nul
if %errorlevel% neq 0 (
    echo ERROR: Backend is not running or not accessible at %API_URL%
    echo Please start the backend server first.
    pause
    exit /b 1
)

for /f %%i in (temp_status.txt) do set status=%%i
if "%status%" neq "200" (
    echo WARNING: Backend responded with status %status%
    echo Continuing with tests...
) else (
    echo ✓ Backend is running
)
del temp_status.txt 2>nul

echo.
echo [2/4] Testing User Creation API...
echo.

REM Test 1: Create INSTALLER user
echo --- Test 1: Creating INSTALLER user ---
curl -X POST "%API_URL%/api/admin/users" ^
  -H "Content-Type: application/json" ^
  -d "{\"firstName\":\"John\",\"lastName\":\"Doe\",\"email\":\"john.doe.installer@test.com\",\"password\":\"Test123!@\",\"companyName\":\"Test Installer Co\",\"phoneNumber\":\"+1234567890\",\"role\":\"INSTALLER\",\"installerCertificationNumber\":\"CERT-12345\",\"primaryServiceArea\":\"North America\",\"yearsOfExperience\":5}"

echo.
echo.

REM Test 2: Create DISTRIBUTOR user
echo --- Test 2: Creating DISTRIBUTOR user ---
curl -X POST "%API_URL%/api/admin/users" ^
  -H "Content-Type: application/json" ^
  -d "{\"firstName\":\"Jane\",\"lastName\":\"Smith\",\"email\":\"jane.smith.distributor@test.com\",\"password\":\"Test123$\",\"companyName\":\"Test Distributor Inc\",\"phoneNumber\":\"+1987654321\",\"role\":\"DISTRIBUTOR\",\"primaryDistributionRegion\":\"Europe\",\"estimatedAnnualSalesVolume\":\"1M-5M\",\"numberOfActiveClients\":25}"

echo.
echo.

REM Test 3: Create FINANCIAL_CUSTOMER user
echo --- Test 3: Creating FINANCIAL_CUSTOMER user ---
curl -X POST "%API_URL%/api/admin/users" ^
  -H "Content-Type: application/json" ^
  -d "{\"firstName\":\"Bob\",\"lastName\":\"Johnson\",\"email\":\"bob.johnson.financial@test.com\",\"password\":\"Test123%\",\"companyName\":\"Test Financial Corp\",\"phoneNumber\":\"+1555123456\",\"role\":\"FINANCIAL_CUSTOMER\",\"areaOfInterest\":\"EV Charging Infrastructure\",\"estimatedInvestmentCapital\":\"500K-1M\",\"preferredContactMethod\":\"Email\"}"

echo.
echo.

REM Test 4: Test validation - duplicate email
echo --- Test 4: Testing duplicate email validation ---
curl -X POST "%API_URL%/api/admin/users" ^
  -H "Content-Type: application/json" ^
  -d "{\"firstName\":\"Duplicate\",\"lastName\":\"User\",\"email\":\"john.doe.installer@test.com\",\"password\":\"Test123!@\",\"companyName\":\"Duplicate Co\",\"role\":\"INSTALLER\"}"

echo.
echo.

REM Test 5: Test validation - invalid password
echo --- Test 5: Testing invalid password validation ---
curl -X POST "%API_URL%/api/admin/users" ^
  -H "Content-Type: application/json" ^
  -d "{\"firstName\":\"Invalid\",\"lastName\":\"Password\",\"email\":\"invalid.password@test.com\",\"password\":\"weak\",\"companyName\":\"Invalid Co\",\"role\":\"INSTALLER\"}"

echo.
echo.

REM Test 6: Test validation - missing required fields
echo --- Test 6: Testing missing required fields validation ---
curl -X POST "%API_URL%/api/admin/users" ^
  -H "Content-Type: application/json" ^
  -d "{\"firstName\":\"Missing\",\"lastName\":\"Fields\",\"email\":\"missing.fields@test.com\"}"

echo.
echo.

echo [3/4] Verifying created users...
echo.

REM List all users to verify creation
echo --- Listing all users ---
curl -X GET "%API_URL%/api/admin/users" -H "Content-Type: application/json"

echo.
echo.

echo [4/4] Test Summary
echo ==================
echo.
echo Test completed! Check the responses above for:
echo - Successful user creation (status 200)
echo - Validation error handling (status 400)
echo - Duplicate email prevention
echo - Password complexity validation
echo - Required field validation
echo.
echo If you see any errors, check:
echo 1. Backend server is running on %API_URL%
echo 2. Database is accessible
echo 3. All required fields are provided
echo 4. Email addresses are unique
echo 5. Passwords meet complexity requirements
echo.
echo Press any key to exit...
pause >nul
