FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3

CMD ["python3", "c", "\
def isHappy(n): \n\
  sum = 0 \n\
  looptest = {1, } \n\
  while(n!=1): \n\
    while(n>0): \n\
      sum = sum + (n%10)*(n%10) \n\
      n = n // 10 \n\
    n = sum \n\
    if(n in looptest): \n\
      break; \n\
    looptest.add(n) \n\
\n\
    sum = 0 \n\
  if(n == 1): \n\
    print(True) \n\
  else: \n\
    print(False) \n\
  return \n\
\n\
isHappy(19) \n\ 
isHappy(2) \n\
"]