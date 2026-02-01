# Parkee Online Receipt - Test Automation

Automated testing for Parkee Online Receipt page using Robot Framework with SeleniumLibrary.

## � Table of Contents

- [Project Structure](#-project-structure)
- [Prerequisites](#-prerequisites)
- [Installation](#-installation)
- [Running Tests](#-running-tests)
- [Configuration](#️-configuration)
- [Test Results](#-test-results)
- [Project Conventions](#-project-conventions)
- [Resources](#-resources)

## 📁 Project Structure

```
automation-technicaltest-parkee/
├── Config/                     # Configuration files
│   ├── browserSetup.robot     # Browser setup & teardown
│   ├── messages.robot         # Validation messages
│   ├── testData.robot         # Test data & expected values
│   └── timeouts.robot         # Timeout configurations
├── Pages/                      # Page Object Model
│   └── OnlineReceipt/         # Online Receipt page
│       ├── el_OnlineReceipt.robot   # Element locators
│       ├── key_OnlineReceipt.robot  # Keywords/actions
│       └── suite_OnlineReceipt.robot # Suite setup
├── Tests/                      # Test cases
│   ├── desktopView/           # Desktop test cases
│   │   └── tc_OnlineReceipt.robot
│   ├── mobileView/            # Mobile test cases (future)
│   └── tabletView/            # Tablet test cases (future)
├── Results/                    # Test execution results
│   ├── log.html              # Detailed test log
│   ├── report.html           # Test summary report
│   └── output.xml            # XML output
├── .venv/                     # Python virtual environment
├── requirements.txt           # Python dependencies
├── Makefile                   # Make commands
├── robot.toml                 # Robot Framework config
└── robotidy.toml             # Robotidy formatter config
```

## 🔧 Prerequisites

- **Python 3.8+**
- **Chrome Browser** (latest version)
- **ChromeDriver** (matching Chrome version)
- **macOS** (tested on macOS)

## 📦 Installation

### 1. Clone Repository
```bash
git clone <repository-url>
cd automation-technicaltest-parkee
```

### 2. Create Virtual Environment
```bash
python3 -m venv .venv
source .venv/bin/activate
```

### 3. Install Dependencies
```bash
pip install -r requirements.txt
```

### 4. Install ChromeDriver
```bash
# Using Homebrew
brew install chromedriver

# Or download manually from:
# https://googlechromelabs.github.io/chrome-for-testing/
```

### 5. Verify Installation
```bash
robot --version
chromedriver --version
```

## 🚀 Running Tests

### Using Makefile (Recommended)

```bash
# Run all tests
make test-receipt

# Run specific test case
make test-receipt ARGS='--test "TC00001*"'

# Run tests with specific tag
make test-receipt ARGS='--include positive'
```

### Using Robot Command Directly

```bash
# Run all test cases
.venv/bin/robot -d Results Tests/desktopView/tc_OnlineReceipt.robot

# Run specific test case
.venv/bin/robot --test "TC00001*" -d Results Tests/desktopView/tc_OnlineReceipt.robot

# Run tests with tag
.venv/bin/robot --include positive -d Results Tests/desktopView/tc_OnlineReceipt.robot

# Run negative tests only
.venv/bin/robot --include negative -d Results Tests/desktopView/tc_OnlineReceipt.robot
```

### Available Make Commands

```bash
make install          # Install dependencies
make test-receipt     # Run online receipt tests
make lint            # Run robocop linter
make format          # Format robot files with robotidy
make clean           # Clean test results
```

## ⚙️ Configuration

### Test Data (`Config/testData.robot`)

Configure test URLs and expected values:

```robotframework
${receiptUrl}               https://r.parkee.app/?l=06R&ps=06R4OL0DACB0
${expectedLocation}         Centrepark Biak
${expectedTransactionCode}  06R4OL0DACB0
${expectedTotalAmount}      IDR 10
```

### Timeouts (`Config/timeouts.robot`)

Adjust wait times if needed:

```robotframework
${delayShort}     10s
${delayMedium}    20s
${delayLong}      30s
```

### Browser Setup (`Config/browserSetup.robot`)

Browser configuration and setup/teardown keywords.

## 📊 Test Results

After test execution, results are saved in `Results/` folder:

- **log.html** - Detailed test execution log with screenshots
- **report.html** - Test summary report with statistics
- **output.xml** - Machine-readable XML output

### Viewing Results

```bash
# Open report in browser
open Results/report.html

# Open detailed log
open Results/log.html
```

## 📝 Project Conventions

### Test Case Structure

All test cases follow **Given-When-Then** pattern:

```robotframework
TC00001: Online Receipt Page Loads Successfully
    [Setup]    Open Receipt Page    ${receiptUrl}
    Given User Has Valid Receipt Barcode
    When User Waits For Page To Load
    Then Online Receipt Page Should Be Loaded Successfully
    [Teardown]    End Website Test Case
```

### File Naming

- `el_*.robot` - Element locators (e.g., `el_OnlineReceipt.robot`)
- `key_*.robot` - Keywords/actions (e.g., `key_OnlineReceipt.robot`)
- `suite_*.robot` - Suite setup (e.g., `suite_OnlineReceipt.robot`)
- `tc_*.robot` - Test cases (e.g., `tc_OnlineReceipt.robot`)

### Variable Naming

- `${txtElementName}` - Text elements
- `${btnElementName}` - Button elements
- `${linkElementName}` - Link elements
- `${iconElementName}` - Icon elements
- `${expectedValue}` - Expected values for assertions

### Test Tags

- `smoke` - Critical smoke tests
- `positive` - Positive test scenarios
- `negative` - Negative test scenarios
- `security` - Security-related tests
- `functional` - Functional tests
- `high` / `medium` / `low` - Priority levels

## 🧪 Test Coverage

### Positive Test Cases (TC00001-TC00023)

- Page load validation
- Receipt header verification
- Fee breakdown calculation
- Parking details display
- Payment information
- Rating system
- Download & share functionality
- Footer elements

### Negative Test Cases (TC00024-TC00030)

- Invalid barcode handling
- Missing parameters
- XSS prevention
- SQL injection prevention
- Input validation
- Error message display

## 🔍 Code Quality

### Linting

```bash
# Run robocop linter
make lint

# Or directly
.venv/bin/robocop Tests/ Pages/
```

### Formatting

```bash
# Format robot files
make format

# Or directly
.venv/bin/robotidy Tests/ Pages/
```

## 🐛 Troubleshooting

### ChromeDriver Version Mismatch

```bash
# Check Chrome version
/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --version

# Download matching ChromeDriver
# https://googlechromelabs.github.io/chrome-for-testing/
```

### Element Not Found

- Check if locator is correct in `el_OnlineReceipt.robot`
- Increase timeout in `Config/timeouts.robot`
- Verify page is fully loaded

### Tests Running Slowly

- Remove unnecessary `Sleep` statements (already optimized)
- Use `Wait Until Element Is Visible` instead of fixed delays
- Check network connection

## 📚 Resources

- [Robot Framework User Guide](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)
- [SeleniumLibrary Documentation](http://robotframework.org/SeleniumLibrary/SeleniumLibrary.html)
- [Robot Framework Best Practices](https://github.com/robotframework/HowToWriteGoodTestCases/blob/master/HowToWriteGoodTestCases.rst)
- [Robocop Linter](https://robocop.readthedocs.io/)

## 📄 License

This project is for technical test purposes.

## 👤 Author

Risdho Aliro Sambada
