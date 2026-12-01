// Generated Code Do Not Modify
// package org.allbinary.business.category.properties
#include "hbclass.ch"

CREATE CLASS CategoryPropertiesValidationView INHERIT CategoryPropertiesView
   VAR f_logUtil
   MESSAGE initFields_CategoryPropertiesValidationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CategoryPropertiesValidationView_1 METHOD jm2(l_categoryPropertiesInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
ENDCLASS

CREATE CLASS CategoryPropertiesValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryPropertiesValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryPropertiesValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryPropertiesValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS CategoryPropertiesValidationView
   CategoryPropertiesValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CategoryPropertiesValidationView
   RETURN " ValidationInterface " + ::CategoryPropertiesView:jifaces()

    
METHOD jm2(l_categoryPropertiesInterface) CLASS CategoryPropertiesValidationView
        ::CategoryPropertiesView:jinit_CategoryPropertiesView_1( l_categoryPropertiesInterface )
        ::initFields_CategoryPropertiesValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS CategoryPropertiesValidationView
        RETURN Self:f_categoryPropertiesInterface:isValid_0()

    
METHOD validationInfo_0() CLASS CategoryPropertiesValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN69092, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_categoryPropertiesInterface:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69092
            IF ValType( jvcN69092 ) != "C"
                jvcN69092 := JR_Caught( jvcN69092 )
                IF JR_InstanceOf( jvcN69092, "Exception" )
                l_e := jvcN69092
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation info error", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Data"
                ELSE
                    Break( jvcN69092 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS CategoryPropertiesValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS CategoryPropertiesValidationView
        RETURN NIL



