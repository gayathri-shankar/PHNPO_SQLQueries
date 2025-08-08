USE CDWWork3;

DECLARE @StartDate DateTime2(0), @EndDate DateTime2(0)			

SET @StartDate = CAST('2024-08-01' AS datetime2(0))
SET @EndDate =  GetDate()

------------------
--Inpatient visits
------------------
DROP TABLE IF EXISTS #hospitalizations
SELECT * 
into #hospitalizations
FROM Inpat.Inpatient_EHR
WHERE AdmitDateTime >= @StartDate and AdmitDateTime <= @EndDate

------------------
--patient info
------------------
drop table if exists #hospAdmits
Select DISTINCT
--Loc.LocationSID, a.AdmitWardLocationSID,b.WardLocationSID,
--I.InstitutionCode,--LC.StaPaName,
--SPA.[State],
p.PatientLastName,
p.PatientFirstName,
p.PatientSSN,
p.Age,
p.BirthDateTime,
p.DeathDateTime,
p.Gender,
p.SelfIdentifiedGender,
PR.Race,
PE.Ethnicity,
p.VeteranFlag,
Elig.VeteranFlag as eligVeteran,
CASE WHEN p.VeteranFlag = 'Y' THEN 'Veteran'
	WHEN p.VeteranFlag = 'Y' AND p.PatientType like '%employee%' THEN 'Veteran Employee'
	ELSE 'Non-Veteran'
	END AS Eligibility,
pos.PeriodOfService,
pos.PeriodOfServiceCode,
pd.ServiceConnectedPercent,
pd.CombatServiceFlag,pd.ServiceConnectedFlag,
--pType.VeteranFlag,
b.[MedicalService],
b.[PrimaryLocation],
b.WardLocationName,
b.DivisionName,
b.Specialty as BedSpeciality,
--b.Sta6a,
b.[BedSection],
rb.RoomBed,
rb.RoomBedDescription,
Inp.DischargeWardCDR,
TrS.TreatingSpecialtyName,TrS.Specialty,TrS.ServiceSection

--ICU details
,tr.Sta3n
,concat(p.PatientLastName,', ', left(p.PatientFirstName,1),' - ', right(p.Patientssn,4) ) as Patient
,CAST(tr.PatientTransferDateTime as date) as TransferDate
,wd1.WardLocationName as Gaining_Ward
,tr.MPCRChangeFlag
,CAST(tr.AdmitDateTime as date) as ICUAdmitDate
,CAST(tr.DischargeDateTime as date) as ICUDischargeDate
,wd2.WardLocationName as Losing_Ward
,tr.LosingWardCDR,
---


