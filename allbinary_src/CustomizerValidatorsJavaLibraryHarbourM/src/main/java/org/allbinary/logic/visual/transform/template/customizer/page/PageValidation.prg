// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.page
#include "hbclass.ch"

CREATE CLASS PageValidation INHERIT Validation
   VAR f_logUtil
   VAR f_title
   METHOD initFields_PageValidation()
   METHOD jifaces()
   METHOD jinit_PageValidation_0()
   METHOD jinit_PageValidation_1_Document(l_document)
   METHOD jinit_PageValidation_1_HashMap(l_hashMap)
   METHOD getFormData_1(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_PageValidation_1(a1)
ENDCLASS

CREATE CLASS PageValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PageValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PageValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PageValidation_jstatics
   RETURN Self

METHOD initFields_PageValidation() CLASS PageValidation
   PageValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PageValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_PageValidation_0() CLASS PageValidation
   ::Validation:jinit_Validation_0()
   ::initFields_PageValidation()
        Self:f_title := TitleValidation():jinit_TitleValidation_0()
   RETURN Self

    
METHOD jinit_PageValidation_1_Document(l_document) CLASS PageValidation
   LOCAL l_node
   ::Validation:jinit_Validation_0()
   ::initFields_PageValidation()
        l_node := DomSearchHelper_jcls():getNode_2( TitleData_jcls():getInstance_0():f_NAME, l_document:getElementsByTagName_1( PageData_jcls():getInstance_0():f_NAME ) )
        Self:f_title := TitleValidation():jinit_TitleValidation_1( l_node )
   RETURN Self

    
METHOD jinit_PageValidation_1_HashMap(l_hashMap) CLASS PageValidation
   ::Validation:jinit_Validation_0()
   ::initFields_PageValidation()
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD getFormData_1(l_hashMap) CLASS PageValidation
        Self:f_title := TitleValidation():jinit_TitleValidation_1( l_hashMap )
    RETURN NIL

    
METHOD isValid_0() CLASS PageValidation
   LOCAL l_valid, jvrv, jvx := "", jvcN69997, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"PageValidation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF ( ! Self:f_title:isValid_0():booleanValue_0() )
                l_valid := .F.
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"PageValidation: " + JR_Str( l_valid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69997
            IF ValType( jvcN69997 ) != "C"
                jvcN69997 := JR_Caught( jvcN69997 )
                IF JR_InstanceOf( jvcN69997, "Exception" )
                l_e := jvcN69997
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69997 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS PageValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70584, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( ! Self:f_title:isValid_0():booleanValue_0() )
                l_stringBuffer:append_1( Self:f_title:validationInfo_0() )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70584
            IF ValType( jvcN70584 ) != "C"
                jvcN70584 := JR_Caught( jvcN70584 )
                IF JR_InstanceOf( jvcN70584, "Exception" )
                l_e := jvcN70584
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN70584 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS PageValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS PageValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS PageValidation
   LOCAL l_node
        l_node := l_document:createElement_1( PageData_jcls():getInstance_0():f_NAME )
        l_node:appendChild_1( Self:f_title:toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_PageValidation_1(a1) CLASS PageValidation
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_PageValidation_1_Document(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_PageValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_PageValidation_1_Document(a1)


