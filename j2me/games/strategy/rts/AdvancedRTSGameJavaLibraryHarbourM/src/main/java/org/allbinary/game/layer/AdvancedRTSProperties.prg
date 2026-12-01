// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AdvancedRTSProperties INHERIT JObject
   VAR f_shakeListener
   VAR f_vibration
   VAR f_duration INIT 0
   VAR f_waypointBehaviorBase
   METHOD initFields_AdvancedRTSProperties()
   METHOD jinit_AdvancedRTSProperties_4(l_shakeListener, l_vibration, l_duration, l_waypointBehaviorBase)
ENDCLASS

CREATE CLASS AdvancedRTSProperties_jstatics
   METHOD jclinit()
   METHOD createPropertiesSimulated_0()
   METHOD createProperties_0()
ENDCLASS

FUNCTION AdvancedRTSProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvancedRTSProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvancedRTSProperties_jstatics
   RETURN Self

METHOD initFields_AdvancedRTSProperties() CLASS AdvancedRTSProperties
   AdvancedRTSProperties_jcls()
   RETURN Self

    
METHOD createPropertiesSimulated_0() CLASS AdvancedRTSProperties_jstatics
        RETURN AdvancedRTSProperties():jinit_AdvancedRTSProperties_4( NoShakeAnimationListener_jcls():f_NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration_jcls():f_NO_VIBRATION, 0, WaypointBehaviorBase():jinit_WaypointBehaviorBase_0() )

    
METHOD createProperties_0() CLASS AdvancedRTSProperties_jstatics
        RETURN AdvancedRTSProperties():jinit_AdvancedRTSProperties_4( ShakeAnimationListenerFactory_jcls():getInstance_0(), AllBinaryVibration_jcls():getInstance_0(), ( GameConfigurationCentral_jcls():getInstance_0():f_VIBRATION:getValue_0():intValue_0() * 100 ), WaypointBehaviorBase():jinit_WaypointBehaviorBase_0() )

    
METHOD jinit_AdvancedRTSProperties_4(l_shakeListener, l_vibration, l_duration, l_waypointBehaviorBase) CLASS AdvancedRTSProperties
   ::JObject:jinit_JObject_0()
   ::initFields_AdvancedRTSProperties()
        Self:f_shakeListener := l_shakeListener
        Self:f_vibration := l_vibration
        Self:f_duration := l_duration
        Self:f_waypointBehaviorBase := l_waypointBehaviorBase
   RETURN Self



