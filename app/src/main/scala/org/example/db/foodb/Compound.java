package org.example.db.foodb;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class Compound {
    @Id
    private Integer id;
    @Column(name = "public_id")    
    private String publicId;
    private String name;
    @Column(name = "moldb_iupac")    
    private String moldbIupac;
    private String state;
    @Column(name = "annotation_quality")    
    private String annotationQuality;
    private String description;
    @Column(name = "cas_number")    
    private String casNumber;
    @Column(name = "moldb_inchikey")
    private String moldbInchKey;
    @Column(name = "moldb_inchi")    
    private String moldbInchi;
    @Column(name = "moldb_smiles")    
    private String moldbSmiles;
    @Column(name = "moldb_mono_mass")    
    private String moldbMonoMass;
    @Column(name = "kingdom")    
    private String kingdom;
    @Column(name = "superklass")    
    private String superKlass;
    @Column(name = "klass")    
    private String klass;
    @Column(name = "subklass")    
    private String subKlass;
}
