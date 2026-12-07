//::///////////////////////////////////////////////
//:: coopach_inc
//:: Co-op Achievement Fixes for the NWN:EE official campaign
//:://////////////////////////////////////////////
/*
    In the original campaign, several story achievements are only
    given to one player: whoever is in the chapter-ending
    conversation, or the first player in the server's list. This
    include gives them to every connected player instead.

    It is called from base-game dialog checks (nw_d2_intl and
    nw_d2_intn) that the campaign modules do not ship their own copy
    of, so an override copy of those scripts runs inside the
    campaign. Each chapter is gated on the conversation partner and
    plot state that only exist at that chapter's ending, so nothing
    fires anywhere else.

    Covered:
      Prelude    Graduate with Bloody Honours  (Fenthick, after Desther has gone)
      Chapter 1  Silence the Wailing           (Desther, after he surrenders)
      Chapter 2  New Servant of Evil           (Aarin, after Aribeth falls)
      Chapter 3  Words Have Power              (Aarin, delivering the last Word)
      Chapter 4  Morag is No More              (after Morag dies)
                 Hardcore Morag                (same, on Hardcore rules or harder)
*/
//:://////////////////////////////////////////////

// Unlock sId for every connected player who doesn't already have
// the sKey flag set. The flag stops the unlock being sent again
// every time the dialog check runs.
void CoopAch_UnlockAll(string sId, string sKey)
{
    object oPC = GetFirstPC();
    while (GetIsObjectValid(oPC))
    {
        if (GetIsPC(oPC) && GetLocalInt(oPC, sKey) != 1)
        {
            UnlockAchievement(oPC, sId);
            SetLocalInt(oPC, sKey, 1);
        }
        oPC = GetNextPC();
    }
}

// Same test as HaveAnyWord() in the Chapter 3 m3plotinclude, but
// without its side effect of setting NW_G_M3Q1L_LASTWORD on Aarin.
// OBJECT_SELF is Aarin.
int CoopAch_HasUndeliveredWord(object oPlayer)
{
    int i;
    for (i = 1; i <= 3; i++)
    {
        object oWord = GetItemPossessedBy(oPlayer, "M3Q1_WORDPOWER" + IntToString(i));
        if (GetIsObjectValid(oWord) && GetLocalInt(OBJECT_SELF, GetTag(oWord)) == FALSE)
            return TRUE;
    }
    return FALSE;
}

// Called from the dialog-check hooks. OBJECT_SELF is the NPC whose
// conversation is being evaluated.
void CoopAch_Check()
{
    object oMod  = GetModule();
    string sMod  = GetTag(oMod);
    string sSelf = GetTag(OBJECT_SELF);

    // Prelude: Fenthick's dialog only leads to the graduation ending
    // once Desther has gone (before that it opens a branch that never
    // reaches the ending).
    if (sMod == "Prelude")
    {
        if (sSelf == "M1Q0EFenthick" &&
            GetLocalInt(oMod, "NW_G_M0Q01PLOTDESTHER_GONE") != 0)
            CoopAch_UnlockAll("CgkIoOjyva8PEAIQAQ", "coopach_prelude"); // Graduate with Bloody Honours
    }
    // Chapter 1 end: Desther's surrender conversation, which ends the chapter.
    else if (sMod == "ENDMODULE1")
    {
        if (sSelf == "Destherm1q6" &&
            GetLocalInt(OBJECT_SELF, "NW_L_Surrender") >= 1)
            CoopAch_UnlockAll("CgkIoOjyva8PEAIQBw", "coopach_chapter1"); // Silence the Wailing
    }
    // Chapter 2 end: Aarin's conversation after Aribeth falls.
    else if (sMod == "ENDMODULE2")
    {
        if (sSelf == "M2Q1CAARIN" &&
            GetLocalInt(oMod, "Chapter2_Aribeth_Falls") > 1)
            CoopAch_UnlockAll("CgkIoOjyva8PEAIQDg", "coopach_chapter2"); // New Servant of Evil
    }
    // Chapter 3 end: Aarin's conversation when the last Word of Power
    // is delivered (talk count 3 with a new Word), or after it (4+).
    else if (sMod == "Chapter3")
    {
        if (sSelf == "AARINGEND3Q11")
        {
            int nTalk = GetLocalInt(OBJECT_SELF, "L_TALKTIMES");
            if (nTalk >= 4 ||
                (nTalk == 3 && CoopAch_HasUndeliveredWord(GetPCSpeaker())))
                CoopAch_UnlockAll("CgkIoOjyva8PEAIQFA", "coopach_chapter3"); // Words Have Power
        }
    }
    // Chapter 4 (module tag ENDMODULE3): everything after Morag dies,
    // including Haedraline's final conversation.
    else if (sMod == "ENDMODULE3")
    {
        if (GetLocalInt(oMod, "NW_G_MORAGDEAD") == 10)
        {
            CoopAch_UnlockAll("CgkIoOjyva8PEAIQGA", "coopach_chapter4"); // Morag is No More

            int nDiff = GetGameDifficulty();
            if (nDiff == GAME_DIFFICULTY_CORE_RULES || nDiff == GAME_DIFFICULTY_DIFFICULT)
                CoopAch_UnlockAll("CgkIoOjyva8PEAIQGQ", "ach_hard_morag"); // Hardcore Morag
        }
    }
}
