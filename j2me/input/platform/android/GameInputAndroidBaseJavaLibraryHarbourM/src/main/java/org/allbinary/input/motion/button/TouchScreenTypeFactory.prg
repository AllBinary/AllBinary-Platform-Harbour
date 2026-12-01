// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchScreenTypeFactory INHERIT JObject
   METHOD initFields_TouchScreenTypeFactory()
   METHOD jinit_TouchScreenTypeFactory_0()
   METHOD update_1(l_activity)
ENDCLASS

CREATE CLASS TouchScreenTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchScreenTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchScreenTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchScreenTypeFactory_jstatics
    ::f_instance := TouchScreenTypeFactory():jinit_TouchScreenTypeFactory_0()
   RETURN Self

METHOD initFields_TouchScreenTypeFactory() CLASS TouchScreenTypeFactory
   TouchScreenTypeFactory_jcls()
   RETURN Self

METHOD jinit_TouchScreenTypeFactory_0() CLASS TouchScreenTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchScreenTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchScreenTypeFactory_jstatics
        RETURN TouchScreenTypeFactory_jcls():f_instance

    
METHOD update_1(l_activity) CLASS TouchScreenTypeFactory
   LOCAL l_commonStrings, l_touchScreenFactory, l_touchScreenTypesFactory, l_configuration, l_touchScreen
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_touchScreenFactory := TouchScreenFactory_jcls():getInstance_0()
        l_touchScreenTypesFactory := TouchScreenTypesFactory_jcls():getInstance_0()
        l_configuration := l_activity:getResources_0():getConfiguration_0()
        l_touchScreen := l_configuration:f_touchscreen
        IF ( JR_Eq( l_touchScreen, Configuration_jcls():f_TOUCHSCREEN_FINGER ) )
            l_touchScreenFactory:setTouchScreenType_1( l_touchScreenTypesFactory:f_FINGER )
            IF ( ! l_touchScreenFactory:isTouch_0() )
                PreLogUtil_jcls():put_3( e"Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", Self, l_commonStrings:f_PROCESS )
                l_touchScreenFactory:setTouch_1( .T. )
            ENDIF
        ELSEIF ( JR_Eq( l_touchScreen, Configuration_jcls():f_TOUCHSCREEN_STYLUS ) )
            l_touchScreenFactory:setTouchScreenType_1( l_touchScreenTypesFactory:f_STYLUS )
            IF ( ! l_touchScreenFactory:isTouch_0() )
                PreLogUtil_jcls():put_3( e"Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", Self, l_commonStrings:f_PROCESS )
                l_touchScreenFactory:setTouch_1( .T. )
            ENDIF
        ELSEIF ( JR_Eq( l_touchScreen, Configuration_jcls():f_TOUCHSCREEN_NOTOUCH ) )
            l_touchScreenFactory:setTouchScreenType_1( l_touchScreenTypesFactory:f_NOTOUCH )
        ELSEIF ( JR_Eq( l_touchScreen, Configuration_jcls():f_TOUCHSCREEN_UNDEFINED ) )
            l_touchScreenFactory:setTouchScreenType_1( l_touchScreenTypesFactory:f_UNDEFINED )
        ENDIF
    RETURN NIL



