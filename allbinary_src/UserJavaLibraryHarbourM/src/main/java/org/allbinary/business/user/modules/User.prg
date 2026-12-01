// Generated Code Do Not Modify
// package org.allbinary.business.user.modules
#include "hbclass.ch"

CREATE CLASS User INHERIT JObject
   VAR f_logUtil
   VAR f_userName
   VAR f_prefixName
   VAR f_firstName
   VAR f_lastName
   VAR f_middleName
   VAR f_suffixName
   VAR f_company
   VAR f_positionAtCompany
   VAR f_mainEmail
   VAR f_secondaryEmail
   VAR f_homePhone
   VAR f_cellPhone
   VAR f_workPhone
   VAR f_otherContact
   VAR f_electronicDevice
   VAR f_fax
   VAR f_role
   VAR f_encryption
   VAR f_secret
   VAR f_password
   VAR f_enable
   VAR f_permissions
   VAR f_userConfigurationInterface
   METHOD initFields_User()
   METHOD jifaces()
   METHOD jinit_User_0()
   METHOD jinit_User_1_HttpServletRequest(l_request)
   METHOD jinit_User_1_HashMap(l_userHashMap)
   METHOD getFormData_1(l_userHashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD setUserName_1(l_value)
   METHOD setPrefixName_1(l_value)
   METHOD setFirstName_1(l_value)
   METHOD setLastName_1(l_value)
   METHOD setMiddleName_1(l_value)
   METHOD setSuffixName_1(l_value)
   METHOD setCompany_1(l_value)
   METHOD setPositionAtCompany_1(l_value)
   METHOD setMainEmail_1(l_value)
   METHOD setSecondaryEmail_1(l_value)
   METHOD setHomePhone_1(l_value)
   METHOD setCellPhone_1(l_value)
   METHOD setWorkPhone_1(l_value)
   METHOD setOtherContact_1(l_value)
   METHOD setElectronicContact_1(l_value)
   METHOD setFax_1(l_value)
   METHOD setRole_1(l_role)
   METHOD setPermissions_1(l_value)
   METHOD setEncryption_1(l_value)
   METHOD setSecret_1(l_value)
   METHOD setPassword_1(l_value)
   METHOD enable_0()
   METHOD disable_0()
   METHOD setEnable_1(l_enable)
   METHOD getUserName_0()
   METHOD getPrefixName_0()
   METHOD getFirstName_0()
   METHOD getLastName_0()
   METHOD getMiddleName_0()
   METHOD getSuffixName_0()
   METHOD getCompany_0()
   METHOD getPositionAtCompany_0()
   METHOD getMainEmail_0()
   METHOD getSecondaryEmail_0()
   METHOD getHomePhone_0()
   METHOD getCellPhone_0()
   METHOD getWorkPhone_0()
   METHOD getOtherContact_0()
   METHOD getElectronicContact_0()
   METHOD getFax_0()
   METHOD getRole_0()
   METHOD getPermissions_0()
   METHOD getEncryption_0()
   METHOD getSecret_0()
   METHOD getPassword_0()
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD toPasswordHashMap_0()
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
   METHOD isSessionValid_0()
   METHOD getKey_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getUserConfigurationInterface_0()
   METHOD setUserConfigurationInterface_1(l_userConfigurationInterface)
   METHOD jinit_User_1(a1)
ENDCLASS

CREATE CLASS User_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION User_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := User_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS User_jstatics
   RETURN Self

METHOD initFields_User() CLASS User
   User_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS User
   RETURN " UserInterface " + ::JObject:jifaces()

    
METHOD jinit_User_0() CLASS User
   ::JObject:jinit_JObject_0()
   ::initFields_User()
        Self:f_userConfigurationInterface := UserConfigurationInterfaceFactory_jcls():getInstance_0()
        Self:f_password := Password():jinit_Password_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
   RETURN Self

    
METHOD jinit_User_1_HttpServletRequest(l_request) CLASS User
   ::JObject:jinit_JObject_0()
   ::initFields_User()
        ::getFormData_1( RequestParams():jinit_RequestParams_1( l_request ):toHashMap_0() )
        Self:f_userConfigurationInterface := UserConfigurationInterfaceFactory_jcls():getInstance_1( ::getRole_0() )
   RETURN Self

    
METHOD jinit_User_1_HashMap(l_userHashMap) CLASS User
   ::JObject:jinit_JObject_0()
   ::initFields_User()
        ::getFormData_1( l_userHashMap )
        Self:f_userConfigurationInterface := UserConfigurationInterfaceFactory_jcls():getInstance_1( ::getRole_0() )
   RETURN Self

    
METHOD getFormData_1(l_userHashMap) CLASS User
   LOCAL l_stringUtil, l_passwordString, l_stringValidationUtil, l_encryption, l_secret
        Self:f_userName := UserName():jinit_UserName_1( l_userHashMap ):get_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_passwordString := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_PASSWORD ) )
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( l_stringValidationUtil:isEmpty_1( Self:f_userName ) .AND. l_stringValidationUtil:isEmpty_1( l_passwordString ) )
            Self:f_userName := l_stringUtil:getNonNull_1( l_userHashMap:get_1( WeblisketSessionData_jcls():f_REMOVABLEUSERNAME ) )
            l_passwordString := l_stringUtil:getNonNull_1( l_userHashMap:get_1( WeblisketSessionData_jcls():f_REMOVABLEPASSWORD ) )
        ENDIF
        l_encryption := l_stringUtil:getNonNull_1( l_userHashMap:get_1( EntryData_jcls():getInstance_0():f_ENCRYPTION ) )
        l_secret := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_SECRET ) )
        Self:f_password := Password():jinit_Password_1( l_passwordString )
        Self:f_prefixName := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_PREFIXNAME ) )
        Self:f_firstName := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_FIRSTNAME ) )
        Self:f_lastName := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_LASTNAME ) )
        Self:f_middleName := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_MIDDLENAME ) )
        Self:f_suffixName := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_SUFFIXNAME ) )
        Self:f_company := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_COMPANY ) )
        Self:f_positionAtCompany := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_POSITIONATCOMPANY ) )
        Self:f_mainEmail := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_MAINEMAIL ) )
        Self:f_secondaryEmail := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_SECONDARYEMAIL ) )
        Self:f_homePhone := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_HOMEPHONE ) )
        Self:f_cellPhone := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_CELLPHONE ) )
        Self:f_workPhone := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_WORKPHONE ) )
        Self:f_otherContact := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_OTHERCONTACT ) )
        Self:f_electronicDevice := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_ELECTRONICDEVICE ) )
        Self:f_fax := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_FAX ) )
        Self:f_role := UserRoleB_jcls():getRole_1( l_userHashMap:get_1( UserRoleData_jcls():f_NAME:toString_0() ) )
        Self:f_permissions := l_stringUtil:getNonNull_1( l_userHashMap:get_1( UserData_jcls():f_PERMISSIONS ) )
        IF ( ( ! l_stringValidationUtil:isEmpty_1( Self:f_permissions ) ) .AND. ( Self:f_permissions:compareTo_1( StoreFrontData_jcls():getInstance_0():f_NAME ) == 0 ) )
            Self:f_permissions := l_stringUtil:getNonNull_1( l_userHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME ) )
        ELSEIF ( Self:f_permissions == NIL )
            Self:f_permissions := e"No Permissions"
        ENDIF
        Self:f_enable := l_stringUtil:getNonNull_1( l_userHashMap:get_1( EntryData_jcls():getInstance_0():f_ENABLE ) )
    RETURN NIL

    
