// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include "hbclass.ch"

CREATE CLASS TextItemNumberVisitor INHERIT Visitor
   VAR f_logUtil
   METHOD initFields_TextItemNumberVisitor()
   METHOD jinit_TextItemNumberVisitor_0()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS TextItemNumberVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TextItemNumberVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextItemNumberVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextItemNumberVisitor_jstatics
   RETURN Self

METHOD initFields_TextItemNumberVisitor() CLASS TextItemNumberVisitor
   TextItemNumberVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TextItemNumberVisitor_0() CLASS TextItemNumberVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_TextItemNumberVisitor()
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS TextItemNumberVisitor
   LOCAL l_value, l_stringValidationUtil, jvcN68640, l_e, l_commonStrings
        l_value := l_anyType
        IF ( l_value:length_0() < 2 )
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF l_stringValidationUtil:isNumber_1( l_value )
                RETURN BooleanFactory_jcls():getInstance_0():f_TRUE
            ELSE
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    TextNotificationUtil_jcls():getInstance_0():fireError_1( e"Numbers Only" )
                RECOVER USING jvcN68640
                    IF ValType( jvcN68640 ) != "C"
                        jvcN68640 := JR_Caught( jvcN68640 )
                        IF JR_InstanceOf( jvcN68640, "Exception" )
                        l_e := jvcN68640
                    l_commonStrings := CommonStrings_jcls():getInstance_0()
                    Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_VISIT, l_e )
                        ELSE
                            Break( jvcN68640 )
                        ENDIF
                    ENDIF
                END SEQUENCE
                RETURN BooleanFactory_jcls():getInstance_0():f_FALSE
            ENDIF
        ELSE
            RETURN BooleanFactory_jcls():getInstance_0():f_FALSE
        ENDIF
    RETURN NIL



