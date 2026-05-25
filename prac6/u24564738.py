import sys
import re
 
def main():
    if len(sys.argv) != 3:
        print("Usage: python u24564738.py <input_file> <word>")
        sys.exit(1)
 
    filename = sys.argv[1]
    word = sys.argv[2].lower()
 
    try:
        with open(filename, 'r') as f:
            lines = f.readlines()
    except FileNotFoundError:
        print("None found")
        sys.exit(0)
 
    results = []
 
    for line in lines:
        line = line.strip()
        if not line:
            continue
 
        match = re.match(r'^(\d+),\s+(.+)$', line)
        if not match:
            continue
 
        student_number = int(match.group(1))
        full_name = match.group(2).strip()
 
        # Last name is the final word in the name
        parts = full_name.split()
        if parts:
            last_name = parts[-1].lower()

        if last_name > word:
            results.append(student_number)
 
    if not results:
        print("None found")
    else:
        for num in sorted(results):
            print(num)
 
if __name__ == "__main__":
    main()
 