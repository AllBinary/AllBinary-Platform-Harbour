// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchScreenTypesFactory INHERIT JObject
   VAR f_FINGER
   VAR f_NOTOUCH
   VAR f_STYLUS
   VAR f_UNDEFINED
   METHOD initFields_TouchScreenTypesFactory()
   METHOD jinit_TouchScreenTypesFactory_0()
ENDCLASS

CREATE CLASS TouchScreenTypesFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchScreenTypesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchScreenTypesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchScreenTypesFactory_jstatics
    ::f_instance := TouchScreenTypesFactory():jinit_TouchScreenTypesFactory_0()
   RETURN Self

METHOD initFields_TouchScreenTypesFactory() CLASS TouchScreenTypesFactory
   TouchScreenTypesFactory_jcls()
    ::f_FINGER := TouchScreenType():jinit_TouchScreenType_1( e"Finger" )
    ::f_NOTOUCH := TouchScreenType():jinit_TouchScreenType_1( e"No Touch" )
    ::f_STYLUS := TouchScreenType():jinit_TouchScreenType_1( e"Stylus" )
    ::f_UNDEFINED := TouchScreenType():jinit_TouchScreenType_1( e"Undefined" )
   RETURN Self

METHOD jinit_TouchScreenTypesFactory_0() CLASS TouchScreenTypesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchScreenTypesFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchScreenTypesFactory_jstatics
        RETURN TouchScreenTypesFactory_jcls():f_instance



