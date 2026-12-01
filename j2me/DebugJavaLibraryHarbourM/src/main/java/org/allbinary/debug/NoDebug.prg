// Generated Code Do Not Modify
// package org.allbinary.debug
#include "hbclass.ch"

CREATE CLASS NoDebug INHERIT JObject
   METHOD initFields_NoDebug()
   METHOD jifaces()
   METHOD jinit_NoDebug_0()
   METHOD start_0()
   METHOD stop_0()
   METHOD getMaxTime_0()
   METHOD getStartTime_0()
   METHOD isRunning_0()
ENDCLASS

CREATE CLASS NoDebug_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoDebug_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoDebug_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoDebug_jstatics
    ::f_SINGLETON := NoDebug():jinit_NoDebug_0()
   RETURN Self

METHOD initFields_NoDebug() CLASS NoDebug
   NoDebug_jcls()
   RETURN Self

METHOD jifaces() CLASS NoDebug
   RETURN " DebugInterface " + ::JObject:jifaces()

METHOD jinit_NoDebug_0() CLASS NoDebug
   ::JObject:jinit_JObject_0()
   ::initFields_NoDebug()
   RETURN Self

    
METHOD getInstance_0() CLASS NoDebug_jstatics
        RETURN NoDebug_jcls():f_SINGLETON

    
METHOD start_0() CLASS NoDebug
    RETURN NIL

    
METHOD stop_0() CLASS NoDebug
    RETURN NIL

    
METHOD getMaxTime_0() CLASS NoDebug
        RETURN 10000

    
METHOD getStartTime_0() CLASS NoDebug
        RETURN 0

    
METHOD isRunning_0() CLASS NoDebug
        RETURN .F.