--a.[AdmitDiagnosis],
a.AdmitDateTime as hospadmit,
a.DischargeDateTime  as hospdisch,
a.DischargeStatus,
a.DispositionType,
a.AdmitDiagnosis,
a.DischargeFromService,
a.sta3n as ptsta3n,
I.StaPa,
D.Sta6a,
ICD.ICD10Code,
b.Sta6a AS InstCode,
CASE
WHEN b.Sta6a  like '%402%'then '(402) Augusta,ME'
WHEN b.Sta6a  like '%405%'then '(405) White River Junction,VT'
WHEN b.Sta6a  like '%436%'then '(436) Fort Harrison,MT'
WHEN b.Sta6a  like '%437%'then '(437) Fargo,ND'
WHEN b.Sta6a  like '%438%'then '(438) Sioux Falls,SD'
WHEN b.Sta6a  like '%442%'then '(442) Cheyenne,WY'
WHEN b.Sta6a  like '%459%'then '(459) Honolulu,HI'
WHEN b.Sta6a  like '%460%'then '(460) Wilmington,DE'
WHEN b.Sta6a  like '%463%'then '(463) Anchorage,AK'
WHEN b.Sta6a  like '%501%'then '(501) Albuquerque,NM'
WHEN b.Sta6a  like '%502%'then '(502) Pineville,LA'
WHEN b.Sta6a  like '%503%'then '(503) Altoona,PA'
WHEN b.Sta6a  like '%504%'then '(504) Amarillo,TX'
WHEN b.Sta6a  like '%506%'then '(506) Ann Arbor,MI'
WHEN b.Sta6a  like '%508%'then '(508) Atlanta,GA'
WHEN b.Sta6a  like '%509%'then '(509) Augusta,GA'
WHEN b.Sta6a  like '%512%'then '(512) Baltimore,MD'
WHEN b.Sta6a  like '%515%'then '(515) Battle Creek,MI'
WHEN b.Sta6a  like '%516%'then '(516) Bay Pines,FL'
WHEN b.Sta6a  like '%517%'then '(517) Beckley,WV'
WHEN b.Sta6a  like '%518%'then '(518) Bedford,MA'
WHEN b.Sta6a  like '%519%'then '(519) Big Spring,TX'
WHEN b.Sta6a  like '%520%'then '(520) Biloxi,MS'
WHEN b.Sta6a  like '%521%'then '(521) Birmingham,AL'
WHEN b.Sta6a  like '%523%'then '(523) Boston,MA'
WHEN b.Sta6a  like '%526%'then '(526) Bronx,NY'
WHEN b.Sta6a  like '%528%'then '(528) Buffalo,NY'
WHEN b.Sta6a  like '%529%'then '(529) Butler,PA'
WHEN b.Sta6a  like '%531%'then '(531) Boise,ID'
WHEN b.Sta6a  like '%534%'then '(534) Charleston,SC'
WHEN b.Sta6a  like '%537%'then '(537) Chicago,IL'
WHEN b.Sta6a  like '%538%'then '(538) Chillicothe,OH'
WHEN b.Sta6a  like '%539%'then '(539) Cincinnati,OH'
WHEN b.Sta6a  like '%540%'then '(540) Clarksburg,WV'
WHEN b.Sta6a  like '%541%'then '(541) Cleveland,OH'
WHEN b.Sta6a  like '%542%'then '(542) Coatesville,PA'
WHEN b.Sta6a  like '%544%'then '(544) Columbia,SC'
WHEN b.Sta6a  like '%546%'then '(546) Miami,FL'
WHEN b.Sta6a  like '%548%'then '(548) West Palm Beach,FL'
WHEN b.Sta6a  like '%549%'then '(549) Dallas,TX'
WHEN b.Sta6a  like '%550%'then '(550) Danville,IL'
WHEN b.Sta6a  like '%552%'then '(552) Dayton,OH'
WHEN b.Sta6a  like '%553%'then '(553) Detroit,MI'
WHEN b.Sta6a  like '%554%'then '(554) Denver,CO'
WHEN b.Sta6a  like '%556%'then '(556) North Chicago,IL'
WHEN b.Sta6a  like '%557%'then '(557) Dublin,GA'
WHEN b.Sta6a  like '%558%'then '(558) Durham,NC'
WHEN b.Sta6a  like '%561%'then '(561) East Orange,NJ'
WHEN b.Sta6a  like '%562%'then '(562) Erie,PA'
WHEN b.Sta6a  like '%564%'then '(564) Fayetteville,AR'
WHEN b.Sta6a  like '%565%'then '(565) Fayetteville,NC'
WHEN b.Sta6a  like '%568%'then '(568) Fort Meade,SD'
WHEN b.Sta6a  like '%570%'then '(570) Fresno,CA'
WHEN b.Sta6a  like '%573%'then '(573) Gainesville,FL'
WHEN b.Sta6a  like '%575%'then '(575) Grand Junction,CO'
WHEN b.Sta6a  like '%578%'then '(578) Hines,IL'
WHEN b.Sta6a  like '%580%'then '(580) Houston,TX'
WHEN b.Sta6a  like '%581%'then '(581) Huntington,WV'
WHEN b.Sta6a  like '%583%'then '(583) Indianapolis,IN'
WHEN b.Sta6a  like '%585%'then '(585) Iron Mountain,MI'
WHEN b.Sta6a  like '%586%'then '(586) Jackson,MS'
WHEN b.Sta6a  like '%589%'then '(589) Kansas City,MO'
WHEN b.Sta6a  like '%590%'then '(590) Hampton,VA'
WHEN b.Sta6a  like '%593%'then '(593) North Las Vegas,NV'
WHEN b.Sta6a  like '%595%'then '(595) Lebanon,PA'
WHEN b.Sta6a  like '%596%'then '(596) Lexington,KY'
WHEN b.Sta6a  like '%598%'then '(598) Little Rock,AR'
WHEN b.Sta6a  like '%600%'then '(600) Long Beach,CA'
WHEN b.Sta6a  like '%603%'then '(603) Louisville,KY'
WHEN b.Sta6a  like '%605%'then '(605) Loma Linda,CA'
WHEN b.Sta6a  like '%607%'then '(607) Madison,WI'
WHEN b.Sta6a  like '%608%'then '(608) Manchester,NH'
WHEN b.Sta6a  like '%610%'then '(610) Marion,IN'
WHEN b.Sta6a  like '%612%'then '(612) Sacramento,CA'
WHEN b.Sta6a  like '%613%'then '(613) Martinsburg,WV'
WHEN b.Sta6a  like '%614%'then '(614) Memphis,TN'
WHEN b.Sta6a  like '%618%'then '(618) Minneapolis,MN'
WHEN b.Sta6a  like '%619%'then '(619) Montgomery,AL'
WHEN b.Sta6a  like '%620%'then '(620) Montrose,NY'
WHEN b.Sta6a  like '%621%'then '(621) Mountain Home,TN'
WHEN b.Sta6a  like '%623%'then '(623) Muskogee,OK'
WHEN b.Sta6a  like '%626%'then '(626) Nashville,TN'
WHEN b.Sta6a  like '%629%'then '(629) New Orleans,LA'
WHEN b.Sta6a  like '%630%'then '(630) New York,NY'
WHEN b.Sta6a  like '%631%'then '(631) Leeds,MA'
WHEN b.Sta6a  like '%632%'then '(632) Northport,NY'
WHEN b.Sta6a  like '%635%'then '(635) Oklahoma City,OK'
WHEN b.Sta6a  like '%636%'then '(636) Omaha,NE'
WHEN b.Sta6a  like '%637%'then '(637) Asheville,NC'
WHEN b.Sta6a  like '%640%'then '(640) Palo Alto,CA'
WHEN b.Sta6a  like '%642%'then '(642) Philadelphia,PA'
WHEN b.Sta6a  like '%644%'then '(644) Phoenix,AZ'
WHEN b.Sta6a  like '%646%'then '(646) Pittsburgh,PA'
WHEN b.Sta6a  like '%648%'then '(648) Portland,OR'
WHEN b.Sta6a  like '%649%'then '(649) Prescott,AZ'
WHEN b.Sta6a  like '%650%'then '(650) Providence,RI'
WHEN b.Sta6a  like '%652%'then '(652) Richmond,VA'
WHEN b.Sta6a  like '%653%'then '(653) Roseburg,OR'
WHEN b.Sta6a  like '%654%'then '(654) Reno,NV'
WHEN b.Sta6a  like '%655%'then '(655) Saginaw,MI'
WHEN b.Sta6a  like '%656%'then '(656) St. Cloud,MN'
WHEN b.Sta6a  like '%657%'then '(657) St. Louis,MO'
WHEN b.Sta6a  like '%658%'then '(658) Salem,VA'
WHEN b.Sta6a  like '%659%'then '(659) Salisbury,NC'
WHEN b.Sta6a  like '%660%'then '(660) Salt Lake City,UT'
WHEN b.Sta6a  like '%662%'then '(662) San Francisco,CA'
WHEN b.Sta6a  like '%663%'then '(663) Seattle,WA'
WHEN b.Sta6a  like '%664%'then '(664) San Diego,CA'
WHEN b.Sta6a  like '%666%'then '(666) Sheridan,WY'
WHEN b.Sta6a  like '%667%'then '(667) Shreveport,LA'
WHEN b.Sta6a  like '%668%'then '(668) Spokane,WA'
WHEN b.Sta6a  like '%671%'then '(671) San Antonio,TX'
WHEN b.Sta6a  like '%672%'then '(672) San Juan,PR'
WHEN b.Sta6a  like '%673%'then '(673) Tampa,FL'
WHEN b.Sta6a  like '%674%'then '(674) Temple,TX'
WHEN b.Sta6a  like '%675%'then '(675) Orlando,FL'
WHEN b.Sta6a  like '%676%'then '(676) Tomah,WI'
WHEN b.Sta6a  like '%678%'then '(678) Tucson,AZ'
WHEN b.Sta6a  like '%679%'then '(679) Tuscaloosa,AL'
WHEN b.Sta6a  like '%687%'then '(687) Walla Walla,WA'
WHEN b.Sta6a  like '%688%'then '(688) Washington,DC'
WHEN b.Sta6a  like '%689%'then '(689) West Haven,CT'
WHEN b.Sta6a  like '%691%'then '(691) Los Angeles,CA'
WHEN b.Sta6a  like '%692%'then '(692) White City,OR'
WHEN b.Sta6a  like '%693%'then '(693) Wilkes-Barre,PA'
WHEN b.Sta6a  like '%695%'then '(695) Milwaukee,WI'
WHEN b.Sta6a  like '%740%'then '(740) Harlingen,TX'
WHEN b.Sta6a  like '%756%'then '(756) El Paso,TX'
WHEN b.Sta6a  like '%757%'then '(757) Columbus,OH'
ELSE 'Other'
END AS 'InstName'
--a.DischargeFromFacility,
into #hospAdmits
from #hospitalizations a 
left join Dim.WardLocation_EHR b on a.AdmitWardLocationSID = b.WardLocationSID --and a.Sta3n = b.Sta3n
left join Dim.BedSection_EHR BS ON BS.BedSection = b.BedSection
LEFT join SPatient.SPatient_EHR p on a.PatientSID = p.PatientSID
LEFT JOIN SPatient.SPatientDisability_EHR pd on pd.PatientSID = p.patientSID
LEFT JOIN CDWWork3.SPatient.SPatientAddress_EHR SPA ON  SPA.PatientSID = p.PatientSID
left join CDWWork3.Inpat.PatientTransfer_EHR tr ON tr.PatientSID = p.PatientSID

