#!/bin/bash

echo "$(date)" >> errorlog.txt

listcontents(){

    read -p "Enter a directory or file: " file

    if [ -d "$file" ]; then
    cd $file; ls -l
    else
    echo "<$file> not found" >> errorlog.txt
    echo "==================================================" >> errorlog.txt
    fi

    if [ -f "$file" ] && [ -e "$file" ]; then
    cat "$file"
    else
    echo "<$file> not found" >> errorlog.txt
    echo "==================================================" >> errorlog.txt
    fi

}

countstrings() {
    local file="$1"
    local search_str="$2"
    local output_file="countstrings.txt"

    # Check if file exists
    if [[ ! -f "$file" ]]; then
        echo "Error: File '$file' not found." >&2
        return 1
    fi

    # Write header to output file
    echo "Search results for '$search_str' in file '$file':" > "$output_file"
    echo "---------------------------------------------------" >> "$output_file"

    # Find matching lines with line numbers
    grep -n "$search_str" "$file" >> "$output_file"

    # Count occurrences
    local count
    count=$(grep -c "$search_str" "$file")

    # Append footer to output file
    echo "---------------------------------------------------" >> "$output_file"
    echo "Total occurrences of '$search_str': $count" >> "$output_file"

    echo "Search complete. Results saved in $output_file"
}

# Example usage
read -p "Enter file name: " file_name
read -p "Enter search string: " search_string

countstrings "$peaceoutmofo.txt" "$smooth"


# listcontents    
