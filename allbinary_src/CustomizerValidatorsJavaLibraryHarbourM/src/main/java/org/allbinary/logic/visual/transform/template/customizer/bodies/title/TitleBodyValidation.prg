// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.bodies.title
#include "hbclass.ch"

CREATE CLASS TitleBodyValidation INHERIT Validation
   VAR f_logUtil
   VAR f_body
   VAR f_titleValidation
   METHOD initFields_TitleBodyValidation()
   METHOD jifaces()
   METHOD jinit_TitleBodyValidation_0()
   METHOD jinit_TitleBodyValidation_1_Document(l_document)
   METHOD jinit_TitleBodyValidation_1_HashMap(l_hashMap)
   METHOD getFormData_1(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_TitleBodyValidation_1(a1)
ENDCLASS

CREATE CLASS TitleBodyValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TitleBodyValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TitleBodyValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TitleBodyValidation_jstatics
   RETURN Self

METHOD initFields_TitleBodyValidation() CLASS TitleBodyValidation
   TitleBodyValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TitleBodyValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_TitleBodyValidation_0() CLASS TitleBodyValidation
   LOCAL l_stringUtil
   ::Validation:jinit_Validation_0()
   ::initFields_TitleBodyValidation()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        l_stringUtil := StringUtil_jcls():getInstance_0()
        Self:f_body := l_stringUtil:f_EMPTY_STRING
        Self:f_titleValidation := TitleNotRequiredValidation():jinit_TitleNotRequiredValidation_0()
   RETURN Self

    
METHOD jinit_TitleBodyValidation_1_Document(l_document) CLASS TitleBodyValidation
   LOCAL l_nodeList, l_index, jvforN70795, l_aBodyNode, l_aBodyValueNode, l_titleNode
   ::Validation:jinit_Validation_0()
   ::initFields_TitleBodyValidation()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, e"Constructor(document)" )
        ENDIF
        l_nodeList := l_document:getElementsByTagName_1( BodyData_jcls():getInstance_0():f_NAME )
        l_index := 0
        jvforN70795 := .T.
        DO WHILE IIF( jvforN70795, ( jvforN70795 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_aBodyNode := l_nodeList:item_1( l_index )
            l_aBodyValueNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_VALUE, l_aBodyNode:getChildNodes_0() )
            Self:f_body := DomNodeHelper_jcls():getTextNodeValue_1( l_aBodyValueNode )
            l_titleNode := DomSearchHelper_jcls():getNode_2( TitleData_jcls():getInstance_0():f_NAME, l_aBodyNode:getChildNodes_0() )
            Self:f_titleValidation := TitleNotRequiredValidation():jinit_TitleNotRequiredValidation_1( l_titleNode )
            IF ( l_index > 1 )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"To Many Body Nodes", Self, Self:f_commonStrings:f_CONSTRUCTOR )
                ENDIF
            ENDIF
        ENDDO
   RETURN Self

    
METHOD jinit_TitleBodyValidation_1_HashMap(l_hashMap) CLASS TitleBodyValidation
   ::Validation:jinit_Validation_0()
   ::initFields_TitleBodyValidation()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"Constructor(hashmap)" )
        ENDIF
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD getFormData_1(l_hashMap) CLASS TitleBodyValidation
        Self:f_body := l_hashMap:get_1( BodyData_jcls():getInstance_0():f_NAME )
        Self:f_titleValidation := TitleNotRequiredValidation():jinit_TitleNotRequiredValidation_1( l_hashMap )
    RETURN NIL

    
METHOD isValid_0() CLASS TitleBodyValidation
   LOCAL l_isValid, jvrv, jvx := "", jvcN71750, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"TitleBodyValidation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidNotRequired_3( Self:f_body, BodyData_jcls():getInstance_0():f_MIN, AbSqlData_jcls():f_MAXBLOB ) )
                l_isValid := .F.
            ENDIF
            IF ( ! Self:f_titleValidation:isValid_0():booleanValue_0() )
                l_isValid := .F.
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"TitleBodyValidation: " + JR_Str( l_isValid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71750
            IF ValType( jvcN71750 ) != "C"
                jvcN71750 := JR_Caught( jvcN71750 )
                IF JR_InstanceOf( jvcN71750, "Exception" )
                l_e := jvcN71750
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71750 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS TitleBodyValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN72464, l_e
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
        RECOVER USING jvcN72464
            IF ValType( jvcN72464 ) != "C"
                jvcN72464 := JR_Caught( jvcN72464 )
                IF JR_InstanceOf( jvcN72464, "Exception" )
                l_e := jvcN72464
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN72464 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS TitleBodyValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS TitleBodyValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS TitleBodyValidation
   LOCAL l_node
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Title Body: " + Self:f_body ), Self, e"toXmlNode(document)" )
        ENDIF
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, BodyData_jcls():getInstance_0():f_NAME, Self:f_body )
        l_node:appendChild_1( Self:f_titleValidation:toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_TitleBodyValidation_1(a1) CLASS TitleBodyValidation
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_TitleBodyValidation_1_Document(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_TitleBodyValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_TitleBodyValidation_1_Document(a1)


