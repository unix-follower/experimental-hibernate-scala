package org.example.db.foodb;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;

import java.time.OffsetDateTime;

@Entity
public class CompoundExternalDescriptor {
    @Id
    private Integer id;
    @Column(name = "external_id")
    private String externalId;
    private String annotations;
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
