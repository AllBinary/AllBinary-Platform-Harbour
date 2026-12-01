// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonReverseResource INHERIT TouchButtonResource
   MESSAGE initFields_TouchButtonReverseResource METHOD jm1()
   METHOD jinit_TouchButtonReverseResource_0()
ENDCLASS

CREATE CLASS TouchButtonReverseResource_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchButtonReverseResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonReverseResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonReverseResource_jstatics
    ::f_instance := TouchButtonReverseResource():jinit_TouchButtonReverseResource_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonReverseResource
   TouchButtonReverseResource_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonReverseResource_jstatics
        RETURN TouchButtonReverseResource_jcls():f_instance

    
METHOD jinit_TouchButtonReverseResource_0() CLASS TouchButtonReverseResource
        ::TouchButtonResource:jinit_TouchButtonResource_2( e"/touch_button_reverse_64_by_64.png", e"/touch_button_reverse_hint_64_by_64.png" )
        ::initFields_TouchButtonReverseResource()
   RETURN Self



