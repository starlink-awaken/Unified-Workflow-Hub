#!/bin/bash

# Unified-Workflow-Hub Validation Script
# Validates the project structure and content

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Counters
PASSED=0
FAILED=0
WARNINGS=0

echo "========================================"
echo "Unified-Workflow-Hub Validation"
echo "========================================"
echo ""

# Function to check file existence
check_file() {
    local file=$1
    local description=$2
    
    if [ -f "$file" ]; then
        echo -e "${GREEN}✓${NC} $description"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} $description (missing: $file)"
        ((FAILED++))
    fi
}

# Function to check directory existence
check_dir() {
    local dir=$1
    local description=$2
    
    if [ -d "$dir" ]; then
        echo -e "${GREEN}✓${NC} $description"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} $description (missing: $dir)"
        ((FAILED++))
    fi
}

# Function to check markdown links
check_links() {
    local file=$1
    echo "Checking links in $file..."
    
    # Simple link check (can be enhanced with markdown-link-check)
    local broken_links=$(grep -oE '\[([^\]]+)\]\(([^\)]+)\]' "$file" 2>/dev/null | grep -v "http" | wc -l)
    
    if [ "$broken_links" -eq 0 ]; then
        echo -e "${GREEN}✓${NC} No obvious broken links"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} Found $broken_links potential relative links to verify"
        ((WARNINGS++))
    fi
}

echo "1. Checking project structure..."
echo "--------------------------------"
check_dir "skill" "Skill directory exists"
check_dir "skill/Workflows" "Workflows directory exists"
check_dir "docs" "Docs directory exists"

echo ""
echo "2. Checking required files..."
echo "-----------------------------"
check_file "README.md" "README.md exists"
check_file "CONTRIBUTING.md" "CONTRIBUTING.md exists"
check_file "LICENSE" "LICENSE exists"
check_file "skill/SKILL.md" "SKILL.md exists"

echo ""
echo "3. Checking workflow files..."
echo "-----------------------------"
check_file "skill/Workflows/QuickCheckWorkflow.md" "QuickCheckWorkflow.md exists"
check_file "skill/Workflows/ThinkPlanWorkflow.md" "ThinkPlanWorkflow.md exists"
check_file "skill/Workflows/ExecuteVerifyWorkflow.md" "ExecuteVerifyWorkflow.md exists"
check_file "skill/Workflows/AnalysisPlanWorkflow.md" "AnalysisPlanWorkflow.md exists"
check_file "skill/Workflows/FullCycleWorkflow.md" "FullCycleWorkflow.md exists"

echo ""
echo "4. Checking documentation files..."
echo "----------------------------------"
check_file "docs/ARCHITECTURE.md" "ARCHITECTURE.md exists"
check_file "docs/API_REFERENCE.md" "API_REFERENCE.md exists"
check_file "docs/EXAMPLES.md" "EXAMPLES.md exists"
check_file "docs/PERFORMANCE.md" "PERFORMANCE.md exists"
check_file "docs/TROUBLESHOOTING.md" "TROUBLESHOOTING.md exists"
check_file "docs/FAQ.md" "FAQ.md exists"

echo ""
echo "5. Checking GitHub configuration..."
echo "-----------------------------------"
check_dir ".github" ".github directory exists"
check_dir ".github/workflows" "GitHub Actions workflows exist"
check_dir ".github/ISSUE_TEMPLATE" "Issue templates exist"
check_file ".github/PULL_REQUEST_TEMPLATE.md" "PR template exists"

echo ""
echo "6. Checking SKILL.md content..."
echo "-------------------------------"
if grep -q "PerceptionSystem" skill/SKILL.md && \
   grep -q "ThinkingSystem" skill/SKILL.md && \
   grep -q "PlanningSystem" skill/SKILL.md && \
   grep -q "ExecutionSystem" skill/SKILL.md && \
   grep -q "VerificationSystem" skill/SKILL.md && \
   grep -q "ReflectionSystem" skill/SKILL.md; then
    echo -e "${GREEN}✓${NC} All 6 subsystems documented"
    ((PASSED++))
else
    echo -e "${RED}✗${NC} Missing subsystem documentation"
    ((FAILED++))
fi

echo ""
echo "7. Checking README.md content..."
echo "--------------------------------"
if grep -q "Unified-Workflow-Hub" README.md && \
   grep -q "工作流" README.md; then
    echo -e "${GREEN}✓${NC} README contains required content"
    ((PASSED++))
else
    echo -e "${RED}✗${NC} README missing required content"
    ((FAILED++))
fi

echo ""
echo "8. Running markdown lint..."
echo "--------------------------"
if command -v markdownlint-cli2 &> /dev/null; then
    markdownlint-cli2 "*.md" "docs/*.md" "skill/**/*.md" --quiet && \
        echo -e "${GREEN}✓${NC} Markdown lint passed" || \
        echo -e "${YELLOW}⚠${NC} Markdown lint found issues"
else
    echo -e "${YELLOW}⚠${NC} markdownlint-cli2 not installed, skipping"
    ((WARNINGS++))
fi

echo ""
echo "========================================"
echo "Validation Summary"
echo "========================================"
echo -e "${GREEN}Passed:${NC}   $PASSED"
echo -e "${RED}Failed:${NC}   $FAILED"
echo -e "${YELLOW}Warnings:${NC} $WARNINGS"
echo ""

if [ $FAILED -gt 0 ]; then
    echo -e "${RED}Validation FAILED${NC}"
    exit 1
else
    echo -e "${GREEN}Validation PASSED${NC}"
    exit 0
fi
