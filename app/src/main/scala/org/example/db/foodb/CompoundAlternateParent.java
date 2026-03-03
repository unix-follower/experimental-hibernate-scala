package org.example.db.foodb;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;

import java.time.OffsetDateTime;

@Entity
public class CompoundAlternateParent {
    @Id
    private Integer id;
    private String name;
    @Column(name = "compound_id")
    private Integer compoundId;
    @Column(name = "creator_id")
    private Integer creatorId;
    @Column(name = "updater_id")
    private Integer updaterId;
    @Column(name = "created_at")
    private OffsetDateTime createdAt;
    @Column(name = "updated_at")
    private OffsetDateTime updatedAt;
}
