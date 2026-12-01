// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryArrayImageRotationAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_imageArray
   VAR f_angleIncrement INIT 0
   MESSAGE initFields_AllBinaryArrayImageRo_a80e445c77 METHOD jm1()
   MESSAGE jinit_AllBinaryArrayImageRotatio_26d079d854 METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory)
   METHOD init_0()
   METHOD initDXY_2(l_dx, l_dy)
   METHOD getInstance_1(l_instanceId)
   METHOD setImageArray_1(l_imageArray)
   METHOD getAngleIncrement_0()
ENDCLASS

CREATE CLASS AllBinaryArrayImageRotationAnimationFactory_jstatics
   METHOD jclinit()
   MESSAGE createFactory_3 METHOD jm1(l_image, l_dx, l_dy)
   MESSAGE createFactoryA_4 METHOD jm2(l_image, l_dx, l_dy, l_angleIncrement)
ENDCLASS

FUNCTION AllBinaryArrayImageRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryArrayImageRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryArrayImageRotationAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryArrayImageRotationAnimationFactory
   AllBinaryArrayImageRotationAnimationFactory_jcls()
    ::f_imageArray := NullImage_jcls():f_NULL_IMAGE_ARRAY
   RETURN Self

    
METHOD jm1(l_image, l_dx, l_dy) CLASS AllBinaryArrayImageRotationAnimationFactory_jstatics
   LOCAL l_arrayImageRotationAnimationFactory
        l_arrayImageRotationAnimationFactory := AllBinaryArrayImageRotationAnimationFactory():jinit_AllBinaryArrayImageRotatio_26d079d854( l_image, l_image:getWidth_0(), l_image:getHeight_0(), JR_IDiv( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, GameConfigurationCentral_jcls():getInstance_0():getGameControlFidelity_0() ), AnimationBehaviorFactory_jcls():getInstance_0() )
        l_arrayImageRotationAnimationFactory:initDXY_2( l_dx, l_dy )
        RETURN l_arrayImageRotationAnimationFactory

    
METHOD jm2(l_image, l_dx, l_dy, l_angleIncrement) CLASS AllBinaryArrayImageRotationAnimationFactory_jstatics
   LOCAL l_arrayImageRotationAnimationFactory
        l_arrayImageRotationAnimationFactory := AllBinaryArrayImageRotationAnimationFactory():jinit_AllBinaryArrayImageRotatio_26d079d854( l_image, l_image:getWidth_0(), l_image:getHeight_0(), l_angleIncrement, AnimationBehaviorFactory_jcls():getInstance_0() )
        l_arrayImageRotationAnimationFactory:initDXY_2( l_dx, l_dy )
        RETURN l_arrayImageRotationAnimationFactory

    
METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory) CLASS AllBinaryArrayImageRotationAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )
        ::initFields_AllBinaryArrayImageRo_a80e445c77()
        Self:f_angleIncrement := l_angleIncrement
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS AllBinaryArrayImageRotationAnimationFactory
        ::setImageArray_1( ImageToRotationImageArrayUtil_jcls():getInstance_0():generate_3( ::getImage_0(), ::getAngleIncrement_0(), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE ) )
    RETURN NIL

    
METHOD initDXY_2(l_dx, l_dy) CLASS AllBinaryArrayImageRotationAnimationFactory
        Self:f_animationFactoryInitializationVisitor:f_dx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_dy := l_dy
        Self:f_animationFactoryInitializationVisitor:f_originalDx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_originalDy := l_dy
    RETURN NIL

    
METHOD getInstance_1(l_instanceId) CLASS AllBinaryArrayImageRotationAnimationFactory
   LOCAL l_scaledImageArray, l_size, l_image, l_index, jvforN74400
        l_scaledImageArray := JR_NewArray( Len( Self:f_imageArray ), NIL )
        l_size := Len( l_scaledImageArray )
        l_image := ::getImage_0()
        l_index := 0
        jvforN74400 := .T.
        DO WHILE IIF( jvforN74400, ( jvforN74400 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_scaledImageArray[ l_index + 1 ] := Self:f_animationFactoryImageScaleUtil:createImage_5( l_image, l_image:getWidth_0(), l_image:getHeight_0(), Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        ENDDO
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            Self:f_animationFactoryImageScaleUtil:processAdjust_1( Self )
            RETURN AdjustedImageArrayRotationAnimation():jinit_AdjustedImageArrayRotationAnimation_6( l_scaledImageArray, AngleInfo_jcls():getInstance_1( JR_I16( ::getAngleIncrement_0() ) ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN ImageArrayRotationAnimation():jinit_ImageArrayRotationAnimation_4( l_scaledImageArray, AngleInfo_jcls():getInstance_1( JR_I16( ::getAngleIncrement_0() ) ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD setImageArray_1(l_imageArray) CLASS AllBinaryArrayImageRotationAnimationFactory
        Self:f_imageArray := l_imageArray
    RETURN NIL

    
METHOD getAngleIncrement_0() CLASS AllBinaryArrayImageRotationAnimationFactory
        RETURN Self:f_angleIncrement



