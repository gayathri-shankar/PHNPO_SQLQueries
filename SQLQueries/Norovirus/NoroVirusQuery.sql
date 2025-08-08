USE CDWWork3;

DECLARE @StartDate DateTime2(0), @EndDate DateTime2(0)                                  

SET @StartDate = CAST('2019-01-01' AS datetime2(0))
SET @EndDate =  CAST('2025-01-01' AS datetime2(0))


DROP TABLE IF EXISTS #Flu_tests
SELECT
cast(a.LabChemSpecimenDateTime as date) as 'SpecimenDate'
,a.PatientSID
,a.Sta3n
,i.StaPa
,i.StaPaName
,b.LabChemTestName
,a.LabChemResultValue
,a.RequestingLocationSID
,a.RequestingInstitutionSID
,i.InstitutionCode
,i.InstitutionName
,d.DivisionName
,LP.LabPanelComment
,L.LOINC
,L.Component
INTO #Flu_tests
FROM [CDWWork3].Chem.LabChem_EHR a
LEFT JOIN [CDWWork3].Dim.LabChemTest_EHR b ON a.LabChemTestSID = b.LabChemTestSID   
LEFT JOIN [cdwwork3].[Dim].[Location_EHR] c ON a.RequestingLocationSID = c.LocationSID 
LEFT JOIN [cdwwork3].[Dim].[Institution_EHR] i ON i.InstitutionSID = c.InstitutionSID
LEFT JOIN [cdwwork3].[Dim].[Division_EHR] d ON d.DivisionSID = c.DivisionSID 
LEFT JOIN  [cdwwork3].[Chem].[LabPanel_EHR] LP ON LP.LabPanelSID = a.LabPanelSID
LEFT JOIN [cdwwork3].[Dim].[LOINC_EHR] L ON L.LOINCSID = a.LOINCSID
WHERE a.LabChemSpecimenDateTime >= @StartDate
and a.LabChemSpecimenDateTime < @EndDate
AND b.LabChemTestName not like '%NOROXYCODONE%' and b.LabChemTestName not like '%NOROXYMORPHONE%' and b.LabChemTestName not like '%Bacterial Vaginosis PCR%'
AND (b.LabChemTestName like '%NORO%' OR b.LabChemTestName like '%GI%Panel%' OR b.LabChemTestName like '%GI%PCR%'  OR b.LabChemTestName like '%Ref%' OR b.LabChemTestName like '%culture%' 
OR b.LabChemTestName in ('PCR NOROVIRUS GI/GII',
'NORWALK V,PCR,STOOL',
'NOROVIRUS, RT-PCR',
'NOROVIRUS, RNA (QUAL)~Q',
'NOROVIRUS, GII',
'NOROVIRUS, EIA (STOOL)',
'NOROVIRUS RT-PCR [SPL]',
'NOROVIRUS RNA,RT PCR',
'NOROVIRUS RNA,QL RT PCR',
'NOROVIRUS RNA,QL REAL TIME PCR',
'NOROVIRUS RNA, RT-PCR',
'NOROVIRUS RNA, QUALITATIVE REAL-TIME PCR',
'NOROVIRUS RNA, QUAL PCR',
'NOROVIRUS RNA, QL PCR',
'NOROVIRUS RNA QUAL,RT-PCR,STOOL',
'NOROVIRUS RNA QUAL',
'NOROVIRUS RNA PCR QUEST',
'NOROVIRUS PCR(O)',
'NOROVIRUS PCR',
'NOROVIRUS GRP 2 PCR',
'NOROVIRUS GII.',
'NOROVIRUS GII, PCR (LC)',
'NOROVIRUS GII LC',
'NOROVIRUS GII (LC)',
'NOROVIRUS GII',
'NOROVIRUS GI/GII-PCR',
'NOROVIRUS GI/GII-BIOFIRE',
'NOROVIRUS GI/GII.',
'NOROVIRUS GI/GII,PCR',
'NOROVIRUS GI/GII, PCR',
'NOROVIRUS GI/GII, BIO',
'NOROVIRUS GI/GII*NE',
'NOROVIRUS GI/GII(PHRL)',
'NOROVIRUS GI/GII(PCR)* (V2)',
'NOROVIRUS GI/GII(LC)',
'NOROVIRUS GI/GII(BIOFIRE)',
'NOROVIRUS GI/GII PCR (LC)',
'NOROVIRUS GI/GII PCR (BIOFIRE)',
'NOROVIRUS GI/GII PCR',
'NOROVIRUS GI/GII NAT',
'NOROVIRUS GI/GII LCA',
'NOROVIRUS GI/GII DNA(O)',
'NOROVIRUS GI/GII BF',
'NOROVIRUS GI/GII (VA PCR)',
'NOROVIRUS GI/GII (PCR)',
'NOROVIRUS GI/GII (LABCORP)',
'NOROVIRUS GI/GII (GIP)',
'NOROVIRUS GI/GII (GI)',
'NOROVIRUS GI/GII (GI PNL)',
'NOROVIRUS GI/GII (BIOFIRE)*IA',
'NOROVIRUS GI/GII (BIOFIRE)',
'NOROVIRUS GI/GII (BF)',
'NOROVIRUS GI/GII (38470)',
'NOROVIRUS GI/GII',
'NOROVIRUS GI',
'NOROVIRUS GENOGROUP II',
'NOROVIRUS GENOGROUP I',
'NOROVIRUS GENOGROUP 2',
'NOROVIRUS GASTROENTERITIS (H&ETL)',
'NOROVIRUS G2',
'NOROVIRUS G1',
'NOROVIRUS DETECTION DNA (REFLEX)*IC',
'NOROVIRUS CONFIRMATION (STATE)',
'NOROVIRUS ANTIGEN (STOOL)',
'NOROVIRUS ANTIGEN (QL)',
'NOROVIRUS ANTIGEN',
'NOROVIRUS AG, EIA STOOL $44',
'NOROVIRUS 2 PCR',
'NOROVIRUS 2 BY PCR',
'NOROVIRUS 2',
'NOROVIRUS 1 BY PCR',
'NOROVIRUS (PCR)',
'NOROVIRUS (CEPHEID)',
'NOROVIRUS (AL/CN/Q)',
'NOROVIRUS (AL/CN/BH/SY/Q)',
'NOROVIRUS (19098)',
'NOROVIRUS',
'NOROVIRU GI/GII PCR',
'MP NOROVIRUS GI/GII',
'MISCELLANEOUS',
'GI PROFILE STOOL PCR',
'GI PCR',
'GI PATHOGEN PANEL PCR - VCU',
'GI PANEL SCREEN (BIOFIRE)',
'GI PANEL SCREEN',
'_NOROVIRUS PCR',
'[ NON-MENU TEST LCA',
'.NOROVIRUS GII',
'.NOROVIRUS GI/GII',
'*NOROVIRUS PCR',
'*NOROVIRUS GI/GII(BF)',
'(BF) NOROVIRUS'
)
OR L.LOINC IN ('104434','104435','105058','10696-3','40863-3','41035-7','49117-5','54905-5','54906-3','56748-7','60427-2','76628-7','79388-5','7973-1','7974-9','80375-9','82211-4','90287-4','90288-2','90289-0','90449-0','92692-3','97525-0','97532-6') 
)
AND ((I.StaPa like '387%' OR I.StaPa like '687%' OR I.StaPa like '757%' OR I.StaPa like '692%' OR I.StaPa like '653%' OR I.StaPa like '668%' OR I.StaPa like '200%' OR I.StaPa like '556%') 
OR (a.Sta3n like '387%' OR a.Sta3n like '687%' OR a.Sta3n like '757%' OR a.Sta3n like '692%' OR a.Sta3n like '653%' OR a.Sta3n like '668%' OR a.Sta3n like '200%' OR a.Sta3n like '556%'))


