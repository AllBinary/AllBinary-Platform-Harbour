// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS Layer INHERIT JObject
   VAR f_logUtil
   VAR f_x INIT 0
   VAR f_y INIT 0
   VAR f_z INIT 0
   VAR f_width INIT 0
   VAR f_height INIT 0
   VAR f_visible INIT .F.
   METHOD initFields_Layer()
   METHOD jinit_Layer_2(l_width, l_height)
   METHOD setPosition_3(l_x, l_y, l_z)
   METHOD moveDXY_2(l_dx, l_dy)
   METHOD moveDXYZ_3(l_dx, l_dy, l_dz)
   METHOD getXP_0()
   METHOD getYP_0()
   METHOD getZP_0()
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD getDepth_0()
   METHOD setVisible_1(l_visible)
   METHOD isVisible_0()
   METHOD paint_1(l_graphics)
   METHOD setLayerWidth_1(l_width)
   METHOD setLayerHeight_1(l_height)
   METHOD toStringAppend_1(l_stringBuffer)
ENDCLASS

CREATE CLASS Layer_jstatics
   VAR f_ID
   METHOD jclinit()
ENDCLASS

FUNCTION Layer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Layer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Layer_jstatics
    ::f_ID := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 0 )
   RETURN Self

METHOD initFields_Layer() CLASS Layer
   Layer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_z := 3
    ::f_visible := .T.
   RETURN Self

    
METHOD jinit_Layer_2(l_width, l_height) CLASS Layer
   ::JObject:jinit_JObject_0()
   ::initFields_Layer()
        ::setLayerWidth_1( l_width )
        ::setLayerHeight_1( l_height )
   RETURN Self

    
METHOD setPosition_3(l_x, l_y, l_z) CLASS Layer
        Self:f_x := l_x
        Self:f_y := l_y
        Self:f_z := l_z
    RETURN NIL

    
METHOD moveDXY_2(l_dx, l_dy) CLASS Layer
        Self:f_x := JR_I32( Self:f_x + l_dx )
        Self:f_y := JR_I32( Self:f_y + l_dy )
    RETURN NIL

    
METHOD moveDXYZ_3(l_dx, l_dy, l_dz) CLASS Layer
        Self:f_x := JR_I32( Self:f_x + l_dx )
        Self:f_y := JR_I32( Self:f_y + l_dy )
        Self:f_z := JR_I32( Self:f_z + l_dz )
    RETURN NIL

    
METHOD getXP_0() CLASS Layer
        RETURN Self:f_x

    
METHOD getYP_0() CLASS Layer
        RETURN Self:f_y

    
METHOD getZP_0() CLASS Layer
        RETURN Self:f_z

    
METHOD getWidth_0() CLASS Layer
        RETURN Self:f_width

    
METHOD getHeight_0() CLASS Layer
        RETURN Self:f_height

    
METHOD getDepth_0() CLASS Layer
        RETURN 0

    
METHOD setVisible_1(l_visible) CLASS Layer
        Self:f_visible := l_visible
    RETURN NIL

    
METHOD isVisible_0() CLASS Layer
        RETURN Self:f_visible

    
METHOD paint_1(l_graphics) CLASS Layer
   LOCAL l_commonStrings, l_canvasStrings
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_canvasStrings := CanvasStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( l_commonStrings:f_NOT_IMPLEMENTED, Self, l_canvasStrings:f_PAINT )
    RETURN NIL

    
METHOD setLayerWidth_1(l_width) CLASS Layer
        IF ( l_width < 0 )
            Break( JR_Throwable( IllegalArgumentException():jinit_IllegalArgumentException_0() ) )
        ENDIF
        Self:f_width := l_width
    RETURN NIL

    
METHOD setLayerHeight_1(l_height) CLASS Layer
        IF ( l_height < 0 )
            Break( JR_Throwable( IllegalArgumentException():jinit_IllegalArgumentException_0() ) )
        ENDIF
        Self:f_height := l_height
    RETURN NIL

    
METHOD toStringAppend_1(l_stringBuffer) CLASS Layer
    RETURN NIL



