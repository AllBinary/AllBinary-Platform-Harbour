// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item.download
#include "hbclass.ch"

CREATE CLASS DownloadableItemValidation INHERIT Validation
   VAR f_logUtil
   VAR f_downloadableItem
   MESSAGE initFields_DownloadableItemValidation METHOD jm1()
   METHOD jinit_DownloadableItemValidation_1(l_downloadableItem)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
ENDCLASS

CREATE CLASS DownloadableItemValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadableItemValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadableItemValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadableItemValidation_jstatics
   RETURN Self

METHOD jm1() CLASS DownloadableItemValidation
   DownloadableItemValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DownloadableItemValidation_1(l_downloadableItem) CLASS DownloadableItemValidation
   ::Validation:jinit_Validation_0()
   ::initFields_DownloadableItemValidation()
        Self:f_downloadableItem := l_downloadableItem
   RETURN Self

    
METHOD isValid_0() CLASS DownloadableItemValidation
   LOCAL jvrv, jvx := "", l_size, jvcN69770, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ( ( Self:f_downloadableItem:getId_0() == NIL ) .OR. ( Self:f_downloadableItem:getId_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getId_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( Self:f_downloadableItem:getId_0() != NIL ) .AND. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( Self:f_downloadableItem:getId_0() ) ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getSystem_0() == NIL ) .OR. ( Self:f_downloadableItem:getSystem_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getSystem_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getPlatform_0() == NIL ) .OR. ( Self:f_downloadableItem:getPlatform_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getPlatform_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getSpecialName_0() == NIL ) .OR. ( Self:f_downloadableItem:getSpecialName_0():length_0() < 0 ) ) .OR. ( Self:f_downloadableItem:getSpecialName_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getVersion_0() == NIL ) .OR. ( Self:f_downloadableItem:getVersion_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getVersion_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getChanges_0() == NIL ) .OR. ( Self:f_downloadableItem:getChanges_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getChanges_0():length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( Self:f_downloadableItem:getSize_0() == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_size := Self:f_downloadableItem:getSize_0():toString_0()
                IF ( ( l_size:length_0() < 1 ) .OR. ( l_size:length_0() > AbSqlData_jcls():f_MAXNUM ) )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            IF ( Self:f_downloadableItem:getValidTime_0() == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_size := Self:f_downloadableItem:getValidTime_0():toString_0()
                IF ( ( l_size:length_0() < 1 ) .OR. ( l_size:length_0() > AbSqlData_jcls():f_MAXNUM ) )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            IF ( Self:f_downloadableItem:getRetries_0() == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_size := Self:f_downloadableItem:getRetries_0():toString_0()
                IF ( ( l_size:length_0() < 1 ) .OR. ( l_size:length_0() > AbSqlData_jcls():f_MAXNUM ) )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69770
            IF ValType( jvcN69770 ) != "C"
                jvcN69770 := JR_Caught( jvcN69770 )
                IF JR_InstanceOf( jvcN69770, "Exception" )
                l_e := jvcN69770
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69770 )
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

    
METHOD validationInfo_0() CLASS DownloadableItemValidation
   LOCAL l_stringBuffer, l_size, jvrv, jvx := "", jvcN71686, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( ( ( Self:f_downloadableItem:getId_0() == NIL ) .OR. ( Self:f_downloadableItem:getId_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getId_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( e"Id is invalid. Must be number < " )
                l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXNUM )
                l_stringBuffer:append_1( e" and > 0 digits.<br/>" )
            ENDIF
            IF ( ( Self:f_downloadableItem:getId_0() != NIL ) .AND. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( Self:f_downloadableItem:getId_0() ) ) )
                l_stringBuffer:append_1( e"Id is invalid. Must be > 0.<br/>" )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getSystem_0() == NIL ) .OR. ( Self:f_downloadableItem:getSystem_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getSystem_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( e"System value is invalid. Must be < " )
                l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXSTRING )
                l_stringBuffer:append_1( e" and > 0 characters long.<br/>" )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getPlatform_0() == NIL ) .OR. ( Self:f_downloadableItem:getPlatform_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getPlatform_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( e"Platform value is invalid. Must be < " )
                l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXSTRING )
                l_stringBuffer:append_1( e" and > 0 characters long.<br/>" )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getSpecialName_0() == NIL ) .OR. ( Self:f_downloadableItem:getSpecialName_0():length_0() < 0 ) ) .OR. ( Self:f_downloadableItem:getSpecialName_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( e"Special Name value is invalid. Must be < " )
                l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXSTRING )
                l_stringBuffer:append_1( e" and > 0 characters long.<br/>" )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getVersion_0() == NIL ) .OR. ( Self:f_downloadableItem:getVersion_0():length_0() < 1 ) ) .OR. ( Self:f_downloadableItem:getVersion_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( e"Version value is invalid. Must be < " )
                l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXSTRING )
                l_stringBuffer:append_1( e" and > 0 characters long.<br/>" )
            ENDIF
            IF ( ( ( Self:f_downloadableItem:getChanges_0() == NIL ) .OR. ( Self:f_downloadableItem:getChanges_0():length_0() < 0 ) ) .OR. ( Self:f_downloadableItem:getChanges_0():length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_stringBuffer:append_1( e"Changes value is invalid. Must be < " )
                l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXBLOB )
                l_stringBuffer:append_1( e" and >= 0 characters long.<br/>" )
            ENDIF
            IF ( Self:f_downloadableItem:getSize_0() == NIL )
                l_stringBuffer:append_1( e"File Size is null" )
            ELSE
                l_size := Self:f_downloadableItem:getSize_0():toString_0()
                IF ( ( l_size:length_0() < 1 ) .OR. ( l_size:length_0() > AbSqlData_jcls():f_MAXNUM ) )
                    l_stringBuffer:append_1( e"File Size is invalid. Must be number < " )
                    l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXNUM )
                    l_stringBuffer:append_1( e" and > 0 digits.<br/>" )
                ENDIF
            ENDIF
            IF ( Self:f_downloadableItem:getValidTime_0() == NIL )
                l_stringBuffer:append_1( e"Valid Time is null" )
            ELSE
                l_size := Self:f_downloadableItem:getValidTime_0():toString_0()
                IF ( ( l_size:length_0() < 1 ) .OR. ( l_size:length_0() > AbSqlData_jcls():f_MAXNUM ) )
                    l_stringBuffer:append_1( e"Valid Time is invalid. Must be number < " )
                    l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXNUM )
                    l_stringBuffer:append_1( e" and > 0 digits.<br/>" )
                ENDIF
            ENDIF
            IF ( Self:f_downloadableItem:getRetries_0() == NIL )
                l_stringBuffer:append_1( e"Retries is null" )
            ELSE
                l_size := Self:f_downloadableItem:getRetries_0():toString_0()
                IF ( ( l_size:length_0() < 1 ) .OR. ( l_size:length_0() > AbSqlData_jcls():f_MAXNUM ) )
                    l_stringBuffer:append_1( e"Retries is invalid. Must be number < " )
                    l_stringBuffer:appendint_1( AbSqlData_jcls():f_MAXNUM )
                    l_stringBuffer:append_1( e" and > 0 digits.<br/>" )
                ENDIF
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71686
            IF ValType( jvcN71686 ) != "C"
                jvcN71686 := JR_Caught( jvcN71686 )
                IF JR_InstanceOf( jvcN71686, "Exception" )
                l_e := jvcN71686
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN71686 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS DownloadableItemValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS DownloadableItemValidation
        RETURN NIL



