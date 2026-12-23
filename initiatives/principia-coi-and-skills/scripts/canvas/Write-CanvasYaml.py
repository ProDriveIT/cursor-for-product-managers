"""Write Principia Skills & Conflicts canvas YAML into src-build/Src."""
from pathlib import Path

ROOT = Path(__file__).resolve().parent / "src-build" / "Src"
HEADER = """# ************************************************************************************************
# Warning: YAML source code for Canvas Apps should only be used to review changes made within Power Apps Studio and for minor edits (Preview).
# Use the maker portal to create and edit your Power Apps.
#
# The schema file for Canvas Apps is available at https://go.microsoft.com/fwlink/?linkid=2304907
#
# For more information, visit https://go.microsoft.com/fwlink/?linkid=2292623
# ************************************************************************************************
"""

# Brand tokens from https://principia-advisory.com/ (theme CSS :root).
TEAL = "RGBA(0, 62, 81, 1)"  # --pa-teal #003E51
RED = "RGBA(233, 28, 41, 1)"  # --pa-red #e91c29
BLACK = "RGBA(0, 5, 15, 1)"  # --pa-black #00050F
GREY = "RGBA(217, 217, 214, 1)"  # --pa-grey #D9D9D6
DOVE = "RGBA(166, 184, 193, 1)"  # --pa-dove #A6B8C1
PA_BLUE = "RGBA(50, 90, 150, 1)"  # --pa-blue #325A96
MID = "RGBA(43, 49, 61, 1)"  # --pa-midgrey #2B313D
WHITE = "RGBA(255, 255, 255, 1)"
PAPER = "RGBA(244, 247, 248, 1)"
NOTICE = "RGBA(232, 239, 242, 1)"
INK = MID
MUTED = "RGBA(90, 104, 114, 1)"
NAVY = TEAL
BLUE = RED
BLUE_SOFT = NOTICE
LINE = DOVE
GREEN = TEAL
FONT_UI = "Font.'Lato'"
FONT_HEAD = "Font.'Georgia'"

ONSTART = """Set(varUserEmail, Lower(User().Email));
Set(varUserName, User().FullName);
Set(varVisibility, "Please note, other than yourself the only other people who will have visibility to your responses are the Operations Director, Tom Needham-Bennett, and the CEO, Clive Garfield.");
ClearCollect(colAllQuestions, Sort('Skills Questions', SortOrder, SortOrder.Ascending));
ClearCollect(colQuestions, Filter(colAllQuestions, Active));
Clear(colSections);
ForAll(colQuestions, If(IsBlank(LookUp(colSections, Value = Section)), Collect(colSections, {Value: Section, Seq: CountRows(colSections) + 1})));
ClearCollect(colMySkills, Filter('Skills Answers', UserKey = varUserEmail));
ClearCollect(colMyConflicts, Filter('Conflicts of Interest', UserKey = varUserEmail));
ClearCollect(colReviewers, 'App Reviewers');
Set(varIsReviewer, !IsBlank(LookUp(colReviewers, UserKey = varUserEmail)));
Set(varSkillsSection, First(colSections).Value);
Set(varConflictMode, If(CountRows(Filter(colMyConflicts, Status.Value = "Current")) = 0, "gate", "list"));
Set(varEditingConflictId, 0);
Set(varShowEnded, false);
Set(varReviewShowAll, false);
Set(varReviewUserKey, "");
Set(varSaveMessage, "");
Clear(colDraft);
ForAll(
    colQuestions As q,
    Collect(
        colDraft,
        {
            QuestionKey: q.QuestionKey,
            Answer: Coalesce(LookUp(colMySkills, QuestionKey = q.QuestionKey).Answer, ""),
            Details: Coalesce(LookUp(colMySkills, QuestionKey = q.QuestionKey).Details, "")
        }
    )
)"""

RELOAD_SKILLS = """ClearCollect(colMySkills, Filter('Skills Answers', UserKey = varUserEmail));
Clear(colDraft);
ForAll(
    colQuestions As q,
    Collect(
        colDraft,
        {
            QuestionKey: q.QuestionKey,
            Answer: Coalesce(LookUp(colMySkills, QuestionKey = q.QuestionKey).Answer, ""),
            Details: Coalesce(LookUp(colMySkills, QuestionKey = q.QuestionKey).Details, "")
        }
    )
);
Set(varSkillsSection, Coalesce(varSkillsSection, First(colSections).Value));
Set(varSaveMessage, "")"""

RELOAD_CONFLICTS = """ClearCollect(colMyConflicts, Filter('Conflicts of Interest', UserKey = varUserEmail));
Set(varEditingConflictId, 0);
Set(varConflictMode, If(CountRows(Filter(colMyConflicts, Status.Value = "Current")) = 0, "gate", "list"));
Set(varSaveMessage, "")"""

SAVE_SKILLS = """ForAll(
    colQuestions As q,
    With(
        {
            rec: LookUp(colMySkills, QuestionKey = q.QuestionKey),
            draftAnswer: LookUp(colDraft, QuestionKey = q.QuestionKey).Answer,
            draftDetails: LookUp(colDraft, QuestionKey = q.QuestionKey).Details,
            existing: LookUp(colMySkills, AnswerKey = varUserEmail & "|" & q.QuestionKey)
        },
        If(
            !IsBlank(draftAnswer) || !IsBlank(rec),
            If(
                IsBlank(existing),
                Patch(
                    'Skills Answers',
                    Defaults('Skills Answers'),
                    {
                        AnswerKey: varUserEmail & "|" & q.QuestionKey,
                        UserKey: varUserEmail,
                        StaffName: varUserName,
                        QuestionKey: q.QuestionKey,
                        Section: q.Section,
                        Question: q.QuestionText,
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
                        Section: q.Section,
                        Question: q.QuestionText,
                        Answer: draftAnswer,
                        Details: If(draftAnswer = "Yes", draftDetails, Blank()),
                        LastUpdated: Now()
                    }
                )
            )
        )
    )
);
If(
    !IsEmpty(Errors('Skills Answers')),
    Notify("Skills could not be saved. Check your answers and try again.", NotificationType.Error),
    ClearCollect(colMySkills, Filter('Skills Answers', UserKey = varUserEmail));
    Set(varSaveMessage, "Saved. Your previous answers were updated.");
    Notify("Skills saved.", NotificationType.Success)
)"""

