SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Patient](
     [Patient_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_MRN] [varchar](100) NULL,
     [Patient_AnonPatID] [varchar](100) NULL,
     [Patient_PatIDS] [varchar](100) NULL,
     [Patient_DateOfBirth] [datetime] NULL,
     [Patient_YearOfBirth] [int] NULL,
     [Patient_DateOfDeath] [datetime] NULL,
     [Patient_AgeAtDeath] [float] NULL,
     [Patient_CauseOfDeath] [varchar](100) NULL,
     [Patient_CauseOfDeathAttribution] [varchar](100) NULL,
     [Patient_SexAtBirth] [varchar](100) NULL,
     [Patient_Race] [varchar](100) NULL,
     [Patient_Ethnicity] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Patient_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_Patient] PRIMARY KEY CLUSTERED
   (
      [Patient_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[PatientInformation](
     [PatientInformation_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [PatientInformation_DateOfRecord] [datetime] NULL,
     [PatientInformation_AgeAtRecord] [float] NULL,
     [PatientInformation_VitalStatus] [varchar](100) NULL,
     [PatientInformation_GenderIdentity] [varchar](100) NULL,
     [PatientInformation_HasTobaccoUseHistory] [bit] NULL,
     [PatientInformation_HistoryOfTobaccoUse] [varchar](100) NULL,
     [PatientInformation_HistoryOfSmokelessTobaccoUse] [varchar](100) NULL,
     [PatientInformation_HistoryOfECigaretteUse] [varchar](100) NULL,
     [PatientInformation_AlcoholDrinksPerWeek] [int] NULL,
     [PatientInformation_Height] [float] NULL,
     [PatientInformation_Weight] [float] NULL,
     [PatientInformation_SmokingPackYears] [float] NULL,
     [PatientInformation_BloodPressure] [varchar](100) NULL,
     [PatientInformation_BloodPressurePosition] [varchar](100) NULL,
     [PatientInformation_HeartRate] [int] NULL,
     [PatientInformation_TemperatureBodySite] [varchar](100) NULL,
     [PatientInformation_TemperatureCelsius] [float] NULL,
     [PatientInformation_HasBeenOnAnyClinicalTrial] [bit] NULL,
     [PatientInformation_OnClinicalTrialNumber] [varchar](100) NULL,
     [PatientInformation_PostalCodeDomicile] [varchar](100) NULL,
     [PatientInformation_GPSDomicile] [varchar](100) NULL,
     [PatientInformation_AddressOfDomicile] [varchar](100) NULL,
     [PatientInformation_AddressOfPCP] [varchar](100) NULL,
     [PatientInformation_Insurance] [varchar](100) NULL,
     [PatientInformation_Disability] [varchar](100) NULL,
     [PatientInformation_CaregiverofDisabledPerson] [varchar](100) NULL,
     [PatientInformation_EducationLevel] [varchar](100) NULL,
     [PatientInformation_LanguageSpokenAtHome] [varchar](100) NULL,
     [PatientInformation_PHIDerivedMeasureItem] [varchar](100) NULL,
     [PatientInformation_PHIDerivedMeasureItemValue] [varchar](100) NULL,
     [PatientInformation_PHIDerivedMeasureItemReference] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [PatientInformation_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_PatientInformation] PRIMARY KEY CLUSTERED
   (
      [PatientInformation_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStaging](
     [DiagStaging_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [DiagStaging_DateOfRecord] [datetime] NULL,
     [DiagStaging_AgeAtRecord] [float] NULL,
     [DiagStaging_IsBaseline] [varchar](100) NULL,
     [DiagStaging_StagingSystem] [varchar](100) NULL,
     [DiagStaging_ICDVersion] [varchar](100) NULL,
     [DiagStaging_ICDCode] [varchar](100) NULL,
     [DiagStaging_ICDCodeQualifier] [varchar](100) NULL,
     [DiagStaging_Histology] [varchar](100) NULL,
     [DiagStaging_Histology_ICDO_System] [varchar](100) NULL,
     [DiagStaging_Histology_ICDO_Code] [varchar](100) NULL,
     [DiagStaging_Histology_ICDO_Description] [varchar](100) NULL,
     [DiagStaging_DiseasePrimarySite] [varchar](100) NULL,
     [DiagStaging_DiseaseSubsite] [varchar](100) NULL,
     [DiagStaging_StagingTCategory] [varchar](100) NULL,
     [DiagStaging_StagingT] [varchar](100) NULL,
     [DiagStaging_StagingClinicalN] [varchar](100) NULL,
     [DiagStaging_StagingPathologicN] [varchar](100) NULL,
     [DiagStaging_StagingM] [varchar](100) NULL,
     [DiagStaging_MetastaticSpread] [varchar](100) NULL,
     [DiagStaging_OligometastaticClassification] [varchar](100) NULL,
     [DiagStaging_ImagingBiopsy] [varchar](100) NULL,
     [DiagStaging_MarginStatus] [varchar](100) NULL,
     [DiagStaging_NLymphNodesExamined] [int] NULL,
     [DiagStaging_NLymphNodesPositive] [int] NULL,
     [DiagStaging_HadExtranodalExtension] [bit] NULL,
     [DiagStaging_PriorActiveSurveillance] [bit] NULL,
     [DiagStaging_DiseaseExtentAssessmentMethod] [varchar](100) NULL,
     [DiagStaging_SupplementalFactorsInTreatmentAssessment] [varchar](100) NULL,
     [DiagStaging_GeneticSusceptibilityMarkers] [varchar](100) NULL,
     [DiagStaging_PrimaryICDCodesWhenTreatingSecondary] [varchar](100) NULL,
     [DiagStaging_HadSurgicalTherapeuticResection] [bit] NULL,
     [DiagStaging_SurgicalMarginStatus] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStaging_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStaging] PRIMARY KEY CLUSTERED
   (
      [DiagStaging_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingMeasurement](
     [DiagStagingMeasurement_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStaging_ID] [int] NOT NULL,
     [DiagStagingMeasurement_DateOfRecord] [datetime] NULL,
     [DiagStagingMeasurement_AgeAtRecord] [float] NULL,
     [DiagStagingMeasurement_KeyElement] [varchar](100) NULL,
     [DiagStagingMeasurement_KeyElement_GUID] [uniqueidentifier] NULL,
     [DiagStagingMeasurement_StringCode] [varchar](100) NULL,
     [DiagStagingMeasurement_NumericCode] [varchar](100) NULL,
     [DiagStagingMeasurement_MeasurementName] [varchar](100) NULL,
     [DiagStagingMeasurement_ObjectMeasured] [varchar](100) NULL,
     [DiagStagingMeasurement_MeasurementMethod] [varchar](100) NULL,
     [DiagStagingMeasurement_ValueType] [varchar](100) NULL,
     [DiagStagingMeasurement_ValueUnits] [varchar](100) NULL,
     [DiagStagingMeasurement_Value] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingMeasurement_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingMeasurement] PRIMARY KEY CLUSTERED
   (
      [DiagStagingMeasurement_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingHN](
     [DiagStagingHN_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStaging_ID] [int] NOT NULL,
     [DiagStagingHN_DateOfRecord] [datetime] NULL,
     [DiagStagingHN_AgeAtRecord] [float] NULL,
     [DiagStagingHN_HadPerineuralInvasion] [bit] NULL,
     [DiagStagingHN_HadBoneInvasion] [bit] NULL,
     [DiagStagingHN_ImagingForStagingT] [varchar](100) NULL,
     [DiagStagingHN_ImagingForStagingN] [varchar](100) NULL,
     [DiagStagingHN_ImagingforStagingM] [varchar](100) NULL,
     [DiagStagingHN_p16Status] [float] NULL,
     [DiagStagingHN_HPVStatus] [varchar](100) NULL,
     [DiagStagingHN_HPVStatusDetectionMethod] [varchar](100) NULL,
     [DiagStagingHN_LocationOfBiopsyAtDiagnosis] [varchar](100) NULL,
     [DiagStagingHN_TypeOfBiopsyAtDiagnosis] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingHN_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingHN] PRIMARY KEY CLUSTERED
   (
      [DiagStagingHN_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingHNMeasurement](
     [DiagStagingHNMeasurement_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStagingHN_ID] [int] NOT NULL,
     [DiagStagingHNMeasurement_DateOfRecord] [datetime] NULL,
     [DiagStagingHNMeasurement_AgeAtRecord] [float] NULL,
     [DiagStagingHNMeasurement_KeyElement] [varchar](100) NULL,
     [DiagStagingHNMeasurement_KeyElement_GUID] [uniqueidentifier] NULL,
     [DiagStagingHNMeasurement_StringCode] [varchar](100) NULL,
     [DiagStagingHNMeasurement_NumericCode] [varchar](100) NULL,
     [DiagStagingHNMeasurement_MeasurementName] [varchar](100) NULL,
     [DiagStagingHNMeasurement_ObjectMeasured] [varchar](100) NULL,
     [DiagStagingHNMeasurement_Method] [varchar](100) NULL,
     [DiagStagingHNMeasurement_ValueType] [varchar](100) NULL,
     [DiagStagingHNMeasurement_ValueUnits] [varchar](100) NULL,
     [DiagStagingHNMeasurement_Value] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingHNMeasurement_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingHNMeasurement] PRIMARY KEY CLUSTERED
   (
      [DiagStagingHNMeasurement_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingLung](
     [DiagStagingLung_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStaging_ID] [int] NOT NULL,
     [DiagStagingLung_DateOfRecord] [datetime] NULL,
     [DiagStagingLung_AgeAtRecord] [float] NULL,
     [DiagStagingLung_Operability] [varchar](100) NULL,
     [DiagStagingLung_PrimaryLocations] [varchar](100) NULL,
     [DiagStagingLung_InvasionSite] [varchar](100) NULL,
     [DiagStagingLung_NodalSite] [varchar](100) NULL,
     [DiagStagingLung_NodalSiteSampleMethod] [varchar](100) NULL,
     [DiagStagingLung_MetastaticSite] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingLung_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingLung] PRIMARY KEY CLUSTERED
   (
      [DiagStagingLung_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingLungMeasurement](
     [DiagStagingLungMeasurement_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStagingLung_ID] [int] NOT NULL,
     [DiagStagingLungMeasurement_DateOfRecord] [datetime] NULL,
     [DiagStagingLungMeasurement_AgeAtRecord] [float] NULL,
     [DiagStagingLungMeasurement_KeyElement] [varchar](100) NULL,
     [DiagStagingLungMeasurement_KeyElement_GUID] [uniqueidentifier] NULL,
     [DiagStagingLungMeasurement_StringCode] [varchar](100) NULL,
     [DiagStagingLungMeasurement_NumericCode] [varchar](100) NULL,
     [DiagStagingLungMeasurement_MeasurementName] [varchar](100) NULL,
     [DiagStagingLungMeasurement_ObjectMeasured] [varchar](100) NULL,
     [DiagStagingLungMeasurement_Method] [varchar](100) NULL,
     [DiagStagingLungMeasurement_ValueType] [varchar](100) NULL,
     [DiagStagingLungMeasurement_ValueUnits] [varchar](100) NULL,
     [DiagStagingLungMeasurement_Value] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingLungMeasurement_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingLungMeasurement] PRIMARY KEY CLUSTERED
   (
      [DiagStagingLungMeasurement_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingBreast](
     [DiagStagingBreast_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStaging_ID] [int] NOT NULL,
     [DiagStagingBreast_DateOfRecord] [datetime] NULL,
     [DiagStagingBreast_AgeAtRecord] [float] NULL,
     [DiagStagingBreast_ER] [varchar](100) NULL,
     [DiagStagingBreast_PR] [varchar](100) NULL,
     [DiagStagingBreast_HER2] [int] NULL,
     [DiagStagingBreast_G] [int] NULL,
     [DiagStagingBreast_ODXRS] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingBreast_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingBreast] PRIMARY KEY CLUSTERED
   (
      [DiagStagingBreast_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingBreastMeasurement](
     [DiagStagingBreastMeasurement_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStagingBreast_ID] [int] NOT NULL,
     [DiagStagingBreastMeasurement_DateOfRecord] [datetime] NULL,
     [DiagStagingBreastMeasurement_AgeAtRecord] [float] NULL,
     [DiagStagingBreastMeasurement_KeyElement] [varchar](100) NULL,
     [DiagStagingBreastMeasurement_KeyElement_GUID] [uniqueidentifier] NULL,
     [DiagStagingBreastMeasurement_StringCode] [varchar](100) NULL,
     [DiagStagingBreastMeasurement_NumericCode] [varchar](100) NULL,
     [DiagStagingBreastMeasurement_MeasurementName] [varchar](100) NULL,
     [DiagStagingBreastMeasurement_ObjectMeasured] [varchar](100) NULL,
     [DiagStagingBreastMeasurement_Method] [varchar](100) NULL,
     [DiagStagingBreastMeasurement_ValueType] [varchar](100) NULL,
     [DiagStagingBreastMeasurement_ValueUnits] [varchar](100) NULL,
     [DiagStagingBreastMeasurement_Value] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingBreastMeasurement_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingBreastMeasurement] PRIMARY KEY CLUSTERED
   (
      [DiagStagingBreastMeasurement_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingProst](
     [DiagStagingProst_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStaging_ID] [int] NOT NULL,
     [DiagStagingProst_DateOfRecord] [datetime] NULL,
     [DiagStagingProst_AgeAtRecord] [float] NULL,
     [DiagStagingProst_HadProstatectomy] [bit] NULL,
     [DiagStagingProst_ProstatectomyMarginStatus] [varchar](100) NULL,
     [DiagStagingProst_ProstateVolume] [float] NULL,
     [DiagStagingProst_ImagingForStagingT] [varchar](100) NULL,
     [DiagStagingProst_ImagingForStagingN] [varchar](100) NULL,
     [DiagStagingProst_ImagingforStagingM] [varchar](100) NULL,
     [DiagStagingProst_StagingPSAValue] [float] NULL,
     [DiagStagingProst_PrimaryGleasonScoreAtBiopsy] [varchar](100) NULL,
     [DiagStagingProst_SecondaryGleasonScoreAtBiopsy] [varchar](100) NULL,
     [DiagStagingProst_TertiaryGleasonScoreAtBiopsy] [varchar](100) NULL,
     [DiagStagingProst_PrimaryGleasonScoreatProstatectomy] [varchar](100) NULL,
     [DiagStagingProst_SecondaryGleasonScoreatProstatectomy] [varchar](100) NULL,
     [DiagStagingProst_TertiaryGleasonScoreatProstatectomy] [varchar](100) NULL,
     [DiagStagingProst_NumberOfCores] [int] NULL,
     [DiagStagingProst_NumberOfGleasons8-10Cores] [int] NULL,
     [DiagStagingProst_NumberOfPositiveCores] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingProst_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingProst] PRIMARY KEY CLUSTERED
   (
      [DiagStagingProst_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingProstMeasurement](
     [DiagStagingProstMeasurement_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStagingProst_ID] [int] NOT NULL,
     [DiagStagingProstMeasurement_DateOfRecord] [datetime] NULL,
     [DiagStagingProstMeasurement_AgeAtRecord] [float] NULL,
     [DiagStagingProstMeasurement_KeyElement] [varchar](100) NULL,
     [DiagStagingProstMeasurement_KeyElement_GUID] [uniqueidentifier] NULL,
     [DiagStagingProstMeasurement_StringCode] [varchar](100) NULL,
     [DiagStagingProstMeasurement_NumericCode] [varchar](100) NULL,
     [DiagStagingProstMeasurement_MeasurementName] [varchar](100) NULL,
     [DiagStagingProstMeasurement_ObjectMeasured] [varchar](100) NULL,
     [DiagStagingProstMeasurement_Method] [varchar](100) NULL,
     [DiagStagingProstMeasurement_ValueType] [varchar](100) NULL,
     [DiagStagingProstMeasurement_ValueUnits] [varchar](100) NULL,
     [DiagStagingProstMeasurement_Value] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingProstMeasurement_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingProstMeasurement] PRIMARY KEY CLUSTERED
   (
      [DiagStagingProstMeasurement_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DiagStagingTreatmentOverview](
     [DiagStagingTreatmentOverview_ID] [int] IDENTITY(1,1) NOT NULL,
     [DiagStaging_ID] [int] NOT NULL,
     [DiagStagingTreatmentOverview_DateOfRecord] [datetime] NULL,
     [DiagStagingTreatmentOverview_AgeAtRecord] [float] NULL,
     [DiagStagingTreatmentOverview_RadTherAsPartOfTreatment] [varchar](100) NULL,
     [DiagStagingTreatmentOverview_DaysDiagStageToRadTher] [int] NULL,
     [DiagStagingTreatmentOverview_SysTherAsPartOfTreatment] [varchar](100) NULL,
     [DiagStagingTreatmentOverview_DaysDiagStageToSysTher] [int] NULL,
     [DiagStagingTreatmentOverview_SurgAsPartOfTreatment] [varchar](100) NULL,
     [DiagStagingTreatmentOverview_DaysDiagStageToSurg] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DiagStagingTreatmentOverview_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DiagStagingTreatmentOverview] PRIMARY KEY CLUSTERED
   (
      [DiagStagingTreatmentOverview_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[PatientTreatmentOutcome](
     [PatientTreatmentOutcome_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [PatientTreatmentOutcome_DateOfRecord] [datetime] NULL,
     [PatientTreatmentOutcome_AgeAtRecord] [float] NULL,
     [PatientTreatmentOutcome_IsBaseline] [varchar](100) NULL,
     [PatientTreatmentOutcome_DiseaseStatus] [varchar](100) NULL,
     [PatientTreatmentOutcome_EvaluationBasisOfDiseaseStatus] [varchar](100) NULL,
     [PatientTreatmentOutcome_SiteOfRecurrence] [varchar](100) NULL,
     [PatientTreatmentOutcome_RecurrenceInVOutField] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [PatientTreatmentOutcome_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_PatientTreatmentOutcome] PRIMARY KEY CLUSTERED
   (
      [PatientTreatmentOutcome_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[ProviderReportedToxicity](
     [ProviderReportedToxicity_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [ProviderReportedToxicity_DateOfRecord] [datetime] NULL,
     [ProviderReportedToxicity_AgeAtRecord] [float] NULL,
     [ProviderReportedToxicity_ToxicityCodingSystem] [varchar](100) NULL,
     [ProviderReportedToxicity_ToxicityMeasure] [varchar](100) NULL,
     [ProviderReportedToxicity_ToxicityValue] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [ProviderReportedToxicity_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_ProviderReportedToxicity] PRIMARY KEY CLUSTERED
   (
      [ProviderReportedToxicity_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[PRO](
     [PRO_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [PRO_DateOfRecord] [datetime] NULL,
     [PRO_AgeAtRecord] [float] NULL,
     [PRO_Instrument] [varchar](100) NULL,
     [PRO_QuestionID] [varchar](100) NULL,
     [PRO_Question] [varchar](100) NULL,
     [PRO_QuestionResponse] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [PRO_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_PRO] PRIMARY KEY CLUSTERED
   (
      [PRO_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[PerformanceScore](
     [PerformanceScore_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [PerformanceScore_DateOfRecord] [datetime] NULL,
     [PerformanceScore_AgeAtRecord] [float] NULL,
     [PerformanceScore_System] [varchar](100) NULL,
     [PerformanceScore_Value] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [PerformanceScore_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_PerformanceScore] PRIMARY KEY CLUSTERED
   (
      [PerformanceScore_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTCourse](
     [RTCourse_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [DiagStaging_ID] [int] NULL,
     [PatientTreatmentOutcome_ID] [int] NULL,
     [PRO_ID] [int] NULL,
     [ProviderReportedToxicity_ID] [int] NULL,
     [RTCourse_DateOfRecord] [datetime] NULL,
     [RTCourse_AgeAtRecord] [float] NULL,
     [RTCourse_Facility] [varchar](100) NULL,
     [RTCourse_FacilityPostalCode] [varchar](100) NULL,
     [RTCourse_GPSFacility] [varchar](100) NULL,
     [RTCourse_FacilityAddress] [varchar](100) NULL,
     [RTCourse_Name] [varchar](100) NULL,
     [RTCourse_Objective] [varchar](100) NULL,
     [RTCourse_NSessionsInCourse] [int] NULL,
     [RTCourse_InvolvesReIrradiation] [bit] NULL,
     [RTCourse_ReIrradiationDosesEvaluated] [bit] NULL,
     [RTCourse_ResidenceDuringTreatment] [varchar](100) NULL,
     [RTCourse_PatientHelperBrought] [bit] NULL,
     [RTCourse_DistanceToPatientPrimaryResidenceDirect] [float] NULL,
     [RTCourse_DistanceToPatientPrimaryResidenceDirectMethod] [varchar](100) NULL,
     [RTCourse_DistanceToPatientDomicileDirectUnits] [varchar](100) NULL,
     [RTCourse_DistanceToPatientPrimaryResidenceDriving] [float] NULL,
     [RTCourse_DistanceToPatientPrimaryResidenceDrivingMethod] [varchar](100) NULL,
     [RTCourse_DistanceToPatientPrimaryResidenceDrivingUnits] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTCourse_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTCourse] PRIMARY KEY CLUSTERED
   (
      [RTCourse_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTCourseTargetDose](
     [RTCourseTargetDose_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTCourse_ID] [int] NOT NULL,
     [RTCourseTargetDose_VolumeName] [varchar](100) NULL,
     [RTCourseTargetDose_VolumeDose] [float] NULL,
     [RTCourseTargetDose_DoseUnit] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTCourseTargetDose_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTCourseTargetDose] PRIMARY KEY CLUSTERED
   (
      [RTCourseTargetDose_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTCourseEvent](
     [RTCourseEvent_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTCourse_ID] [int] NOT NULL,
     [RTCourseEvent_DateOfRecord] [datetime] NULL,
     [RTCourseEvent_AgeAtRecord] [float] NULL,
     [RTCourseEvent_Type] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTCourseEvent_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTCourseEvent] PRIMARY KEY CLUSTERED
   (
      [RTCourseEvent_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTCourseSession](
     [RTCourseSession_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTCourse_ID] [int] NOT NULL,
     [RTCourseSession_DateOfRecord] [datetime] NULL,
     [RTCourseSession_AgeAtRecord] [float] NULL,
     [RTCourseSession_Number] [float] NULL,
     [RTCourseSession_DurationOfSession] [float] NULL,
     [RTCourseSession_DurationRadiationDeliveryInSession] [float] NULL,
     [RTCourseSession_NCBCTInSession] [int] NULL,
     [RTCourseSession_NkVInSession] [int] NULL,
     [RTCourseSession_NMVInSession] [int] NULL,
     [RTCourseSession_SetupDetails] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTCourseSession_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTCourseSession] PRIMARY KEY CLUSTERED
   (
      [RTCourseSession_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTPhase](
     [RTPhase_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTCourse_ID] [int] NOT NULL,
     [RTPrescription_ID] [int] NULL,
     [RTPhase_DateOfRecord] [datetime] NULL,
     [RTPhase_AgeAtRecord] [float] NULL,
     [RTPhase_Name] [varchar](100) NULL,
     [RTPhase_Technique] [varchar](100) NULL,
     [RTPhase_Modality] [varchar](100) NULL,
     [RTPhase_NumberOfFractions] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTPhase_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTPhase] PRIMARY KEY CLUSTERED
   (
      [RTPhase_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTPhaseTargetDose](
     [RTPhaseTargetDose_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTPhase_ID] [int] NOT NULL,
     [RTPhaseTargetDose_VolumeName] [varchar](100) NULL,
     [RTPhaseTargetDose_VolumeDose] [float] NULL,
     [RTPhaseTargetDose_DoseUnit] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTPhaseTargetDose_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTPhaseTargetDose] PRIMARY KEY CLUSTERED
   (
      [RTPhaseTargetDose_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTPrescription](
     [RTPrescription_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [RTCourse_ID] [int] NOT NULL,
     [RTPhase_ID] [int] NULL,
     [RTPrescription_DateOfRecord] [datetime] NULL,
     [RTPrescription_AgeAtRecord] [float] NULL,
     [RTPrescription_Name] [varchar](100) NULL,
     [RTPrescription_NTxSessions] [int] NULL,
     [RTPrescription_NSessionsPerDay] [int] NULL,
     [RTPrescription_NSessionsPerWeek] [int] NULL,
     [RTPrescription_IsPlanPrescription] [bit] NULL,
     [RTPrescription_IsPhasePrescription] [bit] NULL,
     [RTPrescription_IsCourseCumulativePrescription] [bit] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTPrescription_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTPrescription] PRIMARY KEY CLUSTERED
   (
      [RTPrescription_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTPrescriptionTargetDose](
     [RTPrescriptionTargetDose_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTPrescription_ID] [int] NOT NULL,
     [RTPrescriptionTargetDose_VolumeName] [varchar](100) NULL,
     [RTPrescriptionTargetDose_VolumeDose] [float] NULL,
     [RTPrescriptionTargetDose_DoseUnit] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTPrescriptionTargetDose_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTPrescriptionTargetDose] PRIMARY KEY CLUSTERED
   (
      [RTPrescriptionTargetDose_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTPrescriptionDoseObjective](
     [RTPrescriptionDoseObjective_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTPrescription_ID] [int] NOT NULL,
     [RTPrescriptionDoseObjective_StructureType] [varchar](100) NULL,
     [RTPrescriptionDoseObjective_ComponentStructures] [varchar](100) NULL,
     [RTPrescriptionDoseObjective_StructureName] [varchar](100) NULL,
     [RTPrescriptionDoseObjective_Priority] [varchar](100) NULL,
     [RTPrescriptionDoseObjective_MetricName] [varchar](100) NULL,
     [RTPrescriptionDoseObjective_Condition] [varchar](100) NULL,
     [RTPrescriptionDoseObjective_Value] [float] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTPrescriptionDoseObjective_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTPrescriptionDoseObjective] PRIMARY KEY CLUSTERED
   (
      [RTPrescriptionDoseObjective_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlan](
     [RTTreatedPlan_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTCourse_ID] [int] NOT NULL,
     [Patient_ID] [int] NULL,
     [ReirradiationEvaluation_ID] [int] NULL,
     [RTPhase_ID] [int] NULL,
     [RTPrescription_ID] [int] NULL,
     [RTTreatedPlan_Name] [varchar](100) NULL,
     [RTTreatedPlan_TPSID] [varchar](100) NULL,
     [RTTreatedPlan_TreatmentPlanningAlgorithm] [varchar](100) NULL,
     [RTTreatedPlan_DoseCalculationVoxelSize] [float] NULL,
     [RTTreatedPlan_UsedHeterogeneityCorrection] [bit] NULL,
     [RTTreatedPlan_TreatmentPlanningGeneration] [varchar](100) NULL,
     [RTTreatedPlan_NFractionsIntended] [int] NULL,
     [RTTreatedPlan_NFractionsDelivered] [int] NULL,
     [RTTreatedPlan_AdaptationOrRevision] [varchar](100) NULL,
     [RTTreatedPlan_ReasonForAdaptationOrRevision] [varchar](100) NULL,
     [RTTreatedPlan_AdaptationOrRevisionOfPlanName] [varchar](100) NULL,
     [RTTreatedPlan_Modality] [varchar](100) NULL,
     [RTTreatedPlan_DoseExpressedToMaterial] [varchar](100) NULL,
     [RTTreatedPlan_DoseDeliveryCategory] [varchar](100) NULL,
     [RTTreatedPlan_IsPlanRepCumulativePhase] [bit] NULL,
     [RTTreatedPlan_IsPlanRepCumulativeCourse] [bit] NULL,
     [RTTreatedPlan_IsPlanSum] [bit] NULL,
     [RTTreatedPlan_DicomImageSeries_UID] [varchar](100) NULL,
     [RTTreatedPlan_DicomStructureSet_UID] [varchar](100) NULL,
     [RTTreatedPlan_DicomPlan_UID] [varchar](100) NULL,
     [RTTreatedPlan_DicomDose_UID] [varchar](100) NULL,
     [RTTreatedPlan_PlanSumRegistrationMethod] [varchar](100) NULL,
     [RTTreatedPlan_PlanSumRegistrationBasis] [varchar](100) NULL,
     [RTTreatedPlan_ImageGuidance] [varchar](100) NULL,
     [RTTreatedPlan_PatientPosition] [varchar](100) NULL,
     [RTTreatedPlan_UsedFiducialsInIGRT] [bit] NULL,
     [RTTreatedPlan_FiducialMarkerType] [varchar](100) NULL,
     [RTTreatedPlan_UsedSurfaceGuidance] [bit] NULL,
     [RTTreatedPlan_UsedSpacer] [bit] NULL,
     [RTTreatedPlan_UsedPlanAssessment] [bit] NULL,
     [RTTreatedPlan_FrequencyOfPlanAssessment] [varchar](100) NULL,
     [RTTreatedPlan_IntrafractionVerificationCategory] [varchar](100) NULL,
     [RTTreatedPlan_IntrafractionVerificationModality] [varchar](100) NULL,
     [RTTreatedPlan_IntrafractionTreatmentModulation] [varchar](100) NULL,
     [RTTreatedPlan_UsedBreathControl] [bit] NULL,
     [RTTreatedPlan_BreathControlMethod] [varchar](100) NULL,
     [RTTreatedPlan_TypeOfPatientPositioningDevice] [varchar](100) NULL,
     [RTTreatedPlan_DailyBowelBladderManagement] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlan_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlan] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlan_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlanTargetDose](
     [RTTreatedPlanTargetDose_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTTreatedPlanTargetDose_VolumeName] [varchar](100) NULL,
     [RTTreatedPlanTargetDose_VolumeDose] [float] NULL,
     [RTTreatedPlanTargetDose_DoseUnit] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlanTargetDose_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlanTargetDose] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlanTargetDose_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[ReirradiationEvaluation](
     [ReirradiationEvaluation_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [RTCourse_ID] [int] NULL,
     [ReirradiationEvaluation_DateOfRecord] [datetime] NULL,
     [ReirradiationEvaluation_AgeAtRecord] [float] NULL,
     [ReirradiationEvaluation_ValueType] [varchar](100) NULL,
     [ReirradiationEvaluation_CourseNames] [varchar](100) NULL,
     [ReirradiationEvaluation_ComponentValueNumberOfSessions] [varchar](100) NULL,
     [ReirradiationEvaluation_YearsFromPriorTreatment] [float] NULL,
     [ReirradiationEvaluation_TimeTissueRecoveryWeightingFactor] [float] NULL,
     [ReirradiationEvaluation_StandardizedMinimalTimeBeforeTissueRecoveryWeightingFactor] [float] NULL,
     [ReirradiationEvaluation_PriorDoseEstimateBasis] [varchar](100) NULL,
     [ReirradiationEvaluation_RegistrationBasis] [varchar](100) NULL,
     [ReirradiationEvaluation_PrimaryOrgansDrivingRegistration] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [ReirradiationEvaluation_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_ReirradiationEvaluation] PRIMARY KEY CLUSTERED
   (
      [ReirradiationEvaluation_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[ReirradiationEvaluation_DVHMetric](
     [ReirradiationEvaluation_DVHMetric_ID] [int] IDENTITY(1,1) NOT NULL,
     [ReirradiationEvaluation_ID] [int] NOT NULL,
     [RTCourse_ID] [int] NULL,
     [ReirradiationEvaluation_DVHMetric_StructureName] [varchar](100) NULL,
     [ReirradiationEvaluation_DVHMetric_Name] [varchar](100) NULL,
     [ReirradiationEvaluation_DVHMetric_Value] [float] NULL,
     [ReirradiationEvaluation_DVHMetric_ComparisonType] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [ReirradiationEvaluation_DVHMetric_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_ReirradiationEvaluation_DVHMetric] PRIMARY KEY CLUSTERED
   (
      [ReirradiationEvaluation_DVHMetric_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlanDetailsParameters](
     [RTTreatedPlanDetailsParameters_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTTreatedPlanDetailsParameters_Name] [varchar](100) NULL,
     [RTTreatedPlanDetailsParameters_Description] [varchar](100) NULL,
     [RTTreatedPlanDetailsParameters_Type] [varchar](100) NULL,
     [RTTreatedPlanDetailsParameters_Units] [varchar](100) NULL,
     [RTTreatedPlanDetailsParameters_Value] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlanDetailsParameters_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlanDetailsParameters] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlanDetailsParameters_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlanDetailsXRT](
     [RTTreatedPlanDetailsXRT_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTTreatedPlanDetailsXRT_Technique] [varchar](100) NULL,
     [RTTreatedPlanDetailsXRT_IMRTLeafMotion] [varchar](100) NULL,
     [RTTreatedPlanDetailsXRT_DeliveryDevice] [varchar](100) NULL,
     [RTTreatedPlanDetailsXRT_Energy] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlanDetailsXRT_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlanDetailsXRT] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlanDetailsXRT_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlanDetailsBrachytherapy](
     [RTTreatedPlanDetailsBrachytherapy_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTTreatedPlanDetailsBrachytherapy_Technique] [varchar](100) NULL,
     [RTTreatedPlanDetailsBrachytherapy_DeliveryDevice] [varchar](100) NULL,
     [RTTreatedPlanDetailsBrachytherapy_Energy] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlanDetailsBrachytherapy_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlanDetailsBrachytherapy] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlanDetailsBrachytherapy_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlanDetailsRadiopharmaceutical](
     [RTTreatedPlanDetailsRadiopharmaceutical_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTTreatedPlanDetailsRadiopharmaceutical_Technique] [varchar](100) NULL,
     [RTTreatedPlanDetailsRadiopharmaceutical_Energy] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlanDetailsRadiopharmaceutical_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlanDetailsRadiopharmaceutical] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlanDetailsRadiopharmaceutical_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlanDetailsHadrons](
     [RTTreatedPlanDetailsHadrons_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTTreatedPlanDetailsHadrons_AreaCoverageMethod] [varchar](100) NULL,
     [RTTreatedPlanDetailsHadrons_FieldOptimizationMethod] [varchar](100) NULL,
     [RTTreatedPlanDetailsHadrons_ProtonRobustOptimization] [varchar](100) NULL,
     [RTTreatedPlanDetailsHadrons_RelativeBiologicalEffectivenessBasis] [varchar](100) NULL,
     [RTTreatedPlanDetailsHadrons_RelativeBiologicalEffectiveness] [float] NULL,
     [RTTreatedPlanDetailsHadrons_UsedRepainting] [bit] NULL,
     [RTTreatedPlanDetailsHadrons_RepaintingTechnique] [varchar](100) NULL,
     [RTTreatedPlanDetailsHadrons_RidgeFilter] [bit] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlanDetailsHadrons_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlanDetailsHadrons] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlanDetailsHadrons_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedFieldDetailsHadrons](
     [RTTreatedFieldDetailsHadrons_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlanDetailsHadrons_ID] [int] NOT NULL,
     [RTTreatedFieldDetailsHadrons_Name] [varchar](100) NULL,
     [RTTreatedFieldDetailsHadrons_RangeShifter] [varchar](100) NULL,
     [RTTreatedFieldDetailsHadrons_UsedAperture] [bit] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedFieldDetailsHadrons_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedFieldDetailsHadrons] PRIMARY KEY CLUSTERED
   (
      [RTTreatedFieldDetailsHadrons_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlanQAMeasurement](
     [RTTreatedPlanQAMeasurement_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTTreatedPlanQAMeasurement_Name] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_References] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_Description] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_DeviceMake] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_DeviceModel] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_DeviceType] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_SetupInfo] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_Parameters] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_ValueUnits] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_ComparisonValue] [float] NULL,
     [RTTreatedPlanQAMeasurement_ComparisonCondition] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_ValueTolerance] [float] NULL,
     [RTTreatedPlanQAMeasurement_MeasuredValue] [float] NULL,
     [RTTreatedPlanQAMeasurement_PassFail] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_DurationMeasurement] [varchar](100) NULL,
     [RTTreatedPlanQAMeasurement_DurationReporting] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlanQAMeasurement_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlanQAMeasurement] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlanQAMeasurement_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedPlanFraction](
     [RTTreatedPlanFraction_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTCourseSession_ID] [int] NOT NULL,
     [RTTreatedPlan_ID] [int] NULL,
     [RTTreatedPlanFraction_DateOfRecord] [datetime] NULL,
     [RTTreatedPlanFraction_AgeAtRecord] [float] NULL,
     [RTTreatedPlanFraction_Number] [float] NULL,
     [RTTreatedPlanFraction_SessionNumber] [float] NULL,
     [RTTreatedPlanFraction_DurationTreatingPlanRadiationInFraction] [float] NULL,
     [RTTreatedPlanFraction_DICOMRTTreatmentRecord_UID] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedPlanFraction_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedPlanFraction] PRIMARY KEY CLUSTERED
   (
      [RTTreatedPlanFraction_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedFieldFraction](
     [RTTreatedFieldFraction_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlanFraction_ID] [int] NOT NULL,
     [RTTreatedFieldFraction_DateOfRecord] [datetime] NULL,
     [RTTreatedFieldFraction_AgeAtRecord] [float] NULL,
     [RTTreatedFieldFraction_Name] [varchar](100) NULL,
     [RTTreatedFieldFraction_FractionOfPlanDoseAssociatedWithField] [varchar](100) NULL,
     [RTTreatedFieldFraction_TreatedInPlanFractionNumber] [float] NULL,
     [RTTreatedFieldFraction_DurationTreatingFieldRadiationInFraction] [float] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTTreatedFieldFraction_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTTreatedFieldFraction] PRIMARY KEY CLUSTERED
   (
      [RTTreatedFieldFraction_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTTreatedFieldFraction_LogFile](
     [RTTreatedFieldFraction_LogFile_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedFieldFraction_ID] [int] NOT NULL,
     [RTTreatedFieldFraction_LogFile_FileName] [varchar](100) NULL,
     [RTTreatedFieldFraction_LogFile_GUID] [uniqueidentifier] NULL,
     [RTTreatedFieldFraction_LogFile_HashCode] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
   CONSTRAINT [PK_RTTreatedFieldFraction_LogFile] PRIMARY KEY CLUSTERED
   (
      [RTTreatedFieldFraction_LogFile_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DVHCurve](
     [DVHCurve_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTPlanningStructure_ID] [int] NULL,
     [DVHCurve_StructureName] [varchar](100) NULL,
     [DVHCurve_Volume] [float] NULL,
     [DVHCurve_DoseUnits] [varchar](100) NULL,
     [DVHCurve_AlphaBeta] [float] NULL,
     [DVHCurve_MinDose] [float] NULL,
     [DVHCurve_MaxDose] [float] NULL,
     [DVHCurve_MeanDose] [float] NULL,
     [DVHCurve_STDevDose] [float] NULL,
     [DVHCurve_MedianDose] [float] NULL,
     [DVHCurve_CumulativeDVH] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DVHCurve_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DVHCurve] PRIMARY KEY CLUSTERED
   (
      [DVHCurve_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[DVHMetric](
     [DVHMetric_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [DVHCurve_ID] [int] NULL,
     [DVHMetric_StructureName] [varchar](100) NULL,
     [DVHMetric_Name] [varchar](100) NULL,
     [DVHMetric_Value] [float] NULL,
     [DVHMetric_ComparisonType] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [DVHMetric_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_DVHMetric] PRIMARY KEY CLUSTERED
   (
      [DVHMetric_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTPlanningStructureSet](
     [RTPlanningStructureSet_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTTreatedPlan_ID] [int] NOT NULL,
     [RTPlanningStructureSet_Name] [varchar](100) NULL,
     [RTPlanningStructureSet_DICOM_RS] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTPlanningStructureSet_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTPlanningStructureSet] PRIMARY KEY CLUSTERED
   (
      [RTPlanningStructureSet_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[RTPlanningStructure](
     [RTPlanningStructure_ID] [int] IDENTITY(1,1) NOT NULL,
     [RTPlanningStructureSet_ID] [int] NOT NULL,
     [DVHCurve_ID] [int] NULL,
     [RTPlanningStructure_Name] [varchar](100) NULL,
     [RTPlanningStructure_LocInstName] [varchar](100) NULL,
     [RTPlanningStructure_Type] [varchar](100) NULL,
     [RTPlanningStructure_PlanningStructureGeneration] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [RTPlanningStructure_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_RTPlanningStructure] PRIMARY KEY CLUSTERED
   (
      [RTPlanningStructure_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[Image](
     [Image_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [RTCourse_ID] [int] NULL,
     [RTCourseSession_ID] [int] NULL,
     [RTTreatedPlan_ID] [int] NULL,
     [Image_DateOfRecord] [datetime] NULL,
     [Image_AgeAtRecord] [float] NULL,
     [Image_Type] [varchar](100) NULL,
     [Image_BodyStructure] [varchar](100) NULL,
     [Image_PatientOrientation] [varchar](100) NULL,
     [Image_DICOMIMAGE] [varchar](100) NULL,
     [Image_DICOMSeriesUID] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Image_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_Image] PRIMARY KEY CLUSTERED
   (
      [Image_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[Image_RadiomicsMeasure](
     [Image_RadiomicsMeasure_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [Image_ID] [int] NOT NULL,
     [RTCourse_ID] [int] NULL,
     [Image_RadiomicsMeasure_DateOfRecord] [datetime] NULL,
     [Image_RadiomicsMeasure_AgeAtRecord] [float] NULL,
     [Image_RadiomicsMeasure_Name] [varchar](100) NULL,
     [Image_RadiomicsMeasure_RegionOfInterest] [varchar](100) NULL,
     [Image_RadiomicsMeasure_Description] [varchar](100) NULL,
     [Image_RadiomicsMeasure_Reference] [varchar](100) NULL,
     [Image_RadiomicsMeasure_Units] [varchar](100) NULL,
     [Image_RadiomicsMeasure_Value] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Image_RadiomicsMeasure_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_Image_RadiomicsMeasure] PRIMARY KEY CLUSTERED
   (
      [Image_RadiomicsMeasure_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[GenomicsMarker](
     [GenomicsMarker_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [DiagStaging_ID] [int] NULL,
     [GenomicsMarker_DateOfRecord] [datetime] NULL,
     [GenomicsMarker_AgeAtRecord] [float] NULL,
     [GenomicsMarker_SymbolName] [varchar](100) NULL,
     [GenomicsMarker_SpecimenSource] [varchar](100) NULL,
     [GenomicsMarker_FunctionalForm] [varchar](100) NULL,
     [GenomicsMarker_Zygosity] [varchar](100) NULL,
     [GenomicsMarker_VAF] [float] NULL,
     [GenomicsMarker_VariantIdentifiers] [varchar](100) NULL,
     [GenomicsMarker_VariantType] [varchar](100) NULL,
     [GenomicsMarker_CNV] [float] NULL,
     [GenomicsMarker_Coordinate] [varchar](100) NULL,
     [GenomicsMarker_ChangeInDNA] [varchar](100) NULL,
     [GenomicsMarker_ChangeInProtein] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [GenomicsMarker_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_GenomicsMarker] PRIMARY KEY CLUSTERED
   (
      [GenomicsMarker_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[GenomicsFile](
     [GenomicsFile_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [DiagStaging_ID] [int] NULL,
     [GenomicsFile_DateOfRecord] [datetime] NULL,
     [GenomicsFile_AgeAtRecord] [float] NULL,
     [GenomicsFile_Name] [varchar](100) NULL,
     [GenomicsFile_UID] [varchar](100) NULL,
     [GenomicsFile_HashCode] [varchar](100) NULL,
     [GenomicsFile_FileType] [varchar](100) NULL,
     [GenomicsFile_Format] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [GenomicsFile_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_GenomicsFile] PRIMARY KEY CLUSTERED
   (
      [GenomicsFile_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[LabResult](
     [LabResult_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [InterventionalProcedure_ID] [int] NULL,
     [RTCourse_ID] [int] NULL,
     [SysTherCourse_ID] [int] NULL,
     [LabResult_DateOfRecord] [datetime] NULL,
     [LabResult_AgeAtRecord] [float] NULL,
     [LabResult_Name] [varchar](100) NULL,
     [LabResult_Value] [varchar](100) NULL,
     [LabResult_ValueUnits] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [LabResult_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_LabResult] PRIMARY KEY CLUSTERED
   (
      [LabResult_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[SupportiveMedication](
     [SupportiveMedication_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [InterventionalProcedure_ID] [int] NULL,
     [RTCourse_ID] [int] NULL,
     [SysTherCourse_ID] [int] NULL,
     [SupportiveMedication_DateOfRecord] [datetime] NULL,
     [SupportiveMedication_AgeAtRecord] [float] NULL,
     [SupportiveMedication_Name] [varchar](100) NULL,
     [SupportiveMedication_Dosage] [varchar](100) NULL,
     [SupportiveMedication_DosageUnits] [varchar](100) NULL,
     [SupportiveMedication_TherapySupport] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [SupportiveMedication_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_SupportiveMedication] PRIMARY KEY CLUSTERED
   (
      [SupportiveMedication_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[FunctionTestResult](
     [FunctionTestResult_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [InterventionalProcedure_ID] [int] NULL,
     [RTCourse_ID] [int] NULL,
     [SysTherCourse_ID] [int] NULL,
     [FunctionTestResult_DateOfRecord] [datetime] NULL,
     [FunctionTestResult_AgeAtRecord] [float] NULL,
     [FunctionTestResult_Name] [varchar](100) NULL,
     [FunctionTestResult_Measure] [varchar](100) NULL,
     [FunctionTestResult_MeasureValue] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [FunctionTestResult_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_FunctionTestResult] PRIMARY KEY CLUSTERED
   (
      [FunctionTestResult_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[SysTherCourse](
     [SysTherCourse_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [DiagStaging_ID] [int] NULL,
     [PatientTreatmentOutcome_ID] [int] NULL,
     [PRO_ID] [int] NULL,
     [ProviderReportedToxicity_ID] [int] NULL,
     [SysTherCourse_DateOfRecord] [datetime] NULL,
     [SysTherCourse_AgeAtRecord] [float] NULL,
     [SysTherCourse_Facility] [varchar](100) NULL,
     [SysTherCourse_FacilityPostalCode] [varchar](100) NULL,
     [SysTherCourse_FacilityGPS] [varchar](100) NULL,
     [SysTherCourse_FacilityAddress] [varchar](100) NULL,
     [SysTherCourse_Name] [varchar](100) NULL,
     [SysTherCourse_Type] [varchar](100) NULL,
     [SysTherCourse_Duration] [float] NULL,
     [SysTherCourse_PatientHelperBrought] [bit] NULL,
     [SysTherCourse_ResidenceDuringTreatment] [varchar](100) NULL,
     [SysTherCourse_DistanceToPatientPrimaryResidenceDirect] [float] NULL,
     [SysTherCourse_DistanceToPatientPrimaryResidenceDirectMethod] [varchar](100) NULL,
     [SysTherCourse_DistanceToPatientDomicileDirectUnits] [varchar](100) NULL,
     [SysTherCourse_DistanceToPatientPrimaryResidenceDriving] [float] NULL,
     [SysTherCourse_DistanceToPatientPrimaryResidenceDrivingMethod] [varchar](100) NULL,
     [SysTherCourse_DistanceToPatientPrimaryResidenceDrivingUnits] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [SysTherCourse_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_SysTherCourse] PRIMARY KEY CLUSTERED
   (
      [SysTherCourse_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[SysTherCycle](
     [SysTherCycle_ID] [int] IDENTITY(1,1) NOT NULL,
     [SysTherCourse_ID] [int] NOT NULL,
     [SysTherCycle_DateOfRecord] [datetime] NULL,
     [SysTherCycle_AgeAtRecord] [float] NULL,
     [SysTherCycle_Name] [varchar](100) NULL,
     [SysTherCycle_CycleStatus] [varchar](100) NULL,
     [SysTherCycle_AdministrationFrequency] [varchar](100) NULL,
     [SysTherCycle_Duration] [float] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [SysTherCycle_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_SysTherCycle] PRIMARY KEY CLUSTERED
   (
      [SysTherCycle_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[SysTherCycleDrugsChemo](
     [SysTherCycleDrugsChemo_ID] [int] IDENTITY(1,1) NOT NULL,
     [SysTherCycle_ID] [int] NOT NULL,
     [SysTherCycleDrugsChemo_SystemicTherapyCycleName] [varchar](100) NULL,
     [SysTherCycleDrugsChemo_AdministrationMethod] [varchar](100) NULL,
     [SysTherCycleDrugsChemo_DrugName] [varchar](100) NULL,
     [SysTherCycleDrugsChemo_DrugDosage] [varchar](100) NULL,
     [SysTherCycleDrugsChemo_DrugDosageUnit] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [SysTherCycleDrugsChemo_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_SysTherCycleDrugsChemo] PRIMARY KEY CLUSTERED
   (
      [SysTherCycleDrugsChemo_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[SysTherCycleDrugsHT](
     [SysTherCycleDrugsHT_ID] [int] IDENTITY(1,1) NOT NULL,
     [SysTherCycle_ID] [int] NOT NULL,
     [SysTherCycleDrugsHT_DateOfRecord] [datetime] NULL,
     [SysTherCycleDrugsHT_AgeAtRecord] [float] NULL,
     [SysTherCycleDrugsHT_DrugName] [varchar](100) NULL,
     [SysTherCycleDrugsHT_DrugDosage] [varchar](100) NULL,
     [SysTherCycleDrugsHT_DrugDosageUnit] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [SysTherCycleDrugsHT_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_SysTherCycleDrugsHT] PRIMARY KEY CLUSTERED
   (
      [SysTherCycleDrugsHT_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[SysTherCycleDrugsImmuno](
     [SysTherCycleDrugsImmuno_ID] [int] IDENTITY(1,1) NOT NULL,
     [SysTherCourse_ID] [int] NOT NULL,
     [SysTherCycle_ID] [int] NOT NULL,
     [SysTherCycleDrugsImmuno_DateOfRecord] [datetime] NULL,
     [SysTherCycleDrugsImmuno_AgeAtRecord] [float] NULL,
     [SysTherCycleDrugsImmuno_DrugName] [varchar](100) NULL,
     [SysTherCycleDrugsImmuno_DrugDosage] [varchar](100) NULL,
     [SysTherCycleDrugsImmuno_DrugDosageUnit] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [SysTherCycleDrugsImmuno_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_SysTherCycleDrugsImmuno] PRIMARY KEY CLUSTERED
   (
      [SysTherCycleDrugsImmuno_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[InterventionalProcedure](
     [InterventionalProcedure_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [DiagStaging_ID] [int] NULL,
     [PatientTreatmentOutcome_ID] [int] NULL,
     [PRO_ID] [int] NULL,
     [ProviderReportedToxicity_ID] [int] NULL,
     [RTCourse_ID] [int] NULL,
     [InterventionalProcedure_DateOfRecord] [datetime] NULL,
     [InterventionalProcedure_AgeAtRecord] [float] NULL,
     [InterventionalProcedure_Facility] [varchar](100) NULL,
     [InterventionalProcedure_FacilityAddress] [varchar](100) NULL,
     [InterventionalProcedure_FacilityPostalCode] [varchar](100) NULL,
     [InterventionalProcedure_GPSFacility] [varchar](100) NULL,
     [InterventionalProcedure_Type] [varchar](100) NULL,
     [InterventionalProcedure_Intent] [varchar](100) NULL,
     [InterventionalProcedure_Attribution] [varchar](100) NULL,
     [InterventionalProcedure_TherapySupport] [varchar](100) NULL,
     [InterventionalProcedure_TherapySupportType] [varchar](100) NULL,
     [InterventionalProcedure_TherapySupportTypeUsed] [varchar](100) NULL,
     [InterventionalProcedure_BiopsyStatus] [varchar](100) NULL,
     [InterventionalProcedure_IsPreIrradiation] [bit] NULL,
     [InterventionalProcedure_PatientHelperBrought] [bit] NULL,
     [InterventionalProcedure_ResidenceDuringTreatment] [varchar](100) NULL,
     [InterventionalProcedure_DistanceToPatientPrimaryResidenceDirect] [float] NULL,
     [InterventionalProcedure_DistanceToPatientPrimaryResidenceDirectMethod] [varchar](100) NULL,
     [InterventionalProcedure_DistanceToPatientDomicileDirectUnits] [varchar](100) NULL,
     [InterventionalProcedure_DistanceToPatientPrimaryResidenceDriving] [float] NULL,
     [InterventionalProcedure_DistanceToPatientPrimaryResidenceDrivingMethod] [varchar](100) NULL,
     [InterventionalProcedure_DistanceToPatientPrimaryResidenceDrivingUnits] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [InterventionalProcedure_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_InterventionalProcedure] PRIMARY KEY CLUSTERED
   (
      [InterventionalProcedure_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[PatientEncounter](
     [PatientEncounter_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [InterventionalProcedure_ID] [int] NULL,
     [RTCourse_ID] [int] NULL,
     [SysTherCourse_ID] [int] NULL,
     [PatientEncounter_DateOfRecord] [datetime] NULL,
     [PatientEncounter_AgeAtRecord] [float] NULL,
     [PatientEncounter_Facility] [varchar](100) NULL,
     [PatientEncounter_PostalCodeFacility] [varchar](100) NULL,
     [PatientEncounter_GPSFacility] [varchar](100) NULL,
     [PatientEncounter_DepartmentName] [varchar](100) NULL,
     [PatientEncounter_DepartmentCategorization] [varchar](100) NULL,
     [PatientEncounter_Environment] [varchar](100) NULL,
     [PatientEncounter_Type] [varchar](100) NULL,
     [PatientEncounter_PatientPostalCode] [varchar](100) NULL,
     [PatientEncounter_GPSPatientDomicile] [varchar](100) NULL,
     [PatientEncounter_InterpreterPresent] [bit] NULL,
     [PatientEncounter_PatientLanguageUsed] [varchar](100) NULL,
     [PatientEncounter_PrimaryDiagnosisCode] [varchar](100) NULL,
     [PatientEncounter_OtherDiagnosis] [varchar](100) NULL,
     [PatientEncounter_Multi-SpecialtyConsults] [varchar](100) NULL,
     [PatientEncounter_ResidenceDuringTreatment] [varchar](100) NULL,
     [PatientEncounter_PatientHelperBrought] [bit] NULL,
     [PatientEncounter_DistanceToPatientPrimaryResidenceDirect] [float] NULL,
     [PatientEncounter_DistanceToPatientPrimaryResidenceDirectMethod] [varchar](100) NULL,
     [PatientEncounter_DistanceToPatientDomicileDirectUnits] [varchar](100) NULL,
     [PatientEncounter_DistanceToPatientPrimaryResidenceDriving] [float] NULL,
     [PatientEncounter_DistanceToPatientPrimaryResidenceDrivingMethod] [varchar](100) NULL,
     [PatientEncounter_DistanceToPatientPrimaryResidenceDrivingUnits] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [PatientEncounter_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_PatientEncounter] PRIMARY KEY CLUSTERED
   (
      [PatientEncounter_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[Charge](
     [Charge_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [InterventionalProcedure_ID] [int] NULL,
     [PatientEncounter_ID] [int] NULL,
     [RTCourse_ID] [int] NULL,
     [SysTherCourse_ID] [int] NULL,
     [Charge_DateOfRecord] [datetime] NULL,
     [Charge_AgeAtRecord] [float] NULL,
     [Charge_Code] [varchar](100) NULL,
     [Charge_CodeQuantity] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Charge_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_Charge] PRIMARY KEY CLUSTERED
   (
      [Charge_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[TimeLineItem](
     [TimeLineItem_ID] [int] IDENTITY(1,1) NOT NULL,
     [Patient_ID] [int] NOT NULL,
     [TimeLineItem_Type] [varchar](100) NULL,
     [TimeLineItem_StandardName] [varchar](100) NULL,
     [TimeLineItem_LocalInstanceName] [varchar](100) NULL,
     [TimeLineItem_Description] [varchar](100) NULL,
     [TimeLineItem_Comment] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [TimeLineItem_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_TimeLineItem] PRIMARY KEY CLUSTERED
   (
      [TimeLineItem_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[TimeLineItemStatus](
     [TimeLineItemStatus_ID] [int] IDENTITY(1,1) NOT NULL,
     [TimeLineItem_ID] [int] NOT NULL,
     [TimeLineItemStatus_Status] [varchar](100) NULL,
     [TimeLineItemStatus_AssociatedPerson] [varchar](100) NULL,
     [TimeLineItemStatus_AssociatedPersonRole] [varchar](100) NULL,
     [TimeLineItemStatus_AssociatedLocation] [varchar](100) NULL,
     [TimeLineItemStatus_AssociatedLocationType] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [TimeLineItemStatus_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_TimeLineItemStatus] PRIMARY KEY CLUSTERED
   (
      [TimeLineItemStatus_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[TimeLineItemStatusPrecursor](
     [TimeLineItemStatusPrecursor_ID] [int] IDENTITY(1,1) NOT NULL,
     [TimeLineItemStatus_ID] [int] NOT NULL,
     [TimeLineItemStatusPrecursor_StatusToMatch] [varchar](100) NULL,
     [TimeLineItemStatusPrecursor_BooleanOperator] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [TimeLineItemStatusPrecursor_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_TimeLineItemStatusPrecursor] PRIMARY KEY CLUSTERED
   (
      [TimeLineItemStatusPrecursor_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO](
     [HCO_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_Name] [varchar](100) NULL,
     [HCO_IDCode] [varchar](100) NULL,
     [HCO_DateOfOperationInitiation] [datetime] NULL,
     [HCO_Country] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO] PRIMARY KEY CLUSTERED
   (
      [HCO_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO_Site](
     [HCO_Site_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_ID] [int] NOT NULL,
     [HCO_Site_DateOfRecord] [datetime] NULL,
     [HCO_Site_AgeAtRecord] [float] NULL,
     [HCO_Site_Name] [varchar](100) NULL,
     [HCO_Site_IDCode] [varchar](100) NULL,
     [HCO_Site_Address] [varchar](100) NULL,
     [HCO_Site_DateOfOperationInitiation] [datetime] NULL,
     [HCO_Site_Type] [varchar](100) NULL,
     [HCO_Site_ImageStorageMethods] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_Site_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO_Site] PRIMARY KEY CLUSTERED
   (
      [HCO_Site_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO_SiteCount](
     [HCO_SiteCount_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_Site_ID] [int] NOT NULL,
     [HCO_SiteCount_DateOfRecord] [datetime] NULL,
     [HCO_SiteCount_AgeAtRecord] [float] NULL,
     [HCO_SiteCount_TimePointType] [varchar](100) NULL,
     [HCO_SiteCount_TimePointValue] [int] NULL,
     [HCO_SiteCount_Type] [varchar](100) NULL,
     [HCO_SiteCount_Value] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_SiteCount_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO_SiteCount] PRIMARY KEY CLUSTERED
   (
      [HCO_SiteCount_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO_SiteUnitCount](
     [HCO_SiteUnitCount_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_Site_ID] [int] NOT NULL,
     [HCO_SiteUnitCount_DateOfRecord] [datetime] NULL,
     [HCO_SiteUnitCount_AgeAtRecord] [float] NULL,
     [HCO_SiteUnitCount_TimePointType] [varchar](100) NULL,
     [HCO_SiteUnitCount_TimePointValue] [int] NULL,
     [HCO_SiteUnitCount_Type] [varchar](100) NULL,
     [HCO_SiteUnitCount_Value] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_SiteUnitCount_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO_SiteUnitCount] PRIMARY KEY CLUSTERED
   (
      [HCO_SiteUnitCount_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO_SiteUnitUtilizationCount](
     [HCO_SiteUnitUtilizationCount_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_Site_ID] [int] NOT NULL,
     [HCO_SiteUnitUtilizationCount_DateOfRecord] [datetime] NULL,
     [HCO_SiteUnitUtilizationCount_AgeAtRecord] [float] NULL,
     [HCO_SiteUnitUtilizationCount_NameOfUnit] [varchar](100) NULL,
     [HCO_SiteUnitUtilizationCount_TimePointType] [varchar](100) NULL,
     [HCO_SiteUnitUtilizationCount_TimePointValue] [int] NULL,
     [HCO_SiteUnitUtilizationCount_Type] [varchar](100) NULL,
     [HCO_SiteUnitUtilizationCount_Value] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_SiteUnitUtilizationCount_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO_SiteUnitUtilizationCount] PRIMARY KEY CLUSTERED
   (
      [HCO_SiteUnitUtilizationCount_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO_SiteCapabilities](
     [HCO_SiteCapabilities_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_Site_ID] [int] NOT NULL,
     [HCO_SiteCapabilities_DateOfRecord] [datetime] NULL,
     [HCO_SiteCapabilities_AgeAtRecord] [float] NULL,
     [HCO_SiteCapabilities_TimePointType] [varchar](100) NULL,
     [HCO_SiteCapabilities_TimePointValue] [int] NULL,
     [HCO_SiteCapabilities_TPSAvailable] [varchar](100) NULL,
     [HCO_SiteCapabilities_TPSUsed] [varchar](100) NULL,
     [HCO_SiteCapabilities_TPSSupport] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_SiteCapabilities_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO_SiteCapabilities] PRIMARY KEY CLUSTERED
   (
      [HCO_SiteCapabilities_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO_SiteStaff](
     [HCO_SiteStaff_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_Site_ID] [int] NOT NULL,
     [HCO_SiteStaff_DateOfRecord] [datetime] NULL,
     [HCO_SiteStaff_AgeAtRecord] [float] NULL,
     [HCO_SiteStaff_TimePointType] [varchar](100) NULL,
     [HCO_SiteStaff_TimePointValue] [int] NULL,
     [HCO_SiteStaff_CountID] [varchar](100) NULL,
     [HCO_SiteStaff_Type] [varchar](100) NULL,
     [HCO_SiteStaff_FTE] [float] NULL,
     [HCO_SiteStaff_Subspecialization] [varchar](100) NULL,
     [HCO_SiteStaff_Qualification] [varchar](100) NULL,
     [HCO_SiteStaff_EdDegrees] [varchar](100) NULL,
     [HCO_SiteStaff_ClinRoles] [varchar](100) NULL,
     [HCO_SiteStaff_EmployerCat] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_SiteStaff_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO_SiteStaff] PRIMARY KEY CLUSTERED
   (
      [HCO_SiteStaff_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO_SiteImgTrtUnitInfo](
     [HCO_SiteImgTrtUnitInfo_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_Site_ID] [int] NOT NULL,
     [HCO_SiteImgTrtUnitInfo_DateOfRecord] [datetime] NULL,
     [HCO_SiteImgTrtUnitInfo_AgeAtRecord] [float] NULL,
     [HCO_SiteImgTrtUnitInfo_TimePointType] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_TimePointValue] [int] NULL,
     [HCO_SiteImgTrtUnitInfo_Name] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_Type] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_Make] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_Model] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_MLCModel] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_SerialNumber] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_YearOfManufacture] [int] NULL,
     [HCO_SiteImgTrtUnitInfo_YearOfInstallation] [int] NULL,
     [HCO_SiteImgTrtUnitInfo_DateLastPMI] [datetime] NULL,
     [HCO_SiteImgTrtUnitInfo_PMISchedulePlan] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_DateLastPhysicistAnnualTesting] [datetime] NULL,
     [HCO_SiteImgTrtUnitInfo_Capabilities] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitInfo_PatientCount] [int] NULL,
     [HCO_SiteImgTrtUnitInfo_CourseCount] [int] NULL,
     [HCO_SiteImgTrtUnitInfo_ProcedureCount] [int] NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_SiteImgTrtUnitInfo_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO_SiteImgTrtUnitInfo] PRIMARY KEY CLUSTERED
   (
      [HCO_SiteImgTrtUnitInfo_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[HCO_SiteImgTrtUnitQA](
     [HCO_SiteImgTrtUnitQA_ID] [int] IDENTITY(1,1) NOT NULL,
     [HCO_SiteImgTrtUnitInfo_ID] [int] NOT NULL,
     [HCO_SiteImgTrtUnitQA_DateOfRecord] [datetime] NULL,
     [HCO_SiteImgTrtUnitQA_AgeAtRecord] [float] NULL,
     [HCO_SiteImgTrtUnitQA_UnitName] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_MeasurementGroupName] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_MeasurementGroupType] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_RegulatoryRequirement] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_Name] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_Modality] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_Energy] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_References] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_Description] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_DeviceMake] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_DeviceModel] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_DeviceSerialNumber] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_DeviceType] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_SetupInfo] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_Parameters] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_ValueUnits] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_ComparisonValue] [float] NULL,
     [HCO_SiteImgTrtUnitQA_ValueComparison] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_ValueTolerance] [float] NULL,
     [HCO_SiteImgTrtUnitQA_MeasuredValue] [float] NULL,
     [HCO_SiteImgTrtUnitQA_PassFail] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_DurationMeasurement] [varchar](100) NULL,
     [HCO_SiteImgTrtUnitQA_DurationReporting] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [HCO_SiteImgTrtUnitQA_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_HCO_SiteImgTrtUnitQA] PRIMARY KEY CLUSTERED
   (
      [HCO_SiteImgTrtUnitQA_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[O3Measurement](
     [O3Measurement_ID] [int] IDENTITY(1,1) NOT NULL,
     [O3Measurement_DateOfRecord] [datetime] NULL,
     [O3Measurement_AgeAtRecord] [float] NULL,
     [O3Measurement_KeyElement] [varchar](100) NULL,
     [O3Measurement_KeyElement_GUID] [uniqueidentifier] NULL,
     [O3Measurement_StringCode] [varchar](100) NULL,
     [O3Measurement_NumericCode] [varchar](100) NULL,
     [O3Measurement_MeasurementName] [varchar](100) NULL,
     [O3Measurement_ObjectMeasured] [varchar](100) NULL,
     [O3Measurement_MeasurementMethod] [varchar](100) NULL,
     [O3Measurement_ValueType] [varchar](100) NULL,
     [O3Measurement_ValueUnits] [varchar](100) NULL,
     [O3Measurement_Value] [varchar](100) NULL,
     [O3Measurement_DurationMeasurement] [varchar](100) NULL,
     [O3Measurement_DurationReporting] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [O3Measurement_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_O3Measurement] PRIMARY KEY CLUSTERED
   (
      [O3Measurement_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


CREATE TABLE [dbo].[O3Relationship](
     [O3Relationship_ID] [int] IDENTITY(1,1) NOT NULL,
     [O3Relationship_KeyElement_Type_1] [varchar](100) NULL,
     [O3Relationship_Attribute_Type_1] [varchar](100) NULL,
     [O3Relationship_KeyElement_GUID_1] [uniqueidentifier] NULL,
     [O3Relationship_KeyElement_Type_2] [varchar](100) NULL,
     [O3Relationship_Attribute_Type_2] [varchar](100) NULL,
     [O3Relationship_KeyElement_GUID_2] [uniqueidentifier] NULL,
     [O3Relationship_RelationshipType] [varchar](100) NULL,
     [Created_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [Modified_DtTm] [datetime] NOT NULL DEFAULT GETDATE(),
     [O3Relationship_GUID] [uniqueidentifier] NULL,
   CONSTRAINT [PK_O3Relationship] PRIMARY KEY CLUSTERED
   (
      [O3Relationship_ID] ASC
   )WITH(PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO


ALTER TABLE [dbo].[PatientInformation] WITH CHECK ADD CONSTRAINT [FK_PatientInformation_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[DiagStaging] WITH CHECK ADD CONSTRAINT [FK_DiagStaging_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[DiagStagingMeasurement] WITH CHECK ADD CONSTRAINT [FK_DiagStagingMeasurement_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[DiagStagingHN] WITH CHECK ADD CONSTRAINT [FK_DiagStagingHN_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[DiagStagingHNMeasurement] WITH CHECK ADD CONSTRAINT [FK_DiagStagingHNMeasurement_DiagStagingHN] FOREIGN KEY ([DiagStagingHN_ID])
REFERENCES [dbo].[DiagStagingHN] ([DiagStagingHN_ID])
GO
ALTER TABLE [dbo].[DiagStagingLung] WITH CHECK ADD CONSTRAINT [FK_DiagStagingLung_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[DiagStagingLungMeasurement] WITH CHECK ADD CONSTRAINT [FK_DiagStagingLungMeasurement_DiagStagingLung] FOREIGN KEY ([DiagStagingLung_ID])
REFERENCES [dbo].[DiagStagingLung] ([DiagStagingLung_ID])
GO
ALTER TABLE [dbo].[DiagStagingBreast] WITH CHECK ADD CONSTRAINT [FK_DiagStagingBreast_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[DiagStagingBreastMeasurement] WITH CHECK ADD CONSTRAINT [FK_DiagStagingBreastMeasurement_DiagStagingBreast] FOREIGN KEY ([DiagStagingBreast_ID])
REFERENCES [dbo].[DiagStagingBreast] ([DiagStagingBreast_ID])
GO
ALTER TABLE [dbo].[DiagStagingProst] WITH CHECK ADD CONSTRAINT [FK_DiagStagingProst_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[DiagStagingProstMeasurement] WITH CHECK ADD CONSTRAINT [FK_DiagStagingProstMeasurement_DiagStagingProst] FOREIGN KEY ([DiagStagingProst_ID])
REFERENCES [dbo].[DiagStagingProst] ([DiagStagingProst_ID])
GO
ALTER TABLE [dbo].[DiagStagingTreatmentOverview] WITH CHECK ADD CONSTRAINT [FK_DiagStagingTreatmentOverview_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[PatientTreatmentOutcome] WITH CHECK ADD CONSTRAINT [FK_PatientTreatmentOutcome_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[ProviderReportedToxicity] WITH CHECK ADD CONSTRAINT [FK_ProviderReportedToxicity_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[PRO] WITH CHECK ADD CONSTRAINT [FK_PRO_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[PerformanceScore] WITH CHECK ADD CONSTRAINT [FK_PerformanceScore_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[RTCourse] WITH CHECK ADD CONSTRAINT [FK_RTCourse_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[RTCourse] WITH CHECK ADD CONSTRAINT [FK_RTCourse_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[RTCourse] WITH CHECK ADD CONSTRAINT [FK_RTCourse_PatientTreatmentOutcome] FOREIGN KEY ([PatientTreatmentOutcome_ID])
REFERENCES [dbo].[PatientTreatmentOutcome] ([PatientTreatmentOutcome_ID])
GO
ALTER TABLE [dbo].[RTCourse] WITH CHECK ADD CONSTRAINT [FK_RTCourse_PRO] FOREIGN KEY ([PRO_ID])
REFERENCES [dbo].[PRO] ([PRO_ID])
GO
ALTER TABLE [dbo].[RTCourse] WITH CHECK ADD CONSTRAINT [FK_RTCourse_ProviderReportedToxicity] FOREIGN KEY ([ProviderReportedToxicity_ID])
REFERENCES [dbo].[ProviderReportedToxicity] ([ProviderReportedToxicity_ID])
GO
ALTER TABLE [dbo].[RTCourseTargetDose] WITH CHECK ADD CONSTRAINT [FK_RTCourseTargetDose_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[RTCourseEvent] WITH CHECK ADD CONSTRAINT [FK_RTCourseEvent_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[RTCourseSession] WITH CHECK ADD CONSTRAINT [FK_RTCourseSession_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[RTPhase] WITH CHECK ADD CONSTRAINT [FK_RTPhase_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[RTPhase] WITH CHECK ADD CONSTRAINT [FK_RTPhase_RTPrescription] FOREIGN KEY ([RTPrescription_ID])
REFERENCES [dbo].[RTPrescription] ([RTPrescription_ID])
GO
ALTER TABLE [dbo].[RTPhaseTargetDose] WITH CHECK ADD CONSTRAINT [FK_RTPhaseTargetDose_RTPhase] FOREIGN KEY ([RTPhase_ID])
REFERENCES [dbo].[RTPhase] ([RTPhase_ID])
GO
ALTER TABLE [dbo].[RTPrescription] WITH CHECK ADD CONSTRAINT [FK_RTPrescription_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[RTPrescription] WITH CHECK ADD CONSTRAINT [FK_RTPrescription_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[RTPrescription] WITH CHECK ADD CONSTRAINT [FK_RTPrescription_RTPhase] FOREIGN KEY ([RTPhase_ID])
REFERENCES [dbo].[RTPhase] ([RTPhase_ID])
GO
ALTER TABLE [dbo].[RTPrescriptionTargetDose] WITH CHECK ADD CONSTRAINT [FK_RTPrescriptionTargetDose_RTPrescription] FOREIGN KEY ([RTPrescription_ID])
REFERENCES [dbo].[RTPrescription] ([RTPrescription_ID])
GO
ALTER TABLE [dbo].[RTPrescriptionDoseObjective] WITH CHECK ADD CONSTRAINT [FK_RTPrescriptionDoseObjective_RTPrescription] FOREIGN KEY ([RTPrescription_ID])
REFERENCES [dbo].[RTPrescription] ([RTPrescription_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlan] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlan_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlan] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlan_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlan] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlan_ReirradiationEvaluation] FOREIGN KEY ([ReirradiationEvaluation_ID])
REFERENCES [dbo].[ReirradiationEvaluation] ([ReirradiationEvaluation_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlan] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlan_RTPhase] FOREIGN KEY ([RTPhase_ID])
REFERENCES [dbo].[RTPhase] ([RTPhase_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlan] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlan_RTPrescription] FOREIGN KEY ([RTPrescription_ID])
REFERENCES [dbo].[RTPrescription] ([RTPrescription_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanTargetDose] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanTargetDose_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[ReirradiationEvaluation] WITH CHECK ADD CONSTRAINT [FK_ReirradiationEvaluation_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[ReirradiationEvaluation] WITH CHECK ADD CONSTRAINT [FK_ReirradiationEvaluation_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[ReirradiationEvaluation_DVHMetric] WITH CHECK ADD CONSTRAINT [FK_ReirradiationEvaluation_DVHMetric_ReirradiationEvaluation] FOREIGN KEY ([ReirradiationEvaluation_ID])
REFERENCES [dbo].[ReirradiationEvaluation] ([ReirradiationEvaluation_ID])
GO
ALTER TABLE [dbo].[ReirradiationEvaluation_DVHMetric] WITH CHECK ADD CONSTRAINT [FK_ReirradiationEvaluation_DVHMetric_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanDetailsParameters] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanDetailsParameters_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanDetailsXRT] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanDetailsXRT_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanDetailsBrachytherapy] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanDetailsBrachytherapy_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanDetailsRadiopharmaceutical] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanDetailsRadiopharmaceutical_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanDetailsHadrons] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanDetailsHadrons_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[RTTreatedFieldDetailsHadrons] WITH CHECK ADD CONSTRAINT [FK_RTTreatedFieldDetailsHadrons_RTTreatedPlanDetailsHadrons] FOREIGN KEY ([RTTreatedPlanDetailsHadrons_ID])
REFERENCES [dbo].[RTTreatedPlanDetailsHadrons] ([RTTreatedPlanDetailsHadrons_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanQAMeasurement] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanQAMeasurement_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanFraction] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanFraction_RTCourseSession] FOREIGN KEY ([RTCourseSession_ID])
REFERENCES [dbo].[RTCourseSession] ([RTCourseSession_ID])
GO
ALTER TABLE [dbo].[RTTreatedPlanFraction] WITH CHECK ADD CONSTRAINT [FK_RTTreatedPlanFraction_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[RTTreatedFieldFraction] WITH CHECK ADD CONSTRAINT [FK_RTTreatedFieldFraction_RTTreatedPlanFraction] FOREIGN KEY ([RTTreatedPlanFraction_ID])
REFERENCES [dbo].[RTTreatedPlanFraction] ([RTTreatedPlanFraction_ID])
GO
ALTER TABLE [dbo].[RTTreatedFieldFraction_LogFile] WITH CHECK ADD CONSTRAINT [FK_RTTreatedFieldFraction_LogFile_RTTreatedFieldFraction] FOREIGN KEY ([RTTreatedFieldFraction_ID])
REFERENCES [dbo].[RTTreatedFieldFraction] ([RTTreatedFieldFraction_ID])
GO
ALTER TABLE [dbo].[DVHCurve] WITH CHECK ADD CONSTRAINT [FK_DVHCurve_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[DVHCurve] WITH CHECK ADD CONSTRAINT [FK_DVHCurve_RTPlanningStructure] FOREIGN KEY ([RTPlanningStructure_ID])
REFERENCES [dbo].[RTPlanningStructure] ([RTPlanningStructure_ID])
GO
ALTER TABLE [dbo].[DVHMetric] WITH CHECK ADD CONSTRAINT [FK_DVHMetric_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[DVHMetric] WITH CHECK ADD CONSTRAINT [FK_DVHMetric_DVHCurve] FOREIGN KEY ([DVHCurve_ID])
REFERENCES [dbo].[DVHCurve] ([DVHCurve_ID])
GO
ALTER TABLE [dbo].[RTPlanningStructureSet] WITH CHECK ADD CONSTRAINT [FK_RTPlanningStructureSet_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[RTPlanningStructure] WITH CHECK ADD CONSTRAINT [FK_RTPlanningStructure_RTPlanningStructureSet] FOREIGN KEY ([RTPlanningStructureSet_ID])
REFERENCES [dbo].[RTPlanningStructureSet] ([RTPlanningStructureSet_ID])
GO
ALTER TABLE [dbo].[RTPlanningStructure] WITH CHECK ADD CONSTRAINT [FK_RTPlanningStructure_DVHCurve] FOREIGN KEY ([DVHCurve_ID])
REFERENCES [dbo].[DVHCurve] ([DVHCurve_ID])
GO
ALTER TABLE [dbo].[Image] WITH CHECK ADD CONSTRAINT [FK_Image_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[Image] WITH CHECK ADD CONSTRAINT [FK_Image_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[Image] WITH CHECK ADD CONSTRAINT [FK_Image_RTCourseSession] FOREIGN KEY ([RTCourseSession_ID])
REFERENCES [dbo].[RTCourseSession] ([RTCourseSession_ID])
GO
ALTER TABLE [dbo].[Image] WITH CHECK ADD CONSTRAINT [FK_Image_RTTreatedPlan] FOREIGN KEY ([RTTreatedPlan_ID])
REFERENCES [dbo].[RTTreatedPlan] ([RTTreatedPlan_ID])
GO
ALTER TABLE [dbo].[Image_RadiomicsMeasure] WITH CHECK ADD CONSTRAINT [FK_Image_RadiomicsMeasure_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[Image_RadiomicsMeasure] WITH CHECK ADD CONSTRAINT [FK_Image_RadiomicsMeasure_Image] FOREIGN KEY ([Image_ID])
REFERENCES [dbo].[Image] ([Image_ID])
GO
ALTER TABLE [dbo].[Image_RadiomicsMeasure] WITH CHECK ADD CONSTRAINT [FK_Image_RadiomicsMeasure_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[GenomicsMarker] WITH CHECK ADD CONSTRAINT [FK_GenomicsMarker_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[GenomicsMarker] WITH CHECK ADD CONSTRAINT [FK_GenomicsMarker_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[GenomicsFile] WITH CHECK ADD CONSTRAINT [FK_GenomicsFile_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[GenomicsFile] WITH CHECK ADD CONSTRAINT [FK_GenomicsFile_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[LabResult] WITH CHECK ADD CONSTRAINT [FK_LabResult_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[LabResult] WITH CHECK ADD CONSTRAINT [FK_LabResult_InterventionalProcedure] FOREIGN KEY ([InterventionalProcedure_ID])
REFERENCES [dbo].[InterventionalProcedure] ([InterventionalProcedure_ID])
GO
ALTER TABLE [dbo].[LabResult] WITH CHECK ADD CONSTRAINT [FK_LabResult_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[LabResult] WITH CHECK ADD CONSTRAINT [FK_LabResult_SysTherCourse] FOREIGN KEY ([SysTherCourse_ID])
REFERENCES [dbo].[SysTherCourse] ([SysTherCourse_ID])
GO
ALTER TABLE [dbo].[SupportiveMedication] WITH CHECK ADD CONSTRAINT [FK_SupportiveMedication_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[SupportiveMedication] WITH CHECK ADD CONSTRAINT [FK_SupportiveMedication_InterventionalProcedure] FOREIGN KEY ([InterventionalProcedure_ID])
REFERENCES [dbo].[InterventionalProcedure] ([InterventionalProcedure_ID])
GO
ALTER TABLE [dbo].[SupportiveMedication] WITH CHECK ADD CONSTRAINT [FK_SupportiveMedication_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[SupportiveMedication] WITH CHECK ADD CONSTRAINT [FK_SupportiveMedication_SysTherCourse] FOREIGN KEY ([SysTherCourse_ID])
REFERENCES [dbo].[SysTherCourse] ([SysTherCourse_ID])
GO
ALTER TABLE [dbo].[FunctionTestResult] WITH CHECK ADD CONSTRAINT [FK_FunctionTestResult_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[FunctionTestResult] WITH CHECK ADD CONSTRAINT [FK_FunctionTestResult_InterventionalProcedure] FOREIGN KEY ([InterventionalProcedure_ID])
REFERENCES [dbo].[InterventionalProcedure] ([InterventionalProcedure_ID])
GO
ALTER TABLE [dbo].[FunctionTestResult] WITH CHECK ADD CONSTRAINT [FK_FunctionTestResult_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[FunctionTestResult] WITH CHECK ADD CONSTRAINT [FK_FunctionTestResult_SysTherCourse] FOREIGN KEY ([SysTherCourse_ID])
REFERENCES [dbo].[SysTherCourse] ([SysTherCourse_ID])
GO
ALTER TABLE [dbo].[SysTherCourse] WITH CHECK ADD CONSTRAINT [FK_SysTherCourse_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[SysTherCourse] WITH CHECK ADD CONSTRAINT [FK_SysTherCourse_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[SysTherCourse] WITH CHECK ADD CONSTRAINT [FK_SysTherCourse_PatientTreatmentOutcome] FOREIGN KEY ([PatientTreatmentOutcome_ID])
REFERENCES [dbo].[PatientTreatmentOutcome] ([PatientTreatmentOutcome_ID])
GO
ALTER TABLE [dbo].[SysTherCourse] WITH CHECK ADD CONSTRAINT [FK_SysTherCourse_PRO] FOREIGN KEY ([PRO_ID])
REFERENCES [dbo].[PRO] ([PRO_ID])
GO
ALTER TABLE [dbo].[SysTherCourse] WITH CHECK ADD CONSTRAINT [FK_SysTherCourse_ProviderReportedToxicity] FOREIGN KEY ([ProviderReportedToxicity_ID])
REFERENCES [dbo].[ProviderReportedToxicity] ([ProviderReportedToxicity_ID])
GO
ALTER TABLE [dbo].[SysTherCycle] WITH CHECK ADD CONSTRAINT [FK_SysTherCycle_SysTherCourse] FOREIGN KEY ([SysTherCourse_ID])
REFERENCES [dbo].[SysTherCourse] ([SysTherCourse_ID])
GO
ALTER TABLE [dbo].[SysTherCycleDrugsChemo] WITH CHECK ADD CONSTRAINT [FK_SysTherCycleDrugsChemo_SysTherCycle] FOREIGN KEY ([SysTherCycle_ID])
REFERENCES [dbo].[SysTherCycle] ([SysTherCycle_ID])
GO
ALTER TABLE [dbo].[SysTherCycleDrugsHT] WITH CHECK ADD CONSTRAINT [FK_SysTherCycleDrugsHT_SysTherCycle] FOREIGN KEY ([SysTherCycle_ID])
REFERENCES [dbo].[SysTherCycle] ([SysTherCycle_ID])
GO
ALTER TABLE [dbo].[SysTherCycleDrugsImmuno] WITH CHECK ADD CONSTRAINT [FK_SysTherCycleDrugsImmuno_SysTherCourse] FOREIGN KEY ([SysTherCourse_ID])
REFERENCES [dbo].[SysTherCourse] ([SysTherCourse_ID])
GO
ALTER TABLE [dbo].[SysTherCycleDrugsImmuno] WITH CHECK ADD CONSTRAINT [FK_SysTherCycleDrugsImmuno_SysTherCycle] FOREIGN KEY ([SysTherCycle_ID])
REFERENCES [dbo].[SysTherCycle] ([SysTherCycle_ID])
GO
ALTER TABLE [dbo].[InterventionalProcedure] WITH CHECK ADD CONSTRAINT [FK_InterventionalProcedure_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[InterventionalProcedure] WITH CHECK ADD CONSTRAINT [FK_InterventionalProcedure_DiagStaging] FOREIGN KEY ([DiagStaging_ID])
REFERENCES [dbo].[DiagStaging] ([DiagStaging_ID])
GO
ALTER TABLE [dbo].[InterventionalProcedure] WITH CHECK ADD CONSTRAINT [FK_InterventionalProcedure_PatientTreatmentOutcome] FOREIGN KEY ([PatientTreatmentOutcome_ID])
REFERENCES [dbo].[PatientTreatmentOutcome] ([PatientTreatmentOutcome_ID])
GO
ALTER TABLE [dbo].[InterventionalProcedure] WITH CHECK ADD CONSTRAINT [FK_InterventionalProcedure_PRO] FOREIGN KEY ([PRO_ID])
REFERENCES [dbo].[PRO] ([PRO_ID])
GO
ALTER TABLE [dbo].[InterventionalProcedure] WITH CHECK ADD CONSTRAINT [FK_InterventionalProcedure_ProviderReportedToxicity] FOREIGN KEY ([ProviderReportedToxicity_ID])
REFERENCES [dbo].[ProviderReportedToxicity] ([ProviderReportedToxicity_ID])
GO
ALTER TABLE [dbo].[InterventionalProcedure] WITH CHECK ADD CONSTRAINT [FK_InterventionalProcedure_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[PatientEncounter] WITH CHECK ADD CONSTRAINT [FK_PatientEncounter_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[PatientEncounter] WITH CHECK ADD CONSTRAINT [FK_PatientEncounter_InterventionalProcedure] FOREIGN KEY ([InterventionalProcedure_ID])
REFERENCES [dbo].[InterventionalProcedure] ([InterventionalProcedure_ID])
GO
ALTER TABLE [dbo].[PatientEncounter] WITH CHECK ADD CONSTRAINT [FK_PatientEncounter_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[PatientEncounter] WITH CHECK ADD CONSTRAINT [FK_PatientEncounter_SysTherCourse] FOREIGN KEY ([SysTherCourse_ID])
REFERENCES [dbo].[SysTherCourse] ([SysTherCourse_ID])
GO
ALTER TABLE [dbo].[Charge] WITH CHECK ADD CONSTRAINT [FK_Charge_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[Charge] WITH CHECK ADD CONSTRAINT [FK_Charge_InterventionalProcedure] FOREIGN KEY ([InterventionalProcedure_ID])
REFERENCES [dbo].[InterventionalProcedure] ([InterventionalProcedure_ID])
GO
ALTER TABLE [dbo].[Charge] WITH CHECK ADD CONSTRAINT [FK_Charge_PatientEncounter] FOREIGN KEY ([PatientEncounter_ID])
REFERENCES [dbo].[PatientEncounter] ([PatientEncounter_ID])
GO
ALTER TABLE [dbo].[Charge] WITH CHECK ADD CONSTRAINT [FK_Charge_RTCourse] FOREIGN KEY ([RTCourse_ID])
REFERENCES [dbo].[RTCourse] ([RTCourse_ID])
GO
ALTER TABLE [dbo].[Charge] WITH CHECK ADD CONSTRAINT [FK_Charge_SysTherCourse] FOREIGN KEY ([SysTherCourse_ID])
REFERENCES [dbo].[SysTherCourse] ([SysTherCourse_ID])
GO
ALTER TABLE [dbo].[TimeLineItem] WITH CHECK ADD CONSTRAINT [FK_TimeLineItem_Patient] FOREIGN KEY ([Patient_ID])
REFERENCES [dbo].[Patient] ([Patient_ID])
GO
ALTER TABLE [dbo].[TimeLineItemStatus] WITH CHECK ADD CONSTRAINT [FK_TimeLineItemStatus_TimeLineItem] FOREIGN KEY ([TimeLineItem_ID])
REFERENCES [dbo].[TimeLineItem] ([TimeLineItem_ID])
GO
ALTER TABLE [dbo].[TimeLineItemStatusPrecursor] WITH CHECK ADD CONSTRAINT [FK_TimeLineItemStatusPrecursor_TimeLineItemStatus] FOREIGN KEY ([TimeLineItemStatus_ID])
REFERENCES [dbo].[TimeLineItemStatus] ([TimeLineItemStatus_ID])
GO
ALTER TABLE [dbo].[HCO_Site] WITH CHECK ADD CONSTRAINT [FK_HCO_Site_HCO] FOREIGN KEY ([HCO_ID])
REFERENCES [dbo].[HCO] ([HCO_ID])
GO
ALTER TABLE [dbo].[HCO_SiteCount] WITH CHECK ADD CONSTRAINT [FK_HCO_SiteCount_HCO_Site] FOREIGN KEY ([HCO_Site_ID])
REFERENCES [dbo].[HCO_Site] ([HCO_Site_ID])
GO
ALTER TABLE [dbo].[HCO_SiteUnitCount] WITH CHECK ADD CONSTRAINT [FK_HCO_SiteUnitCount_HCO_Site] FOREIGN KEY ([HCO_Site_ID])
REFERENCES [dbo].[HCO_Site] ([HCO_Site_ID])
GO
ALTER TABLE [dbo].[HCO_SiteUnitUtilizationCount] WITH CHECK ADD CONSTRAINT [FK_HCO_SiteUnitUtilizationCount_HCO_Site] FOREIGN KEY ([HCO_Site_ID])
REFERENCES [dbo].[HCO_Site] ([HCO_Site_ID])
GO
ALTER TABLE [dbo].[HCO_SiteCapabilities] WITH CHECK ADD CONSTRAINT [FK_HCO_SiteCapabilities_HCO_Site] FOREIGN KEY ([HCO_Site_ID])
REFERENCES [dbo].[HCO_Site] ([HCO_Site_ID])
GO
ALTER TABLE [dbo].[HCO_SiteStaff] WITH CHECK ADD CONSTRAINT [FK_HCO_SiteStaff_HCO_Site] FOREIGN KEY ([HCO_Site_ID])
REFERENCES [dbo].[HCO_Site] ([HCO_Site_ID])
GO
ALTER TABLE [dbo].[HCO_SiteImgTrtUnitInfo] WITH CHECK ADD CONSTRAINT [FK_HCO_SiteImgTrtUnitInfo_HCO_Site] FOREIGN KEY ([HCO_Site_ID])
REFERENCES [dbo].[HCO_Site] ([HCO_Site_ID])
GO
ALTER TABLE [dbo].[HCO_SiteImgTrtUnitQA] WITH CHECK ADD CONSTRAINT [FK_HCO_SiteImgTrtUnitQA_HCO_SiteImgTrtUnitInfo] FOREIGN KEY ([HCO_SiteImgTrtUnitInfo_ID])
REFERENCES [dbo].[HCO_SiteImgTrtUnitInfo] ([HCO_SiteImgTrtUnitInfo_ID])
GO