--select distinct StaPa FROM #Flu_tests

--select distinct LabChemTestName from #Flu_tests order by LabChemTestName

--select distinct Sta3n from #Flu_results order by Sta3n

--add patient and facility info, select only positives, or select all tested
DROP TABLE IF EXISTS #Flu_final_tbl
select
a.PatientSID
,a.Sta3n
,a.SpecimenDate
,a.LabChemTestName
,a.LabChemResultValue
--,a.ResultCategory
,a.InstitutionCode
,a.InstitutionName
,a.DivisionName
--,a.LabChemResultNumericValue
,a.LabPanelComment
,a.LOINC
,a.Component
,b.PatientName
,b.PatientSSN
,b.Gender
,cast(b.BirthDateTime as date) as BirthDate
,DATEDIFF(year, BirthDateTime, SpecimenDate) as AgeTested 
,c.State as 'PatientState'
,c.AddressType
,d.race
,e.ethnicity
INTO #Flu_final_tbl
FROM #Flu_tests a
left join CDWWork3.SPatient.SPatient_EHR b on a.PatientSID = b.PatientSID
left join CDWWork3.[SPatient].[SPatientAddress_EHR] c on a.PatientSID = c.PatientSID
LEFT JOIN (SELECT PatientSID, MAX(Race) as Race
                                FROM CDWWork3.PatSub.PatientRace_EHR
                                WHERE Race NOT IN ('DECLINED TO ANSWER','UNKNOWN BY PATIENT')
                                GROUP BY PatientSID) AS d on a.PatientSID = d.PatientSID
