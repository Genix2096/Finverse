package com.finverse.exception;

import org.springframework.http.HttpStatus;

public class FinVerseException extends RuntimeException {

    private final HttpStatus status;

    public FinVerseException(String message, HttpStatus status) {
        super(message);
        this.status = status;
    }

    public FinVerseException(String message) {
        this(message, HttpStatus.BAD_REQUEST);
    }

    public HttpStatus getStatus() {
        return status;
    }

    public static FinVerseException notFound(String resource) {
        return new FinVerseException(resource + " not found", HttpStatus.NOT_FOUND);
    }

    public static FinVerseException conflict(String message) {
        return new FinVerseException(message, HttpStatus.CONFLICT);
    }

    public static FinVerseException unauthorized(String message) {
        return new FinVerseException(message, HttpStatus.UNAUTHORIZED);
    }

    public static FinVerseException forbidden(String message) {
        return new FinVerseException(message, HttpStatus.FORBIDDEN);
    }
}
