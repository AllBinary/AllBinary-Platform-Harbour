// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS CustomTextBoxIndexedAnimationFactory INHERIT JObject
   VAR f_logUtil
   VAR f_scaleProperties
   VAR f_maxLength INIT 0
   MESSAGE initFields_CustomTextBoxIndexedA_fe9e18d8bb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CustomTextBoxIndexedAnimationFactory_2 METHOD jm2(l_fontSize, l_maxLength)
   METHOD getInstance_1(l_instanceId)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS CustomTextBoxIndexedAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomTextBoxIndexedAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTextBoxIndexedAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTextBoxIndexedAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CustomTextBoxIndexedAnimationFactory
   CustomTextBoxIndexedAnimationFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CustomTextBoxIndexedAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_fontSize, l_maxLength) CLASS CustomTextBoxIndexedAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CustomTextBoxIndexedA_fe9e18d8bb()
        Self:f_scaleProperties := ScaleProperties():jinit_ScaleProperties_0()
        Self:f_scaleProperties:f_scaleHeight := l_fontSize
        Self:f_maxLength := l_maxLength
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS CustomTextBoxIndexedAnimationFactory
   LOCAL l_abToGBUtil, l_abCanvas, l_font, l_customTextBox
        l_abToGBUtil := ABToGBUtil_jcls():getInstance_0()
        l_abCanvas := l_abToGBUtil:f_abCanvas
        l_font := Font_jcls():getFont_3( Font_jcls():f_FACE_SYSTEM, Font_jcls():f_STYLE_PLAIN, Self:f_scaleProperties:f_scaleHeight )
        l_customTextBox := CustomTextBox2():jinit_CustomTextBox2_8( l_abCanvas:getCustomCommandListener_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_maxLength, TextField_jcls():f_ANY, l_font, l_abCanvas:getLayerManager_0():getBackgroundBasicColor_0(), l_abCanvas:getLayerManager_0():getForegroundBasicColor_0() )
        RETURN CustomTextBoxIndexedAnimation():jinit_CustomTextBoxIndexedAnimation_1( l_customTextBox )

    
METHOD setInitialScale_1(l_scaleProperties) CLASS CustomTextBoxIndexedAnimationFactory
   LOCAL l_fontSize
        l_fontSize := Self:f_scaleProperties:f_scaleHeight
        Self:f_scaleProperties := l_scaleProperties
        IF ( Self:f_scaleProperties:f_scaleHeight < 6 )
            Self:f_scaleProperties:f_scaleHeight := l_fontSize
        ENDIF
    RETURN NIL



