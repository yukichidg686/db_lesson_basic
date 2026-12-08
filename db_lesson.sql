
Q1
departmentsテーブル追加
CREATE TABLE departments(
  department_id INT unsigned auto_increment PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);


departmentsテーブル追加の確認
DESC departments;

Q2
peopleテーブルにdepartment_idカラムを追加
ALTER TABLE people ADD department_id INT unsigned;

Q3
departmentsテーブル追加
INSERT INTO departments (name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

peopleテーブルに10人分のレコード追加
INSERT INTO people (name, email, department_id, age, gender)
VALUES
('早坂てつお', 'hayasaka@gizumo.co.jp', 2, 61, 1),
('佐藤なおと', 'satou@gizumo.jp', 2, 31, 1),
('太田さき', 'oota@gizumo.jp', 3, 22, 2),
('武田てつや', 'takeda@gizumo.jp', 4, 58, 1),
('大森だいき', 'oomori@gizumo.jp', 5, 36,1),
('佐々木希', 'sasaki@gizumo.jp', 1, 33, 2),
('菅田まさき', 'suda@gizumo.jp', 1, 38, 1),
('猗窩座', 'akaza@gizumo.jp', 1, 21, 1),
('坂下みずき', 'sakasita@gizumo.jp', 2, 31, 2),
('西島たかひろ', 'nisijima@gizumo.jp', 2, 40, 1);


reportsテーブルに日報を追加
INSERT INTO reports (person_id, content)
VALUES
(17, 'コーヒー派か紅茶派か'),
(18, '目玉焼きにはソースか醤油か'),
(19, 'コーラは角砂糖19個分らしい'),
(20, 'カタツムリの歯は25,000本ある'),
(21, 'マリオのフルネームはマリオ・マリオ'),
(22, 'アイスクリームに賞味期限はない'),
(23, '切手を舐めると約２キロカロリー消費できる'),
(24, 'エッフェル塔の高さは夏と冬とで変わる'),
(25, '柚子胡椒に胡椒が入ってない件'),
(26, 'プーマとアディダスの創業者は兄弟');

Q4
peopleテーブルのdepartment_idがNULLの人にIDを割り振る
UPDATE people SET department_id = '4' WHERE person_id = 2;
UPDATE people SET department_id = '5' WHERE person_id = 3;
UPDATE people SET department_id = '5' WHERE person_id = 4;
UPDATE people SET department_id = '3' WHERE person_id = 6;

Q5
peopleテーブルの年齢の降順で男性の名前と年齢を取得
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

Q6
peopleテーブルから、名前とメールと年齢のカラムの表示に絞る。
レコードがdepartment_idが1で且つ、created_atが降順にして表示する。

Q7
SELECT name FROM people WHERE (gender = 2 AND age BETWEEN 20 AND 29 ) OR (gender = 1 AND age BETWEEN 40 AND 49);

Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

Q9
SELECT AVG(age) AS average_age FROM people WHERE gender = 2 AND department_id = 2 GROUP BY age;

Q10
SELECT p.name AS person_name, d.name AS department_name, r.content 
FROM people p INNER JOIN reports r ON p.person_id = r.person_id INNER JOIN departments d ON p.department_id = d.department_id;

Q11
SELECT p.name FROM people p LEFT OUTER JOIN reports r USING (person_id) WHERE content IS NULL;



