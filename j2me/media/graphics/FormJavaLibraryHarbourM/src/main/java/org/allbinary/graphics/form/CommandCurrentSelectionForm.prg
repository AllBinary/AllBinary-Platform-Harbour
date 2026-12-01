// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS CommandCurrentSelectionForm INHERIT ScrollCurrentSelectionForm
   VAR f_selectedAnimationArray
   VAR f_unSelectedAnimationArray
   MESSAGE initFields_CommandCurrentSelectionForm METHOD jm1()
   METHOD jifaces()
   METHOD jinit_CommandCurrentSelectionForm_6(l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD initAnimations_0()
   METHOD addAll_1(l_items)
   METHOD addAt_2(l_index, l_item)
   METHOD updateAll_2(l_graphics, l_items)
   METHOD updateAt_2(l_index, l_item)
   METHOD getSelectedCommand_0()
   METHOD append_1(l_item)
   METHOD delete_1(l_itemNum)
   METHOD deleteAll_0()
   METHOD insert_2(l_itemNum, l_item)
   METHOD set_2(l_itemNum, l_item)
   METHOD paint_1(l_graphics)
   METHOD paintItem_5(l_graphics, l_index, l_item, l_x, l_y)
   METHOD paintUnselectedItem_5(l_graphics, l_index, l_item, l_x, l_y)
ENDCLASS

CREATE CLASS CommandCurrentSelectionForm_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CommandCurrentSelectionForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandCurrentSelectionForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandCurrentSelectionForm_jstatics
   RETURN Self

METHOD jm1() CLASS CommandCurrentSelectionForm
   CommandCurrentSelectionForm_jcls()
    ::f_selectedAnimationArray := JR_NewArray( 16, NIL )
    ::f_unSelectedAnimationArray := JR_NewArray( 16, NIL )
   RETURN Self

METHOD jifaces() CLASS CommandCurrentSelectionForm
   RETURN " UpdateMyFontInterface " + ::ScrollCurrentSelectionForm:jifaces()

    
METHOD jinit_CommandCurrentSelectionForm_6(l_title, l_items, l_border, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor) CLASS CommandCurrentSelectionForm
        ::ScrollCurrentSelectionForm:jinit_ScrollCurrentSelectionForm_8( l_title, l_items, ItemPaintableFactory_jcls():getInstance_0(), l_border, JR_I32( - ( 3 ) ), l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_CommandCurrentSelectionForm()
        ::initAnimations_0()
        ::addAll_1( l_items )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS CommandCurrentSelectionForm
        ::updateAll_2( l_graphics, ::getAllitems_0() )
        ::ScrollCurrentSelectionForm:updateMeasurement_1( l_graphics )
    RETURN NIL

    
METHOD initAnimations_0() CLASS CommandCurrentSelectionForm
   LOCAL l_nullAnimation, l_index
        l_nullAnimation := NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 )
        l_index := Len( Self:f_selectedAnimationArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_selectedAnimationArray[ l_index + 1 ] := l_nullAnimation
        ENDDO
        l_index := Len( Self:f_unSelectedAnimationArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_unSelectedAnimationArray[ l_index + 1 ] := l_nullAnimation
        ENDDO
    RETURN NIL

    
METHOD addAll_1(l_items) CLASS CommandCurrentSelectionForm
   LOCAL l_index
        l_index := Len( l_items )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            ::addAt_2( l_index, l_items[ l_index + 1 ] )
        ENDDO
    RETURN NIL

    
METHOD addAt_2(l_index, l_item) CLASS CommandCurrentSelectionForm
   LOCAL l_basicColorFactory, l_buttonColor, l_selectedButtonColor, l_width, l_height, l_adjustedBorder, l_offset, l_rectWidth, l_rectHeight
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        l_buttonColor := l_basicColorFactory:f_TRANSPARENT_GREY
        l_selectedButtonColor := l_basicColorFactory:f_TRANSPARENT_RED
        l_width := l_item:getMinimumWidth_0()
        l_height := l_item:getMinimumHeight_0()
        l_adjustedBorder := 3
        l_offset := ( - ( (( Self:f_halfBorder + l_adjustedBorder )) ) )
        l_rectWidth := ( ( l_width + Self:f_border ) - l_adjustedBorder )
        l_rectHeight := ( ( l_height + Self:f_border ) - l_adjustedBorder )
        IF ( J2MEUtil_jcls():isJ2ME_0() .OR. J2MEUtil_jcls():isHTML_0() )
            Self:f_selectedAnimationArray[ l_index + 1 ] := RectangleAdjustedAnimation():jinit_RectangleAdjustedAnimation_5( l_rectWidth, l_rectHeight, l_offset, l_offset, l_selectedButtonColor )
        ELSE
            Self:f_selectedAnimationArray[ l_index + 1 ] := RectangleFilledAdjustedAnimation():jinit_RectangleFilledAdjustedAnimation_5( l_rectWidth, l_rectHeight, l_offset, l_offset, l_selectedButtonColor )
        ENDIF
        l_adjustedBorder := 4
        IF ( J2MEUtil_jcls():isJ2ME_0() .OR. J2MEUtil_jcls():isHTML_0() )
            Self:f_unSelectedAnimationArray[ l_index + 1 ] := RectangleAdjustedAnimation():jinit_RectangleAdjustedAnimation_5( l_rectWidth, l_rectHeight, l_offset, l_offset, l_buttonColor )
        ELSE
            Self:f_unSelectedAnimationArray[ l_index + 1 ] := RectangleFilledAdjustedAnimation():jinit_RectangleFilledAdjustedAnimation_5( l_rectWidth, l_rectHeight, l_offset, l_offset, l_buttonColor )
        ENDIF
    RETURN NIL

    
METHOD updateAll_2(l_graphics, l_items) CLASS CommandCurrentSelectionForm
   LOCAL l_index
        l_index := Len( l_items )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_items[ l_index + 1 ]:preMeasurement_1( l_graphics )
            ::updateAt_2( l_index, l_items[ l_index + 1 ] )
        ENDDO
    RETURN NIL

    
METHOD updateAt_2(l_index, l_item) CLASS CommandCurrentSelectionForm
   LOCAL l_basicColorFactory, l_buttonColor, l_selectedButtonColor, l_width, l_height, l_adjustedBorder, l_offset, l_rectWidth, l_rectHeight, l_rectangleAdjustedAnimation
        l_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
        l_buttonColor := l_basicColorFactory:f_TRANSPARENT_GREY
        l_selectedButtonColor := l_basicColorFactory:f_TRANSPARENT_RED
        l_width := l_item:getMinimumWidth_0()
        l_height := l_item:getMinimumHeight_0()
        l_adjustedBorder := 3
        l_offset := ( - ( (( Self:f_halfBorder + l_adjustedBorder )) ) )
        l_rectWidth := ( ( l_width + Self:f_border ) - l_adjustedBorder )
        l_rectHeight := ( ( l_height + Self:f_border ) - l_adjustedBorder )
        IF ( J2MEUtil_jcls():isJ2ME_0() .OR. J2MEUtil_jcls():isHTML_0() )
            l_rectangleAdjustedAnimation := Self:f_selectedAnimationArray[ l_index + 1 ]
            l_rectangleAdjustedAnimation:setWidth_1( l_rectWidth )
            l_rectangleAdjustedAnimation:setHeight_1( l_rectHeight )
            l_rectangleAdjustedAnimation:setOffsetX_1( l_offset )
            l_rectangleAdjustedAnimation:setOffsetY_1( l_offset )
            l_rectangleAdjustedAnimation:setBasicColorP_1( l_selectedButtonColor )
        ELSE
            l_rectangleAdjustedAnimation := Self:f_selectedAnimationArray[ l_index + 1 ]
            l_rectangleAdjustedAnimation:setWidth_1( l_rectWidth )
            l_rectangleAdjustedAnimation:setHeight_1( l_rectHeight )
            l_rectangleAdjustedAnimation:setOffsetX_1( l_offset )
            l_rectangleAdjustedAnimation:setOffsetY_1( l_offset )
            l_rectangleAdjustedAnimation:setBasicColorP_1( l_selectedButtonColor )
        ENDIF
        l_adjustedBorder := 4
        IF ( J2MEUtil_jcls():isJ2ME_0() .OR. J2MEUtil_jcls():isHTML_0() )
            l_rectangleAdjustedAnimation := Self:f_unSelectedAnimationArray[ l_index + 1 ]
            l_rectangleAdjustedAnimation:setWidth_1( l_rectWidth )
            l_rectangleAdjustedAnimation:setHeight_1( l_rectHeight )
            l_rectangleAdjustedAnimation:setOffsetX_1( l_offset )
            l_rectangleAdjustedAnimation:setOffsetY_1( l_offset )
            l_rectangleAdjustedAnimation:setBasicColorP_1( l_buttonColor )
        ELSE
            l_rectangleAdjustedAnimation := Self:f_unSelectedAnimationArray[ l_index + 1 ]
            l_rectangleAdjustedAnimation:setWidth_1( l_rectWidth )
            l_rectangleAdjustedAnimation:setHeight_1( l_rectHeight )
            l_rectangleAdjustedAnimation:setOffsetX_1( l_offset )
            l_rectangleAdjustedAnimation:setOffsetY_1( l_offset )
            l_rectangleAdjustedAnimation:setBasicColorP_1( l_buttonColor )
        ENDIF
    RETURN NIL

    
METHOD getSelectedCommand_0() CLASS CommandCurrentSelectionForm
   LOCAL l_index, l_commandTextItem
        l_index := ::ScrollCurrentSelectionForm:getSelectedIndex_0()
        l_commandTextItem := ::get_1( l_index )
        RETURN l_commandTextItem:getCommand_0()

    
METHOD append_1(l_item) CLASS CommandCurrentSelectionForm
   LOCAL l_result
        l_result := ::ScrollCurrentSelectionForm:append_1( l_item )
        ::addAt_2( l_result, l_item )
        RETURN l_result

    
METHOD delete_1(l_itemNum) CLASS CommandCurrentSelectionForm
        ::ScrollCurrentSelectionForm:delete_1( l_itemNum )
    RETURN NIL

    
METHOD deleteAll_0() CLASS CommandCurrentSelectionForm
        ::initAnimations_0()
        ::ScrollCurrentSelectionForm:deleteAll_0()
    RETURN NIL

    
METHOD insert_2(l_itemNum, l_item) CLASS CommandCurrentSelectionForm
        ::ScrollCurrentSelectionForm:insert_2( l_itemNum, l_item )
    RETURN NIL

    
METHOD set_2(l_itemNum, l_item) CLASS CommandCurrentSelectionForm
        ::ScrollCurrentSelectionForm:set_2( l_itemNum, l_item )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS CommandCurrentSelectionForm
        Self:f_myFontProcessor:process_1( l_graphics )
        ::ScrollCurrentSelectionForm:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintItem_5(l_graphics, l_index, l_item, l_x, l_y) CLASS CommandCurrentSelectionForm
        Self:f_selectedAnimationArray[ l_index + 1 ]:paintXY_3( l_graphics, l_x, l_y )
        RETURN ::ScrollCurrentSelectionForm:paintItem_5( l_graphics, l_index, l_item, l_x, l_y )

    
METHOD paintUnselectedItem_5(l_graphics, l_index, l_item, l_x, l_y) CLASS CommandCurrentSelectionForm
        Self:f_unSelectedAnimationArray[ l_index + 1 ]:paintXY_3( l_graphics, l_x, l_y )
        RETURN ::ScrollCurrentSelectionForm:paintUnselectedItem_5( l_graphics, l_index, l_item, l_x, l_y )



