// Generated Code Do Not Modify
// package org.allbinary.game.input.resource
#include "hbclass.ch"

CREATE CLASS TouchButtonDowngradeResource INHERIT TouchButtonResource
   MESSAGE initFields_TouchButtonDowngradeResource METHOD jm1()
   MESSAGE jinit_TouchButtonDowngradeResource_0 METHOD jm2()
ENDCLASS

CREATE CLASS TouchButtonDowngradeResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonDowngradeResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonDowngradeResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonDowngradeResource_jstatics
    ::f_instance := TouchButtonDowngradeResource():jinit_TouchButtonDowngradeResource_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonDowngradeResource
   TouchButtonDowngradeResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonDowngradeResource_jstatics
        RETURN TouchButtonDowngradeResource_jcls():f_instance

    
METHOD jm2() CLASS TouchButtonDowngradeResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_downgrade_64_by_64.png", e"/touch_button_downgrade_hint_64_by_64.png" )
        ::initFields_TouchButtonDowngradeResource()
   RETURN Self