NOTHING_TO_DECLARE = """With(
    {
        existing: LookUp(colMyConflicts, Status.Value = "Nothing to declare")
    },
    If(
        CountRows(Filter(colMyConflicts, Status.Value = "Current")) > 0,
        Notify("Nothing to declare is only available when you have no current organisation.", NotificationType.Warning),
        If(
            IsBlank(existing),
            Patch(
                'Conflicts of Interest',
                Defaults('Conflicts of Interest'),
                {
                    Organisation: "Nothing to declare",
                    UserKey: varUserEmail,
                    StaffName: varUserName,
                    'Principia email': varUserEmail,
                    Status: {Value: "Nothing to declare"},
                    LastUpdated: Now()
                }
            ),
            Patch(
                'Conflicts of Interest',
                existing,
                {
                    Organisation: "Nothing to declare",
                    StaffName: varUserName,
                    'Principia email': varUserEmail,
                    Status: {Value: "Nothing to declare"},
                    LastUpdated: Now()
                }
            )
        );
        ClearCollect(colMyConflicts, Filter('Conflicts of Interest', UserKey = varUserEmail));
        Set(varConflictMode, "gate");
        Set(varSaveMessage, "Saved. Nothing to declare was recorded.");
        Notify("Nothing to declare saved.", NotificationType.Success)
    )
)"""

SAVE_CONFLICT = """If(
    IsBlank(Trim(txtOrganisation.Text)),
    Notify("Enter the organisation name.", NotificationType.Error),
    With(
        {
            rec: If(varEditingConflictId = 0, Blank(), LookUp(colMyConflicts, ID = varEditingConflictId))
        },
        If(
            IsBlank(rec),
            Patch(
                'Conflicts of Interest',
                Defaults('Conflicts of Interest'),
                {
                    Organisation: Trim(txtOrganisation.Text),
                    UserKey: varUserEmail,
                    StaffName: varUserName,
                    'Principia email': varUserEmail,
                    Status: {Value: "Current"},
                    'Type of organisation': txtOrgType.Text,
                    Role: txtRole.Text,
                    'Date work began': dtpBegan.SelectedDate,
                    'Expected duration': txtDuration.Text,
                    PeopleInCommon: {Value: Coalesce(cmbPeople.Selected.Value, "Don't know")},
                    PeopleInCommonDetails: If(cmbPeople.Selected.Value = "Yes", txtPeopleDetails.Text, Blank()),
                    SubjectOverlap: {Value: Coalesce(cmbSubject.Selected.Value, "Don't know")},
                    SubjectOverlapDetails: If(cmbSubject.Selected.Value = "Yes", txtSubjectDetails.Text, Blank()),
                    ClientsInCommon: {Value: Coalesce(cmbClients.Selected.Value, "Don't know")},
                    ClientsInCommonDetails: If(cmbClients.Selected.Value = "Yes", txtClientsDetails.Text, Blank()),
                    OtherConflict: {Value: Coalesce(cmbOther.Selected.Value, "Don't know")},
                    OtherConflictDetails: If(cmbOther.Selected.Value = "Yes", txtOtherDetails.Text, Blank()),
                    LastUpdated: Now()
                }
            ),
            Patch(
                'Conflicts of Interest',
                rec,
                {
                    Organisation: Trim(txtOrganisation.Text),
                    StaffName: varUserName,
                    'Principia email': varUserEmail,
                    Status: {Value: Coalesce(rec.Status.Value, "Current")},
                    'Type of organisation': txtOrgType.Text,
                    Role: txtRole.Text,
                    'Date work began': dtpBegan.SelectedDate,
                    'Expected duration': txtDuration.Text,
                    PeopleInCommon: {Value: Coalesce(cmbPeople.Selected.Value, "Don't know")},
                    PeopleInCommonDetails: If(cmbPeople.Selected.Value = "Yes", txtPeopleDetails.Text, Blank()),
                    SubjectOverlap: {Value: Coalesce(cmbSubject.Selected.Value, "Don't know")},
                    SubjectOverlapDetails: If(cmbSubject.Selected.Value = "Yes", txtSubjectDetails.Text, Blank()),
                    ClientsInCommon: {Value: Coalesce(cmbClients.Selected.Value, "Don't know")},
                    ClientsInCommonDetails: If(cmbClients.Selected.Value = "Yes", txtClientsDetails.Text, Blank()),
                    OtherConflict: {Value: Coalesce(cmbOther.Selected.Value, "Don't know")},
                    OtherConflictDetails: If(cmbOther.Selected.Value = "Yes", txtOtherDetails.Text, Blank()),
                    LastUpdated: Now()
                }
            )
        );
        ForAll(
            Filter(colMyConflicts, Status.Value = "Nothing to declare"),
            Patch('Conflicts of Interest', ThisRecord, {Status: {Value: "Ended"}, 'Date ended': Today(), LastUpdated: Now()})
        );
        If(
            !IsEmpty(Errors('Conflicts of Interest')),
            Notify("The organisation could not be saved.", NotificationType.Error),
            ClearCollect(colMyConflicts, Filter('Conflicts of Interest', UserKey = varUserEmail));
            Set(varEditingConflictId, 0);
            Set(varConflictMode, "list");
            Set(varSaveMessage, "Saved. The organisation record was updated.");
            Notify("Organisation saved.", NotificationType.Success)
        )
    )
)"""

