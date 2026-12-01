// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS BaseImageAnimationFactory INHERIT JObject
   VAR f_animationFactoryImageScaleUtil
   VAR f_image
   VAR f_animationBehaviorFactory
   VAR f_sequenceArray
   VAR f_animationFactoryInitializationVisitor
   VAR f_scaleProperties
   METHOD initFields_BaseImageAnimationFactory()
   METHOD jifaces()
   METHOD jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD getImage_0()
   METHOD getSequenceArray_0()
   METHOD setInitialScale_1(l_scaleProperties)
   MESSAGE getAnimationFactoryInitializationVisitorP_0 METHOD jm1()
   METHOD getScalePropertiesP_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS BaseImageAnimationFactory_jstatics
   METHOD jclinit()
   METHOD createFactoryBase_5(l_image, l_sequenceArray, l_width, l_height, l_animationBehaviorFactory)
ENDCLASS

FUNCTION BaseImageAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseImageAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseImageAnimationFactory_jstatics
   RETURN Self

METHOD initFields_BaseImageAnimationFactory() CLASS BaseImageAnimationFactory
   BaseImageAnimationFactory_jcls()
    ::f_animationFactoryImageScaleUtil := AnimationFactoryImageScaleUtil_jcls():getInstance_0()
    ::f_scaleProperties := ScaleProperties_jcls():f_instance
   RETURN Self

METHOD jifaces() CLASS BaseImageAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD createFactoryBase_5(l_image, l_sequenceArray, l_width, l_height, l_animationBehaviorFactory) CLASS BaseImageAnimationFactory_jstatics
        RETURN BaseImageAnimationFactory():jinit_BaseImageAnimationFactory_7( l_image, l_sequenceArray, l_width, l_height, 0, 0, l_animationBehaviorFactory )

    
METHOD jinit_BaseImageAnimationFactory_7(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) CLASS BaseImageAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BaseImageAnimationFactory()
        Self:f_animationFactoryInitializationVisitor := AnimationFactoryInitializationVisitor():jinit_AnimationFactoryInitializa_affca0256f()
        Self:f_image := l_image
        Self:f_animationFactoryInitializationVisitor:f_width := l_width
        Self:f_animationFactoryInitializationVisitor:f_height := l_height
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
        Self:f_sequenceArray := l_sequenceArray
        Self:f_animationFactoryInitializationVisitor:f_dx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_dy := l_dy
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS BaseImageAnimationFactory
        RETURN NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( l_instanceId )

    
METHOD getImage_0() CLASS BaseImageAnimationFactory
        RETURN Self:f_image

    
METHOD getSequenceArray_0() CLASS BaseImageAnimationFactory
        RETURN Self:f_sequenceArray

    
METHOD setInitialScale_1(l_scaleProperties) CLASS BaseImageAnimationFactory
        Self:f_scaleProperties := l_scaleProperties
        IF Self:f_scaleProperties:f_shouldScale
            Self:f_scaleProperties:f_scaleWidth := JR_D2I( (JR_F32( JR_F32( Self:f_animationFactoryInitializationVisitor:f_width ) * Self:f_scaleProperties:f_scaleX )) )
            Self:f_scaleProperties:f_scaleHeight := JR_D2I( (JR_F32( JR_F32( Self:f_animationFactoryInitializationVisitor:f_height ) * Self:f_scaleProperties:f_scaleY )) )
        ELSE
        ENDIF
    RETURN NIL

    
METHOD jm1() CLASS BaseImageAnimationFactory
        RETURN Self:f_animationFactoryInitializationVisitor

    
METHOD getScalePropertiesP_0() CLASS BaseImageAnimationFactory
        RETURN Self:f_scaleProperties

    
METHOD toString_0() CLASS BaseImageAnimationFactory
   LOCAL l_commonSeps, l_commonLabels, l_stringBuffer
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::JObject:toString_0() )
        l_stringBuffer:append_1( l_commonLabels:f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( Self:f_image:getHeight_0() )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_animationFactoryInitializationVisitor:toString_0() )
        RETURN l_stringBuffer:toString_0()



