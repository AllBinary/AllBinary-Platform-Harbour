// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game.skill
#include "hbclass.ch"

CREATE CLASS GameSkillType INHERIT JObject
   VAR f_SPELL_GAME_SKILL_TYPE
   VAR f_name
   METHOD initFields_GameSkillType()
   METHOD jinit_GameSkillType_1(l_name)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameSkillType_jstatics
   VAR f_MANA
   VAR f_REPLENISH
   VAR f_TIMED
   VAR f_ATTACK
   VAR f_TRANSPORT
   METHOD jclinit()
ENDCLASS

FUNCTION GameSkillType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameSkillType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameSkillType_jstatics
    ::f_MANA := GameSkillType():jinit_GameSkillType_1( e"Mana" )
    ::f_REPLENISH := GameSkillType():jinit_GameSkillType_1( e"Replenish" )
    ::f_TIMED := GameSkillType():jinit_GameSkillType_1( e"Timed" )
    ::f_ATTACK := GameSkillType():jinit_GameSkillType_1( e"Attack" )
    ::f_TRANSPORT := GameSkillType():jinit_GameSkillType_1( e"Transport" )
   RETURN Self

METHOD initFields_GameSkillType() CLASS GameSkillType
   GameSkillType_jcls()
    ::f_SPELL_GAME_SKILL_TYPE := e"SpellGameSkillType: "
   RETURN Self

    
METHOD jinit_GameSkillType_1(l_name) CLASS GameSkillType
   ::JObject:jinit_JObject_0()
   ::initFields_GameSkillType()
        ::setName_1( l_name )
   RETURN Self

    
METHOD getName_0() CLASS GameSkillType
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS GameSkillType
        Self:f_name := l_name
    RETURN NIL

    
METHOD toString_0() CLASS GameSkillType
        RETURN ( Self:f_SPELL_GAME_SKILL_TYPE + ::getName_0() )



