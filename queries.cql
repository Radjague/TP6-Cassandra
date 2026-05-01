-- 1. عرض كل المطاعم
SELECT * FROM Restaurant;

-- 2. أسماء المطاعم فقط
SELECT name FROM Restaurant;

-- 3. اسم وحي مطعم محدد
SELECT name, borough FROM Restaurant WHERE id = 41569764;

-- 4. تواريخ ودرجات التفتيشات لذلك المطعم
SELECT inspectiondate, grade FROM Inspection WHERE idRestaurant = 41569764;

-- 5. أسماء المطاعم ذات المطبخ الفرنسي
SELECT name FROM Restaurant WHERE cuisinetype = 'French' ALLOW FILTERING;

-- 6. أسماء المطاعم الموجودة في BROOKLYN
SELECT name FROM Restaurant WHERE borough = 'BROOKLYN' ALLOW FILTERING;

-- 7. درجات ونتائج التفتيش لمطعم محدد مع شرط score ≥ 10
SELECT grade, score FROM Inspection WHERE idRestaurant = 41569764 AND score >= 10 ALLOW FILTERING;

-- 8. الدرجات للتفتيشات التي score > 30
SELECT grade FROM Inspection WHERE score > 30 ALLOW FILTERING;

-- 9. عدد النتائج المسترجعة من الاستعلام السابق
SELECT count(*) FROM Inspection WHERE score > 30 ALLOW FILTERING;
