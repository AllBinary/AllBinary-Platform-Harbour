// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchScreenFactory INHERIT JObject
   VAR f_multiTouch INIT .F.
   VAR f_touch INIT .F.
   VAR f_touchScreenType
   METHOD initFields_TouchScreenFactory()
   METHOD jinit_TouchScreenFactory_0()
   METHOD isMultiTouch_0()
   METHOD setTouch_1(l_touch)
   METHOD isTouch_0()
   METHOD getTouchScreenType_0()
ENDCLASS

CREATE CLASS TouchScreenFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchScreenFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchScreenFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchScreenFactory_jstatics
    ::f_SINGLETON := TouchScreenFactory():jinit_TouchScreenFactory_0()
   RETURN Self

METHOD initFields_TouchScreenFactory() CLASS TouchScreenFactory
   TouchScreenFactory_jcls()
    ::f_touchScreenType := TouchScreenTypesFactory_jcls():getInstance_0():f_NOTOUCH
   RETURN Self

    
METHOD jinit_TouchScreenFactory_0() CLASS TouchScreenFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchScreenFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchScreenFactory_jstatics
        RETURN TouchScreenFactory_jcls():f_SINGLETON

    
METHOD isMultiTouch_0() CLASS TouchScreenFactory
        RETURN Self:f_multiTouch

    
METHOD setTouch_1(l_touch) CLASS TouchScreenFactory
    RETURN NIL

    
METHOD isTouch_0() CLASS TouchScreenFactory
        RETURN Self:f_touch

    
METHOD getTouchScreenType_0() CLASS TouchScreenFactory
        RETURN Self:f_touchScreenType



