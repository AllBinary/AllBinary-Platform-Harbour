// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButton INHERIT Paintable
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_touchButtonInput
   VAR f_animationInterface
   VAR f_rawRectangle
   VAR f_xBorder INIT 0
   VAR f_yBorder INIT 0
   VAR f_rectangle
   VAR f_cellPosition
   VAR f_animationX INIT 0
   VAR f_animationY INIT 0
   METHOD initFields_TouchButton()
   METHOD jinit_TouchButton_6(l_touchButtonInput, l_animationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder)
   METHOD paint_1(l_graphics)
   METHOD updateRectangle_0()
   METHOD getCellPositionP_0()
   METHOD getRectangleP_0()
   METHOD getTouchButtonInput_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS TouchButton_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButton_jstatics
   RETURN Self

METHOD initFields_TouchButton() CLASS TouchButton
   TouchButton_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_rectangle := RectangleFactory_jcls():f_SINGLETON
   RETURN Self

    
METHOD jinit_TouchButton_6(l_touchButtonInput, l_animationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) CLASS TouchButton
   ::Paintable:jinit_Paintable_0()
   ::initFields_TouchButton()
        Self:f_touchButtonInput := l_touchButtonInput
        Self:f_animationInterface := l_animationInterface
        Self:f_rawRectangle := l_rawRectangle
        Self:f_cellPosition := l_cellPosition
        Self:f_xBorder := l_xBorder
        Self:f_yBorder := l_yBorder
        ::updateRectangle_0()
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Created: " ):append_1( ::toString_0() ):toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS TouchButton
        Self:f_animationInterface:paintXY_3( l_graphics, ::f_animationX, Self:f_animationY )
    RETURN NIL

    
METHOD updateRectangle_0() CLASS TouchButton
   LOCAL l_x, l_y, l_pointFactory, l_point, jvcN70697, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_x := JR_I32( Self:f_rawRectangle:getWidth_0() * Self:f_cellPosition:getColumn_0() )
            l_y := JR_I32( Self:f_rawRectangle:getHeight_0() * Self:f_cellPosition:getRow_0() )
            l_pointFactory := PointFactory_jcls():getInstance_0()
            Self:f_rectangle := Rectangle():jinit_Rectangle_3( l_pointFactory:createXY_2( JR_I32( l_x + Self:f_xBorder ), JR_I32( l_y + Self:f_yBorder ) ), Self:f_rawRectangle:getWidth_0(), Self:f_rawRectangle:getHeight_0() )
            l_point := Self:f_rectangle:getPoint_0()
            Self:f_animationX := l_point:getX_0()
            Self:f_animationY := l_point:getY_0()
        RECOVER USING jvcN70697
            IF ValType( jvcN70697 ) != "C"
                jvcN70697 := JR_Caught( jvcN70697 )
                IF JR_InstanceOf( jvcN70697, "Exception" )
                l_e := jvcN70697
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"updateRectangle", l_e )
                ELSE
                    Break( jvcN70697 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getCellPositionP_0() CLASS TouchButton
        RETURN Self:f_cellPosition

    
METHOD getRectangleP_0() CLASS TouchButton
        RETURN Self:f_rectangle

    
METHOD getTouchButtonInput_0() CLASS TouchButton
        RETURN Self:f_touchButtonInput

    
METHOD toString_0() CLASS TouchButton
   LOCAL l_stringBuffer, l_stringUtil
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_stringBuffer:append_1( e"TouchButton: " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_rectangle ) )
        l_stringBuffer:append_1( e" CellPosition: " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_cellPosition ) )
        l_stringBuffer:append_1( e" xBorder: " )
        l_stringBuffer:appendint_1( Self:f_xBorder )
        l_stringBuffer:append_1( e" yBorder: " )
        l_stringBuffer:appendint_1( Self:f_yBorder )
        RETURN l_stringBuffer:toString_0()



