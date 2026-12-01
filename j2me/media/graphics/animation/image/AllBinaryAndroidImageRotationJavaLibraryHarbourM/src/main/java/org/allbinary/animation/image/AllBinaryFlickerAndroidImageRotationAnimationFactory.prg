// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryFlickerAndroidImageRota_5cd696140b INHERIT JObject
   VAR f_image
   VAR f_angleIncrement INIT 0
   VAR f_animationBehaviorFactory
   MESSAGE initFields_AllBinaryFlickerAndro_37318d9eb7 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AllBinaryFlickerAndroidIma_fb6d825aa6 METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD getAngleIncrement_0()
   METHOD setImage_1(l_image)
   METHOD getImage_0()
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS AllBinaryFlickerAndroidImageRota_5cd696140b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryFlickerAndroidImageRota_5cd696140b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryFlickerAndroidImageRota_5cd696140b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryFlickerAndroidImageRota_5cd696140b_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryFlickerAndroidImageRota_5cd696140b
   AllBinaryFlickerAndroidImageRota_5cd696140b_jcls()
    ::f_image := NullImage_jcls():f_NULL_IMAGE
   RETURN Self

METHOD jifaces() CLASS AllBinaryFlickerAndroidImageRota_5cd696140b
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory) CLASS AllBinaryFlickerAndroidImageRota_5cd696140b
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryFlickerAndro_37318d9eb7()
        ::setImage_1( l_image )
        Self:f_angleIncrement := l_angleIncrement
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS AllBinaryFlickerAndroidImageRota_5cd696140b
   LOCAL l_image
        l_image := ImageCopyUtil_jcls():getInstance_0():createImage_1( ::getImage_0() )
        RETURN AllBinaryFlickerAndroidImageRota_55e62387ff():jinit_AllBinaryFlickerAndroidIma_5debe6ddf0( ::getImage_0(), l_image, AngleInfo_jcls():getInstance_1( Self:f_angleIncrement ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )

    
METHOD getAngleIncrement_0() CLASS AllBinaryFlickerAndroidImageRota_5cd696140b
        RETURN Self:f_angleIncrement

    
METHOD setImage_1(l_image) CLASS AllBinaryFlickerAndroidImageRota_5cd696140b
        Self:f_image := l_image
    RETURN NIL

    
METHOD getImage_0() CLASS AllBinaryFlickerAndroidImageRota_5cd696140b
        RETURN Self:f_image

    
METHOD setInitialScale_1(l_scaleProperties) CLASS AllBinaryFlickerAndroidImageRota_5cd696140b
    RETURN NIL



