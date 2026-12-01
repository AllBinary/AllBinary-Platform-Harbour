// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.meta
#include "hbclass.ch"

CREATE CLASS MetasValidation INHERIT Validation
   VAR f_logUtil
   VAR f_storeFrontInterface
   VAR f_metaValidationVector
   METHOD initFields_MetasValidation()
   METHOD jifaces()
   METHOD jinit_MetasValidation_1_String(l_storeName)
   METHOD jinit_MetasValidation_1_Document(l_document)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_MetasValidation_1(a1)
ENDCLASS

CREATE CLASS MetasValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MetasValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MetasValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MetasValidation_jstatics
   RETURN Self

METHOD initFields_MetasValidation() CLASS MetasValidation
   MetasValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS MetasValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_MetasValidation_1_String(l_storeName) CLASS MetasValidation
   LOCAL l_contentValue, l_keywordsMetaValidation, l_abstractMetaValidation, l_descriptionMetaValidation
   ::Validation:jinit_Validation_0()
   ::initFields_MetasValidation()
        Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        Self:f_metaValidationVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_contentValue := ( Self:f_storeFrontInterface:getName_0() + e" E-Commerce Site" )
        l_keywordsMetaValidation := MetaValidation():jinit_MetaValidation_4( HtmlMetaAttributeDataFactory_jcls():getInstance_0():f_NAME, e"Keywords", HtmlMetaAttributeValuesData_jcls():getInstance_0():f_KEYWORDS, l_contentValue )
        l_abstractMetaValidation := MetaValidation():jinit_MetaValidation_4( HtmlMetaAttributeDataFactory_jcls():getInstance_0():f_NAME, e"Abstract", HtmlMetaAttributeValuesData_jcls():getInstance_0():f_ABSTRACT, l_contentValue )
        l_descriptionMetaValidation := MetaValidation():jinit_MetaValidation_4( HtmlMetaAttributeDataFactory_jcls():getInstance_0():f_NAME, e"Description", HtmlMetaAttributeValuesData_jcls():getInstance_0():f_DESCRIPTION, l_contentValue )
        Self:f_metaValidationVector:add_1( l_keywordsMetaValidation )
        Self:f_metaValidationVector:add_1( l_abstractMetaValidation )
        Self:f_metaValidationVector:add_1( l_descriptionMetaValidation )
   RETURN Self

    
METHOD jinit_MetasValidation_1_Document(l_document) CLASS MetasValidation
   ::Validation:jinit_Validation_0()
   ::initFields_MetasValidation()
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )

    
METHOD isValid_0() CLASS MetasValidation
   LOCAL l_valid, jvrv, jvx := "", jvcN72452, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72452
            IF ValType( jvcN72452 ) != "C"
                jvcN72452 := JR_Caught( jvcN72452 )
                IF JR_InstanceOf( jvcN72452, "Exception" )
                l_e := jvcN72452
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72452 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS MetasValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN72730, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72730
            IF ValType( jvcN72730 ) != "C"
                jvcN72730 := JR_Caught( jvcN72730 )
                IF JR_InstanceOf( jvcN72730, "Exception" )
                l_e := jvcN72730
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN72730 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS MetasValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS MetasValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS MetasValidation
   LOCAL l_node, l_metaArray, l_size, l_i, jvforN73295, l_metaValidation
        l_node := l_document:createElement_1( HtmlMetasData_jcls():getInstance_0():f_NAME )
        l_metaArray := Self:f_metaValidationVector:toArrayType_1( JR_NewArray( Self:f_metaValidationVector:size_0(), NIL ) )
        l_size := Len( l_metaArray )
        l_i := 0
        jvforN73295 := .T.
        DO WHILE IIF( jvforN73295, ( jvforN73295 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_metaValidation := l_metaArray[ l_i + 1 ]
            l_node:appendChild_1( l_metaValidation:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node


METHOD jinit_MetasValidation_1(a1) CLASS MetasValidation
    IF JR_IsStr(a1)
        RETURN ::jinit_MetasValidation_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_MetasValidation_1_Document(a1)
    ENDIF
    RETURN ::jinit_MetasValidation_1_String(a1)