LEFT JOIN CDWWork3.Dim.WardLocation_EHR wd1 ON wd1.WardLocationSID = tr.GainingWardLocationSID
LEFT JOIN CDWWork3.Dim.WardLocation_EHR wd2 ON wd2.WardLocationSID = tr.LosingWardLocationSID


LEFT JOIN [cdwwork3].[Dim].[Location_EHR] Loc ON a.AdmitWardLocationSID = Loc.LocationSID  
LEFT JOIN [cdwwork3].[Dim].TreatingSpecialty_EHR TrS ON Loc.TreatingSpecialtySID = TrS.TreatingSpecialtySID 
LEFT JOIN [cdwwork3].[Dim].[Institution_EHR] I ON I.InstitutionSID = Loc.InstitutionSID
LEFT JOIN [cdwwork3].[Dim].[Division_EHR] D ON D.DivisionSID = b.DivisionSID
LEFT JOIN [cdwwork3].[Inpat].[Inpatient_EHR] InP ON InP.InpatientSID= a.InpatientSID
left join  [cdwwork3].[Dim].[MASEligibility_EHR] Elig on p.EligibilitySID = Elig.MASEligibilitySID
left join Dim.RoomBed_EHR rb ON rb.RoomBedSID = InP.AdmitRoomBedSID
LEFT JOIN CDWWork3.[Inpat].[InpatientDiagnosis_EHR] Diag ON Diag.InpatientSID = a.InpatientSID
--LEFT JOIN [cdwwork3].[Dim].PatientType_EHR pType ON pType.PatientTypeSID = p.PatientTypeSID
LEFT JOIN CDWWork3.Dim.ICD10_EHR ICD ON ICD.ICD10SID = diag.ICD10SID
LEFT JOIN [cdwwork3].[Dim].[PeriodOfService_EHR] pos ON pos.PeriodOfServiceSID = p.PeriodOfServiceSID
left join  CDWWork3.[PatSub].[PatientRace_EHR] PR on p.PatientSID = PR.PatientSID
left join  CDWWork3.[PatSub].[PatientEthnicity_EHR] PE on p.PatientSID = PE.PatientSID
left join  CDWWork3.[Dim].[Ethnicity_EHR] EE on EE.EthnicitySID = PE.EthnicitySID


where 
--b.WardLocationName like '%ICU%'
  (a.Sta3n = 200 
  --OR 
  --((I.StaPa like '687%' OR I.StaPa like '757%' OR I.StaPa like '692%' OR I.StaPa like '653%' OR I.StaPa like '668%' OR I.StaPa like '556%') 
 OR (D.Sta6a like '687%' OR D.Sta6a like '757%' OR D.Sta6a like '692%' OR D.Sta6a like '653%' OR D.Sta6a like '668%' OR D.Sta6a like '556%') 
 )
AND (ICD.ICD10Code like 'J09%' OR ICD.ICD10Code like 'J10%'  Or ICD.ICD10Code like 'J11%')
AND tr.AdmitDateTime >= CAST(@StartDate as datetime2(0))
AND (wd1.WardLocationName LIKE ('%ICU%') OR wd1.WardLocationName LIKE ('%CCU%')
     OR wd2.WardLocationName LIKE ('%ICU%') OR wd2.WardLocationName LIKE ('%CCU%'))

order by p.PatientSSN;

select * from #hospAdmits 
order by PatientSSN



