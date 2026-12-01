// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS CustomTextAnimation INHERIT TextAnimation
   VAR f_fontDebugFactory
   VAR f_fontSize INIT 0
   VAR f_font
   VAR f_lastText
   VAR f_hasChanged INIT .F.
   VAR f_textWidth INIT 0
   METHOD initFields_CustomTextAnimation()
   METHOD jifaces()
   METHOD jinit_CustomTextAnimation_3(l_text, l_fontSize, l_animationBehavior)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD setScale_2(l_scaleX, l_scaleY)
   METHOD setTextWithOnMeasure_2(l_text, l_textChangeListener)
   METHOD setText_1(l_text)
   METHOD getText_0()
   METHOD getWidth_0()
   METHOD getFontHeight_0()
ENDCLASS

CREATE CLASS CustomTextAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomTextAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTextAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTextAnimation_jstatics
   RETURN Self

METHOD initFields_CustomTextAnimation() CLASS CustomTextAnimation
   CustomTextAnimation_jcls()
    ::f_fontDebugFactory := FontDebugFactory_jcls():getInstance_0()
    ::f_lastText := StringUtil_jcls():getInstance_0():f_INIT_STRING
    ::f_hasChanged := .T.
   RETURN Self

METHOD jifaces() CLASS CustomTextAnimation
   RETURN " TextInterface " + ::TextAnimation:jifaces()

    
METHOD jinit_CustomTextAnimation_3(l_text, l_fontSize, l_animationBehavior) CLASS CustomTextAnimation
        ::TextAnimation:jinit_TextAnimation_2( l_text, l_animationBehavior )
        ::initFields_CustomTextAnimation()
        Self:f_fontSize := l_fontSize
        Self:f_font := Font_jcls():getFont_3( Font_jcls():f_FACE_SYSTEM, Font_jcls():f_STYLE_PLAIN, l_fontSize )
   RETURN Self

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CustomTextAnimation
   LOCAL l_existingFont
        Self:f_myFontProcessor:process_1( l_graphics )
        l_existingFont := l_graphics:getFont_0()
        Self:f_fontDebugFactory:setFont_2( Self:f_font, l_graphics )
        ::TextAnimation:paintXYNoUpdate_3( l_graphics, l_x, l_y )
        Self:f_fontDebugFactory:setFont_2( l_existingFont, l_graphics )
    RETURN NIL

    
METHOD setScale_2(l_scaleX, l_scaleY) CLASS CustomTextAnimation
        IF ( l_scaleX != l_scaleY )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
        ENDIF
        Self:f_hasChanged := .T.
        Self:f_font := Font_jcls():getFont_3( Font_jcls():f_FACE_SYSTEM, Font_jcls():f_STYLE_PLAIN, JR_D2I( (JR_F32( JR_F32( Self:f_fontSize ) * l_scaleX )) ) )
    RETURN NIL

    
METHOD setTextWithOnMeasure_2(l_text, l_textChangeListener) CLASS CustomTextAnimation
        ::TextAnimation:setTextWithOnMeasure_2( l_text, l_textChangeListener )
    RETURN NIL

    
METHOD setText_1(l_text) CLASS CustomTextAnimation
        IF ( ! JR_Eq( Self:f_lastText, l_text ) )
            Self:f_hasChanged := .T.
            Self:f_lastText := l_text
            ::TextAnimation:setText_1( l_text )
        ENDIF
    RETURN NIL

    
METHOD getText_0() CLASS CustomTextAnimation
        RETURN Self:f_lastText

    
METHOD getWidth_0() CLASS CustomTextAnimation
        IF Self:f_hasChanged
            Self:f_textWidth := Self:f_font:stringWidth_1( Self:f_textArrayP[ 1 ] )
            Self:f_hasChanged := .F.
        ENDIF
        RETURN Self:f_textWidth

    
METHOD getFontHeight_0() CLASS CustomTextAnimation
        RETURN Self:f_font:getHeight_0()



