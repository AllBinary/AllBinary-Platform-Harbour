// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryScreenRelationalImageAn_e900a869aa INHERIT BaseImageAnimationFactory
   VAR f_lastImage
   MESSAGE initFields_AllBinaryScreenRelati_28ed5acf7e METHOD jm1()
   MESSAGE jinit_AllBinaryScreenRelationalI_461c790318 METHOD jm2(l_image, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
ENDCLASS

CREATE CLASS AllBinaryScreenRelationalImageAn_e900a869aa_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryScreenRelationalImageAn_e900a869aa_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryScreenRelationalImageAn_e900a869aa_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryScreenRelationalImageAn_e900a869aa_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryScreenRelationalImageAn_e900a869aa
   AllBinaryScreenRelationalImageAn_e900a869aa_jcls()
    ::f_lastImage := NullImage_jcls():f_NULL_IMAGE
   RETURN Self

    
METHOD jm2(l_image, l_animationBehaviorFactory) CLASS AllBinaryScreenRelationalImageAn_e900a869aa
   LOCAL l_androidImageInterface, l_scale
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), 0, 0, 0, 0, l_animationBehaviorFactory )
        ::initFields_AllBinaryScreenRelati_28ed5acf7e()
        IF ( ! JR_Eq( Self:f_lastImage, NullImage_jcls():f_NULL_IMAGE ) )
            l_androidImageInterface := Self:f_lastImage
            l_androidImageInterface:getBitmap_0():recycle_0()
        ENDIF
        l_scale := ScreenRelationalUtil_jcls():getInstance_0():getScaleImage_1( l_image )
        Self:f_lastImage := ImageScaleUtil_jcls():getInstance_0():createImage_5( GameFeatureImageCacheFactory_jcls():getInstance_0(), ::getImage_0(), l_scale, l_scale, .F. )
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS AllBinaryScreenRelationalImageAn_e900a869aa
        RETURN ImageAnimation():jinit_ImageAnimation_2( Self:f_lastImage, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )



