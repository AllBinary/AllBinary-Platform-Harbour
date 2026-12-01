// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonTurnLeftResource INHERIT TouchButtonResource
   MESSAGE initFields_TouchButtonTurnLeftResource METHOD jm1()
   METHOD jinit_TouchButtonTurnLeftResource_0()
ENDCLASS

CREATE CLASS TouchButtonTurnLeftResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonTurnLeftResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonTurnLeftResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonTurnLeftResource_jstatics
    ::f_instance := TouchButtonTurnLeftResource():jinit_TouchButtonTurnLeftResource_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonTurnLeftResource
   TouchButtonTurnLeftResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonTurnLeftResource_jstatics
        RETURN TouchButtonTurnLeftResource_jcls():f_instance

    
METHOD jinit_TouchButtonTurnLeftResource_0() CLASS TouchButtonTurnLeftResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_turn_left_arrow_64_by_64.png", e"/touch_button_turn_left_arrow_hint_64_by_64.png" )
        ::initFields_TouchButtonTurnLeftResource()
   RETURN Self



