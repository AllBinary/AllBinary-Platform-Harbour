// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS DecalAnimationInterfaceFactory INHERIT JObject
   MESSAGE initFields_DecalAnimationInterfaceFactory METHOD jm1()
   MESSAGE jinit_DecalAnimationInterfaceFactory_0 METHOD jm2()
   METHOD getAnimationFactory_2(l_basicGameResources, l_basicColor)
ENDCLASS

CREATE CLASS DecalAnimationInterfaceFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DecalAnimationInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DecalAnimationInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DecalAnimationInterfaceFactory_jstatics
    ::f_instance := DecalAnimationInterfaceFactory():jinit_DecalAnimationInterfaceFactory_0()
   RETURN Self

METHOD jm1() CLASS DecalAnimationInterfaceFactory
   DecalAnimationInterfaceFactory_jcls()
   RETURN Self

METHOD jm2() CLASS DecalAnimationInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DecalAnimationInterfaceFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS DecalAnimationInterfaceFactory_jstatics
        RETURN DecalAnimationInterfaceFactory_jcls():f_instance

    
METHOD getAnimationFactory_2(l_basicGameResources, l_basicColor) CLASS DecalAnimationInterfaceFactory
   LOCAL l_animationInterfaceFactoryInterface
        l_animationInterfaceFactoryInterface := NIL
        IF ( JR_Eq( l_basicColor, BasicColorFactory_jcls():getInstance_0():f_RED ) )
            l_animationInterfaceFactoryInterface := FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( l_basicGameResources:f_RESOURCE )
        ELSE
            l_animationInterfaceFactoryInterface := NullRotationAnimationFactory_jcls():getFactoryInstance_0()
        ENDIF
        RETURN l_animationInterfaceFactoryInterface



