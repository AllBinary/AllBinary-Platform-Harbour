// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButton INHERIT Paintable
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_touchButtonInput
   VAR f_animationInterface
   VAR f_hintAnimationInterface
   VAR f_rawRectangle
   VAR f_xBorder INIT 0
   VAR f_yBorder INIT 0
   VAR f_rectangleP
   VAR f_cellPositionP
   VAR f_animationX INIT 0
   VAR f_animationY INIT 0
   VAR f_hintAnimationY INIT 0
   METHOD initFields_TouchButton()
   METHOD jinit_TouchButton_7(l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder)
   METHOD paintHint_1(l_graphics)
   METHOD paint_1(l_graphics)
   METHOD updateRectangle_0()
   METHOD getCellPosition_0()
   METHOD getRectangle_0()
   METHOD getTouchButtonInput_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS TouchButton_jstatics
   METHOD jclinit()
   METHOD createButton_6(l_touchButtonInput, l_touchButtonResource, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder)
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
    ::f_rectangleP := RectangleFactory_jcls():f_SINGLETON
   RETURN Self

    
METHOD createButton_6(l_touchButtonInput, l_touchButtonResource, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) CLASS TouchButton_jstatics
        RETURN TouchButton():jinit_TouchButton_7( l_touchButtonInput, FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( l_touchButtonResource:f_RESOURCE ):getInstance_1( 0 ), FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( l_touchButtonResource:f_HINT ):getInstance_1( 0 ), l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder )

    
METHOD jinit_TouchButton_7(l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) CLASS TouchButton
   ::Paintable:jinit_Paintable_0()
   ::initFields_TouchButton()
        Self:f_touchButtonInput := l_touchButtonInput
        Self:f_animationInterface := l_animationInterface
        Self:f_hintAnimationInterface := l_hintAnimationInterface
        Self:f_rawRectangle := l_rawRectangle
        Self:f_cellPositionP := l_cellPosition
        Self:f_xBorder := l_xBorder
        Self:f_yBorder := l_yBorder
        ::updateRectangle_0()
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Created: " ):append_1( ::toString_0() ):toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD paintHint_1(l_graphics) CLASS TouchButton
        Self:f_hintAnimationInterface:paintXY_3( l_graphics, Self:f_animationX, Self:f_hintAnimationY )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS TouchButton
        Self:f_animationInterface:paintXY_3( l_graphics, Self:f_animationX, Self:f_animationY )
    RETURN NIL

    
METHOD updateRectangle_0() CLASS TouchButton
   LOCAL l_pointFactory, l_x, l_y, l_point, jvcN71525, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_pointFactory := PointFactory_jcls():getInstance_0()
            l_x := JR_I32( Self:f_rawRectangle:getWidth_0() * Self:f_cellPositionP:getColumn_0() )
            l_y := JR_I32( Self:f_rawRectangle:getHeight_0() * Self:f_cellPositionP:getRow_0() )
            Self:f_rectangleP := Rectangle():jinit_Rectangle_3( l_pointFactory:createXY_2( JR_I32( l_x + Self:f_xBorder ), JR_I32( l_y + Self:f_yBorder ) ), Self:f_rawRectangle:getWidth_0(), Self:f_rawRectangle:getHeight_0() )
            l_point := Self:f_rectangleP:getPoint_0()
            Self:f_animationX := l_point:getX_0()
            Self:f_animationY := l_point:getY_0()
            Self:f_hintAnimationY := JR_I32( Self:f_animationY - 32 )
        RECOVER USING jvcN71525
            IF ValType( jvcN71525 ) != "C"
                jvcN71525 := JR_Caught( jvcN71525 )
                IF JR_InstanceOf( jvcN71525, "Exception" )
                l_e := jvcN71525
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"updateRectangle", l_e )
                ELSE
                    Break( jvcN71525 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getCellPosition_0() CLASS TouchButton
        RETURN Self:f_cellPositionP

    
METHOD getRectangle_0() CLASS TouchButton
        RETURN Self:f_rectangleP

    
METHOD getTouchButtonInput_0() CLASS TouchButton
        RETURN Self:f_touchButtonInput

    
METHOD toString_0() CLASS TouchButton
   LOCAL l_stringBuffer, l_stringUtil
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_stringBuffer:append_1( e"TouchButton: " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( ::getRectangle_0() ) )
        l_stringBuffer:append_1( e" CellPosition: " )
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_cellPositionP ) )
        l_stringBuffer:append_1( e" xBorder: " )
        l_stringBuffer:appendint_1( Self:f_xBorder )
        l_stringBuffer:append_1( e" yBorder: " )
        l_stringBuffer:appendint_1( Self:f_yBorder )
        RETURN l_stringBuffer:toString_0()



