package com.webdev.kanban.entities;

import java.util.UUID;

public class Column {
    Long id;
    UUID boardId;
    String title;
    int position;
}
