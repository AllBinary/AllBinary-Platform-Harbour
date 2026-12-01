// Generated Code Do Not Modify
// package org.allbinary.game
#include "hbclass.ch"

CREATE CLASS Intermission INHERIT JObject
   VAR f_enabled INIT .F.
   VAR f_timeElapsedHelper
   VAR f_intermissionEnableListener
   METHOD initFields_Intermission()
   METHOD jifaces()
   METHOD jinit_Intermission_0()
   METHOD setListener_1(l_enableListener)
   METHOD getTimeDelayHelper_0()
   METHOD setEnabled_1(l_enabled)
   METHOD isEnabled_0()
ENDCLASS

CREATE CLASS Intermission_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Intermission_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Intermission_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Intermission_jstatics
   RETURN Self

METHOD initFields_Intermission() CLASS Intermission
   Intermission_jcls()
    ::f_timeElapsedHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_intermissionEnableListener := NullIntermissionEnableListener_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS Intermission
   RETURN " IntermissionInterface " + ::JObject:jifaces()

    
METHOD jinit_Intermission_0() CLASS Intermission
   ::JObject:jinit_JObject_0()
   ::initFields_Intermission()
   RETURN Self

    
METHOD setListener_1(l_enableListener) CLASS Intermission
        Self:f_intermissionEnableListener := l_enableListener
    RETURN NIL

    
METHOD getTimeDelayHelper_0() CLASS Intermission
        RETURN Self:f_timeElapsedHelper

    
METHOD setEnabled_1(l_enabled) CLASS Intermission
        Self:f_enabled := l_enabled
        IF ::isEnabled_0()
            ::getTimeDelayHelper_0():setStartTimeTNT_0()
        ENDIF
        Self:f_intermissionEnableListener:notifyIntermission_1( l_enabled )
    RETURN NIL

    
METHOD isEnabled_0() CLASS Intermission
        RETURN Self:f_enabled



