// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include "hbclass.ch"

CREATE CLASS TextFieldItemValidator INHERIT ValidatorBase
   VAR f_textFieldItem
   VAR f_min INIT 0
   VAR f_max INIT 0
   VAR f_allowOnEmpty INIT .F.
   METHOD initFields_TextFieldItemValidator()
   METHOD jinit_TextFieldItemValidator_4(l_textFieldItem, l_min, l_max, l_allowOnEmpty)
   METHOD isValid_0()
   METHOD toList_0()
ENDCLASS

CREATE CLASS TextFieldItemValidator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TextFieldItemValidator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextFieldItemValidator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextFieldItemValidator_jstatics
   RETURN Self

METHOD initFields_TextFieldItemValidator() CLASS TextFieldItemValidator
   TextFieldItemValidator_jcls()
   RETURN Self

    
METHOD jinit_TextFieldItemValidator_4(l_textFieldItem, l_min, l_max, l_allowOnEmpty) CLASS TextFieldItemValidator
   ::ValidatorBase:jinit_ValidatorBase_0()
   ::initFields_TextFieldItemValidator()
        Self:f_textFieldItem := l_textFieldItem
        Self:f_min := l_min
        Self:f_max := l_max
        Self:f_allowOnEmpty := l_allowOnEmpty
   RETURN Self

    
METHOD isValid_0() CLASS TextFieldItemValidator
   LOCAL l_booleanFactory, l_result, l_string, l_textLength
        l_booleanFactory := BooleanFactory_jcls():getInstance_0()
        l_result := l_booleanFactory:f_TRUE
        l_string := Self:f_textFieldItem:getString_0()
        l_textLength := l_string:length_0()
        IF ( (( ( l_textLength == 0 ) .AND. Self:f_allowOnEmpty )) .OR. ( ( l_textLength > Self:f_min ) .AND. ( l_textLength < Self:f_max ) ) )
        ELSE
            IF ( l_textLength < Self:f_min )
                l_result := l_booleanFactory:f_FALSE
            ELSEIF ( l_textLength > Self:f_max )
                l_result := l_booleanFactory:f_FALSE
            ENDIF
        ENDIF
        RETURN l_result

    
METHOD toList_0() CLASS TextFieldItemValidator
   LOCAL l_list, l_string, l_textLength, l_label, l_name
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_string := Self:f_textFieldItem:getString_0()
        l_textLength := l_string:length_0()
        IF ( ( l_textLength > Self:f_min ) .AND. ( l_textLength < Self:f_max ) )
        ELSE
            l_label := Self:f_textFieldItem:getLabel_0()
            l_name := l_label:substring_2( 0, JR_I32( l_label:length_0() - 2 ) )
            IF ( l_textLength < Self:f_min )
                l_list:add_1( StringMaker():jinit_StringMaker_0():append_1( l_name ):append_1( e" is to short" ):toString_0() )
            ELSEIF ( l_textLength > Self:f_max )
                l_list:add_1( StringMaker():jinit_StringMaker_0():append_1( l_name ):append_1( e" is to long" ):toString_0() )
            ENDIF
        ENDIF
        RETURN l_list



