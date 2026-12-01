// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS MultipleScrollSelectionHorizontalForm INHERIT ScrollSelectionForm
   VAR f_rectPaintable
   VAR f_multipleScrollSelectionHorizon_8e60f9cd8c
   VAR f_backgroundColor INIT 0
   VAR f_myFontProcessor
   VAR f_logged INIT .F.
   VAR f_fontHeight INIT 0
   MESSAGE initFields_MultipleScrollSelecti_9913d3cfe6 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MultipleScrollSelectionHor_d58ec36544 METHOD jm2(l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD fillRect_1(l_graphics)
   METHOD init_2(l_rectangle, l_formType)
   METHOD updateMeasurement_1(l_graphics)
   METHOD paintHorizontal_5(l_graphics, l_index, l_item, l_dx, l_dy)
   METHOD paintVertical_5(l_graphics, l_index, l_item, l_dx, l_dy)
   METHOD getStartIndex_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS MultipleScrollSelectionHorizontalForm_jstatics
   METHOD jclinit()
   METHOD createForm_7(l_title, l_items, l_rectangle, l_formType, l_border, l_backgroundBasicColor, l_foregroundBasicColor)
ENDCLASS

FUNCTION MultipleScrollSelectionHorizontalForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipleScrollSelectionHorizontalForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipleScrollSelectionHorizontalForm_jstatics
   RETURN Self

METHOD jm1() CLASS MultipleScrollSelectionHorizontalForm
   MultipleScrollSelectionHorizontalForm_jcls()
    ::f_rectPaintable := NullPaintable_jcls():getInstance_0()
    ::f_multipleScrollSelectionHorizon_8e60f9cd8c := ItemIndexPaintable_jcls():getInstance_0()
    ::f_backgroundColor := BasicColorFactory_jcls():getInstance_0():f_TRANSPARENT_GREY:intValue_0()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_logged := .F.
    ::f_fontHeight := 0
   RETURN Self

METHOD jifaces() CLASS MultipleScrollSelectionHorizontalForm
   RETURN " UpdateMyFontInterface " + ::ScrollSelectionForm:jifaces()

    
METHOD createForm_7(l_title, l_items, l_rectangle, l_formType, l_border, l_backgroundBasicColor, l_foregroundBasicColor) CLASS MultipleScrollSelectionHorizontalForm_jstatics
   LOCAL l_scrollSelectionForm
        l_scrollSelectionForm := MultipleScrollSelectionHorizontalForm():jinit_MultipleScrollSelectionHor_d58ec36544( l_title, l_items, ItemPaintableFactory_jcls():getInstance_0(), l_border, l_backgroundBasicColor, l_foregroundBasicColor )
        l_scrollSelectionForm:init_2( l_rectangle, l_formType )
        RETURN l_scrollSelectionForm

    
METHOD jm2(l_title, l_items, l_formPaintableFactory, l_border, l_backgroundBasicColor, l_foregroundBasicColor) CLASS MultipleScrollSelectionHorizontalForm
        ::ScrollSelectionForm:jinit_ScrollSelectionForm_7( l_title, l_items, l_formPaintableFactory, l_border, 3, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_MultipleScrollSelecti_9913d3cfe6()
        IF ( J2MEUtil_jcls():isJ2ME_0() .OR. J2MEUtil_jcls():isHTML_0() )
        ELSE
            Self:f_rectPaintable := MultipleScrollSelectionFormRectPaintable():jinit_MultipleScrollSelectionFor_32237d43dd( Self )
        ENDIF
   RETURN Self

    
METHOD fillRect_1(l_graphics) CLASS MultipleScrollSelectionHorizontalForm
        l_graphics:setColor_1( Self:f_backgroundColor )
        l_graphics:fillRect_4( Self:f_x, Self:f_y, Self:f_rectangle:getWidth_0(), Self:f_rectangle:getHeight_0() )
    RETURN NIL

    
METHOD init_2(l_rectangle, l_formType) CLASS MultipleScrollSelectionHorizontalForm
   LOCAL l_formTypeFactory
        ::ScrollSelectionForm:init_2( l_rectangle, l_formType )
        l_formTypeFactory := FormTypeFactory_jcls():getInstance_0()
        IF ( JR_Eq( l_formType, l_formTypeFactory:f_HORIZONTAL_FORM ) )
            Self:f_multipleScrollSelectionHorizon_8e60f9cd8c := MultipleScrollSelectionFormHoriz_e758b7b0c6():jinit_MultipleScrollSelectionFor_ab19b3145d( Self )
        ELSEIF ( JR_Eq( l_formType, l_formTypeFactory:f_VERTICAL_CENTER_FORM ) )
            Self:f_multipleScrollSelectionHorizon_8e60f9cd8c := MultipleScrollSelectionFormVerticalPaintable():jinit_MultipleScrollSelectionFor_c0dddd938b( Self )
        ELSEIF ( JR_Eq( l_formType, l_formTypeFactory:f_NULL_FORM_TYPE ) )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( l_formTypeFactory:f_UNK ) ) )
        ENDIF
    RETURN NIL

    
METHOD updateMeasurement_1(l_graphics) CLASS MultipleScrollSelectionHorizontalForm
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := l_font:getHeight_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paintHorizontal_5(l_graphics, l_index, l_item, l_dx, l_dy) CLASS MultipleScrollSelectionHorizontalForm
   LOCAL l_dx2
        l_dx2 := ( ::paintItem_5( l_graphics, l_index, l_item, l_dx, l_dy ) + Self:f_border )
        Self:f_paintable:paint_4( l_graphics, l_index, l_dx, l_dy )
        l_dx := l_dx2
        RETURN l_dx

    
METHOD paintVertical_5(l_graphics, l_index, l_item, l_dx, l_dy) CLASS MultipleScrollSelectionHorizontalForm
        ::paintItem_5( l_graphics, l_index, l_item, l_dx, l_dy )
        Self:f_paintable:paint_4( l_graphics, l_index, l_dx, l_dy )
        RETURN l_dx

    
METHOD getStartIndex_0() CLASS MultipleScrollSelectionHorizontalForm
        RETURN ::getSelectedIndex_0()

    
METHOD paint_1(l_graphics) CLASS MultipleScrollSelectionHorizontalForm
   LOCAL l_start, l_size, l_dx, l_dy, l_item, l_index, jvforN77549, jvcN77213, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_myFontProcessor:process_1( l_graphics )
            l_start := ::getStartIndex_0()
            l_size := ::size_0()
            l_dx := Self:f_x
            l_dy := Self:f_y
            Self:f_rectPaintable:paint_1( l_graphics )
            l_graphics:drawString_4( ::getTitle_0(), Self:f_x, ( Self:f_y - Self:f_fontHeight ), 0 )
            l_item := NIL
            l_index := l_start
            jvforN77549 := .T.
            DO WHILE IIF( jvforN77549, ( jvforN77549 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_item := ::get_1( l_index )
                IF ( l_dx >= Self:f_rectangle:getMaxX_0() )
                    IF Self:f_logged
                    ELSE
                        Self:f_logged := .T.
                        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"painting beyond maxx: " ):appendint_1( Self:f_rectangle:getMaxX_0() ):toString_0(), Self, Self:f_canvasStrings:f_PAINT )
                    ENDIF
                ENDIF
                l_dx := Self:f_multipleScrollSelectionHorizon_8e60f9cd8c:paint_5( l_graphics, l_index, l_item, l_dx, l_dy )
            ENDDO
        RECOVER USING jvcN77213
            IF ValType( jvcN77213 ) != "C"
                jvcN77213 := JR_Caught( jvcN77213 )
                IF JR_InstanceOf( jvcN77213, "Exception" )
                l_e := jvcN77213
            PreLogUtil_jcls():put_3( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_canvasStrings:f_PAINT )
                ELSE
                    Break( jvcN77213 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



