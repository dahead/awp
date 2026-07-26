#!/bin/bash

# Default values
DAYS=365
MAX_ITEMS_PER_DAY=10

# Parse parameters
while [[ $# -gt 0 ]]; do
  case $1 in
    --*)
      # Handle --NUMBER format for days and then items
      VAL=${1#--}
      if [[ -z "$FIRST_VAL_SET" ]]; then
        DAYS=$VAL
        FIRST_VAL_SET=1
      else
        MAX_ITEMS_PER_DAY=$VAL
      fi
      shift
      ;;
    *)
      shift
      ;;
  esac
done

echo "Generating test data for $DAYS days, max $MAX_ITEMS_PER_DAY items per day."

WORDS=("apple" "banana" "cherry" "date" "elderberry" "fig" "grape" "honeydew" "kiwi" "lemon" "mango" "nectarine" "orange" "papaya" "quince" "raspberry" "strawberry" "tangerine" "ugli" "vanilla" "watermelon" "xylophone" "yellow" "zebra" "alpha" "bravo" "charlie" "delta" "echo" "foxtrot" "golf" "hotel" "india" "juliet" "kilo" "lima" "mike" "november" "oscar" "papa" "quebec" "romeo" "sierra" "tango" "uniform" "victor" "whiskey" "xray" "yankee" "zulu")
PROJECTS=("work" "personal" "hobby" "urgent" "someday" "coding" "fitness" "home" "finance" "travel")
CONTEXTS=("phone" "computer" "outside" "errands" "online" "offline" "meeting" "desk" "kitchen" "gym")

get_random_description() {
    local num_words=$((RANDOM % 20 + 1))
    local desc=""
    for ((i=0; i<num_words; i++)); do
        desc+="${WORDS[$((RANDOM % ${#WORDS[@]}))]} "
    done
    
    local project=${PROJECTS[$((RANDOM % ${#PROJECTS[@]}))]}
    local context=${CONTEXTS[$((RANDOM % ${#CONTEXTS[@]}))]}
    
    echo "$desc +$project @$context"
}

# Iterate through days
for ((d=0; d<DAYS; d++)); do
    TARGET_DATE=$(date -d "$d days ago" +%Y-%m-%d)
    NUM_ITEMS=$((RANDOM % (MAX_ITEMS_PER_DAY + 1)))
    
    echo "Adding $NUM_ITEMS items for $TARGET_DATE..."
    
    for ((i=0; i<NUM_ITEMS; i++)); do
        DESC=$(get_random_description)
        ./awp --add "$DESC" --date "$TARGET_DATE" > /dev/null
    done
done

echo "Done."