END_CONFLICT = """If(
    varEditingConflictId = 0,
    Notify("Open a current organisation before marking it ended.", NotificationType.Warning),
    Patch(
        'Conflicts of Interest',
        LookUp(colMyConflicts, ID = varEditingConflictId),
        {
            Status: {Value: "Ended"},
            'Date ended': Coalesce(dtpEnded.SelectedDate, Today()),
            LastUpdated: Now()
        }
    );
    ClearCollect(colMyConflicts, Filter('Conflicts of Interest', UserKey = varUserEmail));
    Set(varEditingConflictId, 0);
    Set(varConflictMode, If(CountRows(Filter(colMyConflicts, Status.Value = "Current")) = 0, "gate", "list"));
    Notify("Organisation marked as ended.", NotificationType.Success)
)"""

LOAD_REVIEW = """If(
    !varIsReviewer,
    Navigate(Screen1, ScreenTransition.None),
    If(
        IsBlank(Trim(txtReviewUserKey.Text)),
        Clear(colReviewSkills);
        Clear(colReviewConflicts),
        Set(varReviewUserKey, Lower(Trim(txtReviewUserKey.Text)));
        ClearCollect(colReviewSkills, Filter('Skills Answers', UserKey = varReviewUserKey));
        ClearCollect(colReviewConflicts, Filter('Conflicts of Interest', UserKey = varReviewUserKey))
    )
)"""


def fx(formula: str) -> str:
    text = formula.strip("\n")
    if "\n" in text:
        body = "\n".join("      " + line if line else "" for line in text.splitlines())
        # caller adds indent; keep raw here
        return text
    return text


def prop_block(props: dict, indent: int) -> str:
    pad = " " * indent
    lines = []
    for key, value in props.items():
        raw = value if str(value).startswith("=") or value is None else f"={value}"
        if raw is None:
            continue
        if "\n" in str(value):
            formula = value[1:] if str(value).startswith("=") else value
            lines.append(f"{pad}{key}: |-")
            for line in str(formula).splitlines():
                lines.append(f"{pad}  {line if line.startswith('=') or line == formula.splitlines()[0] else line}")
            # first line of |- block must include =
            rebuilt = [f"{pad}{key}: |-"]
            formula_lines = str(formula).splitlines()
            first = formula_lines[0]
            if not first.startswith("="):
                first = "=" + first
            rebuilt.append(f"{pad}  {first}")
            for line in formula_lines[1:]:
                rebuilt.append(f"{pad}  {line}")
            lines = lines[: - (1 + len(str(formula).splitlines()))] + rebuilt
        else:
            lines.append(f"{pad}{key}: {raw}")
    return "\n".join(lines)


class Node:
    def __init__(self, name, control, props=None, children=None, variant=None):
        self.name = name
        self.control = control
        self.props = props or {}
        self.children = children or []
        self.variant = variant

    def render(self, indent: int) -> str:
        pad = " " * indent
        lines = [f"{pad}- {self.name}:", f"{pad}    Control: {self.control}"]
        if self.variant:
            lines.append(f"{pad}    Variant: {self.variant}")
        if self.props:
            lines.append(f"{pad}    Properties:")
            for key, value in self.props.items():
                formula = value if str(value).startswith("=") else f"={value}"
                if "\n" in formula or ": " in formula:
                    parts = formula.splitlines()
                    if not parts[0].startswith("="):
                        parts[0] = "=" + parts[0]
                    lines.append(f"{pad}      {key}: |-")
                    for part in parts:
                        lines.append(f"{pad}        {part}")
                else:
                    lines.append(f"{pad}      {key}: {formula}")
        if self.children:
            lines.append(f"{pad}    Children:")
            for child in self.children:
                lines.append(child.render(indent + 6))
        return "\n".join(lines)


def label(name, text, x, y, w, h, size=12, weight="FontWeight.Normal", color=INK, fill="RGBA(0, 0, 0, 0)", visible="true", wrap=True, font=None):
    return Node(
        name,
        "Label@2.5.1",
        {
            "Text": text if str(text).startswith("=") or str(text).startswith('"') is False else text,
            "X": x,
            "Y": y,
            "Width": w,
            "Height": h,
            "Size": size,
            "Font": font or FONT_UI,
            "FontWeight": weight,
            "Color": color,
            "Fill": fill,
            "Visible": visible,
            "Wrap": "true" if wrap else "false",
            "PaddingLeft": 4,
            "PaddingRight": 4,
        },
    )


def button(name, text, x, y, w, h, onselect, fill=RED, color=WHITE, visible="true", display="DisplayMode.Edit", size=12):
    hover = BLACK if fill == RED else fill
    border = TEAL if color == INK else fill
    return Node(
        name,
        "Classic/Button@2.2.0",
        {
            "Text": text,
            "X": x,
            "Y": y,
            "Width": w,
            "Height": h,
            "OnSelect": onselect,
            "Fill": fill,
            "Color": color,
            "HoverFill": hover,
            "PressedFill": hover,
            "BorderColor": border,
            "Font": FONT_UI,
            "Size": size,
            "Visible": visible,
            "DisplayMode": display,
            "RadiusTopLeft": 0,
            "RadiusTopRight": 0,
            "RadiusBottomLeft": 0,
            "RadiusBottomRight": 0,
        },
    )


def text_input(name, default, x, y, w, h, hint="", mode="TextMode.SingleLine", visible="true", onchange=None):
    props = {
        "Default": default,
        "X": x,
        "Y": y,
        "Width": w,
        "Height": h,
        "HintText": hint,
        "Mode": mode,
        "Font": FONT_UI,
        "Size": 12,
        "Visible": visible,
        "BorderColor": LINE,
        "RadiusTopLeft": 0,
        "RadiusTopRight": 0,
        "RadiusBottomLeft": 0,
        "RadiusBottomRight": 0,
    }
    if onchange:
        props["OnChange"] = onchange
    return Node(name, "Classic/TextInput@2.3.2", props)


