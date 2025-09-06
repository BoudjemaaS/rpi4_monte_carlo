import numpy as np
import matplotlib.pyplot as plt
import csv



X = []
Y = []

v1=0
v2=0
v3=0
v4=0




with open('resPiMC_DIST.txt', 'r') as datafile:
    plotting = csv.reader(datafile, delimiter=' ')
    i=0
    for ROWS in plotting:
        X.append(float(ROWS[0]))
        #Y.append(float(ROWS[3]))
        #if i<=4:
          #  v1+=float(ROWS[3])
          #  print(float(ROWS[3]))
        #if i<=9 and i>4:
         #   v2+=float(ROWS[3])
         #   print(float(ROWS[3]))
        #if i<=14 and i>9:
          #  v3+=float(ROWS[3])
         #   print(float(ROWS[3]))
       # if i<=19 and i>14:
          #  v4+=float(ROWS[3])
         #   print(float(ROWS[3]))

        i+=1


#t1=v1/5
#t2=v2/5
#t3=v3/5
#t4=v4/5
#print(v1,v2,v3,v4)
#print(t1,t2,t3,t4)

##XP=[1,2,4,6]
#YP=[t1/t1,t1/t2,t1/t3,t1/t4]

#xl=[1,2,3,4,5,6]
#yl=xl

print(sum(X)/len(X))




#plt.plot(XP, YP,marker="o")
#plt.plot(xl, yl,color='red')

#plt.title('speedup')
#plt.yscale('log')
#plt.xscale('log')
#plt.xlabel('nombre de worker')
#plt.ylabel('speedup')
#plt.show()
