# O3 Standard: Operational Ontology for Oncology

The Operational Ontology for Oncology is a product of the combined effort of physicists, physician, informaticist and other members of  members of several professional societies including the American Association of Physicists in Medicine (AAPM), 
American Society of Radiation Oncologoy (ASTRO), the Canadian Organization of Medical Phyics (COMP), Canadian Association of Radiation Oncology (CARO), and the European Society of Therapeutic Radiation Oncology (ESTRO). 
Each of these professional societies have endorsed the O3 standards. O3 is created, extended and maintainted under the auspicies of the American Association of Medical Physicis (AAPM). All work in coding that supports files supporting promulgation 
of the O3 standard have been created at the University of Michigan. The license protecting use and distribution of O3 is maintained by the Board of Regents of the University of Michigan. 

## Download the O3 standard

Every release of O3 is listed below, newest first. Click a file name to open it on GitHub, then use the **Download raw file** button at the top right of the file to save it. Pre-release versions, open for review, are on the [Downloads page of the O3 website](https://o3standard.net/Home/Downloads).

### Files offered for each release

| File | Contents |
|:--|:--|
| `O3_<date>.json` | The complete ontology: Key Elements with their attributes, standard value lists and relationships. This is the file the O3 website displays. |
| `O3_SQLCreate_<date>.sql` | Table creation script for Microsoft SQL Server: one empty table per Key Element, with one column per attribute. |
| `O3_SQLCreate_StandardValues_<date>.sql` | Standard values script for Microsoft SQL Server: creates the O3StandardValues table and fills it with the allowed values of every attribute that has a standard value list. Recent releases only. |
| `O3_<date>.owl` | The ontology in Web Ontology Language (OWL, RDF/XML format), for ontology tools such as Protégé. |
| `O3_Summary_<date>.txt` | Tab-separated table with one row per attribute: definitions, codes, priority, data type, value list, and mappings to SNOMED CT, NCI Thesaurus and NCI Metathesaurus. Opens in spreadsheet programs. |
| `O3_Relationships_<date>.txt` | Tab-separated list of the relationships between Key Elements, with category and cardinality. |

Not every release has every file. Each release's files are in its own folder under [Releases](Releases).

Releases: [O3_20261106](#o3_20261106) (current) · [O3_20260610](#o3_20260610) · [O3_20250709](#o3_20250709) · [O3_20250128](#o3_20250128) · [O3_20240221](#o3_20240221) · [O3_20220908](#o3_20220908) · [OORO_20220908](#ooro_20220908)

### Current release

#### O3_20261106

| File | Size |
|:--|--:|
| [O3_20261106.json](Releases/O3_20261106/O3_20261106.json) | 710 KB |
| [O3_SQLCreate_20261106.sql](Releases/O3_20261106/O3_SQLCreate_20261106.sql) | 105 KB |
| [O3_SQLCreate_StandardValues_20261106.sql](Releases/O3_20261106/O3_SQLCreate_StandardValues_20261106.sql) | 412 KB |
| [O3_Summary_20261106.txt](Releases/O3_20261106/O3_Summary_20261106.txt) | 426 KB |
| [O3_Relationships_20261106.txt](Releases/O3_20261106/O3_Relationships_20261106.txt) | 29 KB |

<details>
<summary>Release notes</summary>

Total [73] Key Elements with [670] Attributes<br/><br/>Changes relative to release version 20260610 (includes preview versions 20260826 and 20260922):<br/><br/>Added Key Elements: <br/>[DiagStagingBreast]<br/>[DiagStagingBreastMeasurement]<br/>[DiagStagingProstMeasurement]<br/>[TimeLineItem]<br/>[TimeLineItemStatus]<br/>[TimeLineItemStatusPrecursor]<br/><br/>Added Attributes: <br/>[DiagStaging_Histology_ICDO_Description]<br/>[DiagStagingMeasurement_KeyElement_GUID], [DiagStagingHNMeasurement_KeyElement_GUID], [DiagStagingLungMeasurement_KeyElement_GUID], [O3Measurement_KeyElement_GUID]<br/>[RTPlanningStructure_LocInstName]<br/><br/>Attributes updated: <br/>StringCode spelling fixes (9), e.g. [PatientInformation_AlcoholDrinksPerWeek], [DVHCurve_CumulativeDVH], [RTPhaseTargetDose_VolumeName/VolumeDose/DoseUnit]<br/>ValueDataType updates (72): all DateOfRecord attributes are datetime, GUID attributes are uniqueidentifier<br/>Spelling fixes in 12 standard value lists, e.g. Oligopersistence, Erectile Dysfunction, Darolutamide, Avelumab, Mammography<br/>[DiagStaging_Histology_ICDO_Code] name, code, definition and example corrected; [RTPlanningStructure_Name] definition now refers to TG-263<br/><br/>Relationships: <br/>Relationship inconsistencies resolved, with two-sided redundancy for all relationships<br/>Added for Genomics, Radiomics, TimeLine, Breast and Prostate measurement elements, and [RTPhase] associated with [RTTreatedPlan]<br/>Removed: [RTPlanningStructureSet] child of [Patient]; [RTPrescription] associated with [DiagStaging]; [SysTherCourse] associated with [InterventionalProcedure]; [RTPhase] associated with [RTTreatedPlan]

</details>

### Former releases

#### O3_20260610

| File | Size |
|:--|--:|
| [O3_20260610.json](Releases/O3_20260610/O3_20260610.json) | 645 KB |
| [O3_SQLCreate_20260610.sql](Releases/O3_20260610/O3_SQLCreate_20260610.sql) | 65 KB |
| [O3_20260610.owl](Releases/O3_20260610/O3_20260610.owl) | 2.3 MB |
| [O3_Summary_20260610.txt](Releases/O3_20260610/O3_Summary_20260610.txt) | 398 KB |
| [O3_Relationships_20260610.txt](Releases/O3_20260610/O3_Relationships_20260610.txt) | 18 KB |

<details>
<summary>Release notes</summary>

Total [67] Key Elements with [622] Attributes<br/><br/>Changes relative to version 20260603:<br/><br/>Removed KeyElement: <br/>[RTCourseSupportIntervention] <br/><br/>Added Attributes: <br/>[SupportiveMedication_TherapySupport]<br/>[InterventionalProcedure_TherapySupport/TherapySupportType/TherapySupportTypeUsed] <br/>[HCO_SiteImgTrtUnitQA_RegulatoryRequirement]

</details>

#### O3_20250709

| File | Size |
|:--|--:|
| [O3_20250709.json](Releases/O3_20250709/O3_20250709.json) | 521 KB |
| [O3_SQLCreate_20250709.sql](Releases/O3_20250709/O3_SQLCreate_20250709.sql) | 52 KB |
| [O3_20250709.owl](Releases/O3_20250709/O3_20250709.owl) | 1.8 MB |
| [O3_Summary_20250709.txt](Releases/O3_20250709/O3_Summary_20250709.txt) | 321 KB |
| [O3_Relationships_20250709.txt](Releases/O3_20250709/O3_Relationships_20250709.txt) | 16 KB |

<details>
<summary>Release notes</summary>

Add Key element: [Reirradiation Evaluation Dose Volume Histogram Metric] <br/><br/>Add attributes:<br/> PatientTreatmentOutcome_IsBaseline <br/> DiagStaging_IsBaseline <br/> DVHMetric_ComparisonType <br/> ReirradiationEvaluation_DVHMetric_ComparisonType <br/> PatientInformation_HistoryOfTobaccoUse <br/> PatientInformation_HistoryOfECigaretteUse  <br/> <br/> Add some ReferenceSystemForValues <br/>Removed some Relationships

</details>

#### O3_20250128

| File | Size |
|:--|--:|
| [O3_20250128.json](Releases/O3_20250128/O3_20250128.json) | 515 KB |
| [O3_SQLCreate_20250128.sql](Releases/O3_20250128/O3_SQLCreate_20250128.sql) | 51 KB |
| [O3_Summary_20250128.txt](Releases/O3_20250128/O3_Summary_20250128.txt) | 317 KB |
| [O3_Relationships_20250128.txt](Releases/O3_20250128/O3_Relationships_20250128.txt) | 16 KB |

<details>
<summary>Release notes</summary>

Add Key element [Site Unit Utilization Count] <br/><br/>Add Key element [O3Relationship]  <br/><br/>Add more attributes like Image_PatientOrientation and Image_DICOMSeriesUID  <br/><br/>StringCode changes to correct typos and inconsistancies  <br/><br/>and minor changes <br/><br/>Numeric Code matched with O3_20240221.

</details>

#### O3_20240221

| File | Size |
|:--|--:|
| [O3_20240221.json](Releases/O3_20240221/O3_20240221.json) | 481 KB |
| [O3_SQLCreate_20240221.sql](Releases/O3_20240221/O3_SQLCreate_20240221.sql) | 41 KB |
| [O3_Summary_20240221.txt](Releases/O3_20240221/O3_Summary_20240221.txt) | 247 KB |
| [O3_Relationships_20240221.txt](Releases/O3_20240221/O3_Relationships_20240221.txt) | 15 KB |

<details>
<summary>Release notes</summary>

Add in NumericCode for StandardValuesList

</details>

#### O3_20220908

| File | Size |
|:--|--:|
| [O3_20220908.json](Releases/O3_20220908/O3_20220908.json) | 420 KB |

<details>
<summary>Release notes</summary>

Change OORO into O3

</details>

#### OORO_20220908

| File | Size |
|:--|--:|
| [OORO_20220908.json](Releases/OORO_20220908/OORO_20220908.json) | 421 KB |

### Latest OWL file

[LatestOWL/latest_o3standard.owl](LatestOWL/latest_o3standard.owl) is a copy of the OWL file of O3_20260610, the newest release that has an OWL file. Its address stays the same when a newer OWL file replaces it.

## How to cite

All applications of O3 should cite the foundational reference 
Mayo CS, Feng MU, Brock KK, Kudner R, Balter P, Buchsbaum JC, Caissie A, Covington E, Daugherty EC, Dekker AL, Fuller CD, Hallstrom AL, Hong DS, Hong JC, Kamran SC, Katsoulakis E, Kildea J, Krauze AV, Kruse JJ, McNutt T, Mierzwa M, Moreno A, Palta JR, Popple R, Purdie TG, Richardson S, Sharp GC, Satomi S, Tarbox LR, Venkatesan AM, Witztum A, Woods KE, Yao Y, Farahani K, Aneja S, Gabriel PE, Hadjiiski L, Ruan D, Siewerdsen JH, Bratt S, Casagni M, Chen S, Christodouleas JC, DiDonato A, Hayman J, Kapoor R, Kravitz S, Sebastian S, Von Siebenthal M, Bosch W, Hurkmans C, Yom SS, Xiao Y. Operational Ontology for Oncology (O3): A Professional Society-Based, Multistakeholder, Consensus-Driven Informatics Standard Supporting Clinical and Research Use of Real-World Data From Patients Treated for Cancer. Int J Radiat Oncol Biol Phys. 2023 Nov 1;117(3):533-550. doi: 10.1016/j.ijrobp.2023.05.033. Epub 2023 May 26. PMID: 37244628; PMCID: PMC10741247.

GitHub's **Cite this repository** button (from [CITATION.cff](CITATION.cff)) gives this reference in APA and BibTeX formats.

## License

The O3 standard files in this repository are licensed under the Creative Commons Attribution 4.0 International license (CC BY 4.0); see [LICENSE](LICENSE).

## Contact

All communications regarding use of O3 should be directed to cmayo@med.umich.edu  or to the AAPM Big Data Subcommittee (https://www.aapm.org/org/structure/default.asp?committee_code=BDS)
The O3 website provides the tools for reviewing current, future and prior versions of the O3 standard at https://o3standard.net/

## Adding a new release (for maintainers)

1. Create the folder `Releases/O3_<date>/` and add the release's files, named as in the table above. Use the same files as on o3standard.net, so both places offer identical downloads.
2. In this README, move the previous release from **Current release** to the top of **Former releases**, add the new release under **Current release** with its files, sizes and release notes, and add it to the **Releases:** line.
3. If the release has an OWL file, replace `LatestOWL/latest_o3standard.owl` with it and update the version named in `LatestOWL/README.md` and in the "Latest OWL file" section above.