LEFT JOIN (SELECT PatientSID, MAX(Ethnicity) as Ethnicity
                                FROM CDWWork3.PatSub.PatientEthnicity_EHR
                                WHERE Ethnicity NOT IN ('DECLINED TO ANSWER','UNKNOWN BY PATIENT')
                                GROUP BY PatientSID) AS e on a.PatientSID = e.PatientSID
where 
--a.ResultCategory = 'Positive'
--and 
b.CDWPossibleTestPatientFlag <> 'Y'
and PatientName not like 'ZZ%'
and PatientName not like 'QQ%'
and PatientName not like 'TEST,%'
and PatientSSN not like '*Missing*'
and PatientSSN not like '%P'


                 
--Facility and race/ethnicity grouped
DROP TABLE IF EXISTS #Final_Flu_Grouped
SELECT DISTINCT
a.PatientSID
,a.Sta3n
,a.PatientName
,a.PatientSSN
,a.SpecimenDate
,a.LabChemTestName
,a.LabChemResultValue
,a.LOINC
,a.Component
,a.InstitutionCode
,a.InstitutionName
,a.DivisionName
,a.LabPanelComment
,a.BirthDate
,a.AgeTested
,CASE
      when AgeTested BETWEEN 0 AND 24 then '0-24'	
      When AgeTested Between 25 AND 44 then '25-44'	
      When AgeTested Between 45 AND 64 then '45-64'	
      When AgeTested between 65 AND 84 then '65-84'	
      when AgeTested between 85 and 200 then '85+'	
	End AS AgeGroup
,a.Gender
,CASE 
              WHEN Ethnicity like 'HISPANIC%' THEN 'Hispanic/Latino'
              WHEN Race like 'WHITE%' and (Ethnicity like 'NOT HISPANIC%' or Ethnicity IS NULL) THEN 'Non-Hispanic White'
              WHEN Race like 'BLACK%' and (Ethnicity like 'NOT HISPANIC%' or Ethnicity IS NULL) THEN 'Non-Hispanic Black'
              WHEN Race like 'ASIAN%' and (Ethnicity like 'NOT HISPANIC%' or Ethnicity IS NULL) THEN 'Non-Hispanic Asian'
              WHEN Race like 'AMERICAN%' and (Ethnicity like 'NOT HISPANIC%' or Ethnicity IS NULL) THEN 'Non-Hispanic American Indian or Alaskan Native'
              WHEN Race like 'NATIVE%' and (Ethnicity like 'NOT HISPANIC%' or Ethnicity IS NULL) THEN 'Non-Hispanic Native Hawaiian or Other Pacific Islander'
              ELSE 'Unknown'
                             END AS RaceEthnicity
,fac.ParentStation
INTO #Final_Flu_Grouped
FROM #Flu_final_tbl a
left JOIN OPHSR_Flu.App.Flu_Facilities fac ON fac.InstitutionCode = a.InstitutionCode

select * from #Final_Flu_Grouped where 
--LabChemResultValue <> 'NOT DETECTED' AND LabChemResultValue <> 'NOT_DETECT' AND LabChemResultValue <> 'Negative' and 
LabChemTestName not like '%NOROXYCODONE%' and LabChemTestName not like '%NOROXYMORPHONE%' and LabChemTestName not like '%Bacterial Vaginosis PCR%'
AND LabChemTestName not like '%Ref%' AND LabChemTestName not like '%culture%' 
and DivisionName like '%668%'
--Sta3n = '668'
order by Sta3n, SpecimenDate desc


--select distinct LabChemTestName from #Final_Flu_Grouped 
----where LabChemTestName like '%noro%culture%'
----and Sta3n = '668'
--order by LabChemTestName


DECLARE @StartDate DateTime2(0), @EndDate DateTime2(0)                                  

SET @StartDate = CAST('2019-01-01' AS datetime2(0))
SET @EndDate =  CAST('2025-01-01' AS datetime2(0))

