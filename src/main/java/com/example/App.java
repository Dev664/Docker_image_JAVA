package com.example;

/** A minimal application intended to run in a Docker container. */
public final class App {
    private App() {
    }

    public static void main(String[] args) {
        String name = args.length > 0 ? args[0] : "Docker";
        System.out.printf("Hello, %s! Java application is running inside a container.%n", name);
        System.out.printf("Java version: %s%n", System.getProperty("java.version"));
    }
}
