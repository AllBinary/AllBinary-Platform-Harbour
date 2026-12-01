// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS CustomTextAnimationFactory INHERIT JObject
   VAR f_logUtil
   VAR f_animationBehaviorFactory
   VAR f_basicColor
   VAR f_text
   VAR f_initScaleHeight INIT 0
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_font
   VAR f_scaleProperties
   MESSAGE initFields_CustomTextAnimationFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_CustomTextAnimationFactory_3(l_text, l_fontSize, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD setInitialScale_1(l_scaleProperties)
   METHOD getWidth_0()
   METHOD getHeight_0()
ENDCLASS

CREATE CLASS CustomTextAnimationFactory_jstatics
   METHOD jclinit()
   METHOD createDXY_5(l_text, l_fontSize, l_dx, l_dy, l_animationBehaviorFactory)
ENDCLASS

FUNCTION CustomTextAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTextAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTextAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CustomTextAnimationFactory
   CustomTextAnimationFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_BLACK
    ::f_dx := 0
    ::f_dy := 0
   RETURN Self

METHOD jifaces() CLASS CustomTextAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD createDXY_5(l_text, l_fontSize, l_dx, l_dy, l_animationBehaviorFactory) CLASS CustomTextAnimationFactory_jstatics
   LOCAL l_customTextAnimationFactory
        l_customTextAnimationFactory := CustomTextAnimationFactory():jinit_CustomTextAnimationFactory_3( l_text, l_fontSize, l_animationBehaviorFactory )
        l_customTextAnimationFactory:f_dx := l_dx
        l_customTextAnimationFactory:f_dy := l_dy
        RETURN l_customTextAnimationFactory

    
METHOD jinit_CustomTextAnimationFactory_3(l_text, l_fontSize, l_animationBehaviorFactory) CLASS CustomTextAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CustomTextAnimationFactory()
        Self:f_scaleProperties := ScaleProperties():jinit_ScaleProperties_0()
        Self:f_text := l_text
        Self:f_scaleProperties:f_scaleHeight := JR_I32( l_fontSize - (JR_IDiv( l_fontSize, 4 )) )
        Self:f_initScaleHeight := Self:f_scaleProperties:f_scaleHeight
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
        Self:f_font := Font_jcls():getFont_3( Font_jcls():f_FACE_SYSTEM, Font_jcls():f_STYLE_PLAIN, Self:f_initScaleHeight )
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS CustomTextAnimationFactory
   LOCAL l_customTextAnimation
        l_customTextAnimation := NIL
        IF ( ( Self:f_dx != 0 ) .OR. ( Self:f_dy != 0 ) )
            l_customTextAnimation := AdjustCustomTextAnimation():jinit_AdjustCustomTextAnimation_5( Self:f_text, Self:f_scaleProperties:f_scaleHeight, Self:f_dx, Self:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            l_customTextAnimation := CustomTextAnimation():jinit_CustomTextAnimation_3( Self:f_text, Self:f_scaleProperties:f_scaleHeight, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
        l_customTextAnimation:setBasicColorP_1( Self:f_basicColor )
        RETURN l_customTextAnimation

    
METHOD setInitialScale_1(l_scaleProperties) CLASS CustomTextAnimationFactory
    RETURN NIL

    
METHOD getWidth_0() CLASS CustomTextAnimationFactory
        RETURN Self:f_font:stringWidth_1( Self:f_text )

    
METHOD getHeight_0() CLASS CustomTextAnimationFactory
        RETURN Self:f_font:getHeight_0()



