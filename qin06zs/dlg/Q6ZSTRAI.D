/*BEGIN ~Q6ZSTRAI~  



IF ~NumTimesTalkedTo(0)
    Kit(LastTalkedToBy(),qin06zs)
    !Global("WARTRAIN_POTION_GIVEN","GLOBAL",1)~ THEN BEGIN firstmeet_zhantu_gift
    SAY @127  
    IF ~~ THEN DO ~
        GiveItemCreate("q6zsik4",LastTalkedToBy(),1,0,0)  
        SetGlobal("WARTRAIN_MET","GLOBAL",1)  
        SetGlobal("WARTRAIN_SHOP_READY","GLOBAL",1)
        SetGlobal("WARTRAIN_POTION_GIVEN","GLOBAL",1)  
    ~ EXIT
END  

IF ~NumTimesTalkedTo(0)
    Kit(LastTalkedToBy(),qin06zs)
    Global("WARTRAIN_POTION_GIVEN","GLOBAL",1)~ THEN BEGIN firstmeet_zhantu_normal
    SAY @143 
    IF ~~ THEN DO ~
        SetGlobal("WARTRAIN_MET","GLOBAL",1)
        SetGlobal("WARTRAIN_SHOP_READY","GLOBAL",1)
    ~ EXIT
END



IF ~NumTimesTalkedTo(0)
    !Kit(LastTalkedToBy(),qin06zs)~ THEN BEGIN firstmeet_other
    SAY @140 
    IF ~~ THEN DO ~
        SetGlobal("WARTRAIN_MET","GLOBAL",1)
        SetGlobal("WARTRAIN_SHOP_READY","GLOBAL",1)
    ~ EXIT
END 



IF ~Global("WARTRAIN_MET","GLOBAL",1)
    Kit(LastTalkedToBy(),qin06zs)~ THEN BEGIN normalmeet_zhantu
    SAY @128 
    IF ~PartyGoldGT(49999)~ THEN REPLY @130
        DO ~
            TakePartyGold(50000)
            GiveItemCreate("q6zsik4",LastTalkedToBy(),1,0,0)
        ~ EXIT
    IF ~!PartyGoldGT(49999)~ THEN REPLY @131  
        EXIT
    IF ~~ THEN REPLY @144 
        GOTO potion_explain
    IF ~Global("WARTRAIN_SHOP_READY","GLOBAL",1)~ THEN REPLY @134 
        GOTO challenge_shop
    IF ~~ THEN REPLY @132  
        EXIT
END 



IF ~Global("WARTRAIN_MET","GLOBAL",1)
    !Kit(LastTalkedToBy(),qin06zs)~ THEN BEGIN normalmeet_other
    SAY @141  
    IF ~~ THEN REPLY @142 
        EXIT
END



IF ~~ THEN BEGIN potion_explain
    SAY @200  
    IF ~~ THEN REPLY @201 GOTO potion_explain2
END

IF ~~ THEN BEGIN potion_explain2
    SAY @202  
    IF ~~ THEN REPLY @203 GOTO potion_explain3  
END

IF ~~ THEN BEGIN potion_explain3
    SAY @204 
    IF ~~ THEN REPLY @205 GOTO potion_explain4 
END

IF ~~ THEN BEGIN potion_explain4
    SAY @206 
    IF ~~ THEN REPLY @207 GOTO normalmeet_zhantu
END



IF ~~ THEN BEGIN challenge_shop
    SAY @150 
    

    IF ~~ THEN REPLY @171 
        GOTO stone_explain
    
 
    IF ~PartyGoldGT(9999)
       !Global("WARTRAIN_LUCIFRON_BOUGHT","GLOBAL",1)~ THEN REPLY @151  
        DO ~
            TakePartyGold(10000)
            GiveItemCreate("q6zslucifron",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_LUCIFRON_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@161)
        ~ EXIT
    
  
    IF ~PartyGoldGT(29999)
       !Global("WARTRAIN_MAGMADAR_BOUGHT","GLOBAL",1)~ THEN REPLY @152  
        DO ~
            TakePartyGold(30000)
            GiveItemCreate("q6zsmagmadar",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_MAGMADAR_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@162)
        ~ EXIT
    
    
    IF ~PartyGoldGT(49999)
       !Global("WARTRAIN_GEHENNAS_BOUGHT","GLOBAL",1)~ THEN REPLY @153  
        DO ~
            TakePartyGold(50000)
            GiveItemCreate("q6zsgehennas",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_GEHENNAS_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@163)
        ~ EXIT
    
  
    IF ~PartyGoldGT(69999)
       !Global("WARTRAIN_GARR_BOUGHT","GLOBAL",1)~ THEN REPLY @154  
        DO ~
            TakePartyGold(70000)
            GiveItemCreate("q6zsgarr",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_GARR_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@164)
        ~ EXIT
    
  
    IF ~PartyGoldGT(89999)
       !Global("WARTRAIN_GEDDON_BOUGHT","GLOBAL",1)~ THEN REPLY @155  
        DO ~
            TakePartyGold(90000)
            GiveItemCreate("q6zsgeddon",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_GEDDON_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@165)
        ~ EXIT
    
  
    IF ~PartyGoldGT(109999)
       !Global("WARTRAIN_SHAZZAR_BOUGHT","GLOBAL",1)~ THEN REPLY @156  
        DO ~
            TakePartyGold(110000)
            GiveItemCreate("q6zsshaazzar",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_SHAZZAR_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@166)
        ~ EXIT
    
    
    IF ~PartyGoldGT(129999)
       !Global("WARTRAIN_SULFURON_BOUGHT","GLOBAL",1)~ THEN REPLY @157  
        DO ~
            TakePartyGold(130000)
            GiveItemCreate("q6zssulfuron",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_SULFURON_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@167)
        ~ EXIT
    
   
    IF ~PartyGoldGT(149999)
       !Global("WARTRAIN_GOLEMAGG_BOUGHT","GLOBAL",1)~ THEN REPLY @158  
        DO ~
            TakePartyGold(150000)
            GiveItemCreate("q6zsgolemagg",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_GOLEMAGG_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@168)
        ~ EXIT
    
   
    IF ~PartyGoldGT(169999)
       !Global("WARTRAIN_EXECUTUS_BOUGHT","GLOBAL",1)~ THEN REPLY @159  
        DO ~
            TakePartyGold(170000)
            GiveItemCreate("q6zsexecutus",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_EXECUTUS_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@169)
        ~ EXIT
    
  
    IF ~PartyGoldGT(189999)
       !Global("WARTRAIN_RAGNAROS_BOUGHT","GLOBAL",1)~ THEN REPLY @160  
        DO ~
            TakePartyGold(190000)
            GiveItemCreate("q6zsragnaros",LastTalkedToBy(),1,0,0)
            SetGlobal("WARTRAIN_RAGNAROS_BOUGHT","GLOBAL",1)
            DisplayStringHead(LastTalkedToBy(),@170)
        ~ EXIT
    
 
    IF ~Global("WARTRAIN_LUCIFRON_BOUGHT","GLOBAL",1)~ THEN REPLY @172  
        EXIT
    IF ~Global("WARTRAIN_MAGMADAR_BOUGHT","GLOBAL",1)~ THEN REPLY @173  
        EXIT
    IF ~Global("WARTRAIN_GEHENNAS_BOUGHT","GLOBAL",1)~ THEN REPLY @174 
        EXIT
    IF ~Global("WARTRAIN_GARR_BOUGHT","GLOBAL",1)~ THEN REPLY @175 
        EXIT
    IF ~Global("WARTRAIN_GEDDON_BOUGHT","GLOBAL",1)~ THEN REPLY @176  
        EXIT
    IF ~Global("WARTRAIN_SHAZZAR_BOUGHT","GLOBAL",1)~ THEN REPLY @177  
        EXIT
    IF ~Global("WARTRAIN_SULFURON_BOUGHT","GLOBAL",1)~ THEN REPLY @178 
        EXIT
    IF ~Global("WARTRAIN_GOLEMAGG_BOUGHT","GLOBAL",1)~ THEN REPLY @179  
        EXIT
    IF ~Global("WARTRAIN_EXECUTUS_BOUGHT","GLOBAL",1)~ THEN REPLY @180 
        EXIT
    IF ~Global("WARTRAIN_RAGNAROS_BOUGHT","GLOBAL",1)~ THEN REPLY @181  
        EXIT
    
    IF ~~ THEN REPLY @135 
        GOTO normalmeet_zhantu
END



IF ~~ THEN BEGIN stone_explain
    SAY @210 
    IF ~~ THEN REPLY @211 GOTO stone_explain2  
END

IF ~~ THEN BEGIN stone_explain2
    SAY @212  
    IF ~~ THEN REPLY @213 GOTO stone_explain3  
END

IF ~~ THEN BEGIN stone_explain3
    SAY @214 
    IF ~~ THEN REPLY @215 GOTO stone_explain4 
END

IF ~~ THEN BEGIN stone_explain4
    SAY @216  
    IF ~~ THEN REPLY @217 GOTO stone_explain5  
END

IF ~~ THEN BEGIN stone_explain5
    SAY @218 
    IF ~~ THEN REPLY @219 GOTO stone_explain6  
END

IF ~~ THEN BEGIN stone_explain6
    SAY @220  
    IF ~~ THEN REPLY @221 GOTO challenge_shop  
END
*/