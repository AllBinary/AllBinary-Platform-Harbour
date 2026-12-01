// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.meta
#include "hbclass.ch"

CREATE CLASS MetaValidation INHERIT Validation
   VAR f_logUtil
   VAR f_label
   VAR f_name
   VAR f_httpEquiv
   VAR f_content
   METHOD initFields_MetaValidation()
   METHOD jifaces()
   METHOD jinit_MetaValidation_4(l_htmlMetaAttributeData, l_label, l_attributeValue, l_contentValue)
   METHOD jinit_MetaValidation_1(l_document)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS MetaValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MetaValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MetaValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MetaValidation_jstatics
   RETURN Self

METHOD initFields_MetaValidation() CLASS MetaValidation
   MetaValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS MetaValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_MetaValidation_4(l_htmlMetaAttributeData, l_label, l_attributeValue, l_contentValue) CLASS MetaValidation
   ::Validation:jinit_Validation_0()
   ::initFields_MetaValidation()
        Self:f_label := l_label
        IF l_htmlMetaAttributeData:equals_1( HtmlMetaAttributeDataFactory_jcls():getInstance_0():f_HTTP_EQUIV )
            Self:f_httpEquiv := l_attributeValue
        ELSEIF l_htmlMetaAttributeData:equals_1( HtmlMetaAttributeDataFactory_jcls():getInstance_0():f_NAME )
            Self:f_name := l_attributeValue
        ENDIF
        Self:f_content := l_contentValue
   RETURN Self

    
METHOD jinit_MetaValidation_1(l_document) CLASS MetaValidation
   ::Validation:jinit_Validation_0()
   ::initFields_MetaValidation()
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )

    
METHOD isValid_0() CLASS MetaValidation
   LOCAL l_valid, jvrv, jvx := "", jvcN70898, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70898
            IF ValType( jvcN70898 ) != "C"
                jvcN70898 := JR_Caught( jvcN70898 )
                IF JR_InstanceOf( jvcN70898, "Exception" )
                l_e := jvcN70898
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70898 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS MetaValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71176, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71176
            IF ValType( jvcN71176 ) != "C"
                jvcN71176 := JR_Caught( jvcN71176 )
                IF JR_InstanceOf( jvcN71176, "Exception" )
                l_e := jvcN71176
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71176 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS MetaValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS MetaValidation
        RETURN NIL

    
METHOD toHashMap_0() CLASS MetaValidation
   LOCAL l_hashMap, l_htmlMetaAttributeDataFactory
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_htmlMetaAttributeDataFactory := HtmlMetaAttributeDataFactory_jcls():getInstance_0()
        l_hashMap:put_2( HtmlMetaData_jcls():getInstance_0():f_LABEL:toString_0(), Self:f_label )
        l_hashMap:put_2( l_htmlMetaAttributeDataFactory:f_NAME:toString_0(), Self:f_name )
        l_hashMap:put_2( l_htmlMetaAttributeDataFactory:f_HTTP_EQUIV:toString_0(), Self:f_httpEquiv )
        l_hashMap:put_2( l_htmlMetaAttributeDataFactory:f_CONTENT:toString_0(), Self:f_content )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS MetaValidation
   LOCAL l_node
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, HtmlMetaData_jcls():getInstance_0():f_NAME:toString_0(), ::toHashMap_0() )
        RETURN l_node



