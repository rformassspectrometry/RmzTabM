# Package index

## All functions

- [`MTD-export`](https://rformassspectrometry.github.io/RmzTabM/reference/MTD-export.md)
  : Defining and exporting the mzTab-M metadata table

- [`writeMzTabM()`](https://rformassspectrometry.github.io/RmzTabM/reference/MzTabM-export.md)
  : Export a mzTab-M 2.1 file

- [`readMzTabM()`](https://rformassspectrometry.github.io/RmzTabM/reference/MzTabM-import.md)
  : Import a mzTab-M 2.1 file

- [`MzTabM(`*`<dfmatrix>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/MzTabM.md)
  [`mtd(`*`<MzTabM>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/MzTabM.md)
  [`sml(`*`<MzTabM>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/MzTabM.md)
  [`smf(`*`<MzTabM>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/MzTabM.md)
  [`sme(`*`<MzTabM>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/MzTabM.md)
  : mzTab-M data container

- [`smeCreate()`](https://rformassspectrometry.github.io/RmzTabM/reference/SME-export.md)
  [`smeSort()`](https://rformassspectrometry.github.io/RmzTabM/reference/SME-export.md)
  [`smeIdConfidenceMeasure()`](https://rformassspectrometry.github.io/RmzTabM/reference/SME-export.md)
  [`smeSpectraRefValidator()`](https://rformassspectrometry.github.io/RmzTabM/reference/SME-export.md)
  : Creating the mzTab-M Small Molecule (SME) Table

- [`smfCreate()`](https://rformassspectrometry.github.io/RmzTabM/reference/SMF-export.md)
  [`smfSort()`](https://rformassspectrometry.github.io/RmzTabM/reference/SMF-export.md)
  : Create the mzTab-M Small Molecule Feature (SMF) Table

- [`smlCreate()`](https://rformassspectrometry.github.io/RmzTabM/reference/SML-export.md)
  [`smlSort()`](https://rformassspectrometry.github.io/RmzTabM/reference/SML-export.md)
  [`smlAddStudyVariableColumns()`](https://rformassspectrometry.github.io/RmzTabM/reference/SML-export.md)
  : Creating the mzTab-M Small Molecule (SML) Table

- [`MzTabM(`*`<SummarizedExperiment>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/SummarizedExperiment-mzTab-M.md)
  [`smf(`*`<SummarizedExperiment>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/SummarizedExperiment-mzTab-M.md)
  [`makeSummarizedExperimentFromMzTabM()`](https://rformassspectrometry.github.io/RmzTabM/reference/SummarizedExperiment-mzTab-M.md)
  [`smfCols()`](https://rformassspectrometry.github.io/RmzTabM/reference/SummarizedExperiment-mzTab-M.md)
  :

  Create a mzTab-M file from a `SummarizedExperiment` object

- [`as.CvParameter()`](https://rformassspectrometry.github.io/RmzTabM/reference/as.CvParameter.md)
  : Convert values to CV parameter

- [`mtdAssay()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdAssay.md)
  :

  mzTab-M *assay* metadata information

- [`mtdFields()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdFields.md)
  : Prepare and format information for the mzTab-M metadata section

- [`mtdFromSampleData()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdFromSampleData.md)
  [`sampleCols()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdFromSampleData.md)
  [`msRunCols()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdFromSampleData.md)
  [`assayCols()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdFromSampleData.md)
  : Create the mzTab-M MTD content from a sample data frame

- [`mtdMsRun()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdMsRun.md)
  :

  mzTab-M *ms_run* metadata fields

- [`mtdSample()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdSample.md)
  :

  mzTab-M *sample* metadata information

- [`mtdSkeleton()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdSkeleton.md)
  : Create a skeleton MTD section with general information

- [`mtdSort()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdSort.md)
  : Sort rows in a MTD matrix to match the expected order

- [`mtdStudyVariables()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdStudyVariables.md)
  [`mtdDefineStudyVariables()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdStudyVariables.md)
  :

  mzTab-M *study variables* metadata information

- [`mtdToSampleData()`](https://rformassspectrometry.github.io/RmzTabM/reference/mtdToSampleData.md)
  : Reconstruct a sample data frame from mzTab-M MTD content

- [`mzTabMValidator()`](https://rformassspectrometry.github.io/RmzTabM/reference/mzTabMValidator.md)
  : Validate an mzTab-M file using the official jmztabm-validator

- [`mzTabMValidator_download()`](https://rformassspectrometry.github.io/RmzTabM/reference/mzTabMValidator_download.md)
  : Download the jmztabm-validator binary

- [`parseCvParameter()`](https://rformassspectrometry.github.io/RmzTabM/reference/parseCvParameter.md)
  [`isCvParameter()`](https://rformassspectrometry.github.io/RmzTabM/reference/parseCvParameter.md)
  : Utility functions for CV parameters

- [`se`](https://rformassspectrometry.github.io/RmzTabM/reference/se.md)
  : Quantified LC-MS preprocessing result test data from Metabonaut

- [`setMtdContact(`*`<dfmatrix>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdContact.md)
  [`getMtdContact()`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdContact.md)
  : Add or Update contact Metadata of an mzTab-M MTD section

- [`setMtdCv(`*`<dfmatrix>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdCv.md)
  [`getMtdCv()`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdCv.md)
  : Add or Update Controlled Vocabularies (CV) Metadata of an mzTab-M
  MTD section

- [`setMtdDatabase(`*`<dfmatrix>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdDatabase.md)
  [`getMtdDatabase()`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdDatabase.md)
  : Add or Update Database Metadata of an mzTab-M MTD section

- [`setMtdField(`*`<dfmatrix>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdField.md)
  [`getMtdField()`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdField.md)
  : Add or Update a Metadata Field of an mzTab-M MTD section

- [`setMtdInstrument(`*`<dfmatrix>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdInstrument.md)
  [`getMtdInstrument()`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdInstrument.md)
  : Add, update or get instrument metadata of an mzTab-M MTD section

- [`setMtdProtocol(`*`<dfmatrix>`*`)`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdProtocol.md)
  [`getMtdProtocol()`](https://rformassspectrometry.github.io/RmzTabM/reference/setMtdProtocol.md)
  : Add or Update protocol Metadata of an mzTab-M MTD section