METHOD isValid_0() CLASS User
   LOCAL l_valid, l_stringValidationUtil, jvrv, jvx := "", jvcN79453, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valid := .T.
            IF ( ! UserName_jcls():getInstance_0():isValid_1( Self:f_userName ):booleanValue_0() )
                l_valid := .F.
            ENDIF
            IF ( ! Self:f_password:isValid_0():booleanValue_0() )
                l_valid := .F.
            ENDIF
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_firstName, 1, UserData_jcls():f_MAXLEN ) )
                l_valid := .F.
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_lastName, 1, UserData_jcls():f_MAXLEN ) )
                l_valid := .F.
            ENDIF
            IF ( ( ! l_stringValidationUtil:isValidRequired_3( Self:f_mainEmail, 1, UserData_jcls():f_MAXLEN ) ) .OR. ( Self:f_mainEmail:indexOf_1( e"@" ) == JR_I32( - ( 1 ) ) ) )
                l_valid := .F.
            ENDIF
            jvrv := l_valid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN79453
            IF ValType( jvcN79453 ) != "C"
                jvcN79453 := JR_Caught( jvcN79453 )
                IF JR_InstanceOf( jvcN79453, "Exception" )
                l_e := jvcN79453
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VALIDATIONERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( e"Failed to validate form", Self, l_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN79453 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS User
   LOCAL l_stringValidationUtil, l_stringBuffer, jvrv, jvx := "", jvcN80333, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( UserName_jcls():getValidationInfo_1( Self:f_userName ) )
            l_stringBuffer:append_1( Self:f_password:getValidationInfo_0() )
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_firstName, 1, UserData_jcls():f_MAXLEN ) )
                l_stringBuffer:append_1( e"Please enter a valid First Name.<br />" )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_lastName, 1, UserData_jcls():f_MAXLEN ) )
                l_stringBuffer:append_1( e"Please enter a valid Last Name.<br />" )
            ENDIF
            IF ( ( ! l_stringValidationUtil:isValidRequired_3( Self:f_mainEmail, 1, UserData_jcls():f_MAXLEN ) ) .OR. ( Self:f_mainEmail:indexOf_1( e"@" ) == JR_I32( - ( 1 ) ) ) )
                l_stringBuffer:append_1( e"Please enter a valid email address.<br />" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN80333
            IF ValType( jvcN80333 ) != "C"
                jvcN80333 := JR_Caught( jvcN80333 )
                IF JR_InstanceOf( jvcN80333, "Exception" )
                l_e := jvcN80333
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN80333 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setUserName_1(l_value) CLASS User
        Self:f_userName := l_value
    RETURN NIL

    
METHOD setPrefixName_1(l_value) CLASS User
        Self:f_prefixName := l_value
    RETURN NIL

    
METHOD setFirstName_1(l_value) CLASS User
        Self:f_firstName := l_value
    RETURN NIL

    
METHOD setLastName_1(l_value) CLASS User
        Self:f_lastName := l_value
    RETURN NIL

    
METHOD setMiddleName_1(l_value) CLASS User
        Self:f_middleName := l_value
    RETURN NIL

    
METHOD setSuffixName_1(l_value) CLASS User
        Self:f_suffixName := l_value
    RETURN NIL

    
METHOD setCompany_1(l_value) CLASS User
        Self:f_company := l_value
    RETURN NIL

    
METHOD setPositionAtCompany_1(l_value) CLASS User
        Self:f_positionAtCompany := l_value
    RETURN NIL

    
METHOD setMainEmail_1(l_value) CLASS User
        Self:f_mainEmail := l_value
    RETURN NIL

    
METHOD setSecondaryEmail_1(l_value) CLASS User
        Self:f_secondaryEmail := l_value
    RETURN NIL

    
METHOD setHomePhone_1(l_value) CLASS User
        Self:f_homePhone := l_value
    RETURN NIL

    
METHOD setCellPhone_1(l_value) CLASS User
        Self:f_cellPhone := l_value
    RETURN NIL

    
METHOD setWorkPhone_1(l_value) CLASS User
        Self:f_workPhone := l_value
    RETURN NIL

    
METHOD setOtherContact_1(l_value) CLASS User
        Self:f_otherContact := l_value
    RETURN NIL

    
METHOD setElectronicContact_1(l_value) CLASS User
        Self:f_electronicDevice := l_value
    RETURN NIL

    
METHOD setFax_1(l_value) CLASS User
        Self:f_fax := l_value
    RETURN NIL

    
METHOD setRole_1(l_role) CLASS User
        Self:f_role := l_role
    RETURN NIL

    
METHOD setPermissions_1(l_value) CLASS User
        Self:f_permissions := l_value
    RETURN NIL

    
METHOD setEncryption_1(l_value) CLASS User
        Self:f_encryption := l_value
    RETURN NIL

    
METHOD setSecret_1(l_value) CLASS User
        Self:f_secret := l_value
    RETURN NIL

    
METHOD setPassword_1(l_value) CLASS User
        Self:f_password:set_1( l_value )
    RETURN NIL

    
METHOD enable_0() CLASS User
        ::setEnable_1( e"Yes" )
    RETURN NIL

    
METHOD disable_0() CLASS User
        ::setEnable_1( e"No" )
    RETURN NIL

    
METHOD setEnable_1(l_enable) CLASS User
        Self:f_enable := l_enable
    RETURN NIL

    
METHOD getUserName_0() CLASS User
        RETURN Self:f_userName

    
METHOD getPrefixName_0() CLASS User
        RETURN Self:f_prefixName

    
METHOD getFirstName_0() CLASS User
        RETURN Self:f_firstName

    
METHOD getLastName_0() CLASS User
        RETURN Self:f_lastName

    
METHOD getMiddleName_0() CLASS User
        RETURN Self:f_middleName

    
METHOD getSuffixName_0() CLASS User
        RETURN Self:f_suffixName

    
METHOD getCompany_0() CLASS User
        RETURN Self:f_company

    
METHOD getPositionAtCompany_0() CLASS User
        RETURN Self:f_positionAtCompany

    
METHOD getMainEmail_0() CLASS User
        RETURN Self:f_mainEmail

    
METHOD getSecondaryEmail_0() CLASS User
        RETURN Self:f_secondaryEmail

    
METHOD getHomePhone_0() CLASS User
        RETURN Self:f_homePhone

    
METHOD getCellPhone_0() CLASS User
        RETURN Self:f_cellPhone

    
METHOD getWorkPhone_0() CLASS User
        RETURN Self:f_workPhone

    
METHOD getOtherContact_0() CLASS User
        RETURN Self:f_otherContact

    
METHOD getElectronicContact_0() CLASS User
        RETURN Self:f_electronicDevice

    
METHOD getFax_0() CLASS User
        RETURN Self:f_fax

    
METHOD getRole_0() CLASS User
        RETURN Self:f_role

    
METHOD getPermissions_0() CLASS User
        RETURN Self:f_permissions

    
METHOD getEncryption_0() CLASS User
        RETURN Self:f_encryption

    
METHOD getSecret_0() CLASS User
        RETURN Self:f_secret

    
METHOD getPassword_0() CLASS User
        RETURN Self:f_password:get_0()

    
METHOD toVector_0() CLASS User
   LOCAL l_values, l_userConfigurationDomDocumentMapping, l_calendar, l_time
        l_values := BasicArrayListD():jinit_BasicArrayListD_0()
        l_values:add_1( Self:f_userName )
        l_values:add_1( Self:f_prefixName )
        l_values:add_1( Self:f_firstName )
        l_values:add_1( Self:f_lastName )
        l_values:add_1( Self:f_middleName )
        l_values:add_1( Self:f_suffixName )
        l_values:add_1( Self:f_company )
        l_values:add_1( Self:f_positionAtCompany )
        l_values:add_1( Self:f_mainEmail )
        l_values:add_1( Self:f_secondaryEmail )
        l_values:add_1( Self:f_homePhone )
        l_values:add_1( Self:f_cellPhone )
        l_values:add_1( Self:f_workPhone )
        l_values:add_1( Self:f_otherContact )
        l_values:add_1( Self:f_electronicDevice )
        l_values:add_1( Self:f_fax )
        l_values:add_1( ::getRole_0():toString_0() )
        l_userConfigurationDomDocumentMapping := UserConfigurationDomDocumentMapping():jinit_UserConfigurationDomDocumentMapping_1( ::getUserConfigurationInterface_0() )
        l_values:add_1( l_userConfigurationDomDocumentMapping:toDomDocumentString_0() )
        l_values:add_1( Self:f_permissions )
        l_values:addAllList_1( Self:f_password:toVector_1( Self:f_secret ) )
        l_values:add_1( Self:f_enable )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:add_1( l_time )
        l_values:add_1( l_time )
        RETURN l_values

    
METHOD toHashMap_0() CLASS User
   LOCAL l_values, l_userConfigurationDomDocumentMapping, l_calendar, l_time
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_values:put_2( UserData_jcls():f_USERNAME, ::f_userName )
        l_values:put_2( UserData_jcls():f_PREFIXNAME, ::f_prefixName )
        l_values:put_2( UserData_jcls():f_FIRSTNAME, ::f_firstName )
        l_values:put_2( UserData_jcls():f_LASTNAME, ::f_lastName )
        l_values:put_2( UserData_jcls():f_MIDDLENAME, ::f_middleName )
        l_values:put_2( UserData_jcls():f_SUFFIXNAME, ::f_suffixName )
        l_values:put_2( UserData_jcls():f_COMPANY, ::f_company )
        l_values:put_2( UserData_jcls():f_POSITIONATCOMPANY, ::f_positionAtCompany )
        l_values:put_2( UserData_jcls():f_MAINEMAIL, ::f_mainEmail )
        l_values:put_2( UserData_jcls():f_SECONDARYEMAIL, ::f_secondaryEmail )
        l_values:put_2( UserData_jcls():f_HOMEPHONE, ::f_homePhone )
        l_values:put_2( UserData_jcls():f_CELLPHONE, ::f_cellPhone )
        l_values:put_2( UserData_jcls():f_WORKPHONE, ::f_workPhone )
        l_values:put_2( UserData_jcls():f_OTHERCONTACT, ::f_otherContact )
        l_values:put_2( UserData_jcls():f_ELECTRONICDEVICE, ::f_electronicDevice )
        l_values:put_2( UserData_jcls():f_FAX, ::f_fax )
        IF ( ::getRole_0() != NIL )
            l_values:put_2( UserRoleData_jcls():f_NAME:toString_0(), ::getRole_0():toString_0() )
        ENDIF
        l_userConfigurationDomDocumentMapping := UserConfigurationDomDocumentMapping():jinit_UserConfigurationDomDocumentMapping_1( ::getUserConfigurationInterface_0() )
        l_values:put_2( UserData_jcls():f_CONFIGURATION, l_userConfigurationDomDocumentMapping:toDomDocumentString_0() )
        l_values:put_2( UserData_jcls():f_PERMISSIONS, Self:f_permissions )
        l_values:putAll_1( Self:f_password:toHashMap_1( Self:f_secret ) )
        l_values:put_2( EntryData_jcls():getInstance_0():f_ENABLE, Self:f_enable )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_values

    
METHOD toPasswordHashMap_0() CLASS User
        RETURN Self:f_password:toHashMap_1( Self:f_secret )

    
METHOD validateSession_1(l_weblisketSession) CLASS User
        l_weblisketSession:setAuthenticated_0()
        l_weblisketSession:setRole_1( ::getRole_0() )
        l_weblisketSession:setUserName_1( ::getUserName_0() )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS User
    RETURN NIL

    
METHOD isSessionValid_0() CLASS User
        RETURN .T.

    
METHOD getKey_0() CLASS User
        RETURN Self:f_userName

    
METHOD toValidationInfoDoc_0() CLASS User
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS User
        RETURN NIL

    
METHOD getUserConfigurationInterface_0() CLASS User
        RETURN Self:f_userConfigurationInterface

    
METHOD setUserConfigurationInterface_1(l_userConfigurationInterface) CLASS User
        Self:f_userConfigurationInterface := l_userConfigurationInterface
    RETURN NIL


METHOD jinit_User_1(a1) CLASS User
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::jinit_User_1_HttpServletRequest(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_User_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_User_1_HttpServletRequest(a1)


