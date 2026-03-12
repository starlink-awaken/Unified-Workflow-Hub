#!/bin/bash

# Unified-Workflow-Hub Benchmark Script
# Runs performance benchmarks for workflows

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
SAMPLES=${SAMPLES:-10}
WARMUP=${WARMUP:-3}
OUTPUT_DIR="./benchmark-results"

echo "========================================"
echo "Unified-Workflow-Hub Benchmark"
echo "========================================"
echo ""
echo "Configuration:"
echo "  Samples: $SAMPLES"
echo "  Warmup:  $WARMUP"
echo "  Output:  $OUTPUT_DIR"
echo ""

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Function to measure execution time
measure_time() {
    local workflow=$1
    local input=$2
    
    local start_time=$(date +%s%N)
    
    # Simulate workflow execution (replace with actual calls)
    sleep 0.1
    
    local end_time=$(date +%s%N)
    local elapsed=$(( (end_time - start_time) / 1000000 )) # Convert to milliseconds
    
    echo $elapsed
}

# Function to run benchmark for a workflow
run_benchmark() {
    local workflow=$1
    local description=$2
    
    echo -e "${BLUE}Running benchmark:${NC} $workflow"
    echo "  Description: $description"
    
    local times=()
    
    # Warmup
    echo "  Warming up..."
    for ((i=1; i<=WARMUP; i++)); do
        measure_time "$workflow" "warmup" > /dev/null
    done
    
    # Run samples
    echo "  Running $SAMPLES samples..."
    for ((i=1; i<=SAMPLES; i++)); do
        local time=$(measure_time "$workflow" "sample")
        times+=($time)
        echo -ne "  \r  Progress: $i/$SAMPLES (latest: ${time}ms)"
    done
    echo ""
    
    # Calculate statistics
    local sum=0
    local min=${times[0]}
    local max=${times[0]}
    
    for t in "${times[@]}"; do
        sum=$((sum + t))
        if [ $t -lt $min ]; then min=$t; fi
        if [ $t -gt $max ]; then max=$t; fi
    done
    
    local avg=$((sum / SAMPLES))
    
    # Sort for percentiles
    IFS=$'\n' sorted=($(sort -n <<<"${times[*]}")); unset IFS
    
    local p50_idx=$(( (SAMPLES * 50) / 100 ))
    local p95_idx=$(( (SAMPLES * 95) / 100 ))
    local p99_idx=$(( (SAMPLES * 99) / 100 ))
    
    local p50=${sorted[$p50_idx]}
    local p95=${sorted[$p95_idx]}
    local p99=${sorted[$p99_idx]}
    
    # Output results
    echo -e "${GREEN}  Results:${NC}"
    echo "    Min:    ${min}ms"
    echo "    Max:    ${max}ms"
    echo "    Avg:    ${avg}ms"
    echo "    P50:    ${p50}ms"
    echo "    P95:    ${p95}ms"
    echo "    P99:    ${p99}ms"
    echo ""
    
    # Save to file
    local timestamp=$(date +%Y%m%d-%H%M%S)
    local output_file="$OUTPUT_DIR/${workflow//\//_}-${timestamp}.json"
    
    cat > "$output_file" << EOF
{
  "workflow": "$workflow",
  "description": "$description",
  "timestamp": "$(date -Iseconds)",
  "configuration": {
    "samples": $SAMPLES,
    "warmup": $WARMUP
  },
  "results": {
    "min": $min,
    "max": $max,
    "avg": $avg,
    "p50": $p50,
    "p95": $p95,
    "p99": $p99
  },
  "samples": [$(IFS=,; echo "${times[*]}")]
}
EOF
    
    echo "  Results saved to: $output_file"
    echo ""
}

# Run benchmarks for each workflow
echo "========================================"
echo "Starting Benchmarks"
echo "========================================"
echo ""

run_benchmark "QuickCheckWorkflow" "快速检查工作流"
run_benchmark "ThinkPlanWorkflow" "思考规划工作流"
run_benchmark "ExecuteVerifyWorkflow" "执行验证工作流"
run_benchmark "AnalysisPlanWorkflow" "分析规划工作流"
run_benchmark "FullCycleWorkflow" "完整流程工作流"

# Generate summary report
echo "========================================"
echo "Generating Summary Report"
echo "========================================"
echo ""

summary_file="$OUTPUT_DIR/summary-$(date +%Y%m%d-%H%M%S).md"

cat > "$summary_file" << EOF
# Benchmark Summary Report

Generated: $(date)

## Configuration

- Samples: $SAMPLES
- Warmup: $WARMUP

## Results Summary

| Workflow | Min | Max | Avg | P50 | P95 | P99 |
|----------|-----|-----|-----|-----|-----|-----|
EOF

for result_file in "$OUTPUT_DIR"/*.json; do
    if [ -f "$result_file" ]; then
        workflow=$(grep -o '"workflow": "[^"]*"' "$result_file" | cut -d'"' -f4)
        min=$(grep -o '"min": [0-9]*' "$result_file" | cut -d' ' -f2)
        max=$(grep -o '"max": [0-9]*' "$result_file" | cut -d' ' -f2)
        avg=$(grep -o '"avg": [0-9]*' "$result_file" | cut -d' ' -f2)
        p50=$(grep -o '"p50": [0-9]*' "$result_file" | cut -d' ' -f2)
        p95=$(grep -o '"p95": [0-9]*' "$result_file" | cut -d' ' -f2)
        p99=$(grep -o '"p99": [0-9]*' "$result_file" | cut -d' ' -f2)
        
        echo "| $workflow | ${min}ms | ${max}ms | ${avg}ms | ${p50}ms | ${p95}ms | ${p99}ms |" >> "$summary_file"
    fi
done

echo "" >> "$summary_file"
echo "## Detailed Results" >> "$summary_file"
echo "" >> "$summary_file"
echo "See individual JSON files for detailed results." >> "$summary_file"

echo "Summary report saved to: $summary_file"
echo ""

echo "========================================"
echo "Benchmark Complete"
echo "========================================"
