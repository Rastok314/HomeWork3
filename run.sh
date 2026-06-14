#!/bin/bash
set -e

PROJ_ROOT="$(cd "$(dirname "$0")" && pwd)"

case "$1" in

    build_generator)
        echo "=== GENERATOR IS BUILDING ==="
        docker build -t generate_app generator
        ;;

    run_generator)
        echo "=== GENERATOR IS RUNNING ==="
        mkdir -p data
        docker run --rm -v "$PROJ_ROOT/data:/data" generate_app
        ;;

    build_reporter)
        echo "=== REPORTER IS BUILDING ==="
        docker build -t reporter_app analysator
        ;;

    run_reporter)
        echo "=== REPORTER IS RUNNING ==="

        if [ ! -f "$PROJ_ROOT/data/data.csv" ]; then
            echo "ERROR: data/data.csv not found"
            echo "Run ./run.sh run_generator first"
            exit 1
        fi

        docker run --rm -v "$PROJ_ROOT/data:/data" reporter_app
        ;;

    structure)
        echo "=== PROJECT STRUCTURE ==="
        find . -not -path "./.git/*" -not -path "./__pycache__/*" -not -path "./node_modules/*" -not -path "./data/*"
        ;;

    clear_data)
        echo "=== CLEARING DATA ==="
        mkdir -p data
        find data -type f \( -name "*.csv" -o -name "*.html" \) -delete
        ;;

    inside_generator)
        echo "=== GENERATOR CONTAINER DATA ==="
        mkdir -p data
        docker run --rm -v "$PROJ_ROOT/data:/data" --entrypoint ls generate_app -la /data
        ;;

    inside_reporter)
        echo "=== REPORTER CONTAINER DATA ==="
        mkdir -p data
        docker run --rm -v "$PROJ_ROOT/data:/data" --entrypoint ls reporter_app -la /data
        ;;

    *)
        echo "Commands:"
        echo "  ./run.sh build_generator"
        echo "  ./run.sh run_generator"
        echo "  ./run.sh build_reporter"
        echo "  ./run.sh run_reporter"
        echo "  ./run.sh structure"
        echo "  ./run.sh clear_data"
        echo "  ./run.sh inside_generator"
        echo "  ./run.sh inside_reporter"
        exit 1
        ;;
esac