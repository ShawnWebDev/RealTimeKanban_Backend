package com.webdev.kanban.entities;

import java.util.UUID;

public class Comment {
    Long id;
    UUID memberId;
    Long cardId;
    String comment;
}
