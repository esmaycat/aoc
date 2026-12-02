from collections import*
x,y,z,*_,a,b,c=[x[0]for x in Counter(map(int,open(0))).most_common()]
print(x*y*z,a*b*c)