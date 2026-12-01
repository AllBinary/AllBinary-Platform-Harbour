// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS TouchFeatureFactory INHERIT JObject
   VAR f_TOUCH_ENABLED
   VAR f_SHOW_SCREEN_BUTTONS
   VAR f_AUTO_HIDE_SHOW_SCREEN_BUTTONS
   VAR f_HIDE_SCREEN_BUTTONS
   METHOD initFields_TouchFeatureFactory()
   METHOD jinit_TouchFeatureFactory_0()
ENDCLASS

CREATE CLASS TouchFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchFeatureFactory_jstatics
    ::f_instance := TouchFeatureFactory():jinit_TouchFeatureFactory_0()
   RETURN Self

METHOD initFields_TouchFeatureFactory() CLASS TouchFeatureFactory
   TouchFeatureFactory_jcls()
    ::f_TOUCH_ENABLED := TouchFeature():jinit_TouchFeature_1( e"Touch Enabled" )
    ::f_SHOW_SCREEN_BUTTONS := TouchFeature():jinit_TouchFeature_1( e"Show" )
    ::f_AUTO_HIDE_SHOW_SCREEN_BUTTONS := TouchFeature():jinit_TouchFeature_1( e"Auto Hide (One Level)" )
    ::f_HIDE_SCREEN_BUTTONS := TouchFeature():jinit_TouchFeature_1( e"Hide" )
   RETURN Self

    
METHOD getInstance_0() CLASS TouchFeatureFactory_jstatics
        RETURN TouchFeatureFactory_jcls():f_instance

    
METHOD jinit_TouchFeatureFactory_0() CLASS TouchFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchFeatureFactory()
   RETURN Self



