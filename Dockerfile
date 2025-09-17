FROM ubuntu:latest
RUN apt-get update
RUN apt-get install -y python3

CMD ["python3","-c","\
def isHappy(n):\n\
    dup = set()\n\
    while n != 1 and n not in dup:\n\
        dup.add(n)\n\
        total = 0\n\
        for i in str(n):\n\
            total += int(i) ** 2\n\
        n = total\n\
    return n == 1\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]