// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ScrollCurrentSelectionForm INHERIT ScrollSelectionForm
   VAR f_moveForSmallScreen INIT .F.
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_processor
   VAR f_preItemIndexDx
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_maxWidth INIT 0
   MESSAGE initFields_ScrollCurrentSelectionForm METHOD jm1()
   METHOD jifaces()
   METHOD jinit_ScrollCurrentSelectionForm_8(l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD init_2(l_rectangle, l_formType)
   METHOD updateMeasurement_1(l_graphics)
   METHOD processTempHorizontalForm_0()
   METHOD processHorizontalForm_0()
   METHOD processVerticalForm_0()
   METHOD getXTempHorizontalForm_4(l_index, l_item, l_dx, l_dy)
   METHOD getXHorizontalForm_4(l_index, l_item, l_dx, l_dy)
   METHOD getXVerticalForm_4(l_index, l_item, l_dx, l_dy)
   METHOD getDiffX_1(l_item)
   METHOD getDx_0()
   METHOD getDy_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS ScrollCurrentSelectionForm_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollCurrentSelectionForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollCurrentSelectionForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollCurrentSelectionForm_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollCurrentSelectionForm
   ScrollCurrentSelectionForm_jcls()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_processor := Processor_jcls():getInstance_0()
    ::f_preItemIndexDx := ItemIndexDx_jcls():getInstance_0()
    ::f_maxWidth := 0
   RETURN Self

METHOD jifaces() CLASS ScrollCurrentSelectionForm
   RETURN " UpdateMyFontInterface " + ::ScrollSelectionForm:jifaces()

    
METHOD jinit_ScrollCurrentSelectionForm_8(l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_moveForSmallScreen, l_backgroundBasicColor, l_foregroundBasicColor) CLASS ScrollCurrentSelectionForm
        ::ScrollSelectionForm:jinit_ScrollSelectionForm_7( l_title, l_items, l_formPaintableFactory, l_border, l_adjustedExtraBorder, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_ScrollCurrentSelectionForm()
        Self:f_moveForSmallScreen := l_moveForSmallScreen
   RETURN Self

    
METHOD init_2(l_rectangle, l_formType) CLASS ScrollCurrentSelectionForm
   LOCAL l_formTypeFactory
        ::ScrollSelectionForm:init_2( l_rectangle, l_formType )
        l_formTypeFactory := FormTypeFactory_jcls():getInstance_0()
        IF ( JR_Eq( l_formType, l_formTypeFactory:f_TEMP_HORIZONTAL_FORM ) )
            Self:f_processor := TempHorizontalFormProcessor():jinit_TempHorizontalFormProcessor_1( Self )
            Self:f_preItemIndexDx := TempHorizontalItemIndexDx():jinit_TempHorizontalItemIndexDx_1( Self )
        ELSEIF ( JR_Eq( l_formType, l_formTypeFactory:f_HORIZONTAL_FORM ) )
            Self:f_processor := HorizontalFormProcessor():jinit_HorizontalFormProcessor_1( Self )
            Self:f_preItemIndexDx := HorizontalItemIndexDx():jinit_HorizontalItemIndexDx_1( Self )
        ELSEIF ( JR_Eq( l_formType, l_formTypeFactory:f_VERTICAL_CENTER_FORM ) )
            Self:f_processor := VerticalFormProcessor():jinit_VerticalFormProcessor_1( Self )
            Self:f_preItemIndexDx := VerticalItemIndexDx():jinit_VerticalItemIndexDx_1( Self )
        ELSEIF ( JR_Eq( l_formType, l_formTypeFactory:f_NULL_FORM_TYPE ) )
        ELSE
            Self:f_logUtil:putF_3( l_formTypeFactory:f_UNK, Self, Self:f_commonStrings:f_INIT )
        ENDIF
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD updateMeasurement_1(l_graphics) CLASS ScrollCurrentSelectionForm
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD processTempHorizontalForm_0() CLASS ScrollCurrentSelectionForm
        Self:f_dx := ( ( Self:f_x - 30 ) + (hb_bitShift( Self:f_rectangle:getWidth_0(), - hb_bitAnd( 1, 31 ) )) )
        Self:f_dy := Self:f_y
    RETURN NIL

    
METHOD processHorizontalForm_0() CLASS ScrollCurrentSelectionForm
   LOCAL l_size, l_totalWidth, l_item, l_index, jvforN75092, l_maxTitleHeight
        l_size := ::size_0()
        l_totalWidth := 0
        l_item := NIL
        l_index := 0
        jvforN75092 := .T.
        DO WHILE IIF( jvforN75092, ( jvforN75092 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item := ::get_1( l_index )
            l_totalWidth := JR_I32( l_totalWidth + ( l_item:getMinimumWidth_0() + Self:f_border ) )
        ENDDO
        Self:f_dx := ( ( Self:f_x + (hb_bitShift( Self:f_rectangle:getWidth_0(), - hb_bitAnd( 1, 31 ) )) ) - (hb_bitShift( l_totalWidth, - hb_bitAnd( 1, 31 ) )) )
        Self:f_dy := ( Self:f_y + (hb_bitShift( Self:f_rectangle:getHeight_0(), - hb_bitAnd( 1, 31 ) )) )
        IF Self:f_moveForSmallScreen
            l_maxTitleHeight := 175
            IF ( Self:f_dy < l_maxTitleHeight )
                Self:f_dy := l_maxTitleHeight
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD processVerticalForm_0() CLASS ScrollCurrentSelectionForm
   LOCAL l_totalHeight, l_size, l_item2, l_index, jvforN75650, l_maxTitleHeight
        l_totalHeight := 0
        l_size := ::size_0()
        l_item2 := NIL
        l_index := 0
        jvforN75650 := .T.
        DO WHILE IIF( jvforN75650, ( jvforN75650 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_item2 := ::get_1( l_index )
            IF ( Self:f_maxWidth < l_item2:getMinimumWidth_0() )
                Self:f_maxWidth := l_item2:getMinimumWidth_0()
            ENDIF
            l_totalHeight := JR_I32( l_totalHeight + ( l_item2:getMinimumHeight_0() + Self:f_border ) )
        ENDDO
        Self:f_dx := (JR_IDiv( (JR_I32( Self:f_rectangle:getWidth_0() - Self:f_maxWidth )), 2 ))
        IF ( ::size_0() > 0 )
            Self:f_dy := ( Self:f_y + (JR_IDiv( (JR_I32( Self:f_rectangle:getHeight_0() - l_totalHeight )), 2 )) )
            IF Self:f_moveForSmallScreen
                l_maxTitleHeight := 175
                IF ( Self:f_dy < l_maxTitleHeight )
                    Self:f_dy := l_maxTitleHeight
                ENDIF
            ENDIF
        ELSE
            Self:f_dy := Self:f_y
        ENDIF
    RETURN NIL

    
METHOD getXTempHorizontalForm_4(l_index, l_item, l_dx, l_dy) CLASS ScrollCurrentSelectionForm
        RETURN ::getDiffX_1( l_item )

    
METHOD getXHorizontalForm_4(l_index, l_item, l_dx, l_dy) CLASS ScrollCurrentSelectionForm
        RETURN 0

    
METHOD getXVerticalForm_4(l_index, l_item, l_dx, l_dy) CLASS ScrollCurrentSelectionForm
        RETURN ( ::getDiffX_1( l_item ) + Self:f_halfBorder )

    
METHOD getDiffX_1(l_item) CLASS ScrollCurrentSelectionForm
        RETURN (hb_bitShift( (JR_I32( Self:f_maxWidth - l_item:getMinimumWidth_0() )), - hb_bitAnd( 1, 31 ) ))

    
METHOD getDx_0() CLASS ScrollCurrentSelectionForm
        RETURN Self:f_dx

    
METHOD getDy_0() CLASS ScrollCurrentSelectionForm
        RETURN Self:f_dy

    
METHOD paint_1(l_graphics) CLASS ScrollCurrentSelectionForm
   LOCAL l_delta, l_deltaX, l_deltaY, l_size, l_formTypeFactory, l_item, l_index, jvforN77113, l_diffX, jvcN76869, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_processor:process_0()
            l_delta := 0
            l_deltaX := ::getDx_0()
            l_deltaY := ::getDy_0()
            l_size := ::size_0()
            l_formTypeFactory := FormTypeFactory_jcls():getInstance_0()
            l_item := NIL
            l_index := 0
            jvforN77113 := .T.
            DO WHILE IIF( jvforN77113, ( jvforN77113 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_item := ::get_1( l_index )
                l_diffX := Self:f_preItemIndexDx:getDx_4( l_index, l_item, Self:f_dx, Self:f_dy )
                IF ( l_index == ::getSelectedIndex_0() )
                    l_delta := ::paintItem_5( l_graphics, l_index, l_item, JR_I32( l_deltaX + l_diffX ), l_deltaY )
                    Self:f_paintable:paint_4( l_graphics, l_index, JR_I32( l_deltaX + l_diffX ), l_deltaY )
                ELSE
                    l_delta := ::paintUnselectedItem_5( l_graphics, l_index, l_item, JR_I32( l_deltaX + l_diffX ), l_deltaY )
                    Self:f_paintable:paint_4( l_graphics, l_index, JR_I32( l_deltaX + l_diffX ), l_deltaY )
                ENDIF
                IF ( JR_Eq( Self:f_formType, l_formTypeFactory:f_TEMP_HORIZONTAL_FORM ) )
                ELSEIF ( JR_Eq( Self:f_formType, l_formTypeFactory:f_HORIZONTAL_FORM ) )
                    l_deltaX := l_delta
                ELSEIF ( JR_Eq( Self:f_formType, l_formTypeFactory:f_VERTICAL_CENTER_FORM ) )
                    l_deltaY := l_delta
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( l_formTypeFactory:f_UNK ) ) )
                ENDIF
            ENDDO
        RECOVER USING jvcN76869
            IF ValType( jvcN76869 ) != "C"
                jvcN76869 := JR_Caught( jvcN76869 )
                IF JR_InstanceOf( jvcN76869, "Exception" )
                l_e := jvcN76869
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_canvasStrings:f_PAINT, l_e )
                ELSE
                    Break( jvcN76869 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



