with open("assignment1.tex", "r", encoding="utf-8") as f:
    lines = f.readlines()

out = []
i = 0
while i < len(lines):
    line = lines[i]
    if (line.strip() == r"\setcounter{secnumdepth}{-1}"
        and i + 1 < len(lines)
        and r"\newcommand" in lines[i + 1]
        and r"\begin{document}" in lines[i + 1]):
        out.append("\\begin{document}\n")
        i += 2
        continue
    out.append(line)
    i += 1

with open("assignment1.tex", "w", encoding="utf-8") as f:
    f.writelines(out)
print("Fixed.")
