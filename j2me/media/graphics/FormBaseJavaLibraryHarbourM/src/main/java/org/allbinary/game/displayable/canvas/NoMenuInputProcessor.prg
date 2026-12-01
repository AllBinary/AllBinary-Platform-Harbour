// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS NoMenuInputProcessor INHERIT BasicMenuInputProcessor
   METHOD initFields_NoMenuInputProcessor()
   METHOD jinit_NoMenuInputProcessor_0()
   METHOD onDownGameKeyEvent_1(l_gameKeyEvent)
   METHOD onUpGameKeyEvent_1(l_gameKeyEvent)
   METHOD onMotionGestureEvent_1(l_motionGestureEvent)
ENDCLASS

CREATE CLASS NoMenuInputProcessor_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoMenuInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoMenuInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoMenuInputProcessor_jstatics
    ::f_SINGLETON := NoMenuInputProcessor():jinit_NoMenuInputProcessor_0()
   RETURN Self

METHOD initFields_NoMenuInputProcessor() CLASS NoMenuInputProcessor
   NoMenuInputProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NoMenuInputProcessor_jstatics
        RETURN NoMenuInputProcessor_jcls():f_SINGLETON

    
METHOD jinit_NoMenuInputProcessor_0() CLASS NoMenuInputProcessor
        ::BasicMenuInputProcessor:jinit_BasicMenuInputProcessor_3( BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0(), JR_I32( - ( 1 ) ), NullCanvas_jcls():f_NULL_CANVAS )
        ::initFields_NoMenuInputProcessor()
   RETURN Self

    
METHOD onDownGameKeyEvent_1(l_gameKeyEvent) CLASS NoMenuInputProcessor
    RETURN NIL

    
METHOD onUpGameKeyEvent_1(l_gameKeyEvent) CLASS NoMenuInputProcessor
    RETURN NIL

    
METHOD onMotionGestureEvent_1(l_motionGestureEvent) CLASS NoMenuInputProcessor
    RETURN NIL



