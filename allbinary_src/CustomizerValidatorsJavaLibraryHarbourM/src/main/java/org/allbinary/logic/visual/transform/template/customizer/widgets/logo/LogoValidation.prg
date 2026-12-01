// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
#include "hbclass.ch"

CREATE CLASS LogoValidation INHERIT Validation
   VAR f_logUtil
   VAR f_logoFileItem
   VAR f_logoAbPath
   VAR f_logoFile
   VAR f_isFile INIT .F.
   METHOD initFields_LogoValidation()
   METHOD jifaces()
   METHOD jinit_LogoValidation_0()
   METHOD jinit_LogoValidation_1_Node(l_node)
   METHOD jinit_LogoValidation_1_HashMap(l_hashMap)
   METHOD getFormData_1(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD processLogoFile_0()
   METHOD jinit_LogoValidation_1(a1)
ENDCLASS

CREATE CLASS LogoValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogoValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogoValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogoValidation_jstatics
   RETURN Self

METHOD initFields_LogoValidation() CLASS LogoValidation
   LogoValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS LogoValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_LogoValidation_0() CLASS LogoValidation
   ::Validation:jinit_Validation_0()
   ::initFields_LogoValidation()
        Self:f_isFile := .F.
        Self:f_logoAbPath := NIL
        Self:f_logoFile := NIL
   RETURN Self

    
METHOD jinit_LogoValidation_1_Node(l_node) CLASS LogoValidation
   ::Validation:jinit_Validation_0()
   ::initFields_LogoValidation()
        Self:f_isFile := .F.
        Self:f_logoAbPath := AbPath():jinit_AbPath_2( DomSearchHelper_jcls():getNode_2( LogoData_jcls():getInstance_0():f_IMAGEPATH, l_node:getChildNodes_0() ):getNodeValue_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        Self:f_logoFile := DomSearchHelper_jcls():getNode_2( LogoData_jcls():getInstance_0():f_IMAGEFILENAME, l_node:getChildNodes_0() ):getNodeValue_0()
   RETURN Self

    
METHOD jinit_LogoValidation_1_HashMap(l_hashMap) CLASS LogoValidation
   ::Validation:jinit_Validation_0()
   ::initFields_LogoValidation()
        Self:f_isFile := .T.
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD getFormData_1(l_hashMap) CLASS LogoValidation
   LOCAL l_stringBuffer
        Self:f_logoFileItem := l_hashMap:get_1( LogoData_jcls():getInstance_0():f_IMAGE )
        Self:f_logoAbPath := AbPath():jinit_AbPath_2( l_hashMap:get_1( LogoData_jcls():getInstance_0():f_IMAGEPATH ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        IF ( Self:f_logoFileItem != NIL )
            Self:f_logoFile := HttpRequestUtil_jcls():getInstance_0():generateFileName_1( Self:f_logoFileItem:getName_0() )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"HashMap: " )
            l_stringBuffer:append_1( l_hashMap:toString_0() )
            l_stringBuffer:append_1( e"\nLogoFileName: " )
            l_stringBuffer:append_1( Self:f_logoFile )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"getFormData()" )
        ENDIF
    RETURN NIL

    
METHOD isValid_0() CLASS LogoValidation
   LOCAL l_valid, l_fileData, jvrv, jvx := "", jvcN72464, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            l_fileData := FileData_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"LogoValidation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( Self:f_logoAbPath:toString_0(), 0, 512 ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( ( e"logoPath is invalid: " + Self:f_logoAbPath:toString_0() ), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( Self:f_logoFile, l_fileData:f_MINLEN, l_fileData:f_MAXLEN ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( ( e"logoFile is invalid: " + Self:f_logoFile ), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF Self:f_isFile
                IF ( Self:f_logoFileItem == NIL )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
                IF ( ( Self:f_logoFileItem:getSize_0() > l_fileData:f_MAXIMAGEFILESIZE ) .OR. ( Self:f_logoFileItem:getSize_0() < l_fileData:f_MINIMAGEFILESIZE ) )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                        Self:f_logUtil:putF_3( ( ( ( e"Image File Is Not The Right Size. " + JR_Str( l_fileData:f_MINIMAGEFILESIZE ) ) + e"< > " ) + JR_Str( l_fileData:f_MAXIMAGEFILESIZE ) ), Self, Self:f_commonStrings:f_IS_VALID )
                    ENDIF
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Logo Validation: " + JR_Str( l_valid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72464
            IF ValType( jvcN72464 ) != "C"
                jvcN72464 := JR_Caught( jvcN72464 )
                IF JR_InstanceOf( jvcN72464, "Exception" )
                l_e := jvcN72464
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72464 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS LogoValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN73839, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Logo is not valid." )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73839
            IF ValType( jvcN73839 ) != "C"
                jvcN73839 := JR_Caught( jvcN73839 )
                IF JR_InstanceOf( jvcN73839, "Exception" )
                l_e := jvcN73839
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN73839 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS LogoValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS LogoValidation
        RETURN NIL

    
METHOD toHashMap_0() CLASS LogoValidation
   LOCAL l_stringUtil, l_hashMap
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( LogoData_jcls():getInstance_0():f_IMAGE, l_stringUtil:f_EMPTY_STRING )
        IF ( Self:f_logoFile != NIL )
            l_hashMap:put_2( LogoData_jcls():getInstance_0():f_IMAGEPATH, Self:f_logoAbPath:toString_0() )
            l_hashMap:put_2( LogoData_jcls():getInstance_0():f_IMAGEFILENAME, Self:f_logoFile )
        ELSE
            l_hashMap:put_2( LogoData_jcls():getInstance_0():f_IMAGEPATH, NIL )
            l_hashMap:put_2( LogoData_jcls():getInstance_0():f_IMAGEFILENAME, Self:f_logoFile )
        ENDIF
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS LogoValidation
   LOCAL l_hashMap
        l_hashMap := ::toHashMap_0()
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, LogoData_jcls():getInstance_0():f_NAME, l_hashMap )

    
METHOD processLogoFile_0() CLASS LogoValidation
   LOCAL l_stringBuffer
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Processing logoFile: " )
            l_stringBuffer:append_1( Self:f_logoAbPath:toString_0() )
            l_stringBuffer:append_1( Self:f_logoFile )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"processLogoFile()" )
        ENDIF
        LogoImageFileUtil():jinit_LogoImageFileUtil_2( Self:f_logoAbPath, Self:f_logoFile ):saveFiles_1( Self:f_logoFileItem )
    RETURN NIL


METHOD jinit_LogoValidation_1(a1) CLASS LogoValidation
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_LogoValidation_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_LogoValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_LogoValidation_1_Node(a1)


