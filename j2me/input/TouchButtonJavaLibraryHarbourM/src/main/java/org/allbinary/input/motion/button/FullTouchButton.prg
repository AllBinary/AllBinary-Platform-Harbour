// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS FullTouchButton INHERIT TouchButton
   METHOD initFields_FullTouchButton()
   METHOD jinit_FullTouchButton_7(l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder)
   METHOD updateRectangle_0()
ENDCLASS

CREATE CLASS FullTouchButton_jstatics
   METHOD jclinit()
   METHOD createButton_6(l_touchButtonInput, l_touchButtonResource, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder)
ENDCLASS

FUNCTION FullTouchButton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FullTouchButton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FullTouchButton_jstatics
   RETURN Self

METHOD initFields_FullTouchButton() CLASS FullTouchButton
   FullTouchButton_jcls()
   RETURN Self

    
METHOD createButton_6(l_touchButtonInput, l_touchButtonResource, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) CLASS FullTouchButton_jstatics
        RETURN FullTouchButton():jinit_FullTouchButton_7( l_touchButtonInput, FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( l_touchButtonResource:f_RESOURCE ):getInstance_1( 0 ), FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( l_touchButtonResource:f_HINT ):getInstance_1( 0 ), l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder )

    
METHOD jinit_FullTouchButton_7(l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder) CLASS FullTouchButton
        ::TouchButton:jinit_TouchButton_7( l_touchButtonInput, l_animationInterface, l_hintAnimationInterface, l_rawRectangle, l_cellPosition, l_xBorder, l_yBorder )
        ::initFields_FullTouchButton()
   RETURN Self

    
METHOD updateRectangle_0() CLASS FullTouchButton
   LOCAL l_pointFactory, l_x, l_y, l_point, jvcN68786, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_pointFactory := PointFactory_jcls():getInstance_0()
            l_x := JR_I32( Self:f_rawRectangle:getWidth_0() * Self:f_cellPositionP:getColumn_0() )
            l_y := JR_I32( Self:f_rawRectangle:getHeight_0() * Self:f_cellPositionP:getRow_0() )
            Self:f_rectangleP := Rectangle():jinit_Rectangle_3( l_pointFactory:createXY_2( l_x, l_y ), ( Self:f_rawRectangle:getWidth_0() + (( 2 * Self:f_xBorder )) ), ( Self:f_rawRectangle:getHeight_0() + (( 2 * Self:f_yBorder )) ) )
            l_point := Self:f_rectangleP:getPoint_0()
            Self:f_animationX := ( l_point:getX_0() + Self:f_xBorder )
            Self:f_animationY := ( l_point:getY_0() + Self:f_yBorder )
            Self:f_hintAnimationY := hb_bitShift( ( Self:f_animationY - Self:f_rectangleP:getHeight_0() ), - hb_bitAnd( 1, 31 ) )
        RECOVER USING jvcN68786
            IF ValType( jvcN68786 ) != "C"
                jvcN68786 := JR_Caught( jvcN68786 )
                IF JR_InstanceOf( jvcN68786, "Exception" )
                l_e := jvcN68786
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"updateRectangle", l_e )
                ELSE
                    Break( jvcN68786 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



