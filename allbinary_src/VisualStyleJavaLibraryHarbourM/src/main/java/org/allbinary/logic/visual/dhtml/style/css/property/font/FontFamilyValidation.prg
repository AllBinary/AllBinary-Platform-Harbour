// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property.font
#include "hbclass.ch"

CREATE CLASS FontFamilyValidation INHERIT FontFamilyView
   VAR f_logUtil
   METHOD initFields_FontFamilyValidation()
   METHOD jifaces()
   METHOD jinit_FontFamilyValidation_0()
   METHOD jinit_FontFamilyValidation_1(l_node)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
ENDCLASS

CREATE CLASS FontFamilyValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FontFamilyValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FontFamilyValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FontFamilyValidation_jstatics
   RETURN Self

METHOD initFields_FontFamilyValidation() CLASS FontFamilyValidation
   FontFamilyValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS FontFamilyValidation
   RETURN " ValidationInterface " + ::FontFamilyView:jifaces()

    
METHOD jinit_FontFamilyValidation_0() CLASS FontFamilyValidation
        ::FontFamilyView:jinit_FontFamilyView_0(  )
        ::initFields_FontFamilyValidation()
   RETURN Self

    
METHOD jinit_FontFamilyValidation_1(l_node) CLASS FontFamilyValidation
        ::FontFamilyView:jinit_FontFamilyView_1( l_node )
        ::initFields_FontFamilyValidation()
   RETURN Self

    
METHOD isValid_0() CLASS FontFamilyValidation
   LOCAL l_valid, jvrv, jvx := "", jvcN69242, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"FontFamilyValidation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"CssValidation: " + JR_Str( l_valid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69242
            IF ValType( jvcN69242 ) != "C"
                jvcN69242 := JR_Caught( jvcN69242 )
                IF JR_InstanceOf( jvcN69242, "Exception" )
                l_e := jvcN69242
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate data", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69242 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS FontFamilyValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN69772, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Css Font Family Property Validation Error" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69772
            IF ValType( jvcN69772 ) != "C"
                jvcN69772 := JR_Caught( jvcN69772 )
                IF JR_InstanceOf( jvcN69772, "Exception" )
                l_e := jvcN69772
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation info error", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Data"
                ELSE
                    Break( jvcN69772 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS FontFamilyValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS FontFamilyValidation
        RETURN NIL



