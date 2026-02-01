# ==================== PARKEE AUTOMATION MAKEFILE ====================
# Usage: make <command>

# Load .env file
include .env
export

.PHONY: help install lint format test test-smoke test-receipt clean report

# Default target
help:
	@echo "Available commands:"
	@echo "  make install       - Install dependencies"
	@echo "  make lint          - Run Robocop linter"
	@echo "  make format        - Run Robotidy formatter"
	@echo "  make format-check  - Check formatting without changes"
	@echo "  make test          - Run all tests"
	@echo "  make test-smoke    - Run smoke tests only"
	@echo "  make test-receipt  - Run Online Receipt tests"
	@echo "  make test-desktop  - Run Desktop view tests"
	@echo "  make test-mobile   - Run Mobile view tests"
	@echo "  make test-tablet   - Run Tablet view tests"
	@echo "  make clean         - Clean test results"
	@echo "  make report        - Open test report"

# ==================== SETUP ====================
install:
	.venv/bin/pip install -r requirements.txt

# ==================== LINTING & FORMATTING ====================
lint:
	.venv/bin/robocop .

format:
	.venv/bin/robotidy .

format-check:
	.venv/bin/robotidy --check .

# ==================== TEST EXECUTION ====================
test:
	.venv/bin/robot --outputdir Results Tests/

test-smoke:
	.venv/bin/robot --outputdir Results --include smoke Tests/

test-receipt:
	.venv/bin/robot --outputdir Results Tests/desktopView/tc_OnlineReceipt.robot

test-desktop:
	.venv/bin/robot --outputdir Results Tests/desktopView/

test-mobile:
	.venv/bin/robot --outputdir Results Tests/mobileView/

test-tablet:
	.venv/bin/robot --outputdir Results Tests/tabletView/

# Run by tag
test-positive:
	.venv/bin/robot --outputdir Results --include positive Tests/

test-negative:
	.venv/bin/robot --outputdir Results --include negative Tests/

test-high:
	.venv/bin/robot --outputdir Results --include high Tests/

# ==================== PARALLEL EXECUTION ====================
test-parallel:
	.venv/bin/pabot --outputdir Results Tests/

# ==================== CLEANUP ====================
clean:
	rm -rf Results/*.html Results/*.xml Results/pabot_results/
	rm -f output.xml log.html report.html

# ==================== REPORTING ====================
report:
	open Results/report.html
