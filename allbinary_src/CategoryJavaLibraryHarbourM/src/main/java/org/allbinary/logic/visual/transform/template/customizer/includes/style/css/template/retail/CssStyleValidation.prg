// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
#include "hbclass.ch"

CREATE CLASS CssStyleValidation INHERIT Validation
   VAR f_logUtil
   VAR f_cssStyleElementVector
   METHOD initFields_CssStyleValidation()
   METHOD jifaces()
   METHOD jinit_CssStyleValidation_0()
   METHOD jinit_CssStyleValidation_1_Document(l_document)
   METHOD jinit_CssStyleValidation_1_HashMap(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_CssStyleValidation_1(a1)
ENDCLASS

CREATE CLASS CssStyleValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CssStyleValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssStyleValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssStyleValidation_jstatics
   RETURN Self

METHOD initFields_CssStyleValidation() CLASS CssStyleValidation
   CssStyleValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CssStyleValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_CssStyleValidation_0() CLASS CssStyleValidation
   ::Validation:jinit_Validation_0()
   ::initFields_CssStyleValidation()
        Self:f_cssStyleElementVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_CssStyleValidation_1_Document(l_document) CLASS CssStyleValidation
   ::Validation:jinit_Validation_0()
   ::initFields_CssStyleValidation()
        Self:f_cssStyleElementVector := StylesValidationFactory_jcls():getInstance_0():getInstance_1( l_document )
   RETURN Self

    
METHOD jinit_CssStyleValidation_1_HashMap(l_hashMap) CLASS CssStyleValidation
   ::Validation:jinit_Validation_0()
   ::initFields_CssStyleValidation()
        Self:f_cssStyleElementVector := StylesValidationFactory_jcls():getInstance_1( l_hashMap )
   RETURN Self

    
METHOD isValid_0() CLASS CssStyleValidation
   LOCAL l_isValid, l_size, l_i, jvforN70906, l_styleValidationInterface, jvrv, jvx := "", jvcN70684, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_size := Self:f_cssStyleElementVector:size_0()
            l_i := 0
            jvforN70906 := .T.
            DO WHILE IIF( jvforN70906, ( jvforN70906 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_styleValidationInterface := Self:f_cssStyleElementVector:get_1( l_i )
                IF ( ! l_styleValidationInterface:isValid_0():booleanValue_0() )
                    l_isValid := .F.
                ENDIF
            ENDDO
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"End: " + JR_Str( l_isValid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70684
            IF ValType( jvcN70684 ) != "C"
                jvcN70684 := JR_Caught( jvcN70684 )
                IF JR_InstanceOf( jvcN70684, "Exception" )
                l_e := jvcN70684
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70684 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS CssStyleValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71468, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71468
            IF ValType( jvcN71468 ) != "C"
                jvcN71468 := JR_Caught( jvcN71468 )
                IF JR_InstanceOf( jvcN71468, "Exception" )
                l_e := jvcN71468
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71468 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS CssStyleValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS CssStyleValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS CssStyleValidation
   LOCAL l_node, l_styleNode, l_size, l_i, jvforN72024, l_styleDomNodeInterface
        l_node := l_document:createElement_1( StylesData_jcls():getInstance_0():f_NAME )
        l_styleNode := l_document:createElement_1( StyleData_jcls():getInstance_0():f_NAME )
        l_node:appendChild_1( l_styleNode )
        l_size := Self:f_cssStyleElementVector:size_0()
        l_i := 0
        jvforN72024 := .T.
        DO WHILE IIF( jvforN72024, ( jvforN72024 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_styleDomNodeInterface := Self:f_cssStyleElementVector:get_1( l_i )
            l_styleNode:appendChild_1( l_styleDomNodeInterface:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node


METHOD jinit_CssStyleValidation_1(a1) CLASS CssStyleValidation
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_CssStyleValidation_1_Document(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_CssStyleValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_CssStyleValidation_1_Document(a1)


