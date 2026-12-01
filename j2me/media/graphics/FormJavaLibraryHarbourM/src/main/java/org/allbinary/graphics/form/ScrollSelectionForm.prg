// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollSelectionForm INHERIT PaintableForm
   VAR f_rectangleCollisionUtil
   VAR f_border INIT 0
   VAR f_halfBorder INIT 0
   VAR f_buttonBasicColor
   VAR f_scrollSelectionFormFormTypeIte_ceb432e51c
   VAR f_formTypeItemIndexDx
   VAR f_paintable
   VAR f_adjustedExtraBorder INIT 0
   METHOD initFields_ScrollSelectionForm()
   METHOD jinit_ScrollSelectionForm_7(l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD init_2(l_rectangle, l_formType)
   METHOD paintItemHorizontal_5(l_graphics, l_index, l_item, l_x, l_y)
   METHOD paintItemVertical_5(l_graphics, l_index, l_item, l_x, l_y)
   METHOD paintItemTempHorizontal_5(l_graphics, l_index, l_item, l_x, l_y)
   METHOD getSelectedIndexForPointHorizontalDx_4(l_index, l_item, l_dx, l_dy)
   METHOD getSelectedIndexForPointVerticalDx_4(l_index, l_item, l_dx, l_dy)
   METHOD getSelectedIndexForPointTempHorizontalDx_4(l_index, l_item, l_dx, l_dy)
   METHOD append_1(l_item)
   METHOD getSelectedItem_1(l_point)
   METHOD getItemIndex_1(l_item)
   METHOD getStartIndex_0()
   METHOD getSelectedIndexForPoint_1(l_point)
   METHOD processInputKey_1(l_gameKeyCode)
   METHOD isInForm_1(l_point)
   METHOD paintItem_5(l_graphics, l_index, l_item, l_x, l_y)
   METHOD paintUnselectedItem_5(l_graphics, l_index, l_item, l_x, l_y)
   METHOD getDiffX_1(l_item)
   METHOD getDx_0()
   METHOD getDy_0()
   METHOD setButtonBasicColor_1(l_buttonBasicColor)
   METHOD getButtonBasicColor_0()
ENDCLASS

CREATE CLASS ScrollSelectionForm_jstatics
   VAR f_NULL_SCROLL_SELECTION_FORM
   VAR f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM
   VAR f_INSIDE_FORM INIT e" inside form"
   VAR f_IS_IN_FORM INIT e"isInForm"
   VAR f_GET_SELECTED_INDEX INIT e"getSelectedIndexForPoint"
   METHOD jclinit()
   METHOD createForm_6(l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD getNullScrollSelectionForm_0()
   MESSAGE getNullScrollSelectionFormHorizontal_0 METHOD jm1()
ENDCLASS

FUNCTION ScrollSelectionForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollSelectionForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollSelectionForm_jstatics
    ::f_NULL_SCROLL_SELECTION_FORM := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
    ::f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_ScrollSelectionForm() CLASS ScrollSelectionForm
   ScrollSelectionForm_jcls()
    ::f_rectangleCollisionUtil := RectangleCollisionUtil_jcls():getInstance_0()
    ::f_scrollSelectionFormFormTypeIte_ceb432e51c := ItemIndexPaintable_jcls():getInstance_0()
    ::f_formTypeItemIndexDx := ItemIndexDx_jcls():getInstance_0()
    ::f_paintable := ItemPaintableFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD createForm_6(l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ScrollSelectionForm_jstatics
   LOCAL jvrv, jvx := "", l_commonStrings, l_logUtil, jvcN80208, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( l_formPaintableFactory, ItemPaintableFactory_jcls():getInstance_0() ) )
                jvrv := ScrollSelectionForm():jinit_ScrollSelectionForm_7( l_title, l_items, l_formPaintableFactory, l_border, JR_I32( - ( 3 ) ), l_backgroundBasicColor, l_foregroundBasicColor )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_logUtil:putF_3( l_commonStrings:f_EXCEPTION, l_logUtil, l_commonStrings:f_EXCEPTION )
                jvrv := PaintableForm_jcls():getNullPaintableForm_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN80208
            IF ValType( jvcN80208 ) != "C"
                jvcN80208 := JR_Caught( jvcN80208 )
                IF JR_InstanceOf( jvcN80208, "Exception" )
                l_e := jvcN80208
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, l_logUtil, l_commonStrings:f_EXCEPTION, l_e )
            RETURN PaintableForm_jcls():getNullPaintableForm_0()
                ELSE
                    Break( jvcN80208 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getNullScrollSelectionForm_0() CLASS ScrollSelectionForm_jstatics
        IF ( JR_Eq( ScrollSelectionForm_jcls():f_NULL_SCROLL_SELECTION_FORM, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            ScrollSelectionForm_jcls():f_NULL_SCROLL_SELECTION_FORM := ScrollSelectionForm_jcls():createForm_6( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, JR_NewArray( 0, NIL ), ItemPaintableFactory_jcls():getInstance_0(), 0, BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        ENDIF
        RETURN ScrollSelectionForm_jcls():f_NULL_SCROLL_SELECTION_FORM

    
METHOD jm1() CLASS ScrollSelectionForm_jstatics
        IF ( JR_Eq( ScrollSelectionForm_jcls():f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            ScrollSelectionForm_jcls():f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM := ScrollSelectionForm_jcls():createForm_6( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, JR_NewArray( 0, NIL ), ItemPaintableFactory_jcls():getInstance_0(), 0, BasicColorFactory_jcls():getInstance_0():f_BLACK, BasicColorFactory_jcls():getInstance_0():f_WHITE )
        ENDIF
        RETURN ScrollSelectionForm_jcls():f_NULL_SCROLL_SELECTION_HORIZONTAL_FORM

    
METHOD jinit_ScrollSelectionForm_7(l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ScrollSelectionForm
        ::PaintableForm:jinit_PaintableForm_4( l_title, l_items, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_ScrollSelectionForm()
        Self:f_adjustedExtraBorder := l_adjustedExtraBorder
        Self:f_buttonBasicColor := l_foregroundBasicColor
        Self:f_border := l_border
        Self:f_halfBorder := (hb_bitShift( l_border, - hb_bitAnd( 1, 31 ) ))
        Self:f_paintable := l_formPaintableFactory:getInstanceItemPaintable_1( Self )
   RETURN Self

    
METHOD init_2(l_rectangle, l_formType) CLASS ScrollSelectionForm
   LOCAL l_formTypeFactory
        ::PaintableForm:init_2( l_rectangle, l_formType )
        l_formTypeFactory := FormTypeFactory_jcls():getInstance_0()
        IF ( JR_Eq( l_formType, l_formTypeFactory:f_HORIZONTAL_FORM ) )
            Self:f_scrollSelectionFormFormTypeIte_ceb432e51c := ScrollSelectionFormHorizontalPaintable():jinit_ScrollSelectionFormHorizon_57e7cee42d( Self )
            Self:f_formTypeItemIndexDx := ScrollSelectionFormHorizontalDx():jinit_ScrollSelectionFormHorizontalDx_1( Self )
        ELSEIF ( JR_Eq( l_formType, l_formTypeFactory:f_VERTICAL_CENTER_FORM ) )
            Self:f_scrollSelectionFormFormTypeIte_ceb432e51c := ScrollSelectionFormVerticalPaintable():jinit_ScrollSelectionFormVerticalPaintable_1( Self )
            Self:f_formTypeItemIndexDx := ScrollSelectionFormVericalDx():jinit_ScrollSelectionFormVericalDx_1( Self )
        ELSEIF ( JR_Eq( l_formType, l_formTypeFactory:f_TEMP_HORIZONTAL_FORM ) )
            Self:f_scrollSelectionFormFormTypeIte_ceb432e51c := ScrollSelectionFormTempHorizontalPaintable():jinit_ScrollSelectionFormTempHor_c01de1c139( Self )
            Self:f_formTypeItemIndexDx := ScrollSelectionFormTempHorizontalDx():jinit_ScrollSelectionFormTempHorizontalDx_1( Self )
        ELSEIF ( JR_Eq( l_formType, l_formTypeFactory:f_NULL_FORM_TYPE ) )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( l_formTypeFactory:f_UNK ) ) )
        ENDIF
    RETURN NIL

    
METHOD paintItemHorizontal_5(l_graphics, l_index, l_item, l_x, l_y) CLASS ScrollSelectionForm
   LOCAL l_width
        l_width := l_item:getMinimumWidth_0()
        RETURN JR_I32( JR_I32( l_x + l_width ) + Self:f_border )

    
METHOD paintItemVertical_5(l_graphics, l_index, l_item, l_x, l_y) CLASS ScrollSelectionForm
   LOCAL l_height
        l_height := l_item:getMinimumHeight_0()
        RETURN JR_I32( JR_I32( l_y + l_height ) + Self:f_border )

    
METHOD paintItemTempHorizontal_5(l_graphics, l_index, l_item, l_x, l_y) CLASS ScrollSelectionForm
        RETURN 0

    
METHOD getSelectedIndexForPointHorizontalDx_4(l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionForm
        RETURN JR_I32( l_dx - Self:f_halfBorder )

    
METHOD getSelectedIndexForPointVerticalDx_4(l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionForm
        RETURN JR_I32( l_dx + ::getDiffX_1( l_item ) )

    
METHOD getSelectedIndexForPointTempHorizontalDx_4(l_index, l_item, l_dx, l_dy) CLASS ScrollSelectionForm
        RETURN JR_I32( l_dx + ::getDiffX_1( l_item ) )

    
METHOD append_1(l_item) CLASS ScrollSelectionForm
        RETURN ::PaintableForm:append_1( l_item )

    
METHOD getSelectedItem_1(l_point) CLASS ScrollSelectionForm
   LOCAL l_index
        l_index := ::getSelectedIndexForPoint_1( l_point )
        IF ( l_index != JR_I32( - ( 1 ) ) )
            RETURN ::get_1( l_index )
        ELSE
            RETURN ABCustomItem_jcls():getNullInstance_0()
        ENDIF
    RETURN NIL

    
METHOD getItemIndex_1(l_item) CLASS ScrollSelectionForm
   LOCAL l_nextItem, l_size, l_index, jvforN84426
        l_nextItem := NIL
        l_size := ::size_0()
        l_index := 0
        jvforN84426 := .T.
        DO WHILE IIF( jvforN84426, ( jvforN84426 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextItem := ::get_1( l_index )
            IF ( JR_Eq( l_nextItem, l_item ) )
                RETURN l_index
            ENDIF
        ENDDO
        RETURN JR_I32( - ( 1 ) )

    
METHOD getStartIndex_0() CLASS ScrollSelectionForm
        RETURN 0

    
METHOD getSelectedIndexForPoint_1(l_point) CLASS ScrollSelectionForm
   LOCAL l_start, l_size, l_dx, l_dy, l_formTypeFactory, l_commonLabels, l_stringBuffer, l_item, l_width, l_height, l_diffX, l_index, jvforN85390
        l_start := ::getStartIndex_0()
        l_size := ::size_0()
        l_dx := ::getDx_0()
        l_dy := ::getDy_0()
        l_formTypeFactory := FormTypeFactory_jcls():getInstance_0()
        l_commonLabels := CommonLabels_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_commonLabels:f_START_LABEL )
        l_stringBuffer:appendint_1( l_start )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( l_commonLabels:f_TOTAL_LABEL )
        l_stringBuffer:appendint_1( l_size )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ScrollSelectionForm_jcls():f_GET_SELECTED_INDEX )
        l_item := NIL
        l_width := 0
        l_height := 0
        l_diffX := 0
        l_index := l_start
        jvforN85390 := .T.
        DO WHILE IIF( jvforN85390, ( jvforN85390 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := ::get_1( l_index )
            l_width := l_item:getMinimumWidth_0()
            l_height := l_item:getMinimumHeight_0()
            l_diffX := Self:f_formTypeItemIndexDx:getDx_4( l_index, l_item, l_dx, l_dy )
            IF Self:f_rectangleCollisionUtil:isInside_6( l_diffX, JR_I32( l_dy - Self:f_halfBorder ), JR_I32( JR_I32( l_diffX + l_width ) + Self:f_border ), JR_I32( JR_I32( JR_I32( l_dy + l_height ) + Self:f_halfBorder ) + 1 ), l_point:getX_0(), l_point:getY_0() )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( l_commonLabels:f_ITEM_LABEL )
                l_stringBuffer:append_1( l_item:getLabel_0() )
                l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
                l_stringBuffer:append_1( l_commonLabels:f_INDEX_LABEL )
                l_stringBuffer:appendint_1( l_index )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ScrollSelectionForm_jcls():f_GET_SELECTED_INDEX )
                RETURN l_index
            ENDIF
            IF ( JR_Eq( Self:f_formType, l_formTypeFactory:f_HORIZONTAL_FORM ) )
                l_dx := JR_I32( JR_I32( l_dx + l_width ) + Self:f_border )
                IF ( l_dx > Self:f_rectangle:getMaxX_0() )
                    EXIT
                ENDIF
            ELSEIF ( JR_Eq( Self:f_formType, l_formTypeFactory:f_VERTICAL_CENTER_FORM ) )
                l_dy := JR_I32( JR_I32( l_dy + l_height ) + Self:f_border )
                IF ( l_dy > Self:f_rectangle:getMaxY_0() )
                    EXIT
                ENDIF
            ELSEIF ( JR_Eq( Self:f_formType, l_formTypeFactory:f_NULL_FORM_TYPE ) )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( l_formTypeFactory:f_UNK ) ) )
            ENDIF
        ENDDO
        RETURN JR_I32( - ( 1 ) )

    
METHOD processInputKey_1(l_gameKeyCode) CLASS ScrollSelectionForm
   LOCAL l_formTypeFactory, l_index, l_max
        l_formTypeFactory := FormTypeFactory_jcls():getInstance_0()
        IF ( ::size_0() == 0 )
            RETURN JR_I32( - ( 1 ) )
        ENDIF
        l_index := ::getSelectedIndex_0()
        IF ( ( JR_Eq( Self:f_formType, l_formTypeFactory:f_HORIZONTAL_FORM ) ) .OR. ( JR_Eq( Self:f_formType, l_formTypeFactory:f_TEMP_HORIZONTAL_FORM ) ) )
            IF ( JR_Eq( l_gameKeyCode, Canvas_jcls():f_RIGHT ) )
                l_index++
            ELSEIF ( JR_Eq( l_gameKeyCode, Canvas_jcls():f_LEFT ) )
                l_index--
            ENDIF
        ELSEIF ( JR_Eq( Self:f_formType, l_formTypeFactory:f_VERTICAL_CENTER_FORM ) )
            IF ( JR_Eq( l_gameKeyCode, Canvas_jcls():f_DOWN ) )
                l_index++
            ELSEIF ( JR_Eq( l_gameKeyCode, Canvas_jcls():f_UP ) )
                l_index--
            ENDIF
        ELSEIF ( JR_Eq( Self:f_formType, l_formTypeFactory:f_NULL_FORM_TYPE ) )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( l_formTypeFactory:f_UNK ) ) )
        ENDIF
        l_max := JR_I32( ::size_0() - 1 )
        IF ( l_index < 0 )
            ::setSelectedIndex_1( 0 )
        ELSEIF ( l_index > l_max )
            ::setSelectedIndex_1( l_max )
        ELSE
            ::setSelectedIndex_1( l_index )
        ENDIF
        RETURN JR_I32( - ( 1 ) )

    
METHOD isInForm_1(l_point) CLASS ScrollSelectionForm
        IF Self:f_rectangleCollisionUtil:isInside_6( Self:f_x, ( Self:f_y - Self:f_halfBorder ), JR_I32( Self:f_rectangle:getMaxX_0() + Self:f_border ), JR_I32( Self:f_rectangle:getMaxY_0() + Self:f_border ), l_point:getX_0(), l_point:getY_0() )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( StringUtil_jcls():getInstance_0():toString_1( l_point ) ):append_1( ScrollSelectionForm_jcls():f_INSIDE_FORM ):toString_0(), Self, ScrollSelectionForm_jcls():f_IS_IN_FORM )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD paintItem_5(l_graphics, l_index, l_item, l_x, l_y) CLASS ScrollSelectionForm
   LOCAL l_width, l_height, l_adjustedBorder
        l_item:paintXY_3( l_graphics, l_x, l_y )
        l_width := l_item:getMinimumWidth_0()
        l_height := l_item:getMinimumHeight_0()
        l_graphics:setColor_1( ::getButtonBasicColor_0():intValue_0() )
        l_adjustedBorder := 3
        l_graphics:drawRect_4( JR_I32( JR_I32( l_x - Self:f_halfBorder ) - l_adjustedBorder ), JR_I32( JR_I32( l_y - Self:f_halfBorder ) - l_adjustedBorder ), JR_I32( JR_I32( l_width + Self:f_border ) + Self:f_adjustedExtraBorder ), JR_I32( JR_I32( l_height + Self:f_border ) + Self:f_adjustedExtraBorder ) )
        RETURN Self:f_scrollSelectionFormFormTypeIte_ceb432e51c:paint_5( l_graphics, l_index, l_item, l_x, l_y )

    
METHOD paintUnselectedItem_5(l_graphics, l_index, l_item, l_x, l_y) CLASS ScrollSelectionForm
        l_graphics:setColor_1( ::getButtonBasicColor_0():intValue_0() )
        l_item:paintUnselected_3( l_graphics, l_x, l_y )
        RETURN Self:f_scrollSelectionFormFormTypeIte_ceb432e51c:paint_5( l_graphics, l_index, l_item, l_x, l_y )

    
METHOD getDiffX_1(l_item) CLASS ScrollSelectionForm
        RETURN 0

    
METHOD getDx_0() CLASS ScrollSelectionForm
        RETURN Self:f_x

    
METHOD getDy_0() CLASS ScrollSelectionForm
        RETURN Self:f_y

    
METHOD setButtonBasicColor_1(l_buttonBasicColor) CLASS ScrollSelectionForm
        Self:f_buttonBasicColor := l_buttonBasicColor
    RETURN NIL

    
METHOD getButtonBasicColor_0() CLASS ScrollSelectionForm
        RETURN Self:f_buttonBasicColor



