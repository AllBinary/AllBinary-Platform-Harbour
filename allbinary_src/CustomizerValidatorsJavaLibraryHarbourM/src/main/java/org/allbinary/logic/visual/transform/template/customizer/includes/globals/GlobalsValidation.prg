// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.globals
#include "hbclass.ch"

CREATE CLASS GlobalsValidation INHERIT Validation
   VAR f_logUtil
   VAR f_storeFrontInterface
   METHOD initFields_GlobalsValidation()
   METHOD jifaces()
   METHOD jinit_GlobalsValidation_1_String(l_storeName)
   METHOD jinit_GlobalsValidation_1_Document(l_document)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_GlobalsValidation_1(a1)
ENDCLASS

CREATE CLASS GlobalsValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GlobalsValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GlobalsValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GlobalsValidation_jstatics
   RETURN Self

METHOD initFields_GlobalsValidation() CLASS GlobalsValidation
   GlobalsValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GlobalsValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_GlobalsValidation_1_String(l_storeName) CLASS GlobalsValidation
   ::Validation:jinit_Validation_0()
   ::initFields_GlobalsValidation()
        Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
   RETURN Self

    
METHOD jinit_GlobalsValidation_1_Document(l_document) CLASS GlobalsValidation
   ::Validation:jinit_Validation_0()
   ::initFields_GlobalsValidation()
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )

    
METHOD isValid_0() CLASS GlobalsValidation
   LOCAL l_valid, jvrv, jvx := "", jvcN70676, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70676
            IF ValType( jvcN70676 ) != "C"
                jvcN70676 := JR_Caught( jvcN70676 )
                IF JR_InstanceOf( jvcN70676, "Exception" )
                l_e := jvcN70676
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70676 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS GlobalsValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70954, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70954
            IF ValType( jvcN70954 ) != "C"
                jvcN70954 := JR_Caught( jvcN70954 )
                IF JR_InstanceOf( jvcN70954, "Exception" )
                l_e := jvcN70954
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN70954 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS GlobalsValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS GlobalsValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GlobalsValidation
   LOCAL l_node
        l_node := l_document:createElement_1( GlobalsData_jcls():f_NAME )
        l_node:appendChild_1( StoreFrontView():jinit_StoreFrontView_1( Self:f_storeFrontInterface ):toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_GlobalsValidation_1(a1) CLASS GlobalsValidation
    IF JR_IsStr(a1)
        RETURN ::jinit_GlobalsValidation_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_GlobalsValidation_1_Document(a1)
    ENDIF
    RETURN ::jinit_GlobalsValidation_1_String(a1)


