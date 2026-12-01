// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonStrafeRightResource INHERIT TouchButtonResource
   MESSAGE initFields_TouchButtonStrafeRightResource METHOD jm1()
   MESSAGE jinit_TouchButtonStrafeRightResource_0 METHOD jm2()
ENDCLASS

CREATE CLASS TouchButtonStrafeRightResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonStrafeRightResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonStrafeRightResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonStrafeRightResource_jstatics
    ::f_instance := TouchButtonStrafeRightResource():jinit_TouchButtonStrafeRightResource_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonStrafeRightResource
   TouchButtonStrafeRightResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonStrafeRightResource_jstatics
        RETURN TouchButtonStrafeRightResource_jcls():f_instance

    
METHOD jm2() CLASS TouchButtonStrafeRightResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_strafe_right_arrow_64_by_64.png", e"/touch_button_strafe_right_arrow_hint_64_by_64.png" )
        ::initFields_TouchButtonStrafeRightResource()
   RETURN Self



