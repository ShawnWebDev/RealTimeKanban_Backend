package com.webdev.kanban.entities;

import java.util.UUID;

public class Card {
    Long id;
    Long columnId;
    UUID assignedMemberId;
    String title;
    String description;
    Enum<Priority> priority;
    double position;
    int version;
}