def combo(name, items, default, x, y, w, h, visible="true", onchange=None, multiple=False, searchable=True):
    # Classic/ComboBox YAML import injects SearchItems: Search(ComboBoxSample, ...),
    # which Studio cannot compile. ModernCombobox does not have that hidden rule.
    # Classic DropDown with a blank Default shows the first item and can write it
    # into the draft. ModernCombobox can stay empty until the person chooses.
    props = {
        "Items": items,
        "ItemDisplayText": "ThisItem.Value",
        "X": x,
        "Y": y,
        "Width": w,
        "Height": h,
        "Visible": visible,
        "Font": FONT_UI,
        "Size": 12,
        "SelectMultiple": "true" if multiple else "false",
        "IsSearchable": "true" if searchable else "false",
        "Appearance": "Appearance.Outline",
        "DefaultSelectedItems": default if default else "Filter(Table({Value: \"\"}), false)",
    }
    if onchange:
        props["OnChange"] = onchange
    return Node(name, "ModernCombobox@1.0.0", props)


def dropdown(name, items, default, x, y, w, h, visible="true", onchange=None):
    props = {
        "Items": items,
        "X": x,
        "Y": y,
        "Width": w,
        "Height": h,
        "Visible": visible,
        "Font": FONT_UI,
        "Size": 12,
        "BorderColor": LINE,
    }
    if default:
        props["Default"] = default
    if onchange:
        props["OnChange"] = onchange
    return Node(name, "Classic/DropDown@2.3.1", props)


def chip(name, caption, x, y, w, h, onselect, selected, visible="true"):
    # Gallery dropdowns reset to the first item and can write No over saved answers.
    # Chips only patch on click, so unanswered stays blank and saved answers stay visible.
    return Node(
        name,
        "Classic/Button@2.2.0",
        {
            "Text": caption,
            "X": x,
            "Y": y,
            "Width": w,
            "Height": h,
            "OnSelect": onselect,
            "Fill": f"If({selected}, {TEAL}, {WHITE})",
            "Color": f"If({selected}, {WHITE}, {INK})",
            "HoverFill": f"If({selected}, {TEAL}, {NOTICE})",
            "PressedFill": f"If({selected}, {TEAL}, {NOTICE})",
            "BorderColor": LINE,
            "Font": FONT_UI,
            "Size": 11,
            "Visible": visible,
            "DisplayMode": "DisplayMode.Edit",
            "RadiusTopLeft": 0,
            "RadiusTopRight": 0,
            "RadiusBottomLeft": 0,
            "RadiusBottomRight": 0,
        },
    )


def datepicker(name, default, x, y, w, h, visible="true"):
    return Node(
        name,
        "Classic/DatePicker@2.6.0",
        {
            "DefaultDate": default,
            "X": x,
            "Y": y,
            "Width": w,
            "Height": h,
            "Visible": visible,
            "Font": FONT_UI,
            "Size": 12,
            "BorderColor": LINE,
        },
    )


def rect(name, x, y, w, h, fill, visible="true"):
    return Node(
        name,
        "Rectangle",
        {
            "X": x,
            "Y": y,
            "Width": w,
            "Height": h,
            "Fill": fill,
            "Visible": visible,
            "BorderThickness": 0,
        },
    )


def screen(name, fill, children, onvisible=None):
    lines = [
        "Screens:",
        f"  {name}:",
        "    Properties:",
        f"      Fill: ={fill}",
        f"      LoadingSpinnerColor: ={TEAL}",
    ]
    if onvisible:
        formula = onvisible if onvisible.startswith("=") else f"={onvisible}"
        if "\n" in formula or ": " in formula:
            parts = formula.splitlines()
            if not parts[0].startswith("="):
                parts[0] = "=" + parts[0]
            lines.append("      OnVisible: |-")
            for part in parts:
                lines.append(f"        {part}")
        else:
            lines.append(f"      OnVisible: {formula}")
    lines.append("    Children:")
    for child in children:
        lines.append(child.render(6))
    return HEADER + "\n".join(lines) + "\n"


def write(path: Path, content: str) -> None:
    path.write_text(content, encoding="utf-8")
    print(f"Wrote {path}")


def app_yaml() -> str:
    parts = ONSTART.splitlines()
    first = "=" + parts[0]
    rest = "\n".join("      " + p for p in parts[1:])
    return (
        HEADER
        + "App:\n"
        + "  Properties:\n"
        + "    OnStart: |-\n"
        + f"      {first}\n"
        + rest
        + "\n"
        + "    Theme: =PowerAppsTheme\n"
    )


