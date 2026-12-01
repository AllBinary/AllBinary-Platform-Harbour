// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS Animation INHERIT JObject
   VAR f_basicSetColorUtil
   VAR f_basicColor
   VAR f_colorP INIT 0
   VAR f_changeBasicColorP
   VAR f_changeColorP INIT 0
   VAR f_alphaP INIT 0
   METHOD initFields_Animation()
   METHOD jifaces()
   METHOD jinit_Animation_0()
   METHOD setAlpha_1(l_alpha)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
   METHOD isThreed_0()
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
   METHOD setBackgroundBasicColorP_1(l_basicColor)
   METHOD getChangeBasicColor_0()
   METHOD changeBasicColor_1(l_basicColor)
   METHOD getChangeColor_0()
   METHOD getColor_0()
   METHOD setScale_2(l_scaleX, l_scaleY)
   METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY)
   METHOD set_1(l_gl)
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
ENDCLASS

CREATE CLASS Animation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Animation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Animation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Animation_jstatics
   RETURN Self

METHOD initFields_Animation() CLASS Animation
   Animation_jcls()
    ::f_basicSetColorUtil := BasicColorSetUtil_jcls():getInstance_0()
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
    ::f_changeBasicColorP := BasicColorFactory_jcls():getInstance_0():f_NULL_COLOR
   RETURN Self

METHOD jifaces() CLASS Animation
   RETURN " AnimationInterface OpenGLSurfaceChangedInterface " + ::JObject:jifaces()

    
METHOD jinit_Animation_0() CLASS Animation
   ::JObject:jinit_JObject_0()
   ::initFields_Animation()
   RETURN Self

    
METHOD setAlpha_1(l_alpha) CLASS Animation
        Self:f_alphaP := l_alpha
    RETURN NIL

    
METHOD nextFrame_0() CLASS Animation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS Animation
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS Animation
    RETURN NIL

    
METHOD isThreed_0() CLASS Animation
        RETURN .F.

    
METHOD getBasicColorP_0() CLASS Animation
        RETURN Self:f_basicColor

    
METHOD setBasicColorP_1(l_basicColor) CLASS Animation
        Self:f_basicColor := l_basicColor
        Self:f_colorP := Self:f_basicColor:intValue_0()
    RETURN NIL

    
METHOD setBackgroundBasicColorP_1(l_basicColor) CLASS Animation
    RETURN NIL

    
METHOD getChangeBasicColor_0() CLASS Animation
        RETURN Self:f_changeBasicColorP

    
METHOD changeBasicColor_1(l_basicColor) CLASS Animation
        Self:f_changeBasicColorP := l_basicColor
        Self:f_changeColorP := Self:f_changeBasicColorP:intValue_0()
    RETURN NIL

    
METHOD getChangeColor_0() CLASS Animation
        RETURN Self:f_changeColorP

    
METHOD getColor_0() CLASS Animation
        RETURN Self:f_colorP

    
METHOD setScale_2(l_scaleX, l_scaleY) CLASS Animation
    RETURN NIL

    
METHOD setMaxScale_2(l_maxScaleX, l_maxScaleY) CLASS Animation
    RETURN NIL

    
METHOD set_1(l_gl) CLASS Animation
    RETURN NIL

    
METHOD setDx_1(l_dx) CLASS Animation
    RETURN NIL

    
METHOD getDx_0() CLASS Animation
        RETURN 0

    
METHOD setDy_1(l_dy) CLASS Animation
    RETURN NIL

    
METHOD getDy_0() CLASS Animation
        RETURN 0



