// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.bodies
#include "hbclass.ch"

CREATE CLASS GenericBodyValidation INHERIT Validation
   VAR f_logUtil
   VAR f_body
   METHOD initFields_GenericBodyValidation()
   METHOD jifaces()
   METHOD jinit_GenericBodyValidation_0()
   METHOD jinit_GenericBodyValidation_1_Document(l_document)
   METHOD jinit_GenericBodyValidation_1_HashMap(l_hashMap)
   METHOD getFormData_1(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_GenericBodyValidation_1(a1)
ENDCLASS

CREATE CLASS GenericBodyValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericBodyValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericBodyValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericBodyValidation_jstatics
   RETURN Self

METHOD initFields_GenericBodyValidation() CLASS GenericBodyValidation
   GenericBodyValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GenericBodyValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_GenericBodyValidation_0() CLASS GenericBodyValidation
   ::Validation:jinit_Validation_0()
   ::initFields_GenericBodyValidation()
        Self:f_body := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_GenericBodyValidation_1_Document(l_document) CLASS GenericBodyValidation
   LOCAL l_nodeList, l_index, jvforN70129, l_aBodyNode, l_aBodyValueNode
   ::Validation:jinit_Validation_0()
   ::initFields_GenericBodyValidation()
        l_nodeList := l_document:getElementsByTagName_1( BodyData_jcls():getInstance_0():f_NAME )
        l_index := 0
        jvforN70129 := .T.
        DO WHILE IIF( jvforN70129, ( jvforN70129 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_aBodyNode := l_nodeList:item_1( l_index )
            l_aBodyValueNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_VALUE, l_aBodyNode:getChildNodes_0() )
            Self:f_body := DomNodeHelper_jcls():getTextNodeValue_1( l_aBodyValueNode )
        ENDDO
   RETURN Self

    
METHOD jinit_GenericBodyValidation_1_HashMap(l_hashMap) CLASS GenericBodyValidation
   ::Validation:jinit_Validation_0()
   ::initFields_GenericBodyValidation()
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD getFormData_1(l_hashMap) CLASS GenericBodyValidation
        Self:f_body := l_hashMap:get_1( BodyData_jcls():getInstance_0():f_NAME )
    RETURN NIL

    
METHOD isValid_0() CLASS GenericBodyValidation
   LOCAL l_isValid, jvrv, jvx := "", jvcN70656, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidNotRequired_3( Self:f_body, BodyData_jcls():getInstance_0():f_MIN, AbSqlData_jcls():f_MAXBLOB ) )
                l_isValid := .F.
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"BodyValidation: " + JR_Str( l_isValid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70656
            IF ValType( jvcN70656 ) != "C"
                jvcN70656 := JR_Caught( jvcN70656 )
                IF JR_InstanceOf( jvcN70656, "Exception" )
                l_e := jvcN70656
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70656 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS GenericBodyValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71309, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            // {
                l_stringBuffer:append_1( e"Error: Data submitted is < " )
                l_stringBuffer:appendint_1( BodyData_jcls():getInstance_0():f_MIN )
                l_stringBuffer:append_1( e" or > " )
                l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXBLOB )
            // }
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71309
            IF ValType( jvcN71309 ) != "C"
                jvcN71309 := JR_Caught( jvcN71309 )
                IF JR_InstanceOf( jvcN71309, "Exception" )
                l_e := jvcN71309
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71309 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS GenericBodyValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS GenericBodyValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GenericBodyValidation
   LOCAL l_node
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, BodyData_jcls():getInstance_0():f_NAME, Self:f_body )
        RETURN l_node


METHOD jinit_GenericBodyValidation_1(a1) CLASS GenericBodyValidation
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_GenericBodyValidation_1_Document(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_GenericBodyValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_GenericBodyValidation_1_Document(a1)


