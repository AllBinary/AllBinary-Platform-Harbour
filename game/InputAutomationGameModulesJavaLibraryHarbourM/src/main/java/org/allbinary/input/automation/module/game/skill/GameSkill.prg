// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game.skill
#include "hbclass.ch"

CREATE CLASS GameSkill INHERIT JObject
   VAR f_gameSkillType
   VAR f_extra
   VAR f_time INIT 0
   VAR f_vector
   VAR f_GAME_SKILL_LABEL
   VAR f_EXTRA_LABEL
   VAR f_TIME_LABEL
   METHOD initFields_GameSkill()
   METHOD jinit_GameSkill_3(l_gameSkillType, l_extra, l_time)
   METHOD getGameSkillType_0()
   METHOD setGameSkillType_1(l_gameSkillType)
   METHOD getExtra_0()
   METHOD setExtra_1(l_extra)
   METHOD getTime_0()
   METHOD setTime_1(l_time)
   METHOD addProperty_1(l_gameSkillPropertyInterface)
   METHOD getProperties_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameSkill_jstatics
   VAR f_hashMap
   METHOD jclinit()
   METHOD getInstance_2(l_gameSkillType, l_extra)
ENDCLASS

FUNCTION GameSkill_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameSkill_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameSkill_jstatics
    ::f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

METHOD initFields_GameSkill() CLASS GameSkill
   GameSkill_jcls()
    ::f_GAME_SKILL_LABEL := e"GameSkill: "
    ::f_EXTRA_LABEL := e"Extra: "
    ::f_TIME_LABEL := e"Time: "
   RETURN Self

    
METHOD jinit_GameSkill_3(l_gameSkillType, l_extra, l_time) CLASS GameSkill
   ::JObject:jinit_JObject_0()
   ::initFields_GameSkill()
        ::setGameSkillType_1( l_gameSkillType )
        ::setExtra_1( l_extra )
        ::setTime_1( l_time )
        Self:f_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        GameSkill_jcls():f_hashMap:put_2( StringMaker():jinit_StringMaker_0():append_1( ::getGameSkillType_0():getName_0() ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( l_extra ):toString_0(), Self )
   RETURN Self

    
METHOD getGameSkillType_0() CLASS GameSkill
        RETURN Self:f_gameSkillType

    
METHOD setGameSkillType_1(l_gameSkillType) CLASS GameSkill
        Self:f_gameSkillType := l_gameSkillType
    RETURN NIL

    
METHOD getExtra_0() CLASS GameSkill
        RETURN Self:f_extra

    
METHOD setExtra_1(l_extra) CLASS GameSkill
        Self:f_extra := l_extra
    RETURN NIL

    
METHOD getTime_0() CLASS GameSkill
        RETURN Self:f_time

    
METHOD setTime_1(l_time) CLASS GameSkill
        Self:f_time := l_time
    RETURN NIL

    
METHOD addProperty_1(l_gameSkillPropertyInterface) CLASS GameSkill
        Self:f_vector:add_1( l_gameSkillPropertyInterface )
    RETURN NIL

    
METHOD getProperties_0() CLASS GameSkill
        RETURN Self:f_vector

    
METHOD getInstance_2(l_gameSkillType, l_extra) CLASS GameSkill_jstatics
        RETURN GameSkill_jcls():f_hashMap:get_1( StringMaker():jinit_StringMaker_0():append_1( l_gameSkillType:getName_0() ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( l_extra ):toString_0() )

    
METHOD toString_0() CLASS GameSkill
   LOCAL l_commonSeps, l_stringBuffer
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_GAME_SKILL_LABEL )
        l_stringBuffer:append_1( ::getGameSkillType_0():toString_0() )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_EXTRA_LABEL )
        l_stringBuffer:append_1( ::getExtra_0() )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_TIME_LABEL )
        l_stringBuffer:appendlong_1( ::getTime_0() )
        RETURN l_stringBuffer:toString_0()



