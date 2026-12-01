// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include "hbclass.ch"

CREATE CLASS TextItemUserIdentifierVisitor INHERIT Visitor
   VAR f_logUtil
   MESSAGE initFields_TextItemUserIdentifierVisitor METHOD jm1()
   MESSAGE jinit_TextItemUserIdentifierVisitor_0 METHOD jm2()
   METHOD visit_1(l_anyType)
   METHOD isLetter_1(l_charValue)
ENDCLASS

CREATE CLASS TextItemUserIdentifierVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TextItemUserIdentifierVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextItemUserIdentifierVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextItemUserIdentifierVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS TextItemUserIdentifierVisitor
   TextItemUserIdentifierVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS TextItemUserIdentifierVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_TextItemUserIdentifierVisitor()
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS TextItemUserIdentifierVisitor
   LOCAL l_value, l_charValue, l_stringValidationUtil, jvcN68721, l_e, l_commonStrings
        l_value := l_anyType
        IF ( l_value:length_0() < 2 )
            l_charValue := l_value:charAt_1( 0 )
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF l_stringValidationUtil:isNumber_1( l_value )
                RETURN BooleanFactory_jcls():getInstance_0():f_TRUE
            ELSEIF ::isLetter_1( l_charValue )
                RETURN BooleanFactory_jcls():getInstance_0():f_TRUE
            ELSE
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    TextNotificationUtil_jcls():getInstance_0():fireError_1( ( e"Only Letters " + Chr( 38 ) + e" Numbers Allowed" ) )
                RECOVER USING jvcN68721
                    IF ValType( jvcN68721 ) != "C"
                        jvcN68721 := JR_Caught( jvcN68721 )
                        IF JR_InstanceOf( jvcN68721, "Exception" )
                        l_e := jvcN68721
                    l_commonStrings := CommonStrings_jcls():getInstance_0()
                    Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_VISIT, l_e )
                        ELSE
                            Break( jvcN68721 )
                        ENDIF
                    ENDIF
                END SEQUENCE
                RETURN BooleanFactory_jcls():getInstance_0():f_FALSE
            ENDIF
        ELSE
            RETURN BooleanFactory_jcls():getInstance_0():f_FALSE
        ENDIF
    RETURN NIL

    
METHOD isLetter_1(l_charValue) CLASS TextItemUserIdentifierVisitor
   LOCAL l_value
        l_value := l_charValue
        RETURN ( (( ( l_value > 64 ) .AND. ( l_value < 91 ) )) .OR. (( ( l_value > 96 ) .AND. ( l_value < 123 ) )) )



