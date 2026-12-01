// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS BasicItemValidation INHERIT Validation
   VAR f_logUtil
   VAR f_MAXWEIGHT INIT 0
   VAR f_MAXPRICE INIT 0
   VAR f_itemInterface
   METHOD initFields_BasicItemValidation()
   METHOD jinit_BasicItemValidation_1(l_itemInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
ENDCLASS

CREATE CLASS BasicItemValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicItemValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicItemValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicItemValidation_jstatics
   RETURN Self

METHOD initFields_BasicItemValidation() CLASS BasicItemValidation
   BasicItemValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_MAXWEIGHT := 14
    ::f_MAXPRICE := 14
   RETURN Self

    
METHOD jinit_BasicItemValidation_1(l_itemInterface) CLASS BasicItemValidation
   ::Validation:jinit_Validation_0()
   ::initFields_BasicItemValidation()
        Self:f_itemInterface := l_itemInterface
   RETURN Self

    
METHOD isValid_0() CLASS BasicItemValidation
   LOCAL jvrv, jvx := "", l_stringValidationUtil, jvcN70089, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ( ( Self:f_itemInterface:getId_0() == NIL ) .OR. ( Self:f_itemInterface:getId_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getId_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF ( ( Self:f_itemInterface:getId_0() != NIL ) .AND. ( ! l_stringValidationUtil:isNumber_1( Self:f_itemInterface:getId_0() ) ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getNumber_0() == NIL ) .OR. ( Self:f_itemInterface:getNumber_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getNumber_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( Self:f_itemInterface:getNumber_0() != NIL ) .AND. ( ! l_stringValidationUtil:isNumber_1( Self:f_itemInterface:getNumber_0() ) ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getInBaskets_0() == NIL ) .OR. ( Self:f_itemInterface:getInBaskets_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getInBaskets_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( Self:f_itemInterface:getInBaskets_0() != NIL ) .AND. ( ! l_stringValidationUtil:isNumber_1( Self:f_itemInterface:getInBaskets_0() ) ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getWeight_0() == NIL ) .OR. ( Self:f_itemInterface:getWeight_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getWeight_0():length_0() > Self:f_MAXWEIGHT ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( Self:f_itemInterface:getWeight_0() != NIL ) .AND. ( ! l_stringValidationUtil:isNumber_1( Self:f_itemInterface:getWeight_0() ) ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getEnabled_0() == NIL ) .OR. ( Self:f_itemInterface:getEnabled_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getEnabled_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getNewOrUsed_0() == NIL ) .OR. ( Self:f_itemInterface:getNewOrUsed_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getNewOrUsed_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getSummary_0() == NIL ) .OR. ( Self:f_itemInterface:getSummary_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getSummary_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getDescription_0() == NIL ) .OR. ( Self:f_itemInterface:getDescription_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getDescription_0():length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getKeywords_0() == NIL ) .OR. ( Self:f_itemInterface:getKeywords_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getKeywords_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getCategory_0() == NIL ) .OR. ( Self:f_itemInterface:getCategory_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getCategory_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getType_0() == NIL ) .OR. ( Self:f_itemInterface:getType_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getType_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( Self:f_itemInterface:getPrice_0() == NIL ) .OR. ( ! Self:f_itemInterface:getPrice_0():isValid_0() ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getCustoms_0() == NIL ) .OR. ( Self:f_itemInterface:getCustoms_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getCustoms_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getDownloads_0() == NIL ) .OR. ( Self:f_itemInterface:getDownloads_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getDownloads_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getGroups_0() == NIL ) .OR. ( Self:f_itemInterface:getGroups_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getGroups_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getOptions_0() == NIL ) .OR. ( Self:f_itemInterface:getOptions_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getOptions_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getPermissions_0() == NIL ) .OR. ( Self:f_itemInterface:getPermissions_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getPermissions_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getSpecials_0() == NIL ) .OR. ( Self:f_itemInterface:getSpecials_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getSpecials_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70089
            IF ValType( jvcN70089 ) != "C"
                jvcN70089 := JR_Caught( jvcN70089 )
                IF JR_InstanceOf( jvcN70089, "Exception" )
                l_e := jvcN70089
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70089 )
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

    
METHOD validationInfo_0() CLASS BasicItemValidation
   LOCAL l_stringBuffer, l_stringValidationUtil, jvrv, jvx := "", jvcN73477, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( ( ( Self:f_itemInterface:getId_0() == NIL ) .OR. ( Self:f_itemInterface:getId_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getId_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Id is invalid. Must be number < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF ( ( Self:f_itemInterface:getId_0() != NIL ) .AND. ( ! l_stringValidationUtil:isNumber_1( Self:f_itemInterface:getId_0() ) ) )
                l_stringBuffer:append_1( e"Id is invalid. Must be > 0.<br />" )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getNumber_0() == NIL ) .OR. ( Self:f_itemInterface:getNumber_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getNumber_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Number of items is invalid. Must be number < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            IF ( ( Self:f_itemInterface:getNumber_0() != NIL ) .AND. ( ! l_stringValidationUtil:isNumber_1( Self:f_itemInterface:getNumber_0() ) ) )
                l_stringBuffer:append_1( e"Number of items value is not a valid number.<br />" )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getInBaskets_0() == NIL ) .OR. ( Self:f_itemInterface:getInBaskets_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getInBaskets_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Number in baskets is invalid. Must be < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            IF ( ( Self:f_itemInterface:getInBaskets_0() != NIL ) .AND. ( ! l_stringValidationUtil:isNumber_1( Self:f_itemInterface:getInBaskets_0() ) ) )
                l_stringBuffer:append_1( e"In Baskets value is not a valid number.<br />" )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getWeight_0() == NIL ) .OR. ( Self:f_itemInterface:getWeight_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getWeight_0():length_0() > Self:f_MAXWEIGHT ) )
                l_stringBuffer:append_1( ( ( e"Weight value is invalid. Must be < " + JR_Str( Self:f_MAXWEIGHT ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            IF ( ( Self:f_itemInterface:getWeight_0() != NIL ) .AND. ( ! l_stringValidationUtil:isNumber_1( Self:f_itemInterface:getWeight_0() ) ) )
                l_stringBuffer:append_1( e"Weight value is not a valid number.<br />" )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getEnabled_0() == NIL ) .OR. ( Self:f_itemInterface:getEnabled_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getEnabled_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( ( ( e"For Sale value is invalid. Must be < " + JR_Str( AbSqlData_jcls():f_MAXSTRING ) ) + e" and > 0 characters long.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getNewOrUsed_0() == NIL ) .OR. ( Self:f_itemInterface:getNewOrUsed_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getNewOrUsed_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( ( ( e"New Or Used value is invalid. Must be < " + JR_Str( AbSqlData_jcls():f_MAXSTRING ) ) + e" and > 0 characters long.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getSummary_0() == NIL ) .OR. ( Self:f_itemInterface:getSummary_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getSummary_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( ( ( e"Summary value is invalid. Must be < " + JR_Str( AbSqlData_jcls():f_MAXSTRING ) ) + e" and > 0 characters long.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getDescription_0() == NIL ) .OR. ( Self:f_itemInterface:getDescription_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getDescription_0():length_0() > AbSqlData_jcls():f_MAXBLOB ) )
                l_stringBuffer:append_1( ( ( e"Description value is invalid. Must be < " + JR_Str( AbSqlData_jcls():f_MAXBLOB ) ) + e" and > 0 characters long.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getKeywords_0() == NIL ) .OR. ( Self:f_itemInterface:getKeywords_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getKeywords_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( ( ( e"Keywords value is invalid. Must be < " + JR_Str( AbSqlData_jcls():f_MAXSTRING ) ) + e" and > 0 characters long.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getCategory_0() == NIL ) .OR. ( Self:f_itemInterface:getCategory_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getCategory_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( ( ( e"Category value is invalid. Must be < " + JR_Str( AbSqlData_jcls():f_MAXSTRING ) ) + e" and > 0 characters long.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getType_0() == NIL ) .OR. ( Self:f_itemInterface:getType_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getType_0():length_0() > AbSqlData_jcls():f_MAXSTRING ) )
                l_stringBuffer:append_1( ( ( e"Type value is invalid. Must be < " + JR_Str( AbSqlData_jcls():f_MAXSTRING ) ) + e" and > 0 characters long.<br />" ) )
            ENDIF
            IF ( ( Self:f_itemInterface:getPrice_0() == NIL ) .OR. ( ! Self:f_itemInterface:getPrice_0():isValid_0() ) )
                l_stringBuffer:append_1( ( ( e"Price value is invalid. Must be < " + JR_Str( Self:f_MAXPRICE ) ) + e" and > 0 in length.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getCustoms_0() == NIL ) .OR. ( Self:f_itemInterface:getCustoms_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getCustoms_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Custom items value is invalid. Must be number < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getDownloads_0() == NIL ) .OR. ( Self:f_itemInterface:getDownloads_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getDownloads_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Downloadable item value is invalid. Must be number < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getGroups_0() == NIL ) .OR. ( Self:f_itemInterface:getGroups_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getGroups_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Group item value is invalid. Must be number < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getOptions_0() == NIL ) .OR. ( Self:f_itemInterface:getOptions_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getOptions_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Option item value is invalid. Must be number < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getPermissions_0() == NIL ) .OR. ( Self:f_itemInterface:getPermissions_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getPermissions_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Permission item value is invalid. Must be number < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            IF ( ( ( Self:f_itemInterface:getSpecials_0() == NIL ) .OR. ( Self:f_itemInterface:getSpecials_0():length_0() < 1 ) ) .OR. ( Self:f_itemInterface:getSpecials_0():length_0() > AbSqlData_jcls():f_MAXNUM ) )
                l_stringBuffer:append_1( ( ( e"Special item value is invalid. Must be number < " + JR_Str( AbSqlData_jcls():f_MAXNUM ) ) + e" and > 0 digits.<br />" ) )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73477
            IF ValType( jvcN73477 ) != "C"
                jvcN73477 := JR_Caught( jvcN73477 )
                IF JR_InstanceOf( jvcN73477, "Exception" )
                l_e := jvcN73477
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN73477 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS BasicItemValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS BasicItemValidation
        RETURN NIL



