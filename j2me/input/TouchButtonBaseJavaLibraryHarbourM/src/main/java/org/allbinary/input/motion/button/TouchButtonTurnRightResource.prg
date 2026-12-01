// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonTurnRightResource INHERIT TouchButtonResource
   MESSAGE initFields_TouchButtonTurnRightResource METHOD jm1()
   MESSAGE jinit_TouchButtonTurnRightResource_0 METHOD jm2()
ENDCLASS

CREATE CLASS TouchButtonTurnRightResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonTurnRightResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonTurnRightResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonTurnRightResource_jstatics
    ::f_instance := TouchButtonTurnRightResource():jinit_TouchButtonTurnRightResource_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonTurnRightResource
   TouchButtonTurnRightResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonTurnRightResource_jstatics
        RETURN TouchButtonTurnRightResource_jcls():f_instance

    
METHOD jm2() CLASS TouchButtonTurnRightResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_turn_right_arrow_64_by_64.png", e"/touch_button_turn_right_arrow_hint_64_by_64.png" )
        ::initFields_TouchButtonTurnRightResource()
   RETURN Self



