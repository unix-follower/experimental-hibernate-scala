package org.example.db.foodb

import jakarta.persistence.{Column, Entity, Id, Table}

import java.time.OffsetDateTime

@Entity
@Table(name = "accession_number")
class AccessionNumber {
    @Id
    var id: Option[Int] = None
    var number: Option[String] = None
    @Column(name = "compound_id")
    var compoundId: Option[Int] = None
    @Column(name = "created_at")
    var createdAt: Option[OffsetDateTime] = None
    @Column(name = "updated_at")
    var updated_at: Option[OffsetDateTime] = None
    @Column(name = "source_id")
    var sourceId: Option[String] = None
    @Column(name = "source_type")
    var sourceType: Option[String] = None
}
