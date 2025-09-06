JFLAGS=
JC=javac
JVM=java

.SUFFIXES: .java .class

.java.class:
	$(JC) $(JFLAGS) $*.java

CLASSES=Pi.java MasterSocket.java WorkerSocket.java

MAINSHARED=Pi

MAINDISTRIB=MasterSocket

default:classes

classes: $(CLASSES:.java=.class)

run:$(MAINSHARED).class
	$(JVM) $(MAINSHARED)

run-master:$(MAINDISTRIB).class
	$(JVM) $(MAINDISTRIB)
clean:
	rm *.class