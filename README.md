Adding an enum case inside of a macro will result in the compiler allowing incomplete switch statements which leads to a runtime error:
<img width="1728" height="1117" alt="Screenshot 2026-01-14 at 4 48 07 PM" src="https://github.com/user-attachments/assets/e7008854-4429-404c-b6ae-994eda235481" />

However, if you reference the added switch case in the same file as the switch statement, the compiler correctly enforces an exhaustive switch statement:
<img width="1728" height="1117" alt="Screenshot 2026-01-14 at 4 49 35 PM" src="https://github.com/user-attachments/assets/d0aef1de-647c-46dd-891c-e725fe0d7db3" />
