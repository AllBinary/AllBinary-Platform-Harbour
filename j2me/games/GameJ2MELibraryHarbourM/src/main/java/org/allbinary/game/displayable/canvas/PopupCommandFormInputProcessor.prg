// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS PopupCommandFormInputProcessor INHERIT CommandFormInputProcessor
   MESSAGE initFields_PopupCommandFormInputProcessor METHOD jm1()
   MESSAGE jinit_PopupCommandFormInputProcessor_5 METHOD jm2(l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form, l_popupMenuInputProcessor)
   METHOD processInput_1(l_key)
   METHOD processMotionInput_1(l_motionGestureEvent)
ENDCLASS

CREATE CLASS PopupCommandFormInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PopupCommandFormInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PopupCommandFormInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PopupCommandFormInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS PopupCommandFormInputProcessor
   PopupCommandFormInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form, l_popupMenuInputProcessor) CLASS PopupCommandFormInputProcessor
        ::CommandFormInputProcessor:jinit_CommandFormInputProcessor_4( l_gameKeyEventList, l_playerInputId, l_gameCanvas, l_form )
        ::initFields_PopupCommandFormInputProcessor()
   RETURN Self

    
METHOD processInput_1(l_key) CLASS PopupCommandFormInputProcessor
        RETURN ::CommandFormInputProcessor:processInput_1( l_key )

    
METHOD processMotionInput_1(l_motionGestureEvent) CLASS PopupCommandFormInputProcessor
        ::CommandFormInputProcessor:processMotionInput_1( l_motionGestureEvent )
    RETURN NIL



