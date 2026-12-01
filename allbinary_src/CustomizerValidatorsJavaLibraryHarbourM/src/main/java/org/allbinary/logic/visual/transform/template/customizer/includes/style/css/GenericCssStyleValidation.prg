// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css
#include "hbclass.ch"

CREATE CLASS GenericCssStyleValidation INHERIT Validation
   VAR f_logUtil
   METHOD initFields_GenericCssStyleValidation()
   METHOD jifaces()
   METHOD jinit_GenericCssStyleValidation_0()
   MESSAGE jinit_GenericCssStyleValidation_1_Document METHOD jm1(l_document)
   MESSAGE jinit_GenericCssStyleValidation_1_HashMap METHOD jm2(l_hashMap)
   METHOD getFormData_1(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_GenericCssStyleValidation_1(a1)
ENDCLASS

CREATE CLASS GenericCssStyleValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericCssStyleValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericCssStyleValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericCssStyleValidation_jstatics
   RETURN Self

METHOD initFields_GenericCssStyleValidation() CLASS GenericCssStyleValidation
   GenericCssStyleValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GenericCssStyleValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_GenericCssStyleValidation_0() CLASS GenericCssStyleValidation
   ::Validation:jinit_Validation_0()
   ::initFields_GenericCssStyleValidation()
   RETURN Self

    
METHOD jm1(l_document) CLASS GenericCssStyleValidation
   LOCAL l_nodeList
   ::Validation:jinit_Validation_0()
   ::initFields_GenericCssStyleValidation()
        l_nodeList := l_document:getElementsByTagName_1( StylesData_jcls():getInstance_0():f_NAME )
   RETURN Self

    
METHOD jm2(l_hashMap) CLASS GenericCssStyleValidation
   ::Validation:jinit_Validation_0()
   ::initFields_GenericCssStyleValidation()
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD getFormData_1(l_hashMap) CLASS GenericCssStyleValidation
    RETURN NIL

    
METHOD isValid_0() CLASS GenericCssStyleValidation
   LOCAL l_isValid, jvrv, jvx := "", jvcN69846, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"End: " + JR_Str( l_isValid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69846
            IF ValType( jvcN69846 ) != "C"
                jvcN69846 := JR_Caught( jvcN69846 )
                IF JR_InstanceOf( jvcN69846, "Exception" )
                l_e := jvcN69846
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69846 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS GenericCssStyleValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70376, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70376
            IF ValType( jvcN70376 ) != "C"
                jvcN70376 := JR_Caught( jvcN70376 )
                IF JR_InstanceOf( jvcN70376, "Exception" )
                l_e := jvcN70376
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN70376 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS GenericCssStyleValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS GenericCssStyleValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GenericCssStyleValidation
   LOCAL l_node
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, BodyData_jcls():getInstance_0():f_NAME, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        RETURN l_node


METHOD jinit_GenericCssStyleValidation_1(a1) CLASS GenericCssStyleValidation
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_GenericCssStyleValidation_1_Document(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_GenericCssStyleValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_GenericCssStyleValidation_1_Document(a1)