def home_screen() -> str:
    children = [
        rect("recHomeHeader", 0, 0, "Parent.Width", 48, TEAL),
        label("lblHomeBrand", '"PRINCIPIA"', 20, 8, 160, 32, 14, "FontWeight.Semibold", WHITE, wrap=False),
        label("lblHomeTitle", '"Skills & Conflicts"', 188, 10, 520, 28, 16, "FontWeight.Normal", WHITE, font=FONT_HEAD),
        label("lblHomeUser", "varUserName", 900, 10, 430, 28, 12, "FontWeight.Normal", WHITE),
        label("lblHomeIntro", '"Update your own records. You only see your entries unless you are one of the named reviewers."', 24, 60, 1280, 22, 12, "FontWeight.Normal", MUTED),
        label("lblHomeNotice", "varVisibility", 24, 86, 1318, 44, 11, "FontWeight.Normal", INK, NOTICE),
        label(
            "lblHomeSkillsUpdated",
            '"Skills last saved: " & If(CountRows(colMySkills) = 0, "Not yet saved", Text(Max(colMySkills, LastUpdated), "dd mmm yyyy hh:mm"))',
            24,
            140,
            640,
            22,
            12,
            "FontWeight.Normal",
            MUTED,
        ),
        label(
            "lblHomeConflictsUpdated",
            '"Conflicts last saved: " & If(CountRows(colMyConflicts) = 0, "Not yet saved", Text(Max(colMyConflicts, LastUpdated), "dd mmm yyyy hh:mm"))',
            680,
            140,
            640,
            22,
            12,
            "FontWeight.Normal",
            MUTED,
        ),
        rect("recCardSkills", 24, 176, 640, 168, WHITE),
        label("lblCardSkillsTitle", '"My Skills"', 40, 188, 600, 28, 18, "FontWeight.Normal", TEAL, font=FONT_HEAD),
        label("lblCardSkillsBody", '"Answer the skills questions by section. Unanswered questions stay blank until you choose."', 40, 220, 600, 40, 12, "FontWeight.Normal", MUTED),
        button(
            "btnHomeSkills",
            '"Open My Skills"',
            40,
            272,
            180,
            32,
            RELOAD_SKILLS + ";\nNavigate(Screen2, ScreenTransition.None)",
        ),
        rect("recCardConflicts", 688, 176, 654, 168, WHITE),
        label("lblCardConflictsTitle", '"My Conflicts of Interest"', 704, 188, 620, 28, 18, "FontWeight.Normal", TEAL, font=FONT_HEAD),
        label("lblCardConflictsBody", '"Declare other organisations, or confirm that you have nothing to declare."', 704, 220, 620, 40, 12, "FontWeight.Normal", MUTED),
        button(
            "btnHomeConflicts",
            '"Open My Conflicts"',
            704,
            272,
            200,
            32,
            RELOAD_CONFLICTS + ";\nNavigate(Screen3, ScreenTransition.None)",
        ),
        button(
            "btnHomeReviewer",
            '"Reviewer View"',
            24,
            360,
            180,
            32,
            "Navigate(Screen4, ScreenTransition.None)",
            fill=TEAL,
            visible="varIsReviewer",
        ),
    ]
    # Fix label Text values that I passed as already-quoted strings
    for child in children:
        if "Text" in child.props:
            t = child.props["Text"]
            if isinstance(t, str) and not t.startswith("=") and not t.startswith('"') and t not in ("varUserName", "varVisibility"):
                pass
    return screen(
        "Screen1",
        PAPER,
        children,
        onvisible="ClearCollect(colMySkills, Filter('Skills Answers', UserKey = varUserEmail)); ClearCollect(colMyConflicts, Filter('Conflicts of Interest', UserKey = varUserEmail))",
    )


def skills_screen() -> str:
    draft_answer = 'LookUp(colDraft, QuestionKey = ThisItem.QuestionKey).Answer'
    ynw_visible = 'ThisItem.AnswerType.Value = "YNW_Details"'
    yn_visible = 'ThisItem.AnswerType.Value = "YN_Details"'
    score_visible = 'ThisItem.AnswerType.Value = "Number_1_5"'
    children = [
        rect("recSkillsHeader", 0, 0, "Parent.Width", 48, TEAL),
        button("btnSkillsHome", '"Home"', 12, 8, 80, 32, "Navigate(Screen1, ScreenTransition.None)", fill=TEAL),
        label("lblSkillsBrand", '"PRINCIPIA"', 104, 8, 130, 32, 13, "FontWeight.Semibold", WHITE, wrap=False),
        label("lblSkillsTitle", '"My Skills"', 240, 10, 400, 28, 16, "FontWeight.Normal", WHITE, font=FONT_HEAD),
        label("lblSkillsNotice", "varVisibility", 12, 56, 1342, 40, 11, "FontWeight.Normal", INK, NOTICE),
        label("lblSkillsSaved", "varSaveMessage", 12, 100, 900, 20, 12, "FontWeight.Semibold", GREEN, visible='!IsBlank(varSaveMessage)'),
        Node(
            "galSections",
            "Gallery@2.15.0",
            {
                "Items": "colSections",
                "X": 12,
                "Y": 124,
                "Width": 310,
                "Height": 596,
                "TemplateSize": 36,
                "TemplatePadding": 2,
                "Fill": WHITE,
                "BorderColor": LINE,
            },
            variant="Vertical",
            children=[
                button(
                    "btnSection",
                    'ThisItem.Value',
                    0,
                    0,
                    "Parent.TemplateWidth",
                    32,
                    "Set(varSkillsSection, ThisItem.Value)",
                    fill=f"If(ThisItem.Value = varSkillsSection, {TEAL}, {WHITE})",
                    color='If(ThisItem.Value = varSkillsSection, ' + WHITE + ", " + INK + ")",
                    size=11,
                ),
            ],
        ),
        label("lblSkillsSectionTitle", "varSkillsSection", 334, 124, 700, 24, 16, "FontWeight.Normal", TEAL, font=FONT_HEAD),
        Node(
            "galQuestions",
            "Gallery@2.15.0",
            {
                "Items": "Sort(Filter(colQuestions, Section = varSkillsSection), SortOrder, SortOrder.Ascending)",
                "X": 334,
                "Y": 152,
                "Width": 1020,
                "Height": 568,
                "TemplateSize": 128,
                "TemplatePadding": 4,
                "Fill": WHITE,
                "BorderColor": LINE,
            },
            variant="Vertical",
            children=[
                label("lblQuestionText", "ThisItem.QuestionText", 8, 2, 1010, 32, 12, "FontWeight.Semibold"),
                chip("btnYnwYes", '"Yes"', 8, 36, 88, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "Yes"})', f'{draft_answer} = "Yes"', ynw_visible),
                chip("btnYnwNo", '"No"', 104, 36, 88, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "No"})', f'{draft_answer} = "No"', ynw_visible),
                chip("btnYnwLearn", '"Would like to learn"', 200, 36, 168, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "Would like to learn"})', f'{draft_answer} = "Would like to learn"', ynw_visible),
                chip("btnYnYes", '"Yes"', 8, 36, 88, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "Yes"})', f'{draft_answer} = "Yes"', yn_visible),
                chip("btnYnNo", '"No"', 104, 36, 88, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "No"})', f'{draft_answer} = "No"', yn_visible),
                chip("btnScore1", '"1"', 8, 36, 44, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "1"})', f'{draft_answer} = "1"', score_visible),
                chip("btnScore2", '"2"', 56, 36, 44, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "2"})', f'{draft_answer} = "2"', score_visible),
                chip("btnScore3", '"3"', 104, 36, 44, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "3"})', f'{draft_answer} = "3"', score_visible),
                chip("btnScore4", '"4"', 152, 36, 44, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "4"})', f'{draft_answer} = "4"', score_visible),
                chip("btnScore5", '"5"', 200, 36, 44, 28, 'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: "5"})', f'{draft_answer} = "5"', score_visible),
                label(
                    "lblMultiSaved",
                    f'If(IsBlank({draft_answer}), "None selected", {draft_answer})',
                    8,
                    34,
                    1000,
                    20,
                    11,
                    "FontWeight.Normal",
                    MUTED,
                    visible='ThisItem.AnswerType.Value = "MultiSelect"',
                ),
                combo(
                    "cmbMulti",
                    'Filter(ForAll(Split(Coalesce(ThisItem.Options, ""), Char(10)) As opt, {Value: Trim(opt.Value)}), !IsBlank(Value))',
                    f'Filter(ForAll(Split(Coalesce(ThisItem.Options, ""), Char(10)) As opt, {{Value: Trim(opt.Value)}}), Value in ForAll(Split(Coalesce({draft_answer}, ""), "; ") As part, Trim(part.Value)))',
                    8,
                    56,
                    520,
                    32,
                    visible='ThisItem.AnswerType.Value = "MultiSelect"',
                    onchange='If(!IsBlank(Concat(Self.SelectedItems, Value, "; ")), Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {Answer: Concat(Self.SelectedItems, Value, "; ")}))',
                    multiple=True,
                ),
                text_input(
                    "txtAnswer",
                    draft_answer,
                    8,
                    36,
                    1010,
                    52,
                    hint='"Type your answer"',
                    mode="TextMode.MultiLine",
                    visible='ThisItem.AnswerType.Value = "Text"',
                    onchange=f'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {{Answer: Self.Text}})',
                ),
                text_input(
                    "txtDetails",
                    "LookUp(colDraft, QuestionKey = ThisItem.QuestionKey).Details",
                    8,
                    72,
                    1010,
                    48,
                    hint='"If yes, please give brief details"',
                    mode="TextMode.MultiLine",
                    visible=f'(ThisItem.AnswerType.Value = "YNW_Details" || ThisItem.AnswerType.Value = "YN_Details") && {draft_answer} = "Yes"',
                    onchange=f'Patch(colDraft, LookUp(colDraft, QuestionKey = ThisItem.QuestionKey), {{Details: Self.Text}})',
                ),
            ],
        ),
        button(
            "btnSkillsPrev",
            '"Previous section"',
            334,
            728,
            150,
            32,
            """With(
    {pos: LookUp(colSections, Value = varSkillsSection).Seq},
    If(pos > 1, Set(varSkillsSection, LookUp(colSections, Seq = pos - 1).Value))
)""",
            fill=WHITE,
            color=INK,
        ),
        button(
            "btnSkillsNext",
            '"Next section"',
            496,
            728,
            140,
            32,
            """With(
    {pos: LookUp(colSections, Value = varSkillsSection).Seq},
    If(pos < CountRows(colSections), Set(varSkillsSection, LookUp(colSections, Seq = pos + 1).Value))
)""",
            fill=WHITE,
            color=INK,
        ),
        button("btnSkillsSave", '"Save skills"', 648, 728, 140, 32, SAVE_SKILLS),
    ]
    return screen("Screen2", PAPER, children, onvisible=RELOAD_SKILLS)


