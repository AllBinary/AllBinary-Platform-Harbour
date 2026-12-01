// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS NullWaitGameRunnable INHERIT GameRunnable
   METHOD initFields_NullWaitGameRunnable()
   METHOD jinit_NullWaitGameRunnable_0()
ENDCLASS

CREATE CLASS NullWaitGameRunnable_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullWaitGameRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullWaitGameRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullWaitGameRunnable_jstatics
    ::f_instance := NullWaitGameRunnable():jinit_NullWaitGameRunnable_0()
   RETURN Self

METHOD initFields_NullWaitGameRunnable() CLASS NullWaitGameRunnable
   NullWaitGameRunnable_jcls()
   RETURN Self

METHOD jinit_NullWaitGameRunnable_0() CLASS NullWaitGameRunnable
   ::GameRunnable:jinit_GameRunnable_0()
   ::initFields_NullWaitGameRunnable()
   RETURN Self

    
METHOD getInstance_0() CLASS NullWaitGameRunnable_jstatics
        RETURN NullWaitGameRunnable_jcls():f_instance



