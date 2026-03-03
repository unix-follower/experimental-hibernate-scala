CREATE TABLE anatomy (
  -- TODO: add primary key
  -- id VARCHAR(255) PRIMARY KEY NOT NULL,
  type VARCHAR(255), -- TODO: add self-ref
  type_anatomy_entity VARCHAR(255),
  preferred_label VARCHAR(255),
  alternative_label VARCHAR(255),
  is_discussed_by VARCHAR(255), -- TODO: add ref to Patent
  see_also_bto VARCHAR(255),
  see_also_caloha VARCHAR(255),
  see_also_chembl VARCHAR(255),
  see_also_efo VARCHAR(255),
  see_also_mesh VARCHAR(255),
  see_also_ncit VARCHAR(255),
  see_also_uberon VARCHAR(255)
);

CREATE TABLE author (
  -- TODO: add primary key
  type VARCHAR(255),  -- TODO: add self-ref
  family_name VARCHAR(255),
  given_name VARCHAR(255),
  formatted_name VARCHAR(255),
  organization_name VARCHAR(255),
  has_uid VARCHAR(255),
  source VARCHAR(255)
);

CREATE TABLE compound (
  identifier VARCHAR(255) PRIMARY KEY NOT NULL,
  -- name VARCHAR(1024) NOT NULL,
  preferred_label VARCHAR(1024) NOT NULL,
  has_role VARCHAR(255),
  is_active_ingredient_of_snomedct VARCHAR(255),
  is_active_ingredient_of_ndfrt VARCHAR(255),
  is_isotopologue_of VARCHAR(255),
  is_stereoisomer_of VARCHAR(255),
  has_component_with_uncharged_counterpart VARCHAR(255),
  has_same_connectivity_as VARCHAR(255),
  has_parent VARCHAR(255),
  type VARCHAR(255),
  type_chebi VARCHAR(255),
  type_ndfrt VARCHAR(255),
  type_ncit VARCHAR(255),
  type_snomedct VARCHAR(255),
  CONSTRAINT fk_compound_is_isotopologue_of FOREIGN KEY (is_isotopologue_of) REFERENCES compound ON DELETE SET NULL (is_isotopologue_of),
  CONSTRAINT fk_compound_is_stereoisomer_of FOREIGN KEY (is_stereoisomer_of) REFERENCES compound ON DELETE SET NULL (is_stereoisomer_of),
  CONSTRAINT fk_compound_has_component_with_uncharged_counterpart FOREIGN KEY (has_component_with_uncharged_counterpart) REFERENCES compound ON DELETE SET NULL (has_component_with_uncharged_counterpart),
  CONSTRAINT fk_compound_has_same_connectivity_as FOREIGN KEY (has_same_connectivity_as) REFERENCES compound ON DELETE SET NULL (has_same_connectivity_as),
  CONSTRAINT fk_compound_has_parent FOREIGN KEY (has_parent) REFERENCES compound ON DELETE SET NULL (has_parent)
);

CREATE TABLE food_additive_substance (
    synonyms TEXT,
    molecular_weight DOUBLE PRECISION,
    molecular_formula VARCHAR(255),
    polar_area DOUBLE PRECISION,
    complexity DOUBLE PRECISION,
    xlogp DOUBLE PRECISION,
    heavy_atom_count INT,
    h_bond_donor_count INT,
    h_bond_acceptor_count INT,
    rotatable_bond_count INT,
    inchi TEXT,
    smiles TEXT,
    inchi_key TEXT,
    iupac_name TEXT,
    exact_mass DOUBLE PRECISION,
    monoisotopic_mass DOUBLE PRECISION,
    charge INT,
    covalent_unit_count INT,
    isotopic_atom_count INT,
    total_atom_stereo_count INT,
    defined_atom_stereo_count INT,
    undefined_atom_stereo_count INT,
    total_bond_stereo_count INT,
    defined_bond_stereo_count INT,
    undefined_bond_stereo_count INT,
    linked_pubchem_literature_count INT,
    linked_pubchem_patent_count INT,
    linked_pubchem_patent_family_count INT,
    mesh_headings TEXT,
    annotation_content TEXT,
    annotation_type_count INT,
    linked_bioassays INT,
    create_date DATE,
    data_source TEXT,
    data_source_category TEXT,
    tagged_by_pubchem TEXT
);
