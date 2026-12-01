// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud
#include "hbclass.ch"

CREATE CLASS LapInfo INHERIT JObject
   VAR f_numberOfLaps INIT 0
   VAR f_totalLaps INIT 0
   METHOD initFields_LapInfo()
   METHOD jinit_LapInfo_1(l_totalLaps)
   METHOD add_0()
   METHOD getCurrentLap_0()
   METHOD getTotalLaps_0()
   METHOD isDone_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS LapInfo_jstatics
   VAR f_NULL_LAP_INFO
   METHOD jclinit()
ENDCLASS

FUNCTION LapInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LapInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LapInfo_jstatics
    ::f_NULL_LAP_INFO := LapInfo():jinit_LapInfo_1( JR_I32( - ( 1 ) ) )
   RETURN Self

METHOD initFields_LapInfo() CLASS LapInfo
   LapInfo_jcls()
   RETURN Self

    
METHOD jinit_LapInfo_1(l_totalLaps) CLASS LapInfo
   ::JObject:jinit_JObject_0()
   ::initFields_LapInfo()
        Self:f_totalLaps := l_totalLaps
        Self:f_numberOfLaps := 1
   RETURN Self

    
METHOD add_0() CLASS LapInfo
        Self:f_numberOfLaps++
    RETURN NIL

    
METHOD getCurrentLap_0() CLASS LapInfo
        RETURN Self:f_numberOfLaps

    
METHOD getTotalLaps_0() CLASS LapInfo
        RETURN Self:f_totalLaps

    
METHOD isDone_0() CLASS LapInfo
        IF ( Self:f_numberOfLaps >= Self:f_totalLaps )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD toString_0() CLASS LapInfo
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"isDone: " )
        l_stringBuffer:appendboolean_1( ::isDone_0() )
        l_stringBuffer:append_1( e" CurrentLap: " )
        l_stringBuffer:appendint_1( ::getCurrentLap_0() )
        l_stringBuffer:append_1( e" Total Laps: " )
        l_stringBuffer:appendint_1( ::getTotalLaps_0() )
        RETURN l_stringBuffer:toString_0()



