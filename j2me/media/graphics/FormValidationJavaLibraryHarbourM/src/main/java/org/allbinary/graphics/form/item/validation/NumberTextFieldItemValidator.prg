// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include "hbclass.ch"

CREATE CLASS NumberTextFieldItemValidator INHERIT ValidatorBase
   VAR f_textFieldItem
   VAR f_min INIT 0
   VAR f_max INIT 0
   VAR f_maxChars INIT 0
   MESSAGE initFields_NumberTextFieldItemValidator METHOD jm1()
   MESSAGE jinit_NumberTextFieldItemValidator_4 METHOD jm2(l_textFieldItem, l_maxChars, l_min, l_max)
   METHOD isNumberValid_1(l_value)
   METHOD toNumberVector_1(l_value)
   METHOD isValid_0()
   METHOD toList_0()
ENDCLASS

CREATE CLASS NumberTextFieldItemValidator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NumberTextFieldItemValidator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NumberTextFieldItemValidator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NumberTextFieldItemValidator_jstatics
   RETURN Self

METHOD jm1() CLASS NumberTextFieldItemValidator
   NumberTextFieldItemValidator_jcls()
   RETURN Self

    
METHOD jm2(l_textFieldItem, l_maxChars, l_min, l_max) CLASS NumberTextFieldItemValidator
   ::ValidatorBase:jinit_ValidatorBase_0()
   ::initFields_NumberTextFieldItemValidator()
        Self:f_textFieldItem := l_textFieldItem
        Self:f_min := l_min
        Self:f_max := l_max
        Self:f_maxChars := l_maxChars
   RETURN Self

    
METHOD isNumberValid_1(l_value) CLASS NumberTextFieldItemValidator
        RETURN BooleanFactory_jcls():getInstance_0():f_TRUE

    
METHOD toNumberVector_1(l_value) CLASS NumberTextFieldItemValidator
        RETURN BasicArrayListD():jinit_BasicArrayListD_0()

    
METHOD isValid_0() CLASS NumberTextFieldItemValidator
   LOCAL l_result, l_string, l_textLength, jvcN74020, l_e
        l_result := BooleanFactory_jcls():getInstance_0():f_TRUE
        l_string := Self:f_textFieldItem:getString_0()
        l_textLength := l_string:length_0()
        IF ( ( l_textLength > 0 ) .AND. ( l_textLength < Self:f_maxChars ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                Integer_jcls():parseInt_1( Self:f_textFieldItem:getString_0() )
            RECOVER USING jvcN74020
                IF ValType( jvcN74020 ) != "C"
                    jvcN74020 := JR_Caught( jvcN74020 )
                    IF JR_InstanceOf( jvcN74020, "NumberFormatException" )
                    l_e := jvcN74020
                l_result := BooleanFactory_jcls():getInstance_0():f_FALSE
                    ELSE
                        Break( jvcN74020 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ELSE
            IF ( l_textLength < 1 )
                l_result := BooleanFactory_jcls():getInstance_0():f_FALSE
            ELSEIF ( l_textLength > Self:f_maxChars )
                l_result := BooleanFactory_jcls():getInstance_0():f_FALSE
            ENDIF
        ENDIF
        RETURN l_result

    
METHOD toList_0() CLASS NumberTextFieldItemValidator
   LOCAL l_list, l_string, l_textLength, l_label, l_name, l_smallIntegerSingletonFactory, l_stringMaker, l_number, jvcN74935, l_e
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_string := Self:f_textFieldItem:getString_0()
        l_textLength := l_string:length_0()
        l_label := Self:f_textFieldItem:getLabel_0()
        l_name := l_label:substring_2( 0, JR_I32( l_label:length_0() - 2 ) )
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        IF ( ( l_textLength > 0 ) .AND. ( l_textLength < Self:f_maxChars ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_number := l_smallIntegerSingletonFactory:createInstance_1( Integer_jcls():parseInt_1( Self:f_textFieldItem:getString_0() ) )
                IF ( l_number:intValue_0() > Self:f_min )
                    l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                    l_list:add_1( l_stringMaker:append_1( l_name ):append_1( e" is to small" ):toString_0() )
                ELSEIF ( l_number:intValue_0() > Self:f_max )
                    l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                    l_list:add_1( l_stringMaker:append_1( l_name ):append_1( e" is to large" ):toString_0() )
                ENDIF
            RECOVER USING jvcN74935
                IF ValType( jvcN74935 ) != "C"
                    jvcN74935 := JR_Caught( jvcN74935 )
                    IF JR_InstanceOf( jvcN74935, "NumberFormatException" )
                    l_e := jvcN74935
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                l_list:add_1( l_stringMaker:append_1( l_name ):append_1( e" is not a number" ):toString_0() )
                    ELSE
                        Break( jvcN74935 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ELSE
            IF ( l_textLength < 1 )
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                l_list:add_1( l_stringMaker:append_1( l_name ):append_1( e" is to short" ):toString_0() )
            ELSEIF ( l_textLength > Self:f_maxChars )
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                l_list:add_1( l_stringMaker:append_1( l_name ):append_1( e" is to long" ):toString_0() )
            ENDIF
        ENDIF
        RETURN l_list



