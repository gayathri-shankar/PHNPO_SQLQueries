use CDWWork3;

DECLARE @StartDate DateTime2(0), @EndDate DateTime2(0)                                  

SET @StartDate = CAST('2019-01-01' AS datetime2(0))
SET @EndDate =  CAST('2025-01-01' AS datetime2(0))

SELECT  p.Sta3n,sp.PatientLastName, sp.PatientFirstName, sp.Gender, Sp.SelfIdentifiedGender
sp.PatientSSN,d.race,
e.ethnicity,t.ICD10Code, p.RecordedDateTime, p.EnteredDateTime, p.InterestDateTime,p.OnsetDateTime,p.ProblemListCondition,
p.ResolvedDateTime,C.ClinicalTerm,C.ClinicalTermScope,
r.ProviderNarrative, p.ActiveFlag

FROM CDWWork3.Outpat.ProblemList_EHR p
inner join SPatient.SPatient_EHR sp on p.PatientSID = sp.PatientSID
--inner join Dim.Sta3n_EHR s on p.Sta3n = s.Sta3n
inner join Dim.ICD10_EHR t on p.ICD10SID = t.ICD10SID
inner join Dim.ProviderNarrative_EHR r on p.ProviderNarrativeSID = r.ProviderNarrativeSID
join Dim.ClinicalTerm_EHR C on C.ClinicalTermSID = p.ClinicalTermSID
LEFT JOIN (SELECT PatientSID, MAX(Race) as Race
                                FROM CDWWork3.PatSub.PatientRace_EHR
                                WHERE Race NOT IN ('DECLINED TO ANSWER','UNKNOWN BY PATIENT')
                                GROUP BY PatientSID) AS d on p.PatientSID = d.PatientSID
LEFT JOIN (SELECT PatientSID, MAX(Ethnicity) as Ethnicity
                                FROM CDWWork3.PatSub.PatientEthnicity_EHR
                                WHERE Ethnicity NOT IN ('DECLINED TO ANSWER','UNKNOWN BY PATIENT')
                                GROUP BY PatientSID) AS e on p.PatientSID = e.PatientSID

where PatientSSN in 
(
'569688529',
'280422286',
'289883754',
'223499899',
'350883909',
'552871539',
'289743906',
'289620263',
'526929213',
'541580538',
'298587602',
'280804620',
'538383149',
'552899129',
'445485477',
'252717598',
'502541395',
'629561842',
'481621721',
'526661613',
'542213173',
'542628023',
'157400931',
'278880056',
'607980496',
'413518038',
'270921724',
'287407815',
'531767536',
'286860293',
'277020925',
'297887916',
'383866723',
'544784523',
'293884315',
'127882670',
'547252635',
'541529193',
'300503443',
'544783474',
'540509734',
'278626873',
'310724487',
'284761407',
'048283220',
'406291633',
'541866397',
'635127152',
'541584710',
'338427513',
'327904699',
'518751560',
'528504097',
'543484206'
)
and p.EnteredDateTime >= @StartDate
	and p.EnteredDateTime < @EndDate
order by PatientLastName, RecordedDateTime;

--select distinct Sta3n from  CDWWork3.Outpat.ProblemList_EHR order by Sta3n

--select distinct StaPa, StaPaname from  CDWWork3.Dim.Institution_EHR 
--where StaPa = '668'
--order by StaPa