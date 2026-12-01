// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS FillAnimation INHERIT IndexedAnimation
   VAR f_pixelBuffer
   VAR f_width INIT 0
   VAR f_height INIT 0
   METHOD initFields_FillAnimation()
   METHOD jinit_FillAnimation_4(l_pixelBuffer, l_width, l_height, l_animationBehavior)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD changeBasicColor_1(l_basicColor)
   METHOD setAlpha_1(l_alpha)
   METHOD setScale_2(l_scaleX, l_scaleY)
   METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY)
   METHOD updateModifiers_0()
   METHOD paint_1(l_g)
ENDCLASS

CREATE CLASS FillAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FillAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FillAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FillAnimation_jstatics
   RETURN Self

METHOD initFields_FillAnimation() CLASS FillAnimation
   FillAnimation_jcls()
   RETURN Self

    
METHOD jinit_FillAnimation_4(l_pixelBuffer, l_width, l_height, l_animationBehavior) CLASS FillAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_FillAnimation()
        Self:f_width := 100
        Self:f_height := 100
        Self:f_pixelBuffer := l_pixelBuffer
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS FillAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ( ::getBasicColorP_0() == NIL ) .OR. ( ::getBasicColorP_0():intValue_0() != l_basicColor:intValue_0() ) )
            l_changed := .T.
        ENDIF
        ::IndexedAnimation:setBasicColorP_1( l_basicColor )
        IF l_changed
            ::updateModifiers_0()
        ENDIF
    RETURN NIL

    
METHOD changeBasicColor_1(l_basicColor) CLASS FillAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ( ::getChangeBasicColor_0() == NIL ) .OR. ( ::getChangeBasicColor_0():intValue_0() != l_basicColor:intValue_0() ) )
            l_changed := .T.
        ENDIF
        ::IndexedAnimation:changeBasicColor_1( l_basicColor )
        IF l_changed
            ::updateModifiers_0()
        ENDIF
    RETURN NIL

    
METHOD setAlpha_1(l_alpha) CLASS FillAnimation
   LOCAL l_changed
        l_changed := .F.
        IF ( ! JR_Eq( Self:f_alphaP, l_alpha ) )
            l_changed := .T.
        ENDIF
        ::IndexedAnimation:setAlpha_1( l_alpha )
        IF l_changed
            ::updateModifiers_0()
        ENDIF
    RETURN NIL

    
METHOD setScale_2(l_scaleX, l_scaleY) CLASS FillAnimation
    RETURN NIL

    
METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY) CLASS FillAnimation
    RETURN NIL

    
METHOD updateModifiers_0() CLASS FillAnimation
    RETURN NIL

    
METHOD paint_1(l_g) CLASS FillAnimation
        l_g:drawRGB_8( ::f_pixelBuffer, 0, ::f_width, 0, 0, ::f_width, ::f_height, .T. )
    RETURN NIL



