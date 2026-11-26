BEGIN TRANSACTION;
CREATE TABLE "DimEducationStage" (
"stage_key" TEXT,
  "education_system" TEXT,
  "education_system_ar" TEXT,
  "education_stage" TEXT,
  "education_stage_ar" TEXT
);
INSERT INTO "DimEducationStage" VALUES('azhar|pre_primary','azhar','التعليم الأزهري','pre_primary','ما قبل الابتدائي');
INSERT INTO "DimEducationStage" VALUES('azhar|preparatory','azhar','التعليم الأزهري','preparatory','إعدادي');
INSERT INTO "DimEducationStage" VALUES('azhar|primary','azhar','التعليم الأزهري','primary','ابتدائي');
INSERT INTO "DimEducationStage" VALUES('azhar|qiraat','azhar','التعليم الأزهري','qiraat','قراءات');
INSERT INTO "DimEducationStage" VALUES('azhar|secondary','azhar','التعليم الأزهري','secondary','ثانوي أزهري');
INSERT INTO "DimEducationStage" VALUES('moe_nontechnical|community','moe_nontechnical','التربية والتعليم: غير الفني، شامل الخاص والتربية الخاصة والمجتمعي','community','تعليم مجتمعي');
INSERT INTO "DimEducationStage" VALUES('moe_nontechnical|general_secondary','moe_nontechnical','التربية والتعليم: غير الفني، شامل الخاص والتربية الخاصة والمجتمعي','general_secondary','ثانوي عام');
INSERT INTO "DimEducationStage" VALUES('moe_nontechnical|pre_primary','moe_nontechnical','التربية والتعليم: غير الفني، شامل الخاص والتربية الخاصة والمجتمعي','pre_primary','ما قبل الابتدائي');
INSERT INTO "DimEducationStage" VALUES('moe_nontechnical|preparatory','moe_nontechnical','التربية والتعليم: غير الفني، شامل الخاص والتربية الخاصة والمجتمعي','preparatory','إعدادي');
INSERT INTO "DimEducationStage" VALUES('moe_nontechnical|primary','moe_nontechnical','التربية والتعليم: غير الفني، شامل الخاص والتربية الخاصة والمجتمعي','primary','ابتدائي');
INSERT INTO "DimEducationStage" VALUES('moe_nontechnical|special_education','moe_nontechnical','التربية والتعليم: غير الفني، شامل الخاص والتربية الخاصة والمجتمعي','special_education','تربية خاصة');
INSERT INTO "DimEducationStage" VALUES('moe_technical|agricultural_secondary','moe_technical','التربية والتعليم: التعليم الفني','agricultural_secondary','ثانوي زراعي');
INSERT INTO "DimEducationStage" VALUES('moe_technical|commercial_secondary','moe_technical','التربية والتعليم: التعليم الفني','commercial_secondary','ثانوي تجاري عام');
INSERT INTO "DimEducationStage" VALUES('moe_technical|hotel_secondary','moe_technical','التربية والتعليم: التعليم الفني','hotel_secondary','ثانوي فندقي');
INSERT INTO "DimEducationStage" VALUES('moe_technical|industrial_secondary','moe_technical','التربية والتعليم: التعليم الفني','industrial_secondary','ثانوي صناعي');
CREATE TABLE "DimGovernorate" (
"governorate_id" INTEGER,
  "region_key" TEXT,
  "governorate_name_ar" TEXT,
  "governorate_name_en" TEXT
);
INSERT INTO "DimGovernorate" VALUES(1,'EGY-01','القاهرة','Cairo');
INSERT INTO "DimGovernorate" VALUES(2,'EGY-02','الإسكندرية','Alexandria');
INSERT INTO "DimGovernorate" VALUES(3,'EGY-03','بورسعيد','Port Said');
INSERT INTO "DimGovernorate" VALUES(4,'EGY-04','السويس','Suez');
INSERT INTO "DimGovernorate" VALUES(11,'EGY-11','دمياط','Damietta');
INSERT INTO "DimGovernorate" VALUES(12,'EGY-12','الدقهلية','Dakahlia');
INSERT INTO "DimGovernorate" VALUES(13,'EGY-13','الشرقية','Sharqia');
INSERT INTO "DimGovernorate" VALUES(14,'EGY-14','القليوبية','Qalyubia');
INSERT INTO "DimGovernorate" VALUES(15,'EGY-15','كفر الشيخ','Kafr El Sheikh');
INSERT INTO "DimGovernorate" VALUES(16,'EGY-16','الغربية','Gharbia');
INSERT INTO "DimGovernorate" VALUES(17,'EGY-17','المنوفية','Monufia');
INSERT INTO "DimGovernorate" VALUES(18,'EGY-18','البحيرة','Beheira');
INSERT INTO "DimGovernorate" VALUES(19,'EGY-19','الإسماعيلية','Ismailia');
INSERT INTO "DimGovernorate" VALUES(21,'EGY-21','الجيزة','Giza');
INSERT INTO "DimGovernorate" VALUES(22,'EGY-22','بني سويف','Beni Suef');
INSERT INTO "DimGovernorate" VALUES(23,'EGY-23','الفيوم','Fayoum');
INSERT INTO "DimGovernorate" VALUES(24,'EGY-24','المنيا','Minya');
INSERT INTO "DimGovernorate" VALUES(25,'EGY-25','أسيوط','Assiut');
INSERT INTO "DimGovernorate" VALUES(26,'EGY-26','سوهاج','Sohag');
INSERT INTO "DimGovernorate" VALUES(27,'EGY-27','قنا','Qena');
INSERT INTO "DimGovernorate" VALUES(28,'EGY-28','أسوان','Aswan');
INSERT INTO "DimGovernorate" VALUES(29,'EGY-29','الأقصر','Luxor');
INSERT INTO "DimGovernorate" VALUES(31,'EGY-31','البحر الأحمر','Red Sea');
INSERT INTO "DimGovernorate" VALUES(32,'EGY-32','الوادي الجديد','New Valley');
INSERT INTO "DimGovernorate" VALUES(33,'EGY-33','مطروح','Matrouh');
INSERT INTO "DimGovernorate" VALUES(34,'EGY-34','شمال سيناء','North Sinai');
INSERT INTO "DimGovernorate" VALUES(35,'EGY-35','جنوب سيناء','South Sinai');
CREATE TABLE "DimQuarter" (
"period_key" INTEGER,
  "year" INTEGER,
  "quarter" INTEGER,
  "quarter_label" TEXT
);
INSERT INTO "DimQuarter" VALUES(20241,2024,1,'2024 Q1');
INSERT INTO "DimQuarter" VALUES(20242,2024,2,'2024 Q2');
INSERT INTO "DimQuarter" VALUES(20243,2024,3,'2024 Q3');
INSERT INTO "DimQuarter" VALUES(20244,2024,4,'2024 Q4');
CREATE TABLE "FactEducation" (
"governorate_id" INTEGER,
  "teachers_total" INTEGER,
  "teachers_female" INTEGER,
  "teachers_male" INTEGER,
  "pupils_total" INTEGER,
  "pupils_female" INTEGER,
  "pupils_male" INTEGER,
  "classes" INTEGER,
  "education_units" INTEGER,
  "academic_year" TEXT,
  "academic_start_year" INTEGER,
  "academic_end_year" INTEGER,
  "pupils_per_teacher" REAL,
  "pupils_per_class" REAL,
  "female_pupils_pct" REAL,
  "female_teachers_pct" REAL,
  "technical_pupils_pct" REAL
);
INSERT INTO "FactEducation" VALUES(1,101927,68149,33778,2776722,1356303,1420419,65671,6531,'2023/2024',2023,2024,27.2422616186,42.2823163954,48.8454731874,66.8605963091,5.97243800424);
INSERT INTO "FactEducation" VALUES(2,50215,33831,16384,1466421,712172,754249,31288,3035,'2023/2024',2023,2024,29.2028477547,46.8684799284,48.5653165087,67.3722991138,5.58216228491);
INSERT INTO "FactEducation" VALUES(3,11653,8370,3283,191489,92389,99100,5012,584,'2023/2024',2023,2024,16.4325924655,38.2061053472,48.2476800234,71.8269973397,8.05842633258);
INSERT INTO "FactEducation" VALUES(4,9726,7737,1989,214186,104690,109496,5109,551,'2023/2024',2023,2024,22.0220028789,41.9232726561,48.8780779323,79.5496607033,10.8046277534);
INSERT INTO "FactEducation" VALUES(11,22714,15588,7126,449601,220546,229055,10764,1299,'2023/2024',2023,2024,19.7940036982,41.7689520624,49.0537165175,68.6272783305,7.62275884618);
INSERT INTO "FactEducation" VALUES(12,72705,45351,27354,1758530,861584,896946,40001,5088,'2023/2024',2023,2024,24.1871948284,43.9621509462,48.9945579547,62.3767278729,7.38321211466);
INSERT INTO "FactEducation" VALUES(13,87402,52944,34458,2139037,1043033,1096004,51795,6197,'2023/2024',2023,2024,24.4735475161,41.2981368858,48.7618026243,60.5752728771,8.16479565337);
INSERT INTO "FactEducation" VALUES(14,57421,37449,19972,1666100,817522,848578,33982,3157,'2023/2024',2023,2024,29.0155169711,49.0288976517,49.0680031211,65.2182999251,8.25628713763);
INSERT INTO "FactEducation" VALUES(15,41700,24645,17055,1001068,486441,514627,22446,2954,'2023/2024',2023,2024,24.0064268585,44.5989485877,48.5922035266,59.1007194245,9.15712019563);
INSERT INTO "FactEducation" VALUES(16,59346,36209,23137,1384201,677650,706551,30951,3515,'2023/2024',2023,2024,23.3242510026,44.7223353042,48.9560403439,61.0133791662,7.75812183346);
INSERT INTO "FactEducation" VALUES(17,51260,33235,18025,1273833,622248,651585,28425,3293,'2023/2024',2023,2024,24.8504291845,44.8138258575,48.8484754281,64.8361295357,7.37671264601);
INSERT INTO "FactEducation" VALUES(18,57044,31714,25330,1921459,931073,990386,40619,5055,'2023/2024',2023,2024,33.6838054835,47.3044388094,48.456563476,55.5956805273,8.60148460102);
INSERT INTO "FactEducation" VALUES(19,16036,11121,4915,422372,204161,218211,10105,1283,'2023/2024',2023,2024,26.3389872786,41.7983176645,48.336774218,69.3502120229,7.3932457644);
INSERT INTO "FactEducation" VALUES(21,72407,45600,26807,2810419,1368452,1441967,54717,4782,'2023/2024',2023,2024,38.8141892358,51.3628122887,48.6920989361,62.9773364454,6.81243615276);
INSERT INTO "FactEducation" VALUES(22,31103,17043,14060,987169,481968,505201,21033,2744,'2023/2024',2023,2024,31.7387068772,46.9342937289,48.8232511353,54.795357361,8.08554563606);
INSERT INTO "FactEducation" VALUES(23,30177,16867,13310,1070850,517198,553652,21675,2552,'2023/2024',2023,2024,35.4856347549,49.4048442907,48.2978941962,55.8935613215,10.0541625811);
INSERT INTO "FactEducation" VALUES(24,61960,34421,27539,1637240,795777,841463,32694,3881,'2023/2024',2023,2024,26.4241446094,50.077690096,48.6047861034,55.5535829567,8.32523026557);
INSERT INTO "FactEducation" VALUES(25,45999,28157,17842,1361900,659690,702210,27235,3528,'2023/2024',2023,2024,29.6071653732,50.0055076189,48.4389455907,61.2122002652,7.02584624422);
INSERT INTO "FactEducation" VALUES(26,58547,30782,27765,1540086,737349,802737,33136,3916,'2023/2024',2023,2024,26.3051223803,46.4777281507,47.8771315368,52.5765624199,8.61354495788);
INSERT INTO "FactEducation" VALUES(27,41594,21102,20492,993262,471754,521508,21717,2664,'2023/2024',2023,2024,23.879934606,45.7366118709,47.495424168,50.7332788383,8.54527808373);
INSERT INTO "FactEducation" VALUES(28,21125,12795,8330,450572,218501,232071,11656,1760,'2023/2024',2023,2024,21.328852071,38.6557995882,48.4941363422,60.5680473373,9.5880347647);
INSERT INTO "FactEducation" VALUES(29,15314,8261,7053,363321,175931,187390,8742,1311,'2023/2024',2023,2024,23.724761656,41.5603980782,48.423019864,53.9441034348,8.53267496236);
INSERT INTO "FactEducation" VALUES(31,6985,4673,2312,150892,73557,77335,4067,553,'2023/2024',2023,2024,21.6022906228,37.1015490534,48.7481112319,66.9005010737,7.19653792116);
INSERT INTO "FactEducation" VALUES(32,9716,5553,4163,80619,39272,41347,3204,644,'2023/2024',2023,2024,8.29755043228,25.1619850187,48.713082524,57.1531494442,8.99539810715);
INSERT INTO "FactEducation" VALUES(33,6812,3218,3594,209265,92415,116850,5133,1037,'2023/2024',2023,2024,30.7200528479,40.7685563998,44.1617088381,47.2401644157,6.56249253339);
INSERT INTO "FactEducation" VALUES(34,10067,5080,4987,133980,63175,70805,4370,804,'2023/2024',2023,2024,13.3088308334,30.6590389016,47.1525600836,50.4619052349,6.90326914465);
INSERT INTO "FactEducation" VALUES(35,3861,1928,1933,53934,25492,28442,2400,513,'2023/2024',2023,2024,13.9689199689,22.4725,47.2651759558,49.9352499352,6.52093299218);
CREATE TABLE "FactEducationStage" (
"governorate_id" INTEGER,
  "stage_key" TEXT,
  "academic_year" TEXT,
  "teachers_total" INTEGER,
  "teachers_female" INTEGER,
  "teachers_male" INTEGER,
  "pupils_total" INTEGER,
  "pupils_female" INTEGER,
  "pupils_male" INTEGER,
  "classes" INTEGER,
  "education_units" INTEGER,
  "source_pdf_page" INTEGER
);
INSERT INTO "FactEducationStage" VALUES(1,'moe_nontechnical|pre_primary','2023/2024',8550,8459,91,179588,88110,91478,5592,1465,37);
INSERT INTO "FactEducationStage" VALUES(2,'moe_nontechnical|pre_primary','2023/2024',4152,4128,24,93000,45488,47512,2345,633,37);
INSERT INTO "FactEducationStage" VALUES(3,'moe_nontechnical|pre_primary','2023/2024',570,570,0,17290,8352,8938,489,137,37);
INSERT INTO "FactEducationStage" VALUES(4,'moe_nontechnical|pre_primary','2023/2024',683,683,0,14892,7411,7481,457,124,37);
INSERT INTO "FactEducationStage" VALUES(11,'moe_nontechnical|pre_primary','2023/2024',1509,1509,0,26504,12943,13561,853,290,37);
INSERT INTO "FactEducationStage" VALUES(12,'moe_nontechnical|pre_primary','2023/2024',2804,2797,7,57187,28030,29157,1992,776,37);
INSERT INTO "FactEducationStage" VALUES(13,'moe_nontechnical|pre_primary','2023/2024',2896,2893,3,72401,35430,36971,2290,934,37);
INSERT INTO "FactEducationStage" VALUES(14,'moe_nontechnical|pre_primary','2023/2024',3317,3307,10,71948,35193,36755,2124,654,37);
INSERT INTO "FactEducationStage" VALUES(15,'moe_nontechnical|pre_primary','2023/2024',2022,2021,1,41302,20248,21054,1354,546,37);
INSERT INTO "FactEducationStage" VALUES(16,'moe_nontechnical|pre_primary','2023/2024',3874,3869,5,49826,24699,25127,1770,667,37);
INSERT INTO "FactEducationStage" VALUES(17,'moe_nontechnical|pre_primary','2023/2024',3246,3244,2,53081,25865,27216,1874,680,37);
INSERT INTO "FactEducationStage" VALUES(18,'moe_nontechnical|pre_primary','2023/2024',3284,3281,3,62138,30390,31748,2388,986,37);
INSERT INTO "FactEducationStage" VALUES(19,'moe_nontechnical|pre_primary','2023/2024',1094,1092,2,20526,10057,10469,627,205,37);
INSERT INTO "FactEducationStage" VALUES(21,'moe_nontechnical|pre_primary','2023/2024',5265,5223,42,112586,54402,58184,3440,866,37);
INSERT INTO "FactEducationStage" VALUES(22,'moe_nontechnical|pre_primary','2023/2024',2183,2181,2,44021,21426,22595,1365,516,37);
INSERT INTO "FactEducationStage" VALUES(23,'moe_nontechnical|pre_primary','2023/2024',1706,1703,3,33565,16110,17455,1062,366,37);
INSERT INTO "FactEducationStage" VALUES(24,'moe_nontechnical|pre_primary','2023/2024',2542,2538,4,53530,26009,27521,1525,584,37);
INSERT INTO "FactEducationStage" VALUES(25,'moe_nontechnical|pre_primary','2023/2024',2542,2537,5,61441,29738,31703,1674,611,37);
INSERT INTO "FactEducationStage" VALUES(26,'moe_nontechnical|pre_primary','2023/2024',2766,2754,12,66208,31201,35007,1945,697,37);
INSERT INTO "FactEducationStage" VALUES(27,'moe_nontechnical|pre_primary','2023/2024',1429,1428,1,57146,27486,29660,1480,520,37);
INSERT INTO "FactEducationStage" VALUES(29,'moe_nontechnical|pre_primary','2023/2024',652,651,1,20975,10138,10837,639,256,37);
INSERT INTO "FactEducationStage" VALUES(28,'moe_nontechnical|pre_primary','2023/2024',1009,1008,1,23591,11594,11997,814,335,37);
INSERT INTO "FactEducationStage" VALUES(31,'moe_nontechnical|pre_primary','2023/2024',480,478,2,12495,6128,6367,363,106,37);
INSERT INTO "FactEducationStage" VALUES(32,'moe_nontechnical|pre_primary','2023/2024',518,518,0,4531,2185,2346,290,134,37);
INSERT INTO "FactEducationStage" VALUES(33,'moe_nontechnical|pre_primary','2023/2024',259,259,0,7433,3531,3902,242,91,37);
INSERT INTO "FactEducationStage" VALUES(34,'moe_nontechnical|pre_primary','2023/2024',250,250,0,5695,2838,2857,184,81,37);
INSERT INTO "FactEducationStage" VALUES(35,'moe_nontechnical|pre_primary','2023/2024',177,177,0,4017,1942,2075,143,55,37);
INSERT INTO "FactEducationStage" VALUES(1,'moe_nontechnical|primary','2023/2024',38764,29223,9541,1280750,625624,655126,28041,1690,38);
INSERT INTO "FactEducationStage" VALUES(2,'moe_nontechnical|primary','2023/2024',21008,15613,5395,715751,349242,366509,14212,946,38);
INSERT INTO "FactEducationStage" VALUES(3,'moe_nontechnical|primary','2023/2024',4738,3674,1064,89703,43586,46117,2163,165,38);
INSERT INTO "FactEducationStage" VALUES(4,'moe_nontechnical|primary','2023/2024',3885,3414,471,99177,48323,50854,2146,148,38);
INSERT INTO "FactEducationStage" VALUES(11,'moe_nontechnical|primary','2023/2024',8508,6235,2273,199326,97704,101622,4435,355,38);
INSERT INTO "FactEducationStage" VALUES(12,'moe_nontechnical|primary','2023/2024',23975,17077,6898,817264,400728,416536,15883,1406,38);
INSERT INTO "FactEducationStage" VALUES(13,'moe_nontechnical|primary','2023/2024',31553,21793,9760,970116,478147,491969,21764,1678,38);
INSERT INTO "FactEducationStage" VALUES(14,'moe_nontechnical|primary','2023/2024',24147,17100,7047,826549,404969,421580,14945,868,38);
INSERT INTO "FactEducationStage" VALUES(15,'moe_nontechnical|primary','2023/2024',14427,10042,4385,461706,226997,234709,9217,782,38);
INSERT INTO "FactEducationStage" VALUES(16,'moe_nontechnical|primary','2023/2024',18961,12882,6079,619453,305497,313956,12170,885,38);
INSERT INTO "FactEducationStage" VALUES(17,'moe_nontechnical|primary','2023/2024',19093,13696,5397,614187,301864,312323,12298,947,38);
INSERT INTO "FactEducationStage" VALUES(18,'moe_nontechnical|primary','2023/2024',20250,12938,7312,892843,442560,450283,17210,1416,38);
INSERT INTO "FactEducationStage" VALUES(19,'moe_nontechnical|primary','2023/2024',5971,4670,1301,206261,100567,105694,4369,367,38);
INSERT INTO "FactEducationStage" VALUES(21,'moe_nontechnical|primary','2023/2024',30891,22252,8639,1368063,663165,704898,24930,1374,38);
INSERT INTO "FactEducationStage" VALUES(22,'moe_nontechnical|primary','2023/2024',12165,6829,5336,487608,238431,249177,9393,697,38);
INSERT INTO "FactEducationStage" VALUES(23,'moe_nontechnical|primary','2023/2024',12445,7371,5074,528551,253563,274988,9898,646,38);
INSERT INTO "FactEducationStage" VALUES(24,'moe_nontechnical|primary','2023/2024',28693,17294,11399,858646,415960,442686,15742,1195,38);
INSERT INTO "FactEducationStage" VALUES(25,'moe_nontechnical|primary','2023/2024',18452,12077,6375,679263,329912,349351,12079,937,38);
INSERT INTO "FactEducationStage" VALUES(26,'moe_nontechnical|primary','2023/2024',22168,13787,8381,747599,362814,384785,14479,1082,38);
INSERT INTO "FactEducationStage" VALUES(27,'moe_nontechnical|primary','2023/2024',17611,9717,7894,484835,235265,249570,9594,708,38);
INSERT INTO "FactEducationStage" VALUES(29,'moe_nontechnical|primary','2023/2024',5794,3525,2269,158025,77650,80375,3559,325,38);
INSERT INTO "FactEducationStage" VALUES(28,'moe_nontechnical|primary','2023/2024',8161,5384,2777,224525,111252,113273,5220,498,38);
INSERT INTO "FactEducationStage" VALUES(31,'moe_nontechnical|primary','2023/2024',2496,1867,629,69824,33986,35838,1688,127,38);
INSERT INTO "FactEducationStage" VALUES(32,'moe_nontechnical|primary','2023/2024',4026,2395,1631,36094,17767,18327,1231,156,38);
INSERT INTO "FactEducationStage" VALUES(33,'moe_nontechnical|primary','2023/2024',2962,1634,1328,101074,47983,53091,2382,276,38);
INSERT INTO "FactEducationStage" VALUES(34,'moe_nontechnical|primary','2023/2024',3798,2039,1759,64899,31210,33689,1938,260,38);
INSERT INTO "FactEducationStage" VALUES(35,'moe_nontechnical|primary','2023/2024',1333,789,544,24310,11706,12604,987,139,38);
INSERT INTO "FactEducationStage" VALUES(1,'moe_nontechnical|community','2023/2024',131,120,11,3101,1675,1426,84,84,39);
INSERT INTO "FactEducationStage" VALUES(2,'moe_nontechnical|community','2023/2024',149,145,4,1269,761,508,57,57,39);
INSERT INTO "FactEducationStage" VALUES(3,'moe_nontechnical|community','2023/2024',37,37,0,184,92,92,12,12,39);
INSERT INTO "FactEducationStage" VALUES(4,'moe_nontechnical|community','2023/2024',26,26,0,249,145,104,13,13,39);
INSERT INTO "FactEducationStage" VALUES(11,'moe_nontechnical|community','2023/2024',66,65,1,482,207,275,36,36,39);
INSERT INTO "FactEducationStage" VALUES(12,'moe_nontechnical|community','2023/2024',366,365,1,2172,1147,1025,178,178,39);
INSERT INTO "FactEducationStage" VALUES(13,'moe_nontechnical|community','2023/2024',600,599,1,3762,1996,1766,222,222,39);
INSERT INTO "FactEducationStage" VALUES(14,'moe_nontechnical|community','2023/2024',119,118,1,1515,795,720,45,45,39);
INSERT INTO "FactEducationStage" VALUES(15,'moe_nontechnical|community','2023/2024',326,325,1,3303,2387,916,109,109,39);
INSERT INTO "FactEducationStage" VALUES(16,'moe_nontechnical|community','2023/2024',182,178,4,1040,434,606,71,71,39);
INSERT INTO "FactEducationStage" VALUES(17,'moe_nontechnical|community','2023/2024',68,67,1,724,379,345,22,22,39);
INSERT INTO "FactEducationStage" VALUES(18,'moe_nontechnical|community','2023/2024',800,800,0,8382,5519,2863,387,387,39);
INSERT INTO "FactEducationStage" VALUES(19,'moe_nontechnical|community','2023/2024',123,123,0,1262,693,569,56,56,39);
INSERT INTO "FactEducationStage" VALUES(21,'moe_nontechnical|community','2023/2024',263,255,8,5271,3664,1607,174,174,39);
INSERT INTO "FactEducationStage" VALUES(22,'moe_nontechnical|community','2023/2024',524,523,1,10597,7876,2721,380,380,39);
INSERT INTO "FactEducationStage" VALUES(23,'moe_nontechnical|community','2023/2024',390,390,0,19654,14659,4995,607,607,39);
INSERT INTO "FactEducationStage" VALUES(24,'moe_nontechnical|community','2023/2024',956,952,4,14226,11948,2278,474,474,39);
INSERT INTO "FactEducationStage" VALUES(25,'moe_nontechnical|community','2023/2024',1108,1102,6,22292,14294,7998,698,698,39);
INSERT INTO "FactEducationStage" VALUES(26,'moe_nontechnical|community','2023/2024',439,435,4,11946,7422,4524,397,397,39);
INSERT INTO "FactEducationStage" VALUES(27,'moe_nontechnical|community','2023/2024',414,413,1,8409,5766,2643,256,256,39);
INSERT INTO "FactEducationStage" VALUES(29,'moe_nontechnical|community','2023/2024',163,163,0,3690,2183,1507,133,133,39);
INSERT INTO "FactEducationStage" VALUES(28,'moe_nontechnical|community','2023/2024',169,168,1,2690,1509,1181,104,104,39);
INSERT INTO "FactEducationStage" VALUES(31,'moe_nontechnical|community','2023/2024',10,9,1,206,133,73,9,9,39);
INSERT INTO "FactEducationStage" VALUES(32,'moe_nontechnical|community','2023/2024',17,3,14,74,34,40,9,9,39);
INSERT INTO "FactEducationStage" VALUES(33,'moe_nontechnical|community','2023/2024',237,101,136,14917,7836,7081,245,245,39);
INSERT INTO "FactEducationStage" VALUES(34,'moe_nontechnical|community','2023/2024',106,64,42,921,445,476,35,35,39);
INSERT INTO "FactEducationStage" VALUES(35,'moe_nontechnical|community','2023/2024',21,20,1,66,39,27,9,9,39);
INSERT INTO "FactEducationStage" VALUES(1,'moe_nontechnical|preparatory','2023/2024',22052,12502,9550,620973,303275,317698,13963,1416,40);
INSERT INTO "FactEducationStage" VALUES(2,'moe_nontechnical|preparatory','2023/2024',12083,6908,5175,345900,168351,177549,7193,714,40);
INSERT INTO "FactEducationStage" VALUES(3,'moe_nontechnical|preparatory','2023/2024',2548,1741,807,43502,21151,22351,1059,120,40);
INSERT INTO "FactEducationStage" VALUES(4,'moe_nontechnical|preparatory','2023/2024',1946,1390,556,48223,23279,24944,1048,112,40);
INSERT INTO "FactEducationStage" VALUES(11,'moe_nontechnical|preparatory','2023/2024',5057,3363,1694,104088,50627,53461,2206,235,40);
INSERT INTO "FactEducationStage" VALUES(12,'moe_nontechnical|preparatory','2023/2024',14509,8687,5822,382028,186849,195179,8003,890,40);
INSERT INTO "FactEducationStage" VALUES(13,'moe_nontechnical|preparatory','2023/2024',17332,10000,7332,449113,220787,228326,10133,1226,40);
INSERT INTO "FactEducationStage" VALUES(14,'moe_nontechnical|preparatory','2023/2024',13320,8026,5294,376494,184411,192083,7401,622,40);
INSERT INTO "FactEducationStage" VALUES(15,'moe_nontechnical|preparatory','2023/2024',9414,5209,4205,200933,98712,102221,4371,613,40);
INSERT INTO "FactEducationStage" VALUES(16,'moe_nontechnical|preparatory','2023/2024',12302,7325,4977,294358,144415,149943,6181,633,40);
INSERT INTO "FactEducationStage" VALUES(17,'moe_nontechnical|preparatory','2023/2024',11859,7295,4564,287934,138811,149123,5711,613,40);
INSERT INTO "FactEducationStage" VALUES(18,'moe_nontechnical|preparatory','2023/2024',12522,5989,6533,400739,196359,204380,8107,1006,40);
INSERT INTO "FactEducationStage" VALUES(19,'moe_nontechnical|preparatory','2023/2024',3608,2266,1342,94067,45683,48384,2094,239,40);
INSERT INTO "FactEducationStage" VALUES(21,'moe_nontechnical|preparatory','2023/2024',17688,8999,8689,633761,307033,326728,11603,1062,40);
INSERT INTO "FactEducationStage" VALUES(22,'moe_nontechnical|preparatory','2023/2024',6692,3108,3584,206922,99902,107020,4115,455,40);
INSERT INTO "FactEducationStage" VALUES(23,'moe_nontechnical|preparatory','2023/2024',7203,3626,3577,228768,111113,117655,4285,405,40);
INSERT INTO "FactEducationStage" VALUES(24,'moe_nontechnical|preparatory','2023/2024',14107,6404,7703,356000,173300,182700,7007,766,40);
INSERT INTO "FactEducationStage" VALUES(25,'moe_nontechnical|preparatory','2023/2024',11067,6197,4870,290366,139255,151111,5818,555,40);
INSERT INTO "FactEducationStage" VALUES(26,'moe_nontechnical|preparatory','2023/2024',9962,5085,4877,302398,146077,156321,6305,645,40);
INSERT INTO "FactEducationStage" VALUES(27,'moe_nontechnical|preparatory','2023/2024',8953,4513,4440,188708,90470,98238,4038,451,40);
INSERT INTO "FactEducationStage" VALUES(29,'moe_nontechnical|preparatory','2023/2024',2936,1576,1360,63177,29846,33331,1446,205,40);
INSERT INTO "FactEducationStage" VALUES(28,'moe_nontechnical|preparatory','2023/2024',4873,3005,1868,89568,43831,45737,2193,321,40);
INSERT INTO "FactEducationStage" VALUES(31,'moe_nontechnical|preparatory','2023/2024',1450,944,506,31515,15270,16245,780,102,40);
INSERT INTO "FactEducationStage" VALUES(32,'moe_nontechnical|preparatory','2023/2024',2293,1355,938,15874,7551,8323,563,129,40);
INSERT INTO "FactEducationStage" VALUES(33,'moe_nontechnical|preparatory','2023/2024',1320,507,813,41061,16071,24990,948,173,40);
INSERT INTO "FactEducationStage" VALUES(34,'moe_nontechnical|preparatory','2023/2024',2312,1249,1063,29131,13707,15424,816,168,40);
INSERT INTO "FactEducationStage" VALUES(35,'moe_nontechnical|preparatory','2023/2024',699,305,394,11100,5194,5906,387,103,40);
INSERT INTO "FactEducationStage" VALUES(1,'moe_nontechnical|general_secondary','2023/2024',12127,6146,5981,316738,164293,152445,8361,886,41);
INSERT INTO "FactEducationStage" VALUES(2,'moe_nontechnical|general_secondary','2023/2024',6185,3396,2789,161958,86634,75324,3856,344,41);
INSERT INTO "FactEducationStage" VALUES(3,'moe_nontechnical|general_secondary','2023/2024',1179,735,444,16399,8660,7739,456,44,41);
INSERT INTO "FactEducationStage" VALUES(4,'moe_nontechnical|general_secondary','2023/2024',772,479,293,12931,7616,5315,365,39,41);
INSERT INTO "FactEducationStage" VALUES(11,'moe_nontechnical|general_secondary','2023/2024',2331,1437,894,42793,24216,18577,1041,84,41);
INSERT INTO "FactEducationStage" VALUES(12,'moe_nontechnical|general_secondary','2023/2024',5418,2470,2948,168902,94633,74269,3823,324,41);
INSERT INTO "FactEducationStage" VALUES(13,'moe_nontechnical|general_secondary','2023/2024',7589,3707,3882,178304,98100,80204,4311,329,41);
INSERT INTO "FactEducationStage" VALUES(14,'moe_nontechnical|general_secondary','2023/2024',6485,3513,2972,144620,78606,66014,3505,306,41);
INSERT INTO "FactEducationStage" VALUES(15,'moe_nontechnical|general_secondary','2023/2024',3526,1514,2012,81662,46097,35565,1765,129,41);
INSERT INTO "FactEducationStage" VALUES(16,'moe_nontechnical|general_secondary','2023/2024',4807,2197,2610,120162,68257,51905,2706,201,41);
INSERT INTO "FactEducationStage" VALUES(17,'moe_nontechnical|general_secondary','2023/2024',4469,2187,2282,108796,60771,48025,2406,186,41);
INSERT INTO "FactEducationStage" VALUES(18,'moe_nontechnical|general_secondary','2023/2024',3643,1471,2172,119436,68358,51078,2552,200,41);
INSERT INTO "FactEducationStage" VALUES(19,'moe_nontechnical|general_secondary','2023/2024',1367,689,678,31201,17017,14184,855,76,41);
INSERT INTO "FactEducationStage" VALUES(21,'moe_nontechnical|general_secondary','2023/2024',7292,3141,4151,254710,136523,118187,5720,510,41);
INSERT INTO "FactEducationStage" VALUES(22,'moe_nontechnical|general_secondary','2023/2024',2468,858,1610,52033,28527,23506,1289,122,41);
INSERT INTO "FactEducationStage" VALUES(23,'moe_nontechnical|general_secondary','2023/2024',1943,725,1218,52065,31145,20920,1215,96,41);
INSERT INTO "FactEducationStage" VALUES(24,'moe_nontechnical|general_secondary','2023/2024',4560,1520,3040,83509,46943,36566,2272,184,41);
INSERT INTO "FactEducationStage" VALUES(25,'moe_nontechnical|general_secondary','2023/2024',3511,1356,2155,79079,44972,34107,1903,170,41);
INSERT INTO "FactEducationStage" VALUES(26,'moe_nontechnical|general_secondary','2023/2024',3276,977,2299,84281,43056,41225,1985,146,41);
INSERT INTO "FactEducationStage" VALUES(27,'moe_nontechnical|general_secondary','2023/2024',2802,794,2008,46897,25619,21278,1162,92,41);
INSERT INTO "FactEducationStage" VALUES(29,'moe_nontechnical|general_secondary','2023/2024',923,265,658,17299,9872,7427,447,43,41);
INSERT INTO "FactEducationStage" VALUES(28,'moe_nontechnical|general_secondary','2023/2024',1461,606,855,23179,13681,9498,656,67,41);
INSERT INTO "FactEducationStage" VALUES(31,'moe_nontechnical|general_secondary','2023/2024',669,365,304,12335,6844,5491,370,58,41);
INSERT INTO "FactEducationStage" VALUES(32,'moe_nontechnical|general_secondary','2023/2024',997,395,602,5679,3375,2304,228,28,41);
INSERT INTO "FactEducationStage" VALUES(33,'moe_nontechnical|general_secondary','2023/2024',344,113,231,7466,3706,3760,184,27,41);
INSERT INTO "FactEducationStage" VALUES(34,'moe_nontechnical|general_secondary','2023/2024',925,429,496,12919,6768,6151,345,33,41);
INSERT INTO "FactEducationStage" VALUES(35,'moe_nontechnical|general_secondary','2023/2024',358,153,205,3794,1962,1832,155,33,41);
INSERT INTO "FactEducationStage" VALUES(1,'moe_nontechnical|special_education','2023/2024',1078,823,255,5987,2288,3699,606,135,47);
INSERT INTO "FactEducationStage" VALUES(2,'moe_nontechnical|special_education','2023/2024',454,347,107,2329,862,1467,211,45,47);
INSERT INTO "FactEducationStage" VALUES(3,'moe_nontechnical|special_education','2023/2024',123,87,36,286,105,181,56,16,47);
INSERT INTO "FactEducationStage" VALUES(4,'moe_nontechnical|special_education','2023/2024',137,116,21,657,249,408,74,16,47);
INSERT INTO "FactEducationStage" VALUES(11,'moe_nontechnical|special_education','2023/2024',207,129,78,936,337,599,115,33,47);
INSERT INTO "FactEducationStage" VALUES(12,'moe_nontechnical|special_education','2023/2024',514,359,155,2565,928,1637,292,75,47);
INSERT INTO "FactEducationStage" VALUES(13,'moe_nontechnical|special_education','2023/2024',547,345,202,3013,1153,1860,318,71,47);
INSERT INTO "FactEducationStage" VALUES(14,'moe_nontechnical|special_education','2023/2024',481,307,174,2846,1069,1777,262,57,47);
INSERT INTO "FactEducationStage" VALUES(15,'moe_nontechnical|special_education','2023/2024',409,263,146,1347,491,856,183,47,47);
INSERT INTO "FactEducationStage" VALUES(16,'moe_nontechnical|special_education','2023/2024',469,307,162,2989,1151,1838,246,52,47);
INSERT INTO "FactEducationStage" VALUES(17,'moe_nontechnical|special_education','2023/2024',497,326,171,2541,939,1602,234,56,47);
INSERT INTO "FactEducationStage" VALUES(18,'moe_nontechnical|special_education','2023/2024',385,253,132,2275,817,1458,215,47,47);
INSERT INTO "FactEducationStage" VALUES(19,'moe_nontechnical|special_education','2023/2024',168,128,40,921,350,571,86,23,47);
INSERT INTO "FactEducationStage" VALUES(21,'moe_nontechnical|special_education','2023/2024',605,420,185,3779,1497,2282,430,97,47);
INSERT INTO "FactEducationStage" VALUES(22,'moe_nontechnical|special_education','2023/2024',409,250,159,2033,685,1348,207,48,47);
INSERT INTO "FactEducationStage" VALUES(23,'moe_nontechnical|special_education','2023/2024',183,105,78,1136,379,757,87,18,47);
INSERT INTO "FactEducationStage" VALUES(24,'moe_nontechnical|special_education','2023/2024',468,276,192,2182,727,1455,226,52,47);
INSERT INTO "FactEducationStage" VALUES(25,'moe_nontechnical|special_education','2023/2024',357,190,167,2114,684,1430,199,31,47);
INSERT INTO "FactEducationStage" VALUES(26,'moe_nontechnical|special_education','2023/2024',439,189,250,2152,704,1448,179,40,47);
INSERT INTO "FactEducationStage" VALUES(27,'moe_nontechnical|special_education','2023/2024',301,149,152,1462,497,965,157,38,47);
INSERT INTO "FactEducationStage" VALUES(29,'moe_nontechnical|special_education','2023/2024',110,39,71,478,159,319,85,23,47);
INSERT INTO "FactEducationStage" VALUES(28,'moe_nontechnical|special_education','2023/2024',335,181,154,1278,436,842,154,42,47);
INSERT INTO "FactEducationStage" VALUES(31,'moe_nontechnical|special_education','2023/2024',123,91,32,498,183,315,91,26,47);
INSERT INTO "FactEducationStage" VALUES(32,'moe_nontechnical|special_education','2023/2024',142,57,85,240,71,169,57,19,47);
INSERT INTO "FactEducationStage" VALUES(33,'moe_nontechnical|special_education','2023/2024',75,45,30,305,110,195,78,26,47);
INSERT INTO "FactEducationStage" VALUES(34,'moe_nontechnical|special_education','2023/2024',159,60,99,505,174,331,81,29,47);
INSERT INTO "FactEducationStage" VALUES(35,'moe_nontechnical|special_education','2023/2024',43,27,16,140,55,85,47,18,47);
INSERT INTO "FactEducationStage" VALUES(1,'moe_technical|industrial_secondary','2023/2024',6928,2646,4282,82359,24143,58216,2688,172,43);
INSERT INTO "FactEducationStage" VALUES(2,'moe_technical|industrial_secondary','2023/2024',2775,1179,1596,43113,9754,33359,1358,66,43);
INSERT INTO "FactEducationStage" VALUES(3,'moe_technical|industrial_secondary','2023/2024',1094,581,513,10386,2626,7760,346,26,43);
INSERT INTO "FactEducationStage" VALUES(4,'moe_technical|industrial_secondary','2023/2024',1339,930,409,16189,5899,10290,472,23,43);
INSERT INTO "FactEducationStage" VALUES(11,'moe_technical|industrial_secondary','2023/2024',1997,1105,892,20548,6392,14156,615,46,43);
INSERT INTO "FactEducationStage" VALUES(12,'moe_technical|industrial_secondary','2023/2024',9116,5003,4113,69512,33603,35909,2196,185,43);
INSERT INTO "FactEducationStage" VALUES(13,'moe_technical|industrial_secondary','2023/2024',6985,3412,3573,76912,32965,43947,2386,114,43);
INSERT INTO "FactEducationStage" VALUES(14,'moe_technical|industrial_secondary','2023/2024',3261,1687,1574,54081,15831,38250,1646,103,43);
INSERT INTO "FactEducationStage" VALUES(15,'moe_technical|industrial_secondary','2023/2024',1935,813,1122,26071,7908,18163,718,52,43);
INSERT INTO "FactEducationStage" VALUES(16,'moe_technical|industrial_secondary','2023/2024',4244,1816,2428,50503,16456,34047,1440,87,43);
INSERT INTO "FactEducationStage" VALUES(17,'moe_technical|industrial_secondary','2023/2024',3477,1648,1829,49423,16005,33418,1450,98,43);
INSERT INTO "FactEducationStage" VALUES(18,'moe_technical|industrial_secondary','2023/2024',6216,3078,3138,110664,39633,71031,2889,124,43);
INSERT INTO "FactEducationStage" VALUES(19,'moe_technical|industrial_secondary','2023/2024',1116,569,547,11933,4484,7449,379,37,43);
INSERT INTO "FactEducationStage" VALUES(21,'moe_technical|industrial_secondary','2023/2024',2601,1043,1558,62919,18209,44710,1706,94,43);
INSERT INTO "FactEducationStage" VALUES(22,'moe_technical|industrial_secondary','2023/2024',2501,1250,1251,46305,16664,29641,1183,76,43);
INSERT INTO "FactEducationStage" VALUES(23,'moe_technical|industrial_secondary','2023/2024',2721,1335,1386,47365,19800,27565,1268,50,43);
INSERT INTO "FactEducationStage" VALUES(24,'moe_technical|industrial_secondary','2023/2024',3979,2230,1749,49467,21382,28085,1175,68,43);
INSERT INTO "FactEducationStage" VALUES(25,'moe_technical|industrial_secondary','2023/2024',1491,700,791,34119,7968,26151,724,35,43);
INSERT INTO "FactEducationStage" VALUES(26,'moe_technical|industrial_secondary','2023/2024',5365,2082,3283,50096,15431,34665,1324,68,43);
INSERT INTO "FactEducationStage" VALUES(27,'moe_technical|industrial_secondary','2023/2024',2239,1048,1191,45446,13430,32016,1049,56,43);
INSERT INTO "FactEducationStage" VALUES(29,'moe_technical|industrial_secondary','2023/2024',847,413,434,14957,4133,10824,405,39,43);
INSERT INTO "FactEducationStage" VALUES(28,'moe_technical|industrial_secondary','2023/2024',1942,931,1011,25847,7264,18583,783,87,43);
INSERT INTO "FactEducationStage" VALUES(31,'moe_technical|industrial_secondary','2023/2024',552,295,257,6399,2173,4226,199,26,43);
INSERT INTO "FactEducationStage" VALUES(32,'moe_technical|industrial_secondary','2023/2024',452,170,282,3348,1379,1969,118,10,43);
INSERT INTO "FactEducationStage" VALUES(33,'moe_technical|industrial_secondary','2023/2024',420,102,318,6774,818,5956,179,20,43);
INSERT INTO "FactEducationStage" VALUES(34,'moe_technical|industrial_secondary','2023/2024',1010,365,645,4971,1464,3507,239,20,43);
INSERT INTO "FactEducationStage" VALUES(35,'moe_technical|industrial_secondary','2023/2024',198,69,129,1115,257,858,92,7,43);
INSERT INTO "FactEducationStage" VALUES(1,'moe_technical|commercial_secondary','2023/2024',1333,831,502,68829,40015,28814,1441,91,44);
INSERT INTO "FactEducationStage" VALUES(2,'moe_technical|commercial_secondary','2023/2024',643,443,200,30092,18540,11552,532,38,44);
INSERT INTO "FactEducationStage" VALUES(3,'moe_technical|commercial_secondary','2023/2024',592,464,128,3481,2471,1010,124,11,44);
INSERT INTO "FactEducationStage" VALUES(4,'moe_technical|commercial_secondary','2023/2024',192,138,54,5247,3481,1766,118,7,44);
INSERT INTO "FactEducationStage" VALUES(11,'moe_technical|commercial_secondary','2023/2024',674,463,211,10915,7011,3904,284,24,44);
INSERT INTO "FactEducationStage" VALUES(12,'moe_technical|commercial_secondary','2023/2024',1599,961,638,47394,18688,28706,1066,85,44);
INSERT INTO "FactEducationStage" VALUES(13,'moe_technical|commercial_secondary','2023/2024',4310,2917,1393,81511,35649,45862,1928,114,44);
INSERT INTO "FactEducationStage" VALUES(14,'moe_technical|commercial_secondary','2023/2024',1381,980,401,48946,41324,7622,859,47,44);
INSERT INTO "FactEducationStage" VALUES(15,'moe_technical|commercial_secondary','2023/2024',1798,1161,637,51533,23558,27975,1009,55,44);
INSERT INTO "FactEducationStage" VALUES(16,'moe_technical|commercial_secondary','2023/2024',1958,1400,558,41632,23600,18032,964,84,44);
INSERT INTO "FactEducationStage" VALUES(17,'moe_technical|commercial_secondary','2023/2024',1651,1090,561,37724,20506,17218,897,64,44);
INSERT INTO "FactEducationStage" VALUES(18,'moe_technical|commercial_secondary','2023/2024',926,558,368,37456,27548,9908,781,51,44);
INSERT INTO "FactEducationStage" VALUES(19,'moe_technical|commercial_secondary','2023/2024',449,303,146,7818,5160,2658,224,24,44);
INSERT INTO "FactEducationStage" VALUES(21,'moe_technical|commercial_secondary','2023/2024',1105,616,489,101360,47712,53648,1515,67,44);
INSERT INTO "FactEducationStage" VALUES(22,'moe_technical|commercial_secondary','2023/2024',980,638,342,23309,19885,3424,493,25,44);
INSERT INTO "FactEducationStage" VALUES(23,'moe_technical|commercial_secondary','2023/2024',1008,506,502,42277,20748,21529,817,33,44);
INSERT INTO "FactEducationStage" VALUES(24,'moe_technical|commercial_secondary','2023/2024',1580,963,617,52239,36497,15742,842,31,44);
INSERT INTO "FactEducationStage" VALUES(25,'moe_technical|commercial_secondary','2023/2024',1612,1073,539,40815,26867,13948,916,43,44);
INSERT INTO "FactEducationStage" VALUES(26,'moe_technical|commercial_secondary','2023/2024',2756,1619,1137,74083,37199,36884,1457,69,44);
INSERT INTO "FactEducationStage" VALUES(27,'moe_technical|commercial_secondary','2023/2024',1360,703,657,20926,14710,6216,569,36,44);
INSERT INTO "FactEducationStage" VALUES(29,'moe_technical|commercial_secondary','2023/2024',373,208,165,8657,6565,2092,211,15,44);
INSERT INTO "FactEducationStage" VALUES(28,'moe_technical|commercial_secondary','2023/2024',610,358,252,12060,8780,3280,310,31,44);
INSERT INTO "FactEducationStage" VALUES(31,'moe_technical|commercial_secondary','2023/2024',136,91,45,3030,1913,1117,84,13,44);
INSERT INTO "FactEducationStage" VALUES(32,'moe_technical|commercial_secondary','2023/2024',99,58,41,1196,800,396,37,4,44);
INSERT INTO "FactEducationStage" VALUES(33,'moe_technical|commercial_secondary','2023/2024',138,57,81,5207,1153,4054,108,12,44);
INSERT INTO "FactEducationStage" VALUES(34,'moe_technical|commercial_secondary','2023/2024',259,126,133,2211,1202,1009,68,10,44);
INSERT INTO "FactEducationStage" VALUES(35,'moe_technical|commercial_secondary','2023/2024',78,45,33,1530,633,897,43,8,44);
INSERT INTO "FactEducationStage" VALUES(1,'moe_technical|hotel_secondary','2023/2024',315,178,137,14199,6411,7788,403,34,45);
INSERT INTO "FactEducationStage" VALUES(2,'moe_technical|hotel_secondary','2023/2024',93,46,47,2393,1064,1329,78,6,45);
INSERT INTO "FactEducationStage" VALUES(3,'moe_technical|hotel_secondary','2023/2024',82,60,22,465,132,333,20,3,45);
INSERT INTO "FactEducationStage" VALUES(4,'moe_technical|hotel_secondary','2023/2024',40,26,14,556,398,158,21,2,45);
INSERT INTO "FactEducationStage" VALUES(11,'moe_technical|hotel_secondary','2023/2024',38,26,12,421,205,216,15,4,45);
INSERT INTO "FactEducationStage" VALUES(12,'moe_technical|hotel_secondary','2023/2024',97,68,29,3474,1014,2460,93,11,45);
INSERT INTO "FactEducationStage" VALUES(13,'moe_technical|hotel_secondary','2023/2024',38,24,14,323,182,141,12,2,45);
INSERT INTO "FactEducationStage" VALUES(14,'moe_technical|hotel_secondary','2023/2024',350,213,137,12711,4510,8201,294,12,45);
INSERT INTO "FactEducationStage" VALUES(15,'moe_technical|hotel_secondary','2023/2024',122,90,32,2328,648,1680,60,6,45);
INSERT INTO "FactEducationStage" VALUES(16,'moe_technical|hotel_secondary','2023/2024',164,109,55,5177,1233,3944,125,7,45);
INSERT INTO "FactEducationStage" VALUES(17,'moe_technical|hotel_secondary','2023/2024',64,43,21,897,423,474,28,3,45);
INSERT INTO "FactEducationStage" VALUES(18,'moe_technical|hotel_secondary','2023/2024',67,58,9,627,173,454,30,3,45);
INSERT INTO "FactEducationStage" VALUES(19,'moe_technical|hotel_secondary','2023/2024',33,25,8,460,222,238,23,3,45);
INSERT INTO "FactEducationStage" VALUES(21,'moe_technical|hotel_secondary','2023/2024',265,134,131,17268,6506,10762,397,16,45);
INSERT INTO "FactEducationStage" VALUES(22,'moe_technical|hotel_secondary','2023/2024',45,31,14,567,310,257,15,3,45);
INSERT INTO "FactEducationStage" VALUES(23,'moe_technical|hotel_secondary','2023/2024',60,25,35,2304,351,1953,59,7,45);
INSERT INTO "FactEducationStage" VALUES(24,'moe_technical|hotel_secondary','2023/2024',151,104,47,1210,669,541,44,6,45);
INSERT INTO "FactEducationStage" VALUES(25,'moe_technical|hotel_secondary','2023/2024',27,21,6,397,56,341,18,3,45);
INSERT INTO "FactEducationStage" VALUES(26,'moe_technical|hotel_secondary','2023/2024',115,58,57,1247,292,955,53,6,45);
INSERT INTO "FactEducationStage" VALUES(27,'moe_technical|hotel_secondary','2023/2024',58,33,25,1337,409,928,45,4,45);
INSERT INTO "FactEducationStage" VALUES(29,'moe_technical|hotel_secondary','2023/2024',55,32,23,825,379,446,32,3,45);
INSERT INTO "FactEducationStage" VALUES(28,'moe_technical|hotel_secondary','2023/2024',111,74,37,1437,514,923,52,8,45);
INSERT INTO "FactEducationStage" VALUES(31,'moe_technical|hotel_secondary','2023/2024',72,46,26,1167,378,789,43,7,45);
INSERT INTO "FactEducationStage" VALUES(32,'moe_technical|hotel_secondary','2023/2024',0,0,0,0,0,0,0,0,45);
INSERT INTO "FactEducationStage" VALUES(33,'moe_technical|hotel_secondary','2023/2024',16,12,4,186,79,107,8,1,45);
INSERT INTO "FactEducationStage" VALUES(34,'moe_technical|hotel_secondary','2023/2024',46,27,19,252,54,198,9,2,45);
INSERT INTO "FactEducationStage" VALUES(35,'moe_technical|hotel_secondary','2023/2024',18,8,10,236,77,159,9,2,45);
INSERT INTO "FactEducationStage" VALUES(1,'moe_technical|agricultural_secondary','2023/2024',9,5,4,451,130,321,15,3,46);
INSERT INTO "FactEducationStage" VALUES(2,'moe_technical|agricultural_secondary','2023/2024',150,61,89,6260,763,5497,122,6,46);
INSERT INTO "FactEducationStage" VALUES(3,'moe_technical|agricultural_secondary','2023/2024',42,14,28,1099,330,769,26,3,46);
INSERT INTO "FactEducationStage" VALUES(4,'moe_technical|agricultural_secondary','2023/2024',26,13,13,1150,218,932,32,2,46);
INSERT INTO "FactEducationStage" VALUES(11,'moe_technical|agricultural_secondary','2023/2024',144,73,71,2388,1031,1357,77,5,46);
INSERT INTO "FactEducationStage" VALUES(12,'moe_technical|agricultural_secondary','2023/2024',582,239,343,9456,1580,7876,227,26,46);
INSERT INTO "FactEducationStage" VALUES(13,'moe_technical|agricultural_secondary','2023/2024',958,435,523,15902,6476,9426,438,29,46);
INSERT INTO "FactEducationStage" VALUES(14,'moe_technical|agricultural_secondary','2023/2024',372,170,202,21820,676,21144,393,20,46);
INSERT INTO "FactEducationStage" VALUES(15,'moe_technical|agricultural_secondary','2023/2024',849,439,410,11737,6263,5474,316,21,46);
INSERT INTO "FactEducationStage" VALUES(16,'moe_technical|agricultural_secondary','2023/2024',419,229,190,10076,3387,6689,239,18,46);
INSERT INTO "FactEducationStage" VALUES(17,'moe_technical|agricultural_secondary','2023/2024',230,125,105,5923,2179,3744,161,19,46);
INSERT INTO "FactEducationStage" VALUES(18,'moe_technical|agricultural_secondary','2023/2024',680,266,414,16527,975,15552,429,25,46);
INSERT INTO "FactEducationStage" VALUES(19,'moe_technical|agricultural_secondary','2023/2024',336,184,152,11016,2479,8537,252,21,46);
INSERT INTO "FactEducationStage" VALUES(21,'moe_technical|agricultural_secondary','2023/2024',218,93,125,9911,2813,7098,173,14,46);
INSERT INTO "FactEducationStage" VALUES(22,'moe_technical|agricultural_secondary','2023/2024',434,162,272,9637,0,9637,278,12,46);
INSERT INTO "FactEducationStage" VALUES(23,'moe_technical|agricultural_secondary','2023/2024',312,100,212,15719,100,15619,389,12,46);
INSERT INTO "FactEducationStage" VALUES(24,'moe_technical|agricultural_secondary','2023/2024',802,335,467,33388,0,33388,477,18,46);
INSERT INTO "FactEducationStage" VALUES(25,'moe_technical|agricultural_secondary','2023/2024',531,256,275,20354,3967,16387,333,15,46);
INSERT INTO "FactEducationStage" VALUES(26,'moe_technical|agricultural_secondary','2023/2024',330,116,214,7230,258,6972,183,7,46);
INSERT INTO "FactEducationStage" VALUES(27,'moe_technical|agricultural_secondary','2023/2024',741,266,475,17168,641,16527,366,14,46);
INSERT INTO "FactEducationStage" VALUES(29,'moe_technical|agricultural_secondary','2023/2024',192,51,141,6562,586,5976,148,15,46);
INSERT INTO "FactEducationStage" VALUES(28,'moe_technical|agricultural_secondary','2023/2024',254,113,141,3857,106,3751,96,11,46);
INSERT INTO "FactEducationStage" VALUES(31,'moe_technical|agricultural_secondary','2023/2024',11,4,7,263,94,169,11,4,46);
INSERT INTO "FactEducationStage" VALUES(32,'moe_technical|agricultural_secondary','2023/2024',260,72,188,2708,666,2042,98,7,46);
INSERT INTO "FactEducationStage" VALUES(33,'moe_technical|agricultural_secondary','2023/2024',59,15,44,1566,307,1259,36,6,46);
INSERT INTO "FactEducationStage" VALUES(34,'moe_technical|agricultural_secondary','2023/2024',95,21,74,1815,150,1665,44,4,46);
INSERT INTO "FactEducationStage" VALUES(35,'moe_technical|agricultural_secondary','2023/2024',33,13,20,636,175,461,20,4,46);
INSERT INTO "FactEducationStage" VALUES(1,'azhar|pre_primary','2023/2024',911,904,7,27026,13523,13503,625,134,103);
INSERT INTO "FactEducationStage" VALUES(2,'azhar|pre_primary','2023/2024',99,99,0,6029,2823,3206,125,36,103);
INSERT INTO "FactEducationStage" VALUES(3,'azhar|pre_primary','2023/2024',22,22,0,843,463,380,19,8,103);
INSERT INTO "FactEducationStage" VALUES(4,'azhar|pre_primary','2023/2024',33,33,0,2763,1432,1331,58,19,103);
INSERT INTO "FactEducationStage" VALUES(11,'azhar|pre_primary','2023/2024',81,81,0,4540,2146,2394,117,39,103);
INSERT INTO "FactEducationStage" VALUES(12,'azhar|pre_primary','2023/2024',229,224,5,14944,7005,7939,425,178,103);
INSERT INTO "FactEducationStage" VALUES(13,'azhar|pre_primary','2023/2024',314,288,26,21331,10152,11179,576,234,103);
INSERT INTO "FactEducationStage" VALUES(14,'azhar|pre_primary','2023/2024',90,89,1,8627,4191,4436,196,61,103);
INSERT INTO "FactEducationStage" VALUES(15,'azhar|pre_primary','2023/2024',41,41,0,5552,2594,2958,190,90,103);
INSERT INTO "FactEducationStage" VALUES(16,'azhar|pre_primary','2023/2024',224,204,20,12489,5849,6640,302,123,103);
INSERT INTO "FactEducationStage" VALUES(17,'azhar|pre_primary','2023/2024',167,167,0,9323,4532,4791,247,102,103);
INSERT INTO "FactEducationStage" VALUES(18,'azhar|pre_primary','2023/2024',104,104,0,15254,7178,8076,315,130,103);
INSERT INTO "FactEducationStage" VALUES(19,'azhar|pre_primary','2023/2024',67,66,1,3428,1707,1721,91,36,103);
INSERT INTO "FactEducationStage" VALUES(21,'azhar|pre_primary','2023/2024',424,419,5,10283,5115,5168,253,47,103);
INSERT INTO "FactEducationStage" VALUES(22,'azhar|pre_primary','2023/2024',31,28,3,9454,4483,4971,216,80,103);
INSERT INTO "FactEducationStage" VALUES(23,'azhar|pre_primary','2023/2024',81,79,2,7366,3724,3642,166,53,103);
INSERT INTO "FactEducationStage" VALUES(24,'azhar|pre_primary','2023/2024',130,129,1,7509,3488,4021,186,69,103);
INSERT INTO "FactEducationStage" VALUES(25,'azhar|pre_primary','2023/2024',232,222,10,8408,3970,4438,185,60,103);
INSERT INTO "FactEducationStage" VALUES(26,'azhar|pre_primary','2023/2024',148,145,3,9456,4593,4863,261,108,103);
INSERT INTO "FactEducationStage" VALUES(27,'azhar|pre_primary','2023/2024',50,50,0,7642,3623,4019,180,72,103);
INSERT INTO "FactEducationStage" VALUES(29,'azhar|pre_primary','2023/2024',120,113,7,8123,3963,4160,179,61,103);
INSERT INTO "FactEducationStage" VALUES(28,'azhar|pre_primary','2023/2024',23,23,0,2961,1381,1580,88,38,103);
INSERT INTO "FactEducationStage" VALUES(31,'azhar|pre_primary','2023/2024',30,24,6,2623,1276,1347,56,13,103);
INSERT INTO "FactEducationStage" VALUES(32,'azhar|pre_primary','2023/2024',40,40,0,917,452,465,50,24,103);
INSERT INTO "FactEducationStage" VALUES(33,'azhar|pre_primary','2023/2024',12,12,0,1572,739,833,52,24,103);
INSERT INTO "FactEducationStage" VALUES(34,'azhar|pre_primary','2023/2024',22,22,0,1062,485,577,55,29,103);
INSERT INTO "FactEducationStage" VALUES(35,'azhar|pre_primary','2023/2024',21,21,0,985,509,476,39,16,103);
INSERT INTO "FactEducationStage" VALUES(1,'azhar|primary','2023/2024',4901,3522,1379,102562,51485,51077,2229,155,104);
INSERT INTO "FactEducationStage" VALUES(2,'azhar|primary','2023/2024',1277,857,420,39281,18524,20757,769,59,104);
INSERT INTO "FactEducationStage" VALUES(3,'azhar|primary','2023/2024',297,192,105,4390,2434,1956,116,15,104);
INSERT INTO "FactEducationStage" VALUES(4,'azhar|primary','2023/2024',368,291,77,7942,4045,3897,172,18,104);
INSERT INTO "FactEducationStage" VALUES(11,'azhar|primary','2023/2024',1004,615,389,22353,10702,11651,543,55,104);
INSERT INTO "FactEducationStage" VALUES(12,'azhar|primary','2023/2024',6394,3868,2526,113874,53931,59943,2960,326,104);
INSERT INTO "FactEducationStage" VALUES(13,'azhar|primary','2023/2024',6930,3579,3351,158454,73656,84798,3849,442,104);
INSERT INTO "FactEducationStage" VALUES(14,'azhar|primary','2023/2024',2097,1096,1001,64221,30826,33395,1342,137,104);
INSERT INTO "FactEducationStage" VALUES(15,'azhar|primary','2023/2024',3431,1499,1932,63195,28490,34705,1778,234,104);
INSERT INTO "FactEducationStage" VALUES(16,'azhar|primary','2023/2024',6052,3405,2647,110653,51833,58820,2666,264,104);
INSERT INTO "FactEducationStage" VALUES(17,'azhar|primary','2023/2024',2878,1729,1149,64885,31107,33778,1594,175,104);
INSERT INTO "FactEducationStage" VALUES(18,'azhar|primary','2023/2024',3776,1467,2309,156404,69139,87265,3117,294,104);
INSERT INTO "FactEducationStage" VALUES(19,'azhar|primary','2023/2024',914,541,373,20328,9711,10617,600,87,104);
INSERT INTO "FactEducationStage" VALUES(21,'azhar|primary','2023/2024',3254,1978,1276,145311,74724,70587,2668,171,104);
INSERT INTO "FactEducationStage" VALUES(22,'azhar|primary','2023/2024',1259,592,667,58216,26616,31600,1198,122,104);
INSERT INTO "FactEducationStage" VALUES(23,'azhar|primary','2023/2024',1037,418,619,57439,28166,29273,1118,106,104);
INSERT INTO "FactEducationStage" VALUES(24,'azhar|primary','2023/2024',2050,916,1134,76937,35767,41170,1551,171,104);
INSERT INTO "FactEducationStage" VALUES(25,'azhar|primary','2023/2024',2737,1444,1293,78998,36894,42104,1623,149,104);
INSERT INTO "FactEducationStage" VALUES(26,'azhar|primary','2023/2024',5264,1869,3395,103022,50617,52405,2577,279,104);
INSERT INTO "FactEducationStage" VALUES(27,'azhar|primary','2023/2024',2672,1152,1520,63863,30751,33112,1494,159,104);
INSERT INTO "FactEducationStage" VALUES(29,'azhar|primary','2023/2024',1226,576,650,32794,15823,16971,708,64,104);
INSERT INTO "FactEducationStage" VALUES(28,'azhar|primary','2023/2024',1089,508,581,22553,10299,12254,602,80,104);
INSERT INTO "FactEducationStage" VALUES(31,'azhar|primary','2023/2024',412,217,195,7143,3505,3638,174,16,104);
INSERT INTO "FactEducationStage" VALUES(32,'azhar|primary','2023/2024',399,239,160,5566,2657,2909,227,34,104);
INSERT INTO "FactEducationStage" VALUES(33,'azhar|primary','2023/2024',537,203,334,14549,7037,7512,361,47,104);
INSERT INTO "FactEducationStage" VALUES(34,'azhar|primary','2023/2024',500,207,293,6112,2986,3126,256,43,104);
INSERT INTO "FactEducationStage" VALUES(35,'azhar|primary','2023/2024',411,150,261,3729,1842,1887,172,27,104);
INSERT INTO "FactEducationStage" VALUES(1,'azhar|preparatory','2023/2024',2403,1442,961,38794,18947,19847,855,149,105);
INSERT INTO "FactEducationStage" VALUES(2,'azhar|preparatory','2023/2024',673,360,313,11121,5446,5675,248,55,105);
INSERT INTO "FactEducationStage" VALUES(3,'azhar|preparatory','2023/2024',140,88,52,1811,1016,795,53,12,105);
INSERT INTO "FactEducationStage" VALUES(4,'azhar|preparatory','2023/2024',155,122,33,2380,1221,1159,66,15,105);
INSERT INTO "FactEducationStage" VALUES(11,'azhar|preparatory','2023/2024',610,280,330,8145,4103,4042,211,54,105);
INSERT INTO "FactEducationStage" VALUES(12,'azhar|preparatory','2023/2024',3486,1640,1846,35548,17232,18316,1254,351,105);
INSERT INTO "FactEducationStage" VALUES(13,'azhar|preparatory','2023/2024',4031,1704,2327,56505,26358,30147,1680,466,105);
INSERT INTO "FactEducationStage" VALUES(14,'azhar|preparatory','2023/2024',1190,498,692,18150,8763,9387,508,138,105);
INSERT INTO "FactEducationStage" VALUES(15,'azhar|preparatory','2023/2024',1583,664,919,25120,11446,13674,690,169,105);
INSERT INTO "FactEducationStage" VALUES(16,'azhar|preparatory','2023/2024',2925,1160,1765,35183,16699,18484,1003,252,105);
INSERT INTO "FactEducationStage" VALUES(17,'azhar|preparatory','2023/2024',1828,844,984,21758,10896,10862,691,188,105);
INSERT INTO "FactEducationStage" VALUES(18,'azhar|preparatory','2023/2024',2409,857,1552,58027,25695,32332,1223,243,105);
INSERT INTO "FactEducationStage" VALUES(19,'azhar|preparatory','2023/2024',445,267,178,7005,3333,3672,225,65,105);
INSERT INTO "FactEducationStage" VALUES(21,'azhar|preparatory','2023/2024',1598,667,931,50462,27741,22721,978,175,105);
INSERT INTO "FactEducationStage" VALUES(22,'azhar|preparatory','2023/2024',874,392,482,21073,9995,11078,506,128,105);
INSERT INTO "FactEducationStage" VALUES(23,'azhar|preparatory','2023/2024',634,304,330,19170,9810,9360,406,98,105);
INSERT INTO "FactEducationStage" VALUES(24,'azhar|preparatory','2023/2024',1082,464,618,28717,13930,14787,668,168,105);
INSERT INTO "FactEducationStage" VALUES(25,'azhar|preparatory','2023/2024',1286,568,718,24687,11687,13000,557,122,105);
INSERT INTO "FactEducationStage" VALUES(26,'azhar|preparatory','2023/2024',2965,875,2090,40285,20177,20108,1026,211,105);
INSERT INTO "FactEducationStage" VALUES(27,'azhar|preparatory','2023/2024',1543,466,1077,26937,13117,13820,650,147,105);
INSERT INTO "FactEducationStage" VALUES(29,'azhar|preparatory','2023/2024',927,338,589,17274,9128,8146,392,70,105);
INSERT INTO "FactEducationStage" VALUES(28,'azhar|preparatory','2023/2024',526,232,294,10171,4853,5318,293,83,105);
INSERT INTO "FactEducationStage" VALUES(31,'azhar|preparatory','2023/2024',250,107,143,1959,970,989,80,22,105);
INSERT INTO "FactEducationStage" VALUES(32,'azhar|preparatory','2023/2024',281,157,124,2895,1576,1319,188,60,105);
INSERT INTO "FactEducationStage" VALUES(33,'azhar|preparatory','2023/2024',303,109,194,4512,2042,2470,172,56,105);
INSERT INTO "FactEducationStage" VALUES(34,'azhar|preparatory','2023/2024',349,129,220,1783,877,906,168,61,105);
INSERT INTO "FactEducationStage" VALUES(35,'azhar|preparatory','2023/2024',368,132,236,1207,606,601,148,52,105);
INSERT INTO "FactEducationStage" VALUES(1,'azhar|secondary','2023/2024',2338,1314,1024,27660,14450,13210,687,113,106);
INSERT INTO "FactEducationStage" VALUES(2,'azhar|secondary','2023/2024',473,249,224,7396,3580,3816,166,28,106);
INSERT INTO "FactEducationStage" VALUES(3,'azhar|secondary','2023/2024',188,105,83,1464,857,607,57,10,106);
INSERT INTO "FactEducationStage" VALUES(4,'azhar|secondary','2023/2024',124,76,48,1765,929,836,56,11,106);
INSERT INTO "FactEducationStage" VALUES(11,'azhar|secondary','2023/2024',486,207,279,5859,2781,3078,200,37,106);
INSERT INTO "FactEducationStage" VALUES(12,'azhar|secondary','2023/2024',3477,1557,1920,33277,15772,17505,1515,263,106);
INSERT INTO "FactEducationStage" VALUES(13,'azhar|secondary','2023/2024',3318,1248,2070,49587,21164,28423,1769,320,106);
INSERT INTO "FactEducationStage" VALUES(14,'azhar|secondary','2023/2024',807,345,462,12614,6059,6555,446,85,106);
INSERT INTO "FactEducationStage" VALUES(15,'azhar|secondary','2023/2024',1802,564,1238,24735,10281,14454,670,99,106);
INSERT INTO "FactEducationStage" VALUES(16,'azhar|secondary','2023/2024',2716,1110,1606,29670,13626,16044,1047,169,106);
INSERT INTO "FactEducationStage" VALUES(17,'azhar|secondary','2023/2024',1731,774,957,15429,7339,8090,764,134,106);
INSERT INTO "FactEducationStage" VALUES(18,'azhar|secondary','2023/2024',1893,562,1331,39576,16308,23268,934,138,106);
INSERT INTO "FactEducationStage" VALUES(19,'azhar|secondary','2023/2024',345,198,147,5874,2549,3325,197,40,106);
INSERT INTO "FactEducationStage" VALUES(21,'azhar|secondary','2023/2024',903,356,547,32427,17918,14509,672,109,106);
INSERT INTO "FactEducationStage" VALUES(22,'azhar|secondary','2023/2024',538,201,337,14730,6776,7954,372,76,106);
INSERT INTO "FactEducationStage" VALUES(23,'azhar|secondary','2023/2024',433,172,261,13987,6600,7387,270,52,106);
INSERT INTO "FactEducationStage" VALUES(24,'azhar|secondary','2023/2024',808,282,526,18542,8453,10089,456,89,106);
INSERT INTO "FactEducationStage" VALUES(25,'azhar|secondary','2023/2024',980,391,589,18970,9078,9892,458,92,106);
INSERT INTO "FactEducationStage" VALUES(26,'azhar|secondary','2023/2024',2482,746,1736,39732,17315,22417,931,155,106);
INSERT INTO "FactEducationStage" VALUES(27,'azhar|secondary','2023/2024',1396,354,1042,22009,9697,12312,642,105,106);
INSERT INTO "FactEducationStage" VALUES(29,'azhar|secondary','2023/2024',967,307,660,10192,5337,4855,326,54,106);
INSERT INTO "FactEducationStage" VALUES(28,'azhar|secondary','2023/2024',541,203,338,6548,2819,3729,253,49,106);
INSERT INTO "FactEducationStage" VALUES(31,'azhar|secondary','2023/2024',294,135,159,1352,665,687,103,22,106);
INSERT INTO "FactEducationStage" VALUES(32,'azhar|secondary','2023/2024',185,94,91,1481,759,722,102,27,106);
INSERT INTO "FactEducationStage" VALUES(33,'azhar|secondary','2023/2024',106,36,70,2354,811,1543,122,31,106);
INSERT INTO "FactEducationStage" VALUES(34,'azhar|secondary','2023/2024',236,92,144,1642,786,856,114,25,106);
INSERT INTO "FactEducationStage" VALUES(35,'azhar|secondary','2023/2024',98,18,80,1041,483,558,139,38,106);
INSERT INTO "FactEducationStage" VALUES(1,'azhar|qiraat','2023/2024',87,34,53,7705,1934,5771,81,4,108);
INSERT INTO "FactEducationStage" VALUES(2,'azhar|qiraat','2023/2024',1,0,1,529,340,189,16,2,108);
INSERT INTO "FactEducationStage" VALUES(3,'azhar|qiraat','2023/2024',1,0,1,186,114,72,16,2,108);
INSERT INTO "FactEducationStage" VALUES(4,'azhar|qiraat','2023/2024',0,0,0,65,44,21,11,2,108);
INSERT INTO "FactEducationStage" VALUES(11,'azhar|qiraat','2023/2024',2,0,2,303,141,162,16,2,108);
INSERT INTO "FactEducationStage" VALUES(12,'azhar|qiraat','2023/2024',139,36,103,933,444,489,94,14,108);
INSERT INTO "FactEducationStage" VALUES(13,'azhar|qiraat','2023/2024',1,0,1,1803,818,985,119,16,108);
INSERT INTO "FactEducationStage" VALUES(14,'azhar|qiraat','2023/2024',4,0,4,958,299,659,16,2,108);
INSERT INTO "FactEducationStage" VALUES(15,'azhar|qiraat','2023/2024',15,0,15,544,321,223,16,2,108);
INSERT INTO "FactEducationStage" VALUES(16,'azhar|qiraat','2023/2024',49,18,31,990,514,476,21,2,108);
INSERT INTO "FactEducationStage" VALUES(17,'azhar|qiraat','2023/2024',2,0,2,1208,632,576,48,6,108);
INSERT INTO "FactEducationStage" VALUES(18,'azhar|qiraat','2023/2024',89,32,57,1111,421,690,42,5,108);
INSERT INTO "FactEducationStage" VALUES(19,'azhar|qiraat','2023/2024',0,0,0,272,149,123,27,4,108);
INSERT INTO "FactEducationStage" VALUES(21,'azhar|qiraat','2023/2024',35,4,31,2308,1430,878,58,6,108);
INSERT INTO "FactEducationStage" VALUES(22,'azhar|qiraat','2023/2024',0,0,0,664,392,272,23,4,108);
INSERT INTO "FactEducationStage" VALUES(23,'azhar|qiraat','2023/2024',21,8,13,1484,930,554,28,3,108);
INSERT INTO "FactEducationStage" VALUES(24,'azhar|qiraat','2023/2024',52,14,38,1138,704,434,49,6,108);
INSERT INTO "FactEducationStage" VALUES(25,'azhar|qiraat','2023/2024',66,23,43,597,348,249,50,7,108);
INSERT INTO "FactEducationStage" VALUES(26,'azhar|qiraat','2023/2024',72,45,27,351,193,158,34,6,108);
INSERT INTO "FactEducationStage" VALUES(27,'azhar|qiraat','2023/2024',25,16,9,477,273,204,35,6,108);
INSERT INTO "FactEducationStage" VALUES(29,'azhar|qiraat','2023/2024',29,4,25,293,169,124,32,5,108);
INSERT INTO "FactEducationStage" VALUES(28,'azhar|qiraat','2023/2024',21,1,20,307,182,125,38,6,108);
INSERT INTO "FactEducationStage" VALUES(31,'azhar|qiraat','2023/2024',0,0,0,83,39,44,16,2,108);
INSERT INTO "FactEducationStage" VALUES(32,'azhar|qiraat','2023/2024',7,0,7,16,0,16,6,3,108);
INSERT INTO "FactEducationStage" VALUES(33,'azhar|qiraat','2023/2024',24,13,11,289,192,97,16,2,108);
INSERT INTO "FactEducationStage" VALUES(34,'azhar|qiraat','2023/2024',0,0,0,62,29,33,18,4,108);
INSERT INTO "FactEducationStage" VALUES(35,'azhar|qiraat','2023/2024',5,1,4,28,12,16,10,2,108);
CREATE TABLE "FactHealth" (
"governorate_id" INTEGER,
  "health_year" INTEGER,
  "gov_dialysis_devices" REAL,
  "gov_oxygen_cylinders" INTEGER,
  "gov_incubators" REAL,
  "gov_icu_beds" REAL,
  "gov_beds" INTEGER,
  "gov_hospitals" INTEGER,
  "directorate_health_assistants_female" REAL,
  "directorate_health_assistants_male" REAL,
  "directorate_nurses_female" INTEGER,
  "directorate_nurses_male" INTEGER,
  "directorate_dentists_female" INTEGER,
  "directorate_dentists_male" INTEGER,
  "directorate_pharmacists_female" INTEGER,
  "directorate_pharmacists_male" INTEGER,
  "directorate_physicians_female" INTEGER,
  "directorate_physicians_male" INTEGER,
  "directorate_physicians_total" INTEGER,
  "directorate_dentists_total" INTEGER,
  "directorate_pharmacists_total" INTEGER,
  "directorate_nurses_total" INTEGER,
  "phc_family_planning_mobile_clinics" REAL,
  "phc_family_planning_fixed_rural" REAL,
  "phc_family_planning_fixed_urban" INTEGER,
  "phc_health_offices" INTEGER,
  "phc_primary_care_facilities_total" INTEGER,
  "phc_rural_family_medicine_units" REAL,
  "phc_urban_comprehensive_insurance_facilities" REAL,
  "phc_urban_family_medicine_centers" INTEGER,
  "phc_urban_centers" REAL,
  "phc_child_care_units" REAL,
  "phc_comprehensive_urban_clinics" REAL,
  "private_reported_oxygen_cylinders" INTEGER,
  "private_reported_incubators" REAL,
  "private_reported_icu_beds" INTEGER,
  "private_reported_beds" INTEGER,
  "private_reported_hospitals" INTEGER,
  "ambulance_vehicles" INTEGER,
  "ambulance_centers" INTEGER,
  "covered_hospitals_reported_sum" INTEGER,
  "covered_beds_reported_sum" INTEGER,
  "private_detail_response_caveat" TEXT,
  "staff_scope" TEXT
);
INSERT INTO "FactHealth" VALUES(1,2024,427.0,2424,68.0,339.0,17984,105,NULL,760.0,10379,263,2213,1906,3535,848,8244,3472,11716,4119,4383,10642,31.0,NULL,189,66,157,NULL,NULL,121,NULL,21.0,15.0,5446,887.0,1240,8655,266,309,148,371,26639,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(2,2024,339.0,1558,170.0,295.0,7431,37,NULL,284.0,6390,338,1879,943,4563,652,2249,1187,3436,2822,5215,6728,8.0,10.0,123,27,118,14.0,NULL,94,2.0,5.0,3.0,2696,404.0,942,4365,100,121,59,137,11796,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(3,2024,NULL,155,NULL,27.0,173,6,2.0,65.0,356,20,58,55,268,57,42,40,82,113,325,376,8.0,NULL,38,1,44,NULL,38.0,5,1.0,NULL,NULL,150,22.0,79,384,13,52,23,19,557,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(4,2024,122.0,91,NULL,NULL,277,9,NULL,54.0,353,106,69,38,133,54,147,124,271,107,187,459,16.0,NULL,32,5,30,NULL,25.0,5,NULL,NULL,NULL,180,44.0,45,375,12,86,41,21,652,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(11,2024,276.0,1334,10.0,150.0,2230,23,6.0,218.0,4758,274,657,507,1390,260,854,764,1618,1164,1650,5032,3.0,27.0,15,2,98,78.0,NULL,20,NULL,NULL,NULL,103,25.0,26,423,11,89,41,34,2653,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(12,2024,777.0,3131,285.0,343.0,6445,45,12.0,1388.0,12544,627,2418,1793,6396,1397,6918,6786,13704,4211,7793,13171,35.0,411.0,61,30,464,417.0,NULL,16,2.0,16.0,13.0,1528,160.0,187,2322,143,131,89,188,8767,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(13,2024,891.0,739,336.0,461.0,5603,40,NULL,878.0,16898,4504,1888,1309,6143,3121,5667,3871,9538,3197,9264,21402,26.0,399.0,59,11,455,383.0,NULL,34,17.0,8.0,13.0,1068,153.0,357,2348,43,176,104,83,7951,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(14,2024,163.0,1213,52.0,205.0,4949,29,NULL,477.0,7257,19,701,940,1735,1330,1200,1418,2618,1641,3065,7276,17.0,149.0,46,11,188,151.0,NULL,35,NULL,NULL,2.0,652,153.0,174,1215,43,112,72,72,6164,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(15,2024,366.0,1878,175.0,250.0,2025,30,NULL,415.0,7467,443,1050,1272,2853,1117,1465,1712,3177,2322,3970,7910,21.0,248.0,35,8,284,256.0,NULL,23,NULL,4.0,1.0,491,96.0,98,666,24,93,54,54,2691,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(16,2024,532.0,793,193.0,480.0,4961,37,41.0,853.0,15392,847,2117,1659,6877,2121,4038,2719,6757,3776,8998,16239,15.0,239.0,39,20,263,238.0,NULL,1,10.0,14.0,NULL,4444,351.0,511,3038,75,124,66,112,7999,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(17,2024,406.0,3120,125.0,364.0,3100,32,NULL,929.0,10789,750,866,1125,2753,2728,5505,5804,11309,1991,5481,11539,23.0,225.0,34,7,255,228.0,NULL,18,NULL,7.0,2.0,855,120.0,152,1058,47,120,66,79,4158,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(18,2024,618.0,2308,228.0,387.0,3324,30,1.0,878.0,16998,1050,642,687,3031,898,2295,2992,5287,1329,3929,18048,29.0,376.0,64,21,431,387.0,NULL,17,2.0,15.0,10.0,1124,256.0,277,1299,43,140,75,73,4623,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(19,2024,51.0,241,NULL,26.0,1116,14,19.0,138.0,801,79,104,77,327,181,104,126,230,181,508,880,8.0,49.0,16,5,68,49.0,17.0,1,NULL,1.0,NULL,161,20.0,27,305,33,116,56,47,1421,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(21,2024,513.0,2564,186.0,315.0,3448,38,12.0,511.0,6540,636,1613,1114,2733,615,1745,1302,3047,2727,3348,7176,21.0,149.0,88,29,211,147.0,NULL,54,NULL,9.0,1.0,3221,379.0,897,4552,128,222,119,166,8000,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(22,2024,222.0,656,72.0,85.0,1943,13,NULL,325.0,5860,1804,547,452,1128,390,607,567,1174,999,1518,7664,24.0,178.0,29,9,196,182.0,NULL,7,NULL,7.0,NULL,302,49.0,46,414,14,96,54,27,2357,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(23,2024,407.0,832,106.0,157.0,1938,13,NULL,255.0,3961,280,375,347,940,370,761,712,1473,722,1310,4241,7.0,154.0,18,2,173,158.0,NULL,11,NULL,2.0,2.0,128,32.0,54,307,11,86,60,24,2245,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(24,2024,359.0,1148,165.0,117.0,2951,40,NULL,669.0,3858,1015,785,905,2006,1079,1187,1053,2240,1690,3085,4873,25.0,330.0,29,14,363,335.0,NULL,19,NULL,7.0,2.0,210,41.0,58,330,14,120,61,54,3281,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(25,2024,406.0,1376,134.0,94.0,6205,34,NULL,1095.0,8694,2865,602,849,1366,2916,1590,2366,3956,1451,4282,11559,NULL,199.0,44,10,230,201.0,NULL,17,1.0,7.0,4.0,587,71.0,143,1226,41,128,67,75,7431,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(26,2024,440.0,1791,174.0,128.0,2994,28,NULL,3.0,6030,616,532,1155,2219,1037,1348,1397,2745,1687,3256,6646,18.0,318.0,27,11,342,323.0,NULL,7,5.0,5.0,2.0,752,96.0,108,948,27,110,62,55,3942,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(27,2024,286.0,1396,61.0,130.0,1909,19,NULL,297.0,2896,307,239,404,1238,582,644,760,1404,643,1820,3203,14.0,204.0,30,9,237,217.0,NULL,20,NULL,NULL,NULL,296,35.0,35,409,10,118,65,29,2318,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(28,2024,118.0,23,42.0,38.0,816,13,1.0,NULL,1492,333,37,82,150,111,121,107,228,119,261,1825,20.0,176.0,43,4,222,179.0,21.0,18,1.0,2.0,1.0,123,7.0,39,329,12,132,55,25,1145,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(29,2024,20.0,296,NULL,18.0,59,2,NULL,92.0,172,40,5,5,31,18,141,186,327,10,49,212,NULL,79.0,35,6,111,81.0,21.0,9,NULL,NULL,NULL,60,7.0,17,121,5,102,45,7,180,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(31,2024,93.0,447,18.0,39.0,493,8,NULL,102.0,866,294,159,190,413,169,176,317,493,349,582,1160,7.0,2.0,16,3,30,13.0,NULL,12,1.0,4.0,NULL,469,19.0,84,451,15,108,52,23,944,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(32,2024,36.0,686,15.0,27.0,396,7,NULL,84.0,1440,715,70,92,118,80,109,145,254,162,198,2155,NULL,44.0,13,2,59,50.0,NULL,2,2.0,1.0,4.0,41,5.0,10,68,8,91,51,15,464,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(33,2024,73.0,446,87.0,89.0,912,15,1.0,157.0,1599,262,285,405,326,282,146,279,425,690,608,1861,27.0,31.0,20,1,55,38.0,NULL,14,2.0,1.0,NULL,81,1.0,13,227,4,126,66,19,1139,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(34,2024,134.0,64,NULL,84.0,490,5,1.0,296.0,1710,806,323,491,403,247,133,221,354,814,650,2516,NULL,52.0,16,1,86,68.0,NULL,17,NULL,1.0,NULL,63,10.0,4,93,8,112,46,13,583,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
INSERT INTO "FactHealth" VALUES(35,2024,9.0,109,6.0,7.0,53,5,12.0,84.0,138,123,4,5,14,27,30,124,154,9,41,261,16.0,14.0,14,11,36,28.0,5.0,3,NULL,NULL,NULL,117,NULL,13,86,3,86,47,8,139,'Private details:1153 respondents of1529 frame; no nonresponse adjustment made','Directorates of Health Affairs only; not all medical personnel in governorate');
CREATE TABLE "FactLaborAnnual" (
"year" INTEGER,
  "governorate_id" INTEGER,
  "records_all_ages" INTEGER,
  "records_age15plus" INTEGER,
  "records_employed_15plus" INTEGER,
  "records_unemployed_15plus" INTEGER,
  "records_labor_force_15plus" INTEGER,
  "population_15plus" REAL,
  "employed_15plus" REAL,
  "unemployed_15plus" REAL,
  "labor_force_15plus" REAL,
  "outside_labor_force_15plus" REAL,
  "population_all_ages_survey_estimate" REAL,
  "unemployment_rate_pct" REAL,
  "participation_rate_pct" REAL,
  "employment_to_population_pct" REAL,
  "low_labor_force_sample_flag" INTEGER,
  "kish_effective_n_labor_force" REAL
);
INSERT INTO "FactLaborAnnual" VALUES(2024,1,21505,16026,5776,763,6539,7654710.84907,2962878.67005,399930.933934,3362809.60399,4291901.24509,10353681.0831,11.8927617389,43.9312427379,38.7066047101,0,6504.61123125);
INSERT INTO "FactLaborAnnual" VALUES(2024,2,14221,10792,3946,338,4284,4152292.27374,1660222.62928,145464.007735,1805686.63702,2346605.63672,5607716.73469,8.05588327191,43.4865013823,39.9832795919,0,4248.21003282);
INSERT INTO "FactLaborAnnual" VALUES(2024,3,3372,2639,935,211,1146,585107.443062,227198.351006,50325.4296825,277523.780689,307583.662373,798345.986579,18.1337359838,47.4312511282,38.8301932748,0,1133.11591396);
INSERT INTO "FactLaborAnnual" VALUES(2024,4,3894,2715,1043,176,1219,553824.711318,231044.132289,39678.0682715,270722.20056,283102.510758,802964.510833,14.6563777147,48.8822898342,41.7179168005,0,1211.20616746);
INSERT INTO "FactLaborAnnual" VALUES(2024,11,6120,4321,1861,119,1980,1134399.18048,520525.483222,33783.7231705,554309.206392,580089.974085,1636348.46586,6.09474329145,48.8636818443,45.8855658731,0,1955.7402201);
INSERT INTO "FactLaborAnnual" VALUES(2024,12,18306,12687,5026,172,5198,4946330.62551,2074011.76124,72787.0786302,2146798.83987,2799531.78564,7134174.71792,3.39049366332,43.4018467913,41.930309926,0,5155.67253961);
INSERT INTO "FactLaborAnnual" VALUES(2024,13,20067,13398,5062,239,5301,5390537.17747,2124128.9413,103174.223761,2227303.16506,3163234.0124,8024157.93372,4.63224878315,41.3187608533,39.4047730564,0,5278.89751982);
INSERT INTO "FactLaborAnnual" VALUES(2024,14,17029,11577,4831,445,5276,4238076.47278,1850702.04766,173292.820393,2023994.86806,2214081.60472,6219461.78495,8.5619199499,47.7573937388,43.6684439167,0,5244.05665644);
INSERT INTO "FactLaborAnnual" VALUES(2024,15,11522,7724,3438,111,3549,2611301.08733,1220831.64483,39717.3775229,1260549.02235,1350752.06498,3773825.96054,3.15079991485,48.2728333575,46.7518529652,0,3521.67772792);
INSERT INTO "FactLaborAnnual" VALUES(2024,16,15684,10718,4461,397,4858,3888108.43416,1722190.71339,156941.991148,1879132.70454,2008975.72962,5507959.0334,8.35183118092,48.330254579,44.2937933072,0,4808.04331118);
INSERT INTO "FactLaborAnnual" VALUES(2024,17,11637,7795,3687,183,3870,3312434.98783,1633155.09129,83437.4609875,1716592.55228,1595842.43555,4805341.52429,4.86064447133,51.8226790438,49.30376286,0,3836.29658924);
INSERT INTO "FactLaborAnnual" VALUES(2024,18,18791,12474,4949,332,5281,4845640.75524,1999247.75396,139063.959036,2138311.713,2707329.04224,6991762.99069,6.50344653635,44.1285646421,41.2586870333,0,5251.23167291);
INSERT INTO "FactLaborAnnual" VALUES(2024,19,6261,4157,1618,166,1784,1002333.4561,402472.155848,41316.0437665,443788.199614,558545.256482,1476894.39427,9.3098563239,44.2755050143,40.1535191108,0,1772.63996563);
INSERT INTO "FactLaborAnnual" VALUES(2024,21,22498,15141,5690,456,6146,6622569.8405,2600907.19549,214662.542585,2815569.73808,3807000.10243,9653101.20906,7.62412451314,42.5147609747,39.2733826616,0,6112.94800058);
INSERT INTO "FactLaborAnnual" VALUES(2024,22,11175,7124,3512,218,3730,2325064.75814,1178247.34983,76114.2263253,1254361.57615,1070703.18199,3665342.62849,6.0679653915,53.949532879,50.6758938951,0,3703.92669669);
INSERT INTO "FactLaborAnnual" VALUES(2024,23,13802,8585,3430,119,3549,2651037.51647,1096794.84982,38555.1141207,1135349.96394,1515687.55253,4155132.5777,3.39587927471,42.8266275707,41.372287001,0,3533.59771512);
INSERT INTO "FactLaborAnnual" VALUES(2024,24,18057,11615,4988,263,5251,4093456.64804,1830229.99844,96595.5990037,1926825.59744,2166631.0506,6471056.2027,5.01319886615,47.0708685376,44.7111122898,0,5221.74401629);
INSERT INTO "FactLaborAnnual" VALUES(2024,25,15477,9594,3473,155,3628,3245580.16579,1226762.51111,56231.597497,1282994.10861,1962586.05718,5169141.79297,4.38284144251,39.5305012684,37.7979420764,0,3611.49389597);
INSERT INTO "FactLaborAnnual" VALUES(2024,26,15302,9539,3252,97,3349,3691966.69649,1325863.08181,39150.879572,1365013.96138,2326952.73511,5850084.09978,2.86816696969,36.9725426472,35.9121083911,0,3341.48473246);
INSERT INTO "FactLaborAnnual" VALUES(2024,27,12239,7745,2643,47,2690,2430322.11292,862099.912099,15445.3596637,877545.271762,1552776.84116,3724072.70881,1.76006414264,36.1081877623,35.472660497,0,2679.06246082);
INSERT INTO "FactLaborAnnual" VALUES(2024,28,6980,4795,1766,152,1918,1164763.23962,434943.969075,39748.9773118,474692.946387,690070.293235,1686367.62613,8.37361869695,40.7544580941,37.3418351713,0,1902.6056031);
INSERT INTO "FactLaborAnnual" VALUES(2024,29,6481,4363,1749,81,1830,995770.30265,406847.86225,19342.1630108,426190.025261,569580.27739,1426044.55269,4.53838941889,42.8000337152,40.8576015138,0,1815.78709463);
INSERT INTO "FactLaborAnnual" VALUES(2024,31,2007,1403,480,95,575,294616.91217,103962.769115,20805.5048538,124768.273968,169848.638201,410510.547466,16.6753167228,42.3493251116,35.2874410192,0,574.201920489);
INSERT INTO "FactLaborAnnual" VALUES(2024,32,1704,1227,477,32,509,190844.922804,75038.6328418,5601.01085098,80639.6436927,110205.279111,271826.082444,6.94572866954,42.2540157255,39.3191664412,0,494.637922771);
INSERT INTO "FactLaborAnnual" VALUES(2024,33,1780,1072,382,19,401,349513.173705,127113.012615,6348.87340666,133461.886021,216051.287684,569880.817728,4.75706855038,38.1850802951,36.3685898494,0,391.466499709);
INSERT INTO "FactLaborAnnual" VALUES(2024,35,813,526,200,34,234,78939.4568788,30347.9673408,5198.58032972,35546.5476705,43392.9092083,116824.932699,14.6247123009,45.0301396487,38.4446112764,0,227.012268917);
CREATE TABLE "FactLaborQuarter" (
"year" INTEGER,
  "quarter" INTEGER,
  "period_key" INTEGER,
  "governorate_id" INTEGER,
  "records_all_ages" INTEGER,
  "records_age15plus" INTEGER,
  "records_employed_15plus" INTEGER,
  "records_unemployed_15plus" INTEGER,
  "records_labor_force_15plus" INTEGER,
  "population_15plus" REAL,
  "employed_15plus" REAL,
  "unemployed_15plus" REAL,
  "labor_force_15plus" REAL,
  "outside_labor_force_15plus" REAL,
  "population_all_ages_survey_estimate" REAL,
  "unemployment_rate_pct" REAL,
  "participation_rate_pct" REAL,
  "employment_to_population_pct" REAL,
  "low_labor_force_sample_flag" INTEGER,
  "kish_effective_n_labor_force" REAL
);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,1,5565,4119,1430,198,1628,7631152.23364,2826089.48491,396007.315708,3222096.80062,4409055.43302,10324179.7612,12.290360601,42.2229396292,37.0335880924,0,1621.74592513);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,2,3606,2778,1026,101,1127,4142035.24424,1705339.1044,170213.67869,1875552.78309,2266482.46115,5594402.98816,9.07538727913,45.280946986,41.1715256834,0,1113.56786437);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,3,816,643,205,25,230,583155.836744,206974.755142,25285.6997333,232260.454875,350895.381869,796126.613349,10.8867864514,39.828196897,35.4921861534,0,228.85750704);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,4,962,690,248,37,285,551659.325635,217953.098584,32893.8287012,250846.927285,300812.39835,800086.903869,13.1131080844,45.4713471935,39.5086402886,0,283.839931104);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,11,1481,1077,466,24,490,1131034.97601,515424.690849,27211.5928253,542636.283674,588398.692339,1631791.82334,5.01470204702,47.9769675724,45.5710655974,0,484.62913841);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,12,4600,3218,1220,59,1279,4931003.89117,1996000.42856,97484.490138,2093484.91869,2837518.97248,7112665.40565,4.65656519746,42.4555519504,40.4785814939,0,1267.02616619);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,13,5103,3403,1260,70,1330,5367828.67375,2070641.61863,115437.573134,2186079.19177,3181749.48199,7991426.19807,5.28057599965,40.7255768512,38.5750318142,0,1324.68189513);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,14,4244,2902,1175,165,1340,4224243.13863,1810252.97925,254236.494179,2064489.47343,2159753.6652,6199020.34371,12.3147391862,48.8724111203,42.8539011568,0,1335.2096246);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,15,2895,1963,890,14,904,2600802.52395,1243837.31136,19955.3118138,1263792.62317,1337009.90078,3759103.11683,1.57900208055,48.5924099016,47.8251347383,0,893.651619663);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,16,3809,2647,1075,104,1179,3875190.12807,1682696.51236,166354.341088,1849050.85345,2026139.27462,5490409.02794,8.99674234369,47.7151002231,43.422295597,0,1166.06993062);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,17,2987,1974,903,52,955,3299835.77324,1571800.90958,92336.829294,1664137.73887,1635698.03437,4787366.03364,5.54862900691,50.430926059,47.6327010673,0,951.121956202);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,18,4778,3172,1268,73,1341,4822578.34573,1992800.18341,118070.570562,2110870.75397,2711707.59176,6959374.94606,5.59345333391,43.7705849992,41.3222977533,0,1331.53316767);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,19,1545,1005,353,29,382,997781.382417,365920.951462,30578.3123777,396499.26384,601282.118577,1470314.80784,7.71207292583,39.7380900092,36.6734595284,0,379.576186153);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,21,5915,4030,1503,123,1626,6595102.07106,2550148.21626,213120.834929,2763269.05119,3831833.01987,9614752.93742,7.71263423795,41.8988064387,38.667304748,0,1622.43640975);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,22,2697,1751,875,31,906,2310981.32897,1192717.32393,43792.7983396,1236510.12227,1074471.20669,3643950.35105,3.54164495306,53.5058464893,51.6108593776,0,899.439583726);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,23,3511,2152,853,27,880,2635881.64845,1073981.14864,34712.946774,1108694.09542,1527187.55303,4132323.84721,3.13097606612,42.0616037928,40.7446650451,0,878.778170503);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,24,4482,2893,1224,39,1263,4067334.54186,1811155.09412,56580.3815283,1867735.47565,2199599.06621,6430892.94646,3.02935732956,45.9203799546,44.5292875587,0,1253.84431695);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,25,3742,2334,818,34,852,3225821.75646,1190657.35967,50382.330525,1241039.6902,1984782.06626,5137776.8385,4.05968728663,38.4720478654,36.9102030293,0,849.924824511);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,26,3830,2414,815,25,840,3668895.63311,1296938.43581,39987.526093,1336925.9619,2331969.67121,5813670.10238,2.99100527871,36.4394655938,35.3495592544,0,837.903066385);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,27,2985,1898,640,10,650,2416414.58352,851357.115997,13093.2080499,864450.324047,1551964.25947,3702879.5911,1.51462816147,35.7740898413,35.2322454021,0,649.17429259);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,28,1787,1247,462,55,517,1159482.87884,427354.75107,55953.9367376,483308.687807,676174.191032,1678481.38749,11.5772668999,41.6831241433,36.8573576091,0,515.22679073);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,29,1617,1112,422,21,443,990440.210702,374317.893516,20003.2824815,394321.175997,596119.034704,1418473.12943,5.07284003475,39.8127188029,37.7930832645,0,440.545404705);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,31,500,356,109,27,136,290905.089551,91846.2411227,22539.1656099,114385.406733,176519.682818,408482.453715,19.7045814267,39.3205244051,31.5725796563,0,135.86544144);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,32,436,336,126,5,131,209188.082502,76455.3809083,3092.292645,79547.6735533,129640.408948,270513.0,3.88734516909,38.0268668282,36.5486312576,0,128.927151267);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,33,497,295,108,1,109,334485.62044,121115.972388,1015.25396825,122131.226357,212354.394084,562924.0,0.831281236208,36.5131470214,36.2096200814,0,107.464359606);
INSERT INTO "FactLaborQuarter" VALUES(2024,1,20241,35,223,141,56,7,63,73513.7194149,29314.5798936,3723.5775,33038.1573936,40475.5620213,116185.555,11.2705362337,44.9414852854,39.8763389024,0,62.9692836006);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,1,5536,4129,1426,190,1616,7648561.90025,2854964.47608,403088.954275,3258053.43035,4390508.4699,10339455.4754,12.3720793072,42.5969413969,37.3268140248,0,1608.5067278);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,2,3491,2600,955,79,1034,4147786.3624,1665022.27593,146413.865071,1811436.141,2336350.2214,5598994.77161,8.08275057325,43.6723587652,40.1424309367,0,1024.36909796);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,3,802,623,221,52,273,587027.764964,233711.760947,56394.6059558,290106.366903,296921.39806,799737.932441,19.4392858584,49.4195307646,39.8127269094,0,271.518246411);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,4,989,682,261,42,303,553994.388913,234711.841783,40090.6341133,274802.475896,279191.913017,802367.688981,14.5888911599,49.6038374027,42.3671875528,0,299.82898393);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,11,1629,1152,497,25,522,1132682.24726,515005.710019,26895.0041713,541900.71419,590781.533072,1633160.19516,4.96308705026,47.8422536859,45.4678009887,0,518.335839914);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,12,4613,3207,1239,38,1277,4935499.54722,1998096.02855,66603.0212892,2064699.04984,2870800.49738,7116847.4533,3.22579803067,41.8336387247,40.4841700305,0,1270.67400693);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,13,5044,3355,1218,65,1283,5377730.53897,2052548.48071,114841.53457,2167390.01528,3210340.52369,8003124.747,5.29860956082,40.3030609208,38.1675590815,0,1279.43841704);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,14,4132,2895,1158,102,1260,4232359.80669,1788707.56398,166678.842354,1955386.40634,2276973.40036,6207496.57127,8.52408719902,46.2008547393,42.2626535947,0,1252.88485709);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,15,2896,1934,847,25,872,2605327.67449,1201890.84051,37426.7785529,1239317.61907,1366010.05543,3764301.01774,3.01995049349,47.5685892105,46.1320413659,0,867.911049609);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,16,3940,2680,1106,106,1212,3884271.00188,1693743.75569,173164.393387,1866908.14908,2017362.8528,5499243.4844,9.2754640057,48.0632826127,43.605190134,0,1203.29410629);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,17,2921,1963,974,35,1009,3306065.76098,1716343.88288,67669.0890736,1784012.97195,1522052.78903,4794117.47732,3.79308279354,53.9618114378,51.9149952531,0,994.129860352);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,18,4671,3119,1204,85,1289,4835653.08654,1940180.96846,148014.433955,2088195.40242,2747457.68413,6974297.07251,7.08815055258,43.1833170214,40.1224184973,0,1284.17069836);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,19,1505,1017,388,11,399,999339.201594,400087.301076,11851.0750145,411938.37609,587400.825503,1472200.93072,2.87690482421,41.2210764306,40.0351852942,0,396.944625223);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,21,5701,3839,1401,114,1515,6611087.706,2557432.32683,219398.038622,2776830.36546,3834257.34055,9631683.67873,7.90102418035,42.0026248167,38.6839872736,0,1509.34681655);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,22,2838,1783,839,51,890,2320975.85459,1127064.0821,76058.0268532,1203122.10895,1117853.74564,3656340.72838,6.32172131885,51.8369075908,48.5599227526,0,882.929518571);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,23,3453,2182,806,24,830,2642676.42784,991489.506607,30932.554631,1022422.06124,1620254.3666,4141472.91477,3.02541932571,38.6888856489,37.5183846256,0,829.063330139);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,24,4448,2863,1238,71,1309,4085632.93,1837650.97831,111564.758995,1949215.73731,2136417.19269,6454620.1643,5.72357163242,47.7090274801,44.9783671171,0,1302.28762445);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,25,3902,2400,867,23,890,3234809.57516,1211094.12034,34717.3724927,1245811.49283,1988998.08233,5151006.90443,2.78672758219,38.5126686404,37.4394254808,0,887.696966622);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,26,3698,2280,779,12,791,3678404.50476,1316436.48591,21024.529332,1337461.01524,2340943.48952,5828634.03715,1.57197324575,36.359813433,35.7882468936,0,789.880711921);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,27,2986,1906,653,9,662,2422196.19372,856583.135702,12026.565404,868609.701106,1553586.49261,3711317.33401,1.38457645461,35.8604188777,35.3639039614,0,658.458171822);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,28,1741,1189,438,27,465,1162312.08881,429131.200367,31185.295074,460316.495441,701995.593365,1682152.94589,6.77475071671,39.6035195602,36.920479835,0,461.448339192);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,29,1704,1148,463,20,483,993179.244325,412769.571056,18976.7810481,431746.352104,561432.892221,1421870.06914,4.39535411372,43.4711412438,41.5604306488,0,482.084314803);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,31,505,349,118,19,137,300606.265659,102929.950585,17433.9594904,120363.910076,180242.355583,409506.874656,14.4843744935,40.0403863212,34.2407868178,0,136.932381757);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,32,444,316,121,7,128,182502.812925,68476.0952706,4305.3044185,72781.3996891,109721.413236,271114.903471,5.91539107092,39.8796043318,37.5205697781,0,126.422527846);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,33,459,266,94,10,104,352486.377465,127126.719958,12907.1022838,140033.822242,212452.555223,567235.045231,9.21713203078,39.7274423054,36.0657114957,0,102.118139223);
INSERT INTO "FactLaborQuarter" VALUES(2024,2,20242,35,196,134,45,12,57,92615.5095015,32290.0037146,8304.85400287,40594.8577175,52020.651784,116660.781164,20.4578965658,43.8315978998,34.8645749383,0,55.8980556414);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,1,5081,3832,1370,198,1568,7665138.97783,2963019.18818,437095.817748,3400115.00593,4265023.9719,10366732.0959,12.8553245106,44.3581651391,38.6557790635,0,1560.56153652);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,2,3634,2776,1038,76,1114,4155588.36119,1674462.65993,125842.041327,1800304.70126,2355283.65993,5612464.17901,6.99004125463,43.3224983993,40.2942378886,0,1108.84716778);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,3,819,638,221,73,294,585007.235518,216941.899908,69438.3183453,286380.218253,298627.017265,798381.400527,24.2468976275,48.953277988,37.0836267889,0,292.933835665);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,4,1001,702,265,56,321,554440.568146,224701.092584,47951.4909832,272652.583567,281787.984579,803884.450484,17.5870297489,49.1761604817,40.5275345084,0,320.506245991);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,11,1512,1052,453,32,485,1135971.69308,533681.959243,38775.0644378,572457.023681,563514.669396,1638479.84492,6.7734454874,50.3935993449,46.9802163641,0,479.416391106);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,12,4449,3073,1250,42,1292,4953112.06526,2132563.87093,73114.8565105,2205678.72744,2747433.33782,7143830.01274,3.31484615601,44.5311694624,43.0550297032,0,1281.27682887);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,13,4969,3339,1241,60,1301,5400268.88163,2088445.74152,107738.248244,2196183.98976,3204084.89187,8037863.7898,4.90570228843,40.6680489046,38.6729954989,0,1293.8143906);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,14,4351,2930,1239,91,1330,4242043.13448,1860027.2741,139124.706606,1999151.98071,2242891.15377,6226200.22482,6.95918609234,47.1271016662,43.8474389613,0,1317.28604742);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,15,2782,1875,803,26,829,2615547.38078,1184479.53383,38862.7738138,1223342.30764,1392205.07314,3779820.7076,3.17677019515,46.7719421423,45.2861050246,0,822.757445152);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,16,4043,2750,1129,99,1228,3892846.26406,1707104.70328,152660.126224,1859764.8295,2033081.43456,5514895.62125,8.20857152488,47.7739089435,43.8523534576,0,1213.12916077);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,17,2838,1912,934,40,974,3317196.84108,1686079.91081,75195.6313975,1761275.54221,1555921.29887,4812412.58619,4.26938486316,53.0952978249,50.8284552165,0,966.919943399);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,18,4701,3127,1231,71,1302,4853919.15731,2021149.54852,120794.893839,2141944.44236,2711974.71495,7003897.94421,5.63949705932,44.1281441438,41.6395387525,0,1292.93172575);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,19,1619,1079,440,21,461,1004253.93644,429080.90589,20740.1105062,449821.016396,554432.920042,1479627.83852,4.61074733065,44.7915611853,42.7263354736,0,458.329549272);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,21,5502,3702,1371,127,1498,6633158.40448,2564949.96499,245415.501937,2810365.46692,3822792.93756,9668027.22011,8.73251201047,42.3684359026,38.6686071488,0,1495.6274166);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,22,2818,1823,899,87,986,2329859.21012,1173478.65253,118448.686453,1291927.33899,1037931.87114,3673042.43453,9.16837061023,55.4508758887,50.3669340806,0,979.030888703);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,23,3360,2117,836,39,875,2657885.89757,1093060.96815,52377.9152476,1145438.8834,1512447.01417,4164947.54884,4.57273766472,43.095863688,41.1252028972,0,871.591319209);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,24,4509,2914,1271,78,1349,4100788.56468,1850043.88978,111571.191816,1961615.08159,2139173.48309,6483474.70002,5.68772094298,47.8350700274,45.1143447314,0,1342.68802359);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,25,3927,2442,921,24,945,3252614.53367,1266540.28341,34758.1999269,1301298.48334,1951316.05034,5180514.42895,2.67103976313,40.0077682081,38.939144811,0,942.171206806);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,26,3831,2407,809,24,833,3701266.57319,1321203.63671,39182.870028,1360386.50673,2340880.06646,5864335.2596,2.88027482146,36.7546211502,35.6959870515,0,831.991553277);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,27,3058,1942,691,13,704,2435643.42258,887874.390427,17976.8944782,905851.284905,1529792.13767,3732115.91013,1.98453043869,37.1914573582,36.4533815663,0,699.925996333);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,28,1687,1170,406,36,442,1166407.83547,417504.244131,37988.790881,455493.035012,710914.800462,1689065.17113,8.34014747996,39.0509237986,35.7940191615,0,435.164409965);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,29,1609,1061,435,9,444,997481.597898,421983.141435,8525.23570403,430508.377139,566973.220759,1428632.01217,1.98027173378,43.1595307669,42.3048547787,0,437.604647497);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,31,517,363,125,30,155,301929.580867,112273.696938,27081.4474529,139355.144391,162574.436476,411410.861494,19.4334034608,46.154849747,37.1853915789,0,154.822146805);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,32,424,302,116,8,124,183265.089785,76102.9816609,5765.72636074,81868.7080217,101396.381763,272350.426305,7.04264974991,44.6722876232,41.5261748706,0,121.296139333);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,33,395,248,86,4,90,355388.756477,124133.770922,6285.26604222,130419.036964,224969.719513,572211.225682,4.81928573354,36.6975697984,34.9290090526,0,89.2649910147);
INSERT INTO "FactLaborQuarter" VALUES(2024,3,20243,35,186,116,43,10,53,73107.6368235,27990.039627,6182.38286713,34172.4224942,38935.2143293,117027.39463,18.0917313316,46.7426167483,38.2860681089,0,51.5949438811);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,1,5323,3946,1550,177,1727,7673990.28458,3207441.53105,363531.648005,3570973.17905,4103017.10553,10384357.0,10.1801842181,46.5334597338,41.7962678099,0,1721.47006736);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,2,3490,2638,927,82,1009,4163759.12713,1596066.47688,139386.445851,1735452.92273,2428306.20441,5625005.0,8.03170423269,41.6799548134,38.3323441184,0,1005.64727663);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,3,935,735,288,61,349,585238.935022,251164.988029,50183.0946955,301348.082724,283890.852298,799138.0,16.6528667585,51.49146181,42.9166572828,0,346.754122831);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,4,942,641,269,41,310,555204.56258,246810.496204,37776.3192885,284586.815492,270617.747087,805519.0,13.274093258,51.2580109519,44.4539747759,0,308.334748122);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,11,1498,1040,445,38,483,1137907.80555,517989.572776,42253.2312475,560242.804023,577665.001531,1641962.0,7.54194983748,49.2344635733,45.5212250278,0,478.448920919);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,12,4644,3189,1317,33,1350,4965706.99838,2169386.71693,53945.9465832,2223332.66351,2742374.33486,7163356.0,2.42635515002,44.7737384473,43.6873685386,0,1338.9902104);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,13,4951,3301,1343,44,1387,5416320.61551,2284879.92435,74679.5390957,2359559.46345,3056761.15206,8064217.0,3.16497805003,43.5638809248,42.1850936558,0,1381.86609554);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,14,4302,2850,1259,87,1346,4253659.81132,1943820.37332,133131.238433,2076951.61175,2176708.19956,6245130.0,6.40993452518,48.8274028456,45.6975982929,0,1339.23606368);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,15,2949,1952,898,46,944,2623526.77012,1253118.89362,62624.6459112,1315743.53953,1307783.23058,3792079.0,4.75963924805,50.1517100766,47.7646696003,0,939.15156747);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,16,3892,2641,1151,88,1239,3900126.34262,1805217.88222,135589.103893,1940806.98612,1959319.3565,5527288.0,6.98622299194,49.7626696066,46.2861385411,0,1226.4962196);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,17,2891,1946,876,56,932,3326641.57601,1558395.66189,98548.2941848,1656943.95607,1669697.61994,4827470.0,5.94759369039,49.8083102196,46.8459143037,0,924.91499005);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,18,4641,3056,1246,103,1349,4870412.43137,2042860.31547,169375.937785,2212236.25325,2658176.17812,7029482.0,7.65632230898,45.421949053,41.9442982345,0,1344.07621153);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,19,1592,1056,437,105,542,1007959.30394,414799.464964,102094.677168,516894.142132,491065.161806,1485434.0,19.7515639753,51.281251149,41.1524020209,0,540.276837571);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,21,5380,3570,1415,92,1507,6650931.18047,2731098.27388,180715.794852,2911814.06873,3739117.11173,9697941.0,6.20629582063,43.7805472606,41.0633969857,0,1499.74204001);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,22,2822,1767,899,49,948,2338442.6389,1219729.34075,66157.3936552,1285886.73441,1052555.90449,3688037.0,5.14488499532,54.9890218822,52.1598999463,0,943.44667489);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,23,3478,2134,935,29,964,2667706.09202,1228647.77587,36197.0398304,1264844.8157,1402861.27632,4181786.0,2.86177714303,47.413199658,46.0563395474,0,957.029119494);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,24,4618,2945,1255,75,1330,4120070.55561,1822070.03154,106666.063675,1928736.09522,2191334.46039,6515237.0,5.53036073412,46.813181211,44.2242434189,0,1323.64378229);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,25,3906,2418,867,74,941,3269074.79788,1238758.28102,105068.487043,1343826.76807,1925248.02982,5207269.0,7.8186035239,41.1072505572,37.8932376165,0,933.385226953);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,26,3943,2438,849,36,885,3719300.0749,1368873.76881,56408.592835,1425282.36164,2294017.71326,5893697.0,3.95771352772,38.3212521964,36.8046068142,0,883.350929313);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,27,3210,1999,659,15,674,2447034.25187,852585.006269,18684.7707227,871269.776992,1575764.47488,3749978.0,2.14454480302,35.6051320625,34.8415640532,0,671.883174757);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,28,1765,1189,460,34,494,1170850.15537,465785.680734,33867.8865544,499653.567288,671196.588083,1695771.0,6.77827374239,42.6744246474,39.7818353268,0,493.758459572);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,29,1551,1042,429,31,460,1001980.15768,418320.842992,29863.3528097,448184.195801,553795.961875,1435203.0,6.663187388,44.7298474294,41.7494138768,0,459.251976701);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,31,485,335,128,19,147,285026.712603,108801.187813,16167.4468621,124968.634675,160058.077928,412642.0,12.9372037265,43.8445342662,38.1722775453,0,146.999786885);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,32,400,273,114,12,126,188423.706002,79120.0735272,9240.71997969,88360.7935069,100062.912495,273326.0,10.4579413708,46.894732824,41.9905091593,0,121.793026888);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,33,429,263,94,4,98,355691.940437,136075.58719,5187.87133238,141263.458522,214428.481915,577153.0,3.67247934226,39.7151136875,38.2565843416,0,96.5703524099);
INSERT INTO "FactLaborQuarter" VALUES(2024,4,20244,35,208,135,56,5,61,76520.9617754,31797.2461278,2583.50694888,34380.7530766,42140.2086987,117426.0,7.51439895198,44.9298496503,41.5536414991,0,60.2834170428);
CREATE TABLE "FactPopulation" (
"population_total" INTEGER,
  "population_female" INTEGER,
  "population_male" INTEGER,
  "population_rural" INTEGER,
  "population_rural_female" INTEGER,
  "population_rural_male" INTEGER,
  "population_urban" INTEGER,
  "population_urban_female" INTEGER,
  "population_urban_male" INTEGER,
  "governorate_id" INTEGER,
  "population_reference_date" TEXT,
  "population_year" INTEGER,
  "population_scope" TEXT,
  "source_pdf_page" INTEGER,
  "population_urban_pct" REAL,
  "population_female_pct" REAL
);
INSERT INTO "FactPopulation" VALUES(10338508,5013005,5325503,0,0,0,10338508,5013005,5325503,1,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,100.0,48.4886697384);
INSERT INTO "FactPopulation" VALUES(5593569,2735779,2857790,111890,54802,57088,5481679,2680977,2800702,2,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,97.9996671177,48.9093635924);
INSERT INTO "FactPopulation" VALUES(795912,387906,408006,0,0,0,795912,387906,408006,3,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,100.0,48.7372975907);
INSERT INTO "FactPopulation" VALUES(800691,391376,409315,0,0,0,800691,391376,409315,4,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,100.0,48.8797800899);
INSERT INTO "FactPopulation" VALUES(1632468,796244,836224,971027,473863,497164,661441,322381,339060,11,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,40.5178539487,48.7754736999);
INSERT INTO "FactPopulation" VALUES(7117955,3502289,3615666,4973041,2440184,2532857,2144914,1062105,1082809,12,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,30.133851647,49.2035844565);
INSERT INTO "FactPopulation" VALUES(8007934,3894502,4113432,5864432,2840804,3023628,2143502,1053698,1089804,13,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,26.767228601,48.6330431794);
INSERT INTO "FactPopulation" VALUES(6206308,3011476,3194832,3537144,1713428,1823716,2669164,1298048,1371116,14,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,43.0072758232,48.5228254866);
INSERT INTO "FactPopulation" VALUES(3761518,1836804,1924714,2851486,1386441,1465045,910032,450363,459669,15,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,24.1932113578,48.8314558112);
INSERT INTO "FactPopulation" VALUES(5492912,2690072,2802840,3814087,1860022,1954065,1678825,830050,848775,16,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,30.5634788979,48.9735135025);
INSERT INTO "FactPopulation" VALUES(4793640,2328875,2464765,3745227,1810422,1934805,1048413,518453,529960,17,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,21.8709164643,48.5826011131);
INSERT INTO "FactPopulation" VALUES(6970866,3382199,3588667,5525481,2673022,2852459,1445385,709177,736208,18,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,20.734654776,48.5190649196);
INSERT INTO "FactPopulation" VALUES(1472907,715800,757107,781021,376328,404693,691886,339472,352414,19,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,46.9741809904,48.5977729755);
INSERT INTO "FactPopulation" VALUES(9634563,4655904,4978659,3894644,1875711,2018933,5739919,2780193,2959726,21,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,59.5763295128,48.325014845);
INSERT INTO "FactPopulation" VALUES(3653029,1773006,1880023,2729002,1319240,1409762,924027,453766,470261,22,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,25.2948169861,48.5352292577);
INSERT INTO "FactPopulation" VALUES(4147360,1991967,2155393,3205257,1531144,1674113,942103,460823,481280,23,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,22.7157275954,48.0297586899);
INSERT INTO "FactPopulation" VALUES(6452807,3131535,3321272,5223086,2526555,2696531,1229721,604980,624741,24,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,19.0571483077,48.52981036);
INSERT INTO "FactPopulation" VALUES(5158015,2497652,2660363,3739063,1802228,1936835,1418952,695424,723528,25,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,27.5096524535,48.4227362658);
INSERT INTO "FactPopulation" VALUES(5834314,2821193,3013121,4585746,2210878,2374868,1248568,610315,638253,26,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,21.40042514,48.355179375);
INSERT INTO "FactPopulation" VALUES(3704483,1805199,1899284,3024807,1472522,1552285,679676,332677,346999,27,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,18.3473915253,48.7301196955);
INSERT INTO "FactPopulation" VALUES(1681130,828372,852758,906873,445218,461655,774257,383154,391103,28,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,46.055748217,49.2747140316);
INSERT INTO "FactPopulation" VALUES(1423279,690884,732395,815028,392178,422850,608251,298706,309545,29,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,42.7358936653,48.5417124822);
INSERT INTO "FactPopulation" VALUES(409968,197998,211970,12742,6179,6563,397226,191819,205407,31,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,96.8919525426,48.2959645631);
INSERT INTO "FactPopulation" VALUES(270835,132192,138643,133412,64677,68735,137423,67515,69908,32,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,50.7404877508,48.8090534827);
INSERT INTO "FactPopulation" VALUES(566280,272546,293734,191623,91354,100269,374657,181192,193465,33,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,66.1610863884,48.1291940383);
INSERT INTO "FactPopulation" VALUES(516264,253479,262785,201560,97828,103732,314704,155651,159053,34,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,60.9579594936,49.0987169355);
INSERT INTO "FactPopulation" VALUES(118659,58171,60488,51849,24449,27400,66810,33722,33088,35,'2024-07-01',2024,'Estimated population inside Egypt, all ages',1,56.3041994286,49.0236728777);
CREATE UNIQUE INDEX "uk_DimGovernorate" ON "DimGovernorate" ("governorate_id");
CREATE UNIQUE INDEX "uk_FactPopulation" ON "FactPopulation" ("governorate_id");
CREATE UNIQUE INDEX "uk_FactEducation" ON "FactEducation" ("governorate_id");
CREATE UNIQUE INDEX "uk_FactHealth" ON "FactHealth" ("governorate_id");
CREATE UNIQUE INDEX "uk_FactLaborAnnual" ON "FactLaborAnnual" ("governorate_id");
CREATE UNIQUE INDEX "uk_DimEducationStage" ON "DimEducationStage" ("stage_key");
CREATE UNIQUE INDEX "uk_FactEducationStage" ON "FactEducationStage" ("governorate_id","stage_key");
CREATE UNIQUE INDEX "uk_DimQuarter" ON "DimQuarter" ("period_key");
CREATE UNIQUE INDEX "uk_FactLaborQuarter" ON "FactLaborQuarter" ("governorate_id","period_key");
CREATE VIEW vw_governorate_context AS
SELECT g.governorate_id,g.governorate_name_ar,
 p.population_total,p.population_reference_date,
 e.academic_year,e.pupils_total,e.teachers_total,e.classes,e.education_units,
 h.health_year,h.gov_beds,h.private_reported_beds,h.covered_beds_reported_sum,
 h.directorate_physicians_total,h.private_detail_response_caveat,h.staff_scope,
 l.year AS labor_year,l.population_15plus,l.labor_force_15plus,l.unemployed_15plus,
 100.0*l.unemployed_15plus/NULLIF(l.labor_force_15plus,0) AS unemployment_rate_pct,
 100.0*l.labor_force_15plus/NULLIF(l.population_15plus,0) AS participation_rate_pct,
 10000.0*h.covered_beds_reported_sum/NULLIF(p.population_total,0) AS covered_beds_per10000,
 10000.0*h.directorate_physicians_total/NULLIF(p.population_total,0) AS directorate_physicians_per10000
FROM DimGovernorate g
LEFT JOIN FactPopulation p USING(governorate_id)
LEFT JOIN FactEducation e USING(governorate_id)
LEFT JOIN FactHealth h USING(governorate_id)
LEFT JOIN FactLaborAnnual l USING(governorate_id);
CREATE VIEW vw_national_kpis AS
SELECT SUM(population_total) AS population,
 SUM(pupils_total) AS pupils,
 1.0*SUM(pupils_total)/NULLIF(SUM(teachers_total),0) AS pupils_per_teacher,
 10000.0*SUM(covered_beds_reported_sum)/NULLIF(SUM(population_total),0) AS covered_beds_per10000,
 10000.0*SUM(directorate_physicians_total)/NULLIF(SUM(population_total),0) AS directorate_physicians_per10000,
 100.0*SUM(unemployed_15plus)/NULLIF(SUM(labor_force_15plus),0) AS unemployment_rate_pct,
 100.0*SUM(labor_force_15plus)/NULLIF(SUM(population_15plus),0) AS participation_rate_pct
FROM vw_governorate_context;
COMMIT;
