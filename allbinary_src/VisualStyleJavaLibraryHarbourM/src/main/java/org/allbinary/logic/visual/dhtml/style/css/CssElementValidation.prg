// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css
#include "hbclass.ch"

CREATE CLASS CssElementValidation INHERIT CssElementView
   VAR f_logUtil
   METHOD initFields_CssElementValidation()
   METHOD jifaces()
   METHOD jinit_CssElementValidation_0()
   METHOD jinit_CssElementValidation_1(l_node)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
ENDCLASS

CREATE CLASS CssElementValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CssElementValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssElementValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssElementValidation_jstatics
   RETURN Self

METHOD initFields_CssElementValidation() CLASS CssElementValidation
   CssElementValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CssElementValidation
   RETURN " ValidationInterface " + ::CssElementView:jifaces()

    
METHOD jinit_CssElementValidation_0() CLASS CssElementValidation
        ::CssElementView:jinit_CssElementView_0(  )
        ::initFields_CssElementValidation()
   RETURN Self

    
METHOD jinit_CssElementValidation_1(l_node) CLASS CssElementValidation
        ::CssElementView:jinit_CssElementView_1( l_node )
        ::initFields_CssElementValidation()
   RETURN Self

    
METHOD isValid_0() CLASS CssElementValidation
   LOCAL l_valid, jvrv, jvx := "", jvcN69209, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"CssElementValidation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"CssElementValidation: " + JR_Str( l_valid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69209
            IF ValType( jvcN69209 ) != "C"
                jvcN69209 := JR_Caught( jvcN69209 )
                IF JR_InstanceOf( jvcN69209, "Exception" )
                l_e := jvcN69209
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate data", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69209 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS CssElementValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN69728, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( ::getValue_0() )
            l_stringBuffer:append_1( e" Css Style is not valid." )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69728
            IF ValType( jvcN69728 ) != "C"
                jvcN69728 := JR_Caught( jvcN69728 )
                IF JR_InstanceOf( jvcN69728, "Exception" )
                l_e := jvcN69728
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation info error", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Data"
                ELSE
                    Break( jvcN69728 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS CssElementValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS CssElementValidation
        RETURN NIL



