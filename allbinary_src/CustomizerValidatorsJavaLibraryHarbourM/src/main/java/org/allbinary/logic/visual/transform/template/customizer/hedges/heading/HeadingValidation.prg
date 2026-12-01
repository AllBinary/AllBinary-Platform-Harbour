// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
#include "hbclass.ch"

CREATE CLASS HeadingValidation INHERIT Validation
   VAR f_logUtil
   VAR f_title
   VAR f_logo
   METHOD initFields_HeadingValidation()
   METHOD jifaces()
   METHOD jinit_HeadingValidation_0()
   METHOD jinit_HeadingValidation_1_Document(l_document)
   METHOD jinit_HeadingValidation_1_HashMap(l_hashMap)
   METHOD getFormData_1(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_HeadingValidation_1(a1)
ENDCLASS

CREATE CLASS HeadingValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HeadingValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HeadingValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HeadingValidation_jstatics
   RETURN Self

METHOD initFields_HeadingValidation() CLASS HeadingValidation
   HeadingValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS HeadingValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_HeadingValidation_0() CLASS HeadingValidation
   ::Validation:jinit_Validation_0()
   ::initFields_HeadingValidation()
        Self:f_title := TitleValidation():jinit_TitleValidation_0()
        Self:f_logo := LogoValidation():jinit_LogoValidation_0()
   RETURN Self

    
METHOD jinit_HeadingValidation_1_Document(l_document) CLASS HeadingValidation
   LOCAL l_headingNodeList, l_titleNode, l_logoNode
   ::Validation:jinit_Validation_0()
   ::initFields_HeadingValidation()
        l_headingNodeList := l_document:getElementsByTagName_1( HeadingData_jcls():f_NAME )
        l_titleNode := DomSearchHelper_jcls():getNode_2( TitleData_jcls():getInstance_0():f_NAME, l_headingNodeList:item_1( 0 ):getChildNodes_0() )
        l_logoNode := DomSearchHelper_jcls():getNode_2( LogoData_jcls():getInstance_0():f_NAME, l_headingNodeList:item_1( 0 ):getChildNodes_0() )
        Self:f_title := TitleValidation():jinit_TitleValidation_1( l_titleNode )
        Self:f_logo := LogoValidation():jinit_LogoValidation_1( l_logoNode )
   RETURN Self

    
METHOD jinit_HeadingValidation_1_HashMap(l_hashMap) CLASS HeadingValidation
   ::Validation:jinit_Validation_0()
   ::initFields_HeadingValidation()
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD getFormData_1(l_hashMap) CLASS HeadingValidation
        Self:f_title := TitleValidation():jinit_TitleValidation_1( l_hashMap )
        Self:f_logo := LogoValidation():jinit_LogoValidation_1( l_hashMap )
    RETURN NIL

    
METHOD isValid_0() CLASS HeadingValidation
   LOCAL l_valid, l_titleValid, l_logoValid, jvrv, jvx := "", jvcN70681, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            l_titleValid := .T.
            l_logoValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF ( ! Self:f_title:isValid_0():booleanValue_0() )
                l_titleValid := .F.
            ENDIF
            IF ( ! Self:f_logo:isValid_0():booleanValue_0() )
                l_logoValid := .F.
            ELSE
                Self:f_logo:processLogoFile_0()
            ENDIF
            IF ( ( ! l_titleValid:booleanValue_0() ) .AND. ( ! l_logoValid:booleanValue_0() ) )
                l_valid := .F.
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"HeadingValidation: " + JR_Str( l_valid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70681
            IF ValType( jvcN70681 ) != "C"
                jvcN70681 := JR_Caught( jvcN70681 )
                IF JR_InstanceOf( jvcN70681, "Exception" )
                l_e := jvcN70681
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70681 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS HeadingValidation
   LOCAL l_valid, l_titleValid, l_logoValid, l_stringBuffer, jvrv, jvx := "", jvcN71566, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            l_titleValid := .T.
            l_logoValid := .T.
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( ! Self:f_title:isValid_0():booleanValue_0() )
                l_titleValid := .F.
            ENDIF
            IF ( ! Self:f_logo:isValid_0():booleanValue_0() )
                l_logoValid := .F.
            ENDIF
            IF ( ( ! l_titleValid:booleanValue_0() ) .AND. ( ! l_logoValid:booleanValue_0() ) )
                l_valid := .F.
            ENDIF
            IF ( ! l_valid:booleanValue_0() )
                l_stringBuffer:append_1( e"Include a title and/or logo for the header." )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71566
            IF ValType( jvcN71566 ) != "C"
                jvcN71566 := JR_Caught( jvcN71566 )
                IF JR_InstanceOf( jvcN71566, "Exception" )
                l_e := jvcN71566
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71566 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS HeadingValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS HeadingValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS HeadingValidation
   LOCAL l_node
        l_node := l_document:createElement_1( HeadingData_jcls():f_NAME )
        l_node:appendChild_1( Self:f_logo:toXmlNode_1( l_document ) )
        l_node:appendChild_1( Self:f_title:toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_HeadingValidation_1(a1) CLASS HeadingValidation
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_HeadingValidation_1_Document(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_HeadingValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_HeadingValidation_1_Document(a1)


