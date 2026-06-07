JAVA8 := $(shell brew --prefix openjdk@8)/libexec/openjdk.jdk/Contents/Home

.PHONY: run build fresh clean help

help:
	@echo "Targets:"
	@echo "  make fresh   Clean build then run ArgoUML"
	@echo "  make build   Clean install all modules (no run)"
	@echo "  make run     Run ArgoUML (assumes already built)"
	@echo "  make clean   Clean all build output"

fresh: build run

build:
	JAVA_HOME=$(JAVA8) mvn clean install -DskipTests -Dmdep.skip=true

run:
	JAVA_HOME=$(JAVA8) mvn -pl src/argouml-app exec:java \
		-Dexec.mainClass=org.argouml.application.Main

clean:
	JAVA_HOME=$(JAVA8) mvn clean
