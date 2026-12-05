# מתווכי המקרקעין המורשים בישראל: נתונים פתוחים

Open data on Israel's licensed real-estate brokers, refreshed daily from the
official Ministry of Justice registry.

## מה יש כאן

שלושה קבצי CSV שנגזרים מהמאגרים הציבוריים של משרד המשפטים בפורטל הנתונים הממשלתי,
ומתעדכנים אוטומטית:

| קובץ | מה הוא מכיל | תקופה |
|------|-------------|-------|
| [`data/cities.csv`](data/cities.csv) | מתווכים מורשים לפי עיר, 85 ערים | צילום יומי |
| [`data/monthly.csv`](data/monthly.csv) | גודל המאגר בסוף כל חודש והשינוי החודשי | מ-29.08.2026 |
| [`data/exams.csv`](data/exams.csv) | הבחינה בדיני מתווכים במקרקעין לפי שנה: היבחנויות, כמה מהן נושאות ציון, כמה עברו ואחוז העובר | מ-1997 |

הספירה החיה, הטבלאות המלאות וההסבר המתודולוגי נמצאים ב-
**https://realestateoffice.co.il/statistics**

## מקור הנתונים

- [מאגר המתווכים במקרקעין, משרד המשפטים](https://data.gov.il/dataset/metavhim), דרך data.gov.il
- אותו מאגר מכיל גם את קובץ ציוני הבחינות, resource `61de50d3-ab3a-42cd-9846-ddf4b4661c39`
- המאגר הרשמי הוא המקור המחייב. הקבצים כאן הם עיבוד שלו, לא תחליף לו

## מגבלות שחייבות להתלוות לכל שימוש

אלה אינן הערות שוליים. מי שמצטט את המספרים בלי המגבלות האלה מצטט אותם לא נכון:

1. **הרישום במאגר הוא לפי עיר המגורים של המתווך ולא לפי כתובת המשרד.** מתווך שרשום
   בעיר אחת עשוי לעבוד בעיר אחרת לגמרי. הספירה לפי עיר היא ספירת רישום, לא ספירת
   פעילות.
2. **היבחנות אינה נבחן.** בקובץ הבחינות אין מזהה אדם, ולכן מי שנכשל וחזר להיבחן נספר
   פעמיים. אסור לקרוא את המספר כמספר אנשים.
3. **17,722 מתוך 151,516 ההיבחנויות אינן נושאות ציון,** והחוסר אינו מפוזר שווה בין
   השנים. אחוז העובר כאן מחושב מתוך ההיבחנויות שיש בהן ציון בלבד, והעמודה `graded`
   מראה את המכנה. דוגמה למה שקורה אחרת: ב-1997 חסרות 2,225 מתוך 3,580 ההיבחנויות,
   וספירת ציון חסר ככישלון מורידה את אחוז העובר של אותה שנה מ-98.8% ל-37%.
4. **הסדרה החודשית מתחילה ב-29.08.2026,** היום שבו התחילה המדידה. אין דרך לשחזר את
   גודל המאגר לפני התאריך הזה: data.gov.il דורס את המשאב בכל עדכון ואינו שומר גרסאות.
   חודש שלא נמדד עד סופו מסומן בעמודה `complete`.
5. **הציון העובר בבחינה הוא 60.** אומת במקור בטופס הבחינה הרשמי מ-16.07.2026, שבו גם
   נכתב כי יש 25 שאלות במשקל 4 נקודות כל אחת.

## רישיון וייחוס

הקבצים מפורסמים ברישיון [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
בשימוש, מסחרי או אחר, יש לציין:

> מדריך המתווכים, realestateoffice.co.il, מעל נתוני משרד המשפטים

## In English

This repository publishes three CSV extracts of Israel's official real-estate
broker registry (Ministry of Justice, via the national open-data portal
data.gov.il): licensed brokers per city, registry size per month since
2026-08-29, and the broker law exam by year since 1997.

Read the caveats above before quoting any figure. In short: the registry records
a broker's city of residence, not an office address; an exam record is a sitting
and not a person, so repeat takers are counted more than once; 17,722 of the
151,516 sittings carry no grade, and the pass rate here is computed over graded
sittings only; and the monthly series cannot be extended backwards, because the
upstream resource is overwritten in place with no version history.

Licensed CC BY 4.0. Attribution: מדריך המתווכים, realestateoffice.co.il, over
Israeli Ministry of Justice data.

## עדכון

הקבצים נמשכים אוטומטית פעם ביום מ-https://realestateoffice.co.il/statistics , דרך
ה-workflow שב-[`.github/workflows/refresh.yml`](.github/workflows/refresh.yml). יום
שבו לא השתנה דבר במקור אינו יוצר קומיט, כך שההיסטוריה כאן היא היסטוריה של שינויים
אמיתיים במאגר ולא רשימת תאריכים. תאריך הצילום של כל קובץ כתוב גם בשורות ההערה
שבראשו.

את הנתון החי אפשר למשוך ישירות מהאתר בכל רגע:

```
curl https://realestateoffice.co.il/statistics/cities.csv
curl https://realestateoffice.co.il/statistics/monthly.csv
curl https://realestateoffice.co.il/statistics/exams.csv
```
