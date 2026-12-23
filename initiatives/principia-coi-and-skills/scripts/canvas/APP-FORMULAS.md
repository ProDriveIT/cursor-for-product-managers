# Principia Skills & Conflicts — canvas formulas

Use these in Power Apps Studio after connecting the SharePoint lists on `https://principiaadv.sharepoint.com/sites/SkillsAndConflicts`.

Connect: `Skills Questions`, `Skills Answers`, `Conflicts of Interest`, `App Reviewers`. Do not connect `Reminder Log` or `Staff Directory`.

## App.OnStart

```powerfx
Set(varUserEmail, Lower(User().Email));
Set(varUserName, User().FullName);
Set(
    varVisibility,
    "Please note, other than yourself the only other people who will have visibility to your responses are the Operations Director, Tom Needham-Bennett, and the CEO, Clive Garfield."
);
ClearCollect(
    colQuestions,
    Sort(Filter('Skills Questions', Active = true), SortOrder, SortOrder.Ascending)
);
ClearCollect(colSections, Distinct(colQuestions, Section));
ClearCollect(colMySkills, Filter('Skills Answers', UserKey = varUserEmail));
ClearCollect(colMyConflicts, Filter('Conflicts of Interest', UserKey = varUserEmail));
Set(varIsReviewer, CountRows(Filter('App Reviewers', UserKey = varUserEmail)) > 0);
Set(varSkillsSection, First(colSections).Value);
Set(varConflictMode, "list");
Set(varEditingConflictId, Blank())
```

`Filter(..., UserKey = varUserEmail)` is the only answers/conflicts query. Do not wrap it in `Search`, `in`, or `CountRows` against the unfiltered list.

## Skills save (one row per question)

```powerfx
ForAll(
    colQuestions,
    With(
        {
            rec: LookUp(colMySkills, QuestionKey = ThisRecord.QuestionKey),
            draftAnswer: LookUp(colDraft, QuestionKey = ThisRecord.QuestionKey).Answer,
            draftDetails: LookUp(colDraft, QuestionKey = ThisRecord.QuestionKey).Details
        },
        If(
            !IsBlank(draftAnswer) || !IsBlank(rec),
            With(
                {
                    existing: LookUp(
                        'Skills Answers',
                        AnswerKey = varUserEmail & "|" & ThisRecord.QuestionKey
                    )
                },
                If(
                    IsBlank(existing),
                    Patch(
                        'Skills Answers',
                        Defaults('Skills Answers'),
                        {
                            AnswerKey: varUserEmail & "|" & ThisRecord.QuestionKey,
                            UserKey: varUserEmail,
                            StaffName: varUserName,
                            QuestionKey: ThisRecord.QuestionKey,
                            Section: ThisRecord.Section,
                            Question: ThisRecord.QuestionText,
                            Answer: draftAnswer,
                            Details: If(draftAnswer = "Yes", draftDetails, Blank()),
                            LastUpdated: Now()
                        }
                    ),
                    Patch(
                        'Skills Answers',
                        existing,
                        {
                            StaffName: varUserName,
                            Section: ThisRecord.Section,
                            Question: ThisRecord.QuestionText,
                            Answer: draftAnswer,
                            Details: If(draftAnswer = "Yes", draftDetails, Blank()),
                            LastUpdated: Now()
                        }
                    )
                )
            )
        )
    )
);
ClearCollect(colMySkills, Filter('Skills Answers', UserKey = varUserEmail))
```

SharePoint cannot enforce unique `AnswerKey` while item-level security is on. Always LookUp/Patch by `AnswerKey`.

## Conflicts helpers

Nothing to declare is allowed only when `CountRows(Filter(colMyConflicts, Status.Value = "Current")) = 0`.

On first Current save, Patch any `Nothing to declare` row to `Status: {Value: "Ended"}`.

Staff never get a Delete button. Mark as Ended sets `Status` to Ended and optional `DateEnded`.
