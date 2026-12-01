// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameRunnable INHERIT JObject
   VAR f_WAIT INIT 0
   VAR f_FAST INIT 0
   VAR f_waitInMillis INIT 0
   METHOD initFields_GameRunnable()
   METHOD jifaces()
   METHOD jinit_GameRunnable_0()
   METHOD run_0()
   METHOD processLoopSleep_0()
ENDCLASS

CREATE CLASS GameRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameRunnable_jstatics
   RETURN Self

METHOD initFields_GameRunnable() CLASS GameRunnable
   GameRunnable_jcls()
    ::f_WAIT := 240
    ::f_FAST := 60
    ::f_waitInMillis := Self:f_WAIT
   RETURN Self

METHOD jifaces() CLASS GameRunnable
   RETURN " Runnable " + ::JObject:jifaces()

    
METHOD jinit_GameRunnable_0() CLASS GameRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_GameRunnable()
   RETURN Self

    
METHOD run_0() CLASS GameRunnable
        DisplayInfoSingleton_jcls():getInstance_0():process_0()
    RETURN NIL

    
METHOD processLoopSleep_0() CLASS GameRunnable
        JThread_jcls():sleep_1( Self:f_waitInMillis )
    RETURN NIL



