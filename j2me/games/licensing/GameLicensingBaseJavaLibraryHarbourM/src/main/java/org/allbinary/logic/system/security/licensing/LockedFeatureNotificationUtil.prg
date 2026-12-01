// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LockedFeatureNotificationUtil INHERIT JObject
   VAR f_gameNotificationEvent
   MESSAGE initFields_LockedFeatureNotificationUtil METHOD jm1()
   MESSAGE jinit_LockedFeatureNotificationUtil_0 METHOD jm2()
   METHOD fire_0()
   METHOD fireWithColor_1(l_basicColor)
ENDCLASS

CREATE CLASS LockedFeatureNotificationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LockedFeatureNotificationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LockedFeatureNotificationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LockedFeatureNotificationUtil_jstatics
    ::f_instance := LockedFeatureNotificationUtil():jinit_LockedFeatureNotificationUtil_0()
   RETURN Self

METHOD jm1() CLASS LockedFeatureNotificationUtil
   LockedFeatureNotificationUtil_jcls()
    ::f_gameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, LicenseStrings_jcls():getInstance_0():f_LOCKED, SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 3 ), BasicColorFactory_jcls():getInstance_0():f_RED, BooleanFactory_jcls():getInstance_0():f_FALSE )
   RETURN Self

METHOD jm2() CLASS LockedFeatureNotificationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LockedFeatureNotificationUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS LockedFeatureNotificationUtil_jstatics
        RETURN LockedFeatureNotificationUtil_jcls():f_instance

    
METHOD fire_0() CLASS LockedFeatureNotificationUtil
        PrimaryPlayerQueueFactory_jcls():getInstance_0():add_1( ErrorSound_jcls():getInstance_0() )
        GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_gameNotificationEvent )
    RETURN NIL

    
METHOD fireWithColor_1(l_basicColor) CLASS LockedFeatureNotificationUtil
        PrimaryPlayerQueueFactory_jcls():getInstance_0():add_1( ErrorSound_jcls():getInstance_0() )
        Self:f_gameNotificationEvent:setBasicColorP_1( l_basicColor )
        GameNotificationEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_gameNotificationEvent )
    RETURN NIL



