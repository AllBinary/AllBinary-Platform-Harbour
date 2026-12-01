// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthBarFactory INHERIT JObject
   METHOD initFields_HealthBarFactory()
   METHOD jinit_HealthBarFactory_0()
   METHOD getInstance_4(l_layerInterface, l_healthInterface, l_location, l_direction)
ENDCLASS

CREATE CLASS HealthBarFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthBarFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthBarFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthBarFactory_jstatics
   RETURN Self

METHOD initFields_HealthBarFactory() CLASS HealthBarFactory
   HealthBarFactory_jcls()
   RETURN Self

METHOD jinit_HealthBarFactory_0() CLASS HealthBarFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HealthBarFactory()
   RETURN Self

    
METHOD getInstance_4(l_layerInterface, l_healthInterface, l_location, l_direction) CLASS HealthBarFactory
   LOCAL l_featuredAnimationInterfaceFact_0e08d13740, l_healthBarAnimationInterfaceFactory
        IF OpenGLFeatureUtil_jcls():getInstance_0():isAnyThreed_0()
            l_featuredAnimationInterfaceFact_0e08d13740 := FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0()
            l_healthBarAnimationInterfaceFactory := l_featuredAnimationInterfaceFact_0e08d13740:get_1( Health_jcls():f_NAME )
            RETURN HealthBar():jinit_HealthBar_4( l_layerInterface, l_healthInterface, l_healthBarAnimationInterfaceFactory:getInstanceByLocation_2( l_layerInterface, l_location ), l_direction )
        ELSE
            RETURN HealthBar():jinit_HealthBar_4( l_layerInterface, l_healthInterface, HealthBarTwodAnimation():jinit_HealthBarTwodAnimation_2( l_layerInterface, l_location ), l_direction )
        ENDIF
    RETURN NIL