def conflicts_screen() -> str:
    ynk = '["Yes", "No", "Don\'t know"]'
    rec = "LookUp(colMyConflicts, ID = varEditingConflictId)"
    children = [
        rect("recConflictsHeader", 0, 0, "Parent.Width", 48, TEAL),
        button("btnConflictsHome", '"Home"', 12, 8, 80, 32, "Navigate(Screen1, ScreenTransition.None)", fill=TEAL),
        label("lblConflictsBrand", '"PRINCIPIA"', 104, 8, 130, 32, 13, "FontWeight.Semibold", WHITE, wrap=False),
        label("lblConflictsTitle", '"My Conflicts of Interest"', 240, 10, 600, 28, 16, "FontWeight.Normal", WHITE, font=FONT_HEAD),
        label("lblConflictsNotice", "varVisibility", 12, 56, 1342, 40, 11, "FontWeight.Normal", INK, NOTICE),
        label("lblConflictsSaved", "varSaveMessage", 12, 100, 1000, 20, 12, "FontWeight.Semibold", GREEN, visible="!IsBlank(varSaveMessage)"),
        # Gate
        label(
            "lblGateQuestion",
            '"Do you work for any other organisations, either on a paid or pro bono basis?"',
            32,
            148,
            1200,
            36,
            16,
            "FontWeight.Normal",
            TEAL,
            visible='varConflictMode = "gate"',
            font=FONT_HEAD,
        ),
        button(
            "btnGateNo",
            '"No, nothing to declare"',
            32,
            196,
            220,
            32,
            NOTHING_TO_DECLARE,
            visible='varConflictMode = "gate"',
        ),
        button(
            "btnGateYes",
            '"Yes, add an organisation"',
            264,
            196,
            220,
            32,
            'Set(varEditingConflictId, 0); Set(varConflictMode, "form")',
            visible='varConflictMode = "gate"',
        ),
        # List
        button(
            "btnToggleEnded",
            'If(varShowEnded, "Hide ended", "Show ended")',
            32,
            128,
            140,
            32,
            "Set(varShowEnded, !varShowEnded)",
            fill=WHITE,
            color=INK,
            visible='varConflictMode = "list"',
        ),
        button(
            "btnAddOrg",
            '"+ Add another organisation"',
            184,
            128,
            220,
            32,
            'Set(varEditingConflictId, 0); Set(varConflictMode, "form")',
            visible='varConflictMode = "list"',
        ),
        Node(
            "galConflicts",
            "Gallery@2.15.0",
            {
                "Items": 'Sort(Filter(colMyConflicts, varShowEnded || Status.Value <> "Ended"), LastUpdated, SortOrder.Descending)',
                "X": 32,
                "Y": 168,
                "Width": 1300,
                "Height": 560,
                "TemplateSize": 64,
                "TemplatePadding": 6,
                "Visible": 'varConflictMode = "list"',
                "Fill": WHITE,
                "BorderColor": LINE,
            },
            variant="Vertical",
            children=[
                label("lblConflictOrg", "ThisItem.Organisation", 12, 8, 700, 28, 16, "FontWeight.Semibold"),
                label(
                    "lblConflictMeta",
                    'Coalesce(ThisItem.Role, "") & " · " & ThisItem.Status.Value & " · " & Text(ThisItem.LastUpdated, "dd mmm yyyy")',
                    12,
                    40,
                    800,
                    28,
                    13,
                    "FontWeight.Normal",
                    MUTED,
                ),
                button(
                    "btnEditConflict",
                    '"Update"',
                    1080,
                    20,
                    120,
                    40,
                    'Set(varEditingConflictId, ThisItem.ID); Set(varConflictMode, "form")',
                    visible='ThisItem.Status.Value <> "Nothing to declare"',
                ),
            ],
        ),
        # Form
        label("lblFormTitle", 'If(varEditingConflictId = 0, "Add organisation", "Update organisation")', 32, 128, 600, 28, 14, "FontWeight.Semibold", visible='varConflictMode = "form"'),
        label("lblOrganisation", '"Organisation"', 32, 216, 200, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        text_input("txtOrganisation", f'If(varEditingConflictId = 0, "", {rec}.Organisation)', 32, 240, 420, 40, visible='varConflictMode = "form"'),
        label("lblOrgType", '"Type of organisation"', 472, 216, 240, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        text_input("txtOrgType", f'If(varEditingConflictId = 0, "", {rec}.\'Type of organisation\')', 472, 240, 420, 40, visible='varConflictMode = "form"'),
        label("lblRole", '"Role"', 912, 216, 200, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        text_input("txtRole", f'If(varEditingConflictId = 0, "", {rec}.Role)', 912, 240, 420, 40, visible='varConflictMode = "form"'),
        label("lblBegan", '"Date work began"', 32, 292, 200, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        datepicker("dtpBegan", f'If(varEditingConflictId = 0, Today(), {rec}.\'Date work began\')', 32, 316, 200, 40, visible='varConflictMode = "form"'),
        label("lblDuration", '"Expected duration"', 252, 292, 200, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        text_input("txtDuration", f'If(varEditingConflictId = 0, "", {rec}.\'Expected duration\')', 252, 316, 240, 40, visible='varConflictMode = "form"'),
        label("lblPeople", '"People in common"', 32, 368, 240, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        dropdown("cmbPeople", ynk, f'If(varEditingConflictId = 0, "Don\'t know", {rec}.PeopleInCommon.Value)', 32, 392, 240, 40, visible='varConflictMode = "form"'),
        text_input("txtPeopleDetails", f'If(varEditingConflictId = 0, "", {rec}.PeopleInCommonDetails)', 288, 392, 640, 40, hint='"Details if yes"', visible='varConflictMode = "form" && cmbPeople.Selected.Value = "Yes"'),
        label("lblSubject", '"Subject overlap"', 32, 444, 240, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        dropdown("cmbSubject", ynk, f'If(varEditingConflictId = 0, "Don\'t know", {rec}.SubjectOverlap.Value)', 32, 468, 240, 40, visible='varConflictMode = "form"'),
        text_input("txtSubjectDetails", f'If(varEditingConflictId = 0, "", {rec}.SubjectOverlapDetails)', 288, 468, 640, 40, hint='"Details if yes"', visible='varConflictMode = "form" && cmbSubject.Selected.Value = "Yes"'),
        label("lblClients", '"Clients in common"', 32, 520, 240, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        dropdown("cmbClients", ynk, f'If(varEditingConflictId = 0, "Don\'t know", {rec}.ClientsInCommon.Value)', 32, 544, 240, 40, visible='varConflictMode = "form"'),
        text_input("txtClientsDetails", f'If(varEditingConflictId = 0, "", {rec}.ClientsInCommonDetails)', 288, 544, 640, 40, hint='"Details if yes"', visible='varConflictMode = "form" && cmbClients.Selected.Value = "Yes"'),
        label("lblOther", '"Other conflict"', 32, 596, 240, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "form"'),
        dropdown("cmbOther", ynk, f'If(varEditingConflictId = 0, "Don\'t know", {rec}.OtherConflict.Value)', 32, 620, 240, 40, visible='varConflictMode = "form"'),
        text_input("txtOtherDetails", f'If(varEditingConflictId = 0, "", {rec}.OtherConflictDetails)', 288, 620, 640, 40, hint='"Details if yes"', visible='varConflictMode = "form" && cmbOther.Selected.Value = "Yes"'),
        button("btnSaveConflict", '"Save organisation"', 32, 684, 200, 44, SAVE_CONFLICT, visible='varConflictMode = "form"'),
        button(
            "btnCancelConflict",
            '"Cancel"',
            248,
            684,
            140,
            44,
            'Set(varEditingConflictId, 0); Set(varConflictMode, If(CountRows(Filter(colMyConflicts, Status.Value = "Current")) = 0, "gate", "list"))',
            fill=WHITE,
            color=INK,
            visible='varConflictMode = "form"',
        ),
        button(
            "btnMarkEnded",
            '"Mark as Ended"',
            404,
            684,
            180,
            44,
            'Set(varConflictMode, "end")',
            fill=TEAL,
            visible='varConflictMode = "form" && varEditingConflictId <> 0 && LookUp(colMyConflicts, ID = varEditingConflictId).Status.Value = "Current"',
        ),
        # End confirm
        label("lblEndTitle", '"Mark this organisation as ended. The record stays in the register."', 32, 200, 900, 36, 18, "FontWeight.Semibold", visible='varConflictMode = "end"'),
        label("lblEndDate", '"Date ended (optional)"', 32, 252, 240, 24, 12, "FontWeight.Semibold", MUTED, visible='varConflictMode = "end"'),
        datepicker("dtpEnded", "Today()", 32, 280, 200, 40, visible='varConflictMode = "end"'),
        button("btnConfirmEnded", '"Confirm ended"', 32, 344, 180, 44, END_CONFLICT, visible='varConflictMode = "end"'),
        button("btnCancelEnded", '"Cancel"', 228, 344, 140, 44, 'Set(varConflictMode, "form")', fill=WHITE, color=INK, visible='varConflictMode = "end"'),
    ]
    return screen("Screen3", PAPER, children, onvisible=RELOAD_CONFLICTS)


def reviewer_screen() -> str:
    children = [
        rect("recReviewHeader", 0, 0, "Parent.Width", 48, TEAL),
        button("btnReviewHome", '"Home"', 12, 8, 80, 32, "Navigate(Screen1, ScreenTransition.None)", fill=TEAL),
        label("lblReviewBrand", '"PRINCIPIA"', 104, 8, 130, 32, 13, "FontWeight.Semibold", WHITE, wrap=False),
        label("lblReviewTitle", '"Reviewer View"', 240, 10, 400, 28, 16, "FontWeight.Normal", WHITE, font=FONT_HEAD),
        label("lblReviewHint", '"Enter the person\'s Principia email. Staff answers stay filtered to that person."', 12, 56, 900, 22, 12, "FontWeight.Normal", MUTED),
        text_input("txtReviewUserKey", "varReviewUserKey", 12, 84, 400, 32, hint='"name@principia-advisory.com"'),
        button("btnReviewLoad", '"Load person"', 424, 84, 140, 32, LOAD_REVIEW),
        button(
            "btnReviewToggle",
            'If(varReviewShowAll, "Conflicts: showing all", "Conflicts: active only")',
            576,
            84,
            260,
            32,
            "Set(varReviewShowAll, !varReviewShowAll)",
            fill=WHITE,
            color=INK,
        ),
        label("lblReviewSkills", '"Skills"', 12, 128, 200, 24, 14, "FontWeight.Semibold"),
        Node(
            "galReviewSkills",
            "Gallery@2.15.0",
            {
                "Items": "Sort(colReviewSkills, QuestionKey, SortOrder.Ascending)",
                "X": 12,
                "Y": 156,
                "Width": 820,
                "Height": 560,
                "TemplateSize": 52,
                "TemplatePadding": 2,
                "Fill": WHITE,
                "BorderColor": LINE,
            },
            variant="Vertical",
            children=[
                label("lblReviewSkillQ", "ThisItem.Question", 8, 2, 800, 22, 12, "FontWeight.Semibold"),
                label(
                    "lblReviewSkillA",
                    'ThisItem.Answer & If(IsBlank(ThisItem.Details), "", " · " & ThisItem.Details)',
                    8,
                    24,
                    800,
                    22,
                    11,
                    "FontWeight.Normal",
                    MUTED,
                ),
            ],
        ),
        label("lblReviewConflicts", '"Conflicts of interest"', 856, 128, 300, 24, 14, "FontWeight.Semibold"),
        Node(
            "galReviewConflicts",
            "Gallery@2.15.0",
            {
                "Items": 'Sort(Filter(colReviewConflicts, varReviewShowAll || Status.Value <> "Ended"), LastUpdated, SortOrder.Descending)',
                "X": 856,
                "Y": 156,
                "Width": 494,
                "Height": 360,
                "TemplateSize": 52,
                "TemplatePadding": 4,
                "Fill": WHITE,
                "BorderColor": LINE,
            },
            variant="Vertical",
            children=[
                label("lblReviewOrg", "ThisItem.Organisation", 8, 2, 470, 22, 12, "FontWeight.Semibold"),
                label(
                    "lblReviewOrgMeta",
                    'ThisItem.Status.Value & " · " & Coalesce(ThisItem.Role, "")',
                    8,
                    24,
                    470,
                    22,
                    11,
                    "FontWeight.Normal",
                    MUTED,
                ),
            ],
        ),
        label(
            "lblReviewExportNote",
            '"Use Export to CSV (not Export to Excel)"',
            856,
            572,
            494,
            24,
            13,
            "FontWeight.Semibold",
            INK,
        ),
        button(
            "btnExportSkills",
            '"Export - Skills"',
            856,
            604,
            150,
            36,
            'Launch("https://principiaadv.sharepoint.com/sites/SkillsAndConflicts/Lists/Skills%20Answers/Export%20%20Skills.aspx")',
            fill=WHITE,
            color=INK,
        ),
        button(
            "btnExportActive",
            '"Active Conflicts"',
            1016,
            604,
            160,
            36,
            'Launch("https://principiaadv.sharepoint.com/sites/SkillsAndConflicts/Lists/Conflicts%20of%20Interest/Export%20%20Active%20Conflicts.aspx")',
            fill=WHITE,
            color=INK,
        ),
        button(
            "btnExportAll",
            '"All Conflicts"',
            1186,
            604,
            150,
            36,
            'Launch("https://principiaadv.sharepoint.com/sites/SkillsAndConflicts/Lists/Conflicts%20of%20Interest/Export%20%20All%20Conflicts.aspx")',
            fill=WHITE,
            color=INK,
        ),
    ]
    return screen(
        "Screen4",
        PAPER,
        children,
        onvisible="false",
    )


def main() -> None:
    ROOT.mkdir(parents=True, exist_ok=True)
    write(ROOT / "App.pa.yaml", app_yaml())
    write(ROOT / "Screen1.pa.yaml", home_screen())
    write(ROOT / "Screen2.pa.yaml", skills_screen())
    write(ROOT / "Screen3.pa.yaml", conflicts_screen())
    write(ROOT / "Screen4.pa.yaml", reviewer_screen())
    write(
        ROOT / "_EditorState.pa.yaml",
        HEADER
        + "EditorState:\n  ScreensOrder:\n    - Screen1\n    - Screen2\n    - Screen3\n    - Screen4\n",
    )


if __name__ == "__main__":
    main()
