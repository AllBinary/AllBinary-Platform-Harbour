// Generated Code Do Not Modify
// package org.allbinary.business.context.modules.storefront
#include "hbclass.ch"

CREATE CLASS StoreFront INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_directory
   VAR f_stringUtil
   VAR f_abPathUtil
   VAR f_name
   VAR f_basketName
   VAR f_homeHostName
   VAR f_homeHostNamePath
   VAR f_hostName
   VAR f_hostNamePath
   VAR f_testHomeHostName
   VAR f_testHomeHostNamePath
   VAR f_testHostName
   VAR f_testHostNamePath
   VAR f_imagePath
   VAR f_staticPath
   VAR f_categoryPath
   VAR f_inventoryControl
   VAR f_contextConfigurationInterface
   VAR f_subStores
   VAR f_tagLocation
   VAR f_packageLocation
   VAR f_ftp
   VAR f_ftpPath
   VAR f_ftpUserName
   VAR f_ftpPassword
   VAR f_testFtp
   VAR f_testFtpPath
   VAR f_testFtpUserName
   VAR f_testFtpPassword
   VAR f_timeCreated
   VAR f_lastModified
   VAR f_MINCHAR INIT 0
   VAR f_MINSTORENAMELENGTH INIT 0
   VAR f_MAXCHAR INIT 0
   VAR f_EMPTY_STRING
   VAR f_ONE_EMPTY_STRING_ARRAY
   METHOD initFields_StoreFront()
   METHOD jifaces()
   METHOD jinit_StoreFront_0()
   METHOD jinit_StoreFront_1_HttpServletRequest(l_request)
   METHOD jinit_StoreFront_1_HashMap(l_hashMap)
   METHOD isColumn_1(l_columnName)
   METHOD createPath_2(l_key, l_hashMap)
   METHOD createPath_3(l_append, l_key, l_hashMap)
   METHOD get_2(l_key, l_hashMap)
   METHOD create_3(l_append, l_key, l_hashMap)
   METHOD getFormData_1(l_storeHashMap)
   METHOD isNameValid_0()
   METHOD isValid_0()
   METHOD nameValidationInfo_0()
   METHOD validationInfo_0()
   METHOD getTestHtmlPath_0()
   METHOD getCurrentHostName_0()
   METHOD getCurrentHostNamePath_0()
   METHOD getCurrentHomeHostName_0()
   METHOD getCurrentHomeHostNamePath_0()
   METHOD getName_0()
   METHOD getBasketName_0()
   METHOD getHomeHostName_0()
   METHOD getHomeHostNamePath_0()
   METHOD getHostName_0()
   METHOD getHostNamePath_0()
   METHOD getTestHomeHostName_0()
   METHOD getTestHomeHostNamePath_0()
   METHOD getTestHostName_0()
   METHOD getTestHostNamePath_0()
   METHOD getStaticPath_0()
   METHOD getCategoryPath_0()
   METHOD getInventoryControl_0()
   METHOD getSubStores_0()
   METHOD getTagLocation_0()
   METHOD getPackageLocation_0()
   METHOD getFtp_0()
   METHOD getFtpUserName_0()
   METHOD getFtpPassword_0()
   METHOD getTestFtp_0()
   METHOD getTestFtpUserName_0()
   METHOD getTestFtpPassword_0()
   METHOD getFtpPath_0()
   METHOD getTestFtpPath_0()
   METHOD getTimeCreated_0()
   METHOD getLastModified_0()
   METHOD setName_1(l_value)
   METHOD setBasketName_1(l_value)
   METHOD setHomeHostName_1(l_value)
   METHOD setHomeHostNamePath_1(l_value)
   METHOD setHostName_1(l_value)
   METHOD setHostNamePath_1(l_value)
   METHOD setTestHomeHostName_1(l_value)
   METHOD setTestHomeHostNamePath_1(l_value)
   METHOD setTestHostName_1(l_value)
   METHOD setTestHostNamePath_1(l_value)
   METHOD setImagePath_1(l_value)
   METHOD setStaticPath_1(l_value)
   METHOD setCategoryPath_1(l_value)
   METHOD setSubStores_1(l_value)
   METHOD setTagLocation_1(l_value)
   METHOD setPackageLocation_1(l_value)
   METHOD setInventoryControl_1(l_value)
   METHOD getPackageLocation_1(l_value)
   METHOD setFtp_1(l_value)
   METHOD setFtpUserName_1(l_value)
   METHOD setFtpPassword_1(l_value)
   METHOD setTestFtp_1(l_value)
   METHOD setTestFtpUserName_1(l_value)
   METHOD setTestFtpPassword_1(l_value)
   METHOD setTimeCreated_1(l_value)
   METHOD setLastModified_1(l_value)
   METHOD setFtpPath_1(l_value)
   METHOD setTestFtpPath_1(l_value)
   METHOD createDirectories_0()
   METHOD install_2(l_current, l_total)
   METHOD installViews_4(l_fromDirectoryAbPath, l_toDirectoryAbPath, l_current, l_total)
   METHOD installResources_3(l_fromDirectoryAbPath, l_current, l_total)
   METHOD installMedia_3(l_fromDirectoryAbPath, l_current, l_total)
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD getKey_0()
   METHOD getContextConfigurationInterface_0()
   METHOD setContextConfigurationInterface_1(l_contextConfigurationInterface)
   METHOD jinit_StoreFront_1(a1)
ENDCLASS

CREATE CLASS StoreFront_jstatics
   VAR f_RESOURCES
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFront_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFront_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFront_jstatics
    ::f_RESOURCES := ( e" Resources" + AbPathData_jcls():getInstance_0():f_SEPARATOR )
   RETURN Self

METHOD initFields_StoreFront() CLASS StoreFront
   StoreFront_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_directory := JDirectory_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_abPathUtil := AbPathUtil_jcls():getInstance_0()
    ::f_name := Self:f_stringUtil:f_EMPTY_STRING
    ::f_basketName := Self:f_stringUtil:f_EMPTY_STRING
    ::f_homeHostName := Self:f_stringUtil:f_EMPTY_STRING
    ::f_homeHostNamePath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_hostName := Self:f_stringUtil:f_EMPTY_STRING
    ::f_hostNamePath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_testHomeHostName := Self:f_stringUtil:f_EMPTY_STRING
    ::f_testHomeHostNamePath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_testHostName := Self:f_stringUtil:f_EMPTY_STRING
    ::f_testHostNamePath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_imagePath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_staticPath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_categoryPath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_inventoryControl := Self:f_stringUtil:f_EMPTY_STRING
    ::f_subStores := Self:f_stringUtil:f_EMPTY_STRING
    ::f_tagLocation := Self:f_stringUtil:f_EMPTY_STRING
    ::f_packageLocation := Self:f_stringUtil:f_EMPTY_STRING
    ::f_ftp := Self:f_stringUtil:f_EMPTY_STRING
    ::f_ftpPath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_ftpUserName := Self:f_stringUtil:f_EMPTY_STRING
    ::f_ftpPassword := Self:f_stringUtil:f_EMPTY_STRING
    ::f_testFtp := Self:f_stringUtil:f_EMPTY_STRING
    ::f_testFtpPath := Self:f_abPathUtil:f_NO_ABPATH
    ::f_testFtpUserName := Self:f_stringUtil:f_EMPTY_STRING
    ::f_testFtpPassword := Self:f_stringUtil:f_EMPTY_STRING
    ::f_timeCreated := Self:f_stringUtil:f_EMPTY_STRING
    ::f_lastModified := Self:f_stringUtil:f_EMPTY_STRING
    ::f_MINCHAR := 0
    ::f_MINSTORENAMELENGTH := 1
    ::f_MAXCHAR := 255
    ::f_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_ONE_EMPTY_STRING_ARRAY := StringUtil_jcls():getInstance_0():f_ONE_EMPTY_STRING_ARRAY
   RETURN Self

METHOD jifaces() CLASS StoreFront
   RETURN " StoreFrontInterface " + ::JObject:jifaces()

    
METHOD jinit_StoreFront_0() CLASS StoreFront
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFront()
        Self:f_contextConfigurationInterface := ContextConfiguration():jinit_ContextConfiguration_0()
   RETURN Self

    
METHOD jinit_StoreFront_1_HttpServletRequest(l_request) CLASS StoreFront
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFront()
        ::getFormData_1( RequestParams():jinit_RequestParams_1( l_request ):toHashMap_0() )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( e"TWB- needs update for adding and updating context configuration - currently defaults to admin context config", Self, e"StoreFront" )
        ENDIF
        ::setContextConfigurationInterface_1( ContextConfigurationInterfaceFactory_jcls():getInstance_0():getInstance_1( e"Admin" ) )
   RETURN Self

    
METHOD jinit_StoreFront_1_HashMap(l_hashMap) CLASS StoreFront
   LOCAL l_domDocumentString, l_document
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFront()
        ::getFormData_1( l_hashMap )
        l_domDocumentString := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_CONFIGURATION )
        IF ( l_domDocumentString == NIL )
            l_document := DomDocumentHelper_jcls():create_1( l_domDocumentString )
            ::setContextConfigurationInterface_1( ContextConfigurationInterfaceFactory_jcls():getInstance_0():getInstance_1( l_document ) )
        ENDIF
   RETURN Self

    
METHOD isColumn_1(l_columnName) CLASS StoreFront
        IF ( ( l_columnName:compareTo_1( StoreFrontData_jcls():getInstance_0():f_NAME ) == 0 ) .OR. ( l_columnName:compareTo_1( UserData_jcls():f_MAINEMAIL ) == 0 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD createPath_2(l_key, l_hashMap) CLASS StoreFront
        RETURN AbPath():jinit_AbPath_2( ::create_3( Self:f_EMPTY_STRING, l_key, l_hashMap ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )

    
METHOD createPath_3(l_append, l_key, l_hashMap) CLASS StoreFront
        RETURN AbPath():jinit_AbPath_2( ::create_3( l_append, l_key, l_hashMap ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )

    
METHOD get_2(l_key, l_hashMap) CLASS StoreFront
        RETURN ::create_3( Self:f_EMPTY_STRING, l_key, l_hashMap )

    
METHOD create_3(l_append, l_key, l_hashMap) CLASS StoreFront
   LOCAL l_path
        l_path := l_hashMap:get_1( l_key )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_path )
            RETURN Self:f_EMPTY_STRING
        ELSE
            IF ::isColumn_1( l_path )
                RETURN ( JR_Str( l_hashMap:get_1( l_path ) ) + l_append )
            ELSE
                RETURN l_path
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getFormData_1(l_storeHashMap) CLASS StoreFront
   LOCAL l_storeFrontData
        l_storeFrontData := StoreFrontData_jcls():getInstance_0()
        Self:f_name := l_storeHashMap:get_1( l_storeFrontData:f_NAME )
        Self:f_basketName := l_storeHashMap:get_1( l_storeFrontData:f_NAME )
        Self:f_homeHostName := l_storeHashMap:get_1( l_storeFrontData:f_HOMEHOSTNAME )
        Self:f_homeHostNamePath := ::createPath_2( l_storeFrontData:f_HOMEHOSTNAMEPATH, l_storeHashMap )
        Self:f_hostName := l_storeHashMap:get_1( l_storeFrontData:f_HOSTNAME )
        Self:f_hostNamePath := ::createPath_2( l_storeFrontData:f_HOSTNAMEPATH, l_storeHashMap )
        Self:f_testHomeHostName := l_storeHashMap:get_1( l_storeFrontData:f_TESTHOMEHOSTNAME )
        Self:f_testHomeHostNamePath := ::createPath_2( l_storeFrontData:f_TESTHOMEHOSTNAMEPATH, l_storeHashMap )
        Self:f_testHostName := l_storeHashMap:get_1( l_storeFrontData:f_TESTHOSTNAME )
        Self:f_testHostNamePath := ::createPath_2( l_storeFrontData:f_TESTHOSTNAMEPATH, l_storeHashMap )
        Self:f_imagePath := ::createPath_3( StoreFront_jcls():f_RESOURCES, l_storeFrontData:f_IMAGEPATH, l_storeHashMap )
        Self:f_staticPath := ::createPath_3( ( e" Products" + AbPathData_jcls():getInstance_0():f_SEPARATOR ), l_storeFrontData:f_STATICPATH, l_storeHashMap )
        Self:f_categoryPath := ::createPath_3( StoreFront_jcls():f_RESOURCES, l_storeFrontData:f_CATEGORYPATH, l_storeHashMap )
        Self:f_inventoryControl := l_storeHashMap:get_1( l_storeFrontData:f_INVENTORYCONTROL )
        Self:f_subStores := l_storeHashMap:get_1( l_storeFrontData:f_SUBSTORES )
        Self:f_tagLocation := l_storeHashMap:get_1( l_storeFrontData:f_TAGLOCATION )
        Self:f_packageLocation := l_storeHashMap:get_1( l_storeFrontData:f_PACKAGELOCATION )
        Self:f_ftp := l_storeHashMap:get_1( l_storeFrontData:f_FTP )
        Self:f_ftpPath := ::createPath_2( l_storeFrontData:f_FTPPATH, l_storeHashMap )
        Self:f_ftpUserName := l_storeHashMap:get_1( l_storeFrontData:f_FTPUSERNAME )
        Self:f_ftpPassword := l_storeHashMap:get_1( l_storeFrontData:f_FTPPASSWORD )
        Self:f_testFtp := l_storeHashMap:get_1( l_storeFrontData:f_TESTFTP )
        Self:f_testFtpPath := ::createPath_2( l_storeFrontData:f_TESTFTPPATH, l_storeHashMap )
        Self:f_testFtpUserName := l_storeHashMap:get_1( l_storeFrontData:f_TESTFTPUSERNAME )
        Self:f_testFtpPassword := l_storeHashMap:get_1( l_storeFrontData:f_TESTFTPPASSWORD )
        Self:f_timeCreated := l_storeHashMap:get_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        Self:f_lastModified := l_storeHashMap:get_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
    RETURN NIL

    
METHOD isNameValid_0() CLASS StoreFront
   LOCAL l_isEscapedCharactersContained, l_storeNameEscaped, l_stringValidationUtil, l_isSpacesContained, l_hashMap
        IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( Self:f_name, Self:f_MINSTORENAMELENGTH, Self:f_MAXCHAR ) )
            RETURN .F.
        ELSE
            l_isEscapedCharactersContained := .F.
            l_storeNameEscaped := StringEscapeUtils_jcls():escapeHtml3_1( Self:f_name )
            IF ( Self:f_name:compareTo_1( l_storeNameEscaped ) != 0 )
                l_isEscapedCharactersContained := .T.
            ENDIF
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            l_isSpacesContained := .F.
            IF l_stringValidationUtil:containsSpaces_1( Self:f_name )
                l_isSpacesContained := .T.
            ENDIF
            IF ( l_isSpacesContained .OR. l_isEscapedCharactersContained )
                l_hashMap := SpecialCharacterUtil_jcls():getHashMap_0()
                l_hashMap:put_2( { CommonSeps_jcls():getInstance_0():f_SPACE }, Self:f_ONE_EMPTY_STRING_ARRAY )
                Self:f_name := Replace():jinit_Replace_1( l_hashMap ):all_1( Self:f_name )
            ENDIF
        ENDIF
        RETURN .T.

    
METHOD isValid_0() CLASS StoreFront
   LOCAL l_valid, l_stringValidationUtil
        l_valid := .T.
        l_valid := ::isNameValid_0()
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_basketName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_homeHostName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_homeHostNamePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_hostName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_hostNamePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testHomeHostName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testHomeHostNamePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testHostName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testHostNamePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_imagePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_staticPath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_categoryPath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_inventoryControl, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_subStores, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_tagLocation, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_packageLocation, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_ftp, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_ftpPath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_ftpUserName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_ftpPassword, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testFtp, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testFtpPath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testFtpUserName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testFtpPassword, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_valid := .F.
        ENDIF
        IF ( l_valid:booleanValue_0() == .T. )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD nameValidationInfo_0() CLASS StoreFront
   LOCAL l_stringValidationUtil, l_stringBuffer
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_name, Self:f_MINCHAR, Self:f_MAXCHAR ) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Name is invalid. Must be < " )
            l_stringBuffer:appendint_1( Self:f_MAXCHAR )
            l_stringBuffer:append_1( e" and > 0 characters.<br>" )
            RETURN l_stringBuffer:toString_0()
        ENDIF
        RETURN Self:f_EMPTY_STRING

    
METHOD validationInfo_0() CLASS StoreFront
   LOCAL l_stringValidationUtil, l_stringBuffer, jvrv, jvx := "", jvcN84165, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( ::nameValidationInfo_0() )
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_basketName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( e"Basket name is invalid. Must be < " )
                l_stringBuffer:appendint_1( Self:f_MAXCHAR )
                l_stringBuffer:append_1( e" and > 0 characters.<br>" )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_homeHostName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( e"Home host name is invalid. Must be < " )
                l_stringBuffer:appendint_1( Self:f_MAXCHAR )
                l_stringBuffer:append_1( e" and > 0 characters.<br>" )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_homeHostNamePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( e"Home host name path is invalid. Must be < " )
                l_stringBuffer:appendint_1( Self:f_MAXCHAR )
                l_stringBuffer:append_1( e" and > 0 characters.<br>" )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_hostName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( e"Host name is invalid. Must be < " )
                l_stringBuffer:appendint_1( Self:f_MAXCHAR )
                l_stringBuffer:append_1( e" and > 0 characters.<br>" )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_hostNamePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( e"Host name path is invalid. Must be < " )
                l_stringBuffer:appendint_1( Self:f_MAXCHAR )
                l_stringBuffer:append_1( e" and > 0 characters.<br>" )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testHomeHostName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Test home host name is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testHomeHostNamePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Test home host name path is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testHostName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Test host name is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testHostNamePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Test host name path is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_imagePath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Image path is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_staticPath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Static path is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_categoryPath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Category path is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_inventoryControl, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Inventory control is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_subStores, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Sub stores is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_tagLocation, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Tag location is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_packageLocation, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Package location is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_ftp, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Ftp is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_ftpPath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Ftp path is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_ftpUserName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Ftp username is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_ftpPassword, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Ftp password is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testFtp, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Test ftp is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testFtpPath:toString_0(), Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Test ftp Path is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testFtpUserName, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Test ftp username is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_testFtpPassword, Self:f_MINCHAR, Self:f_MAXCHAR ) )
                l_stringBuffer:append_1( ( ( e"Test ftp password is invalid. Must be < " + JR_Str( Self:f_MAXCHAR ) ) + e" and > 0 characters.<br>" ) )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN84165
            IF ValType( jvcN84165 ) != "C"
                jvcN84165 := JR_Caught( jvcN84165 )
                IF JR_InstanceOf( jvcN84165, "Exception" )
                l_e := jvcN84165
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN84165 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTestHtmlPath_0() CLASS StoreFront
        RETURN ( URLGLOBALS_jcls():getTestHtmlPath_0() + ::getCurrentHostNamePath_0() )

    
METHOD getCurrentHostName_0() CLASS StoreFront
   LOCAL l_location
        l_location := Self:f_EMPTY_STRING
        IF URLGLOBALS_jcls():isTestingMode_0()
            l_location := ::getTestHostName_0()
        ELSE
            l_location := ::getHostName_0()
        ENDIF
        RETURN l_location

    
METHOD getCurrentHostNamePath_0() CLASS StoreFront
   LOCAL l_location
        l_location := Self:f_EMPTY_STRING
        IF URLGLOBALS_jcls():isTestingMode_0()
            l_location := ::getTestHostNamePath_0()
        ELSE
            l_location := ::getHostNamePath_0()
        ENDIF
        RETURN l_location

    
METHOD getCurrentHomeHostName_0() CLASS StoreFront
   LOCAL l_location
        l_location := Self:f_EMPTY_STRING
        IF URLGLOBALS_jcls():isTestingMode_0()
            l_location := ::getTestHomeHostName_0()
        ELSE
            l_location := ::getHomeHostName_0()
        ENDIF
        RETURN l_location

    
METHOD getCurrentHomeHostNamePath_0() CLASS StoreFront
   LOCAL l_location
        l_location := Self:f_EMPTY_STRING
        IF URLGLOBALS_jcls():isTestingMode_0()
            l_location := ::getTestHomeHostNamePath_0()
        ELSE
            l_location := ::getHomeHostNamePath_0()
        ENDIF
        RETURN l_location

    
METHOD getName_0() CLASS StoreFront
        RETURN Self:f_name

    
METHOD getBasketName_0() CLASS StoreFront
        RETURN Self:f_basketName

    
METHOD getHomeHostName_0() CLASS StoreFront
        RETURN Self:f_homeHostName

    
METHOD getHomeHostNamePath_0() CLASS StoreFront
        RETURN Self:f_homeHostNamePath:toString_0()

    
METHOD getHostName_0() CLASS StoreFront
        RETURN Self:f_hostName

    
METHOD getHostNamePath_0() CLASS StoreFront
        RETURN Self:f_hostNamePath:toString_0()

    
METHOD getTestHomeHostName_0() CLASS StoreFront
        RETURN Self:f_testHomeHostName

    
METHOD getTestHomeHostNamePath_0() CLASS StoreFront
        RETURN Self:f_testHomeHostNamePath:toString_0()

    
METHOD getTestHostName_0() CLASS StoreFront
        RETURN Self:f_testHostName

    
METHOD getTestHostNamePath_0() CLASS StoreFront
        RETURN Self:f_testHostNamePath:toString_0()

    
METHOD getStaticPath_0() CLASS StoreFront
        RETURN Self:f_staticPath:toString_0()

    
METHOD getCategoryPath_0() CLASS StoreFront
        RETURN Self:f_categoryPath:toString_0()

    
METHOD getInventoryControl_0() CLASS StoreFront
        RETURN Self:f_inventoryControl

    
METHOD getSubStores_0() CLASS StoreFront
   LOCAL l_tokenizer, l_subStoreVector, jvrv, jvx := "", jvcN89072, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_tokenizer := Tokenizer():jinit_Tokenizer_1( CommonSeps_jcls():getInstance_0():f_SEMICOLON )
            l_subStoreVector := l_tokenizer:getTokensFromString_2( Self:f_subStores, BasicArrayListD():jinit_BasicArrayListD_0() )
            jvrv := l_subStoreVector
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN89072
            IF ValType( jvcN89072 ) != "C"
                jvcN89072 := JR_Caught( jvcN89072 )
                IF JR_InstanceOf( jvcN89072, "Exception" )
                l_e := jvcN89072
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN89072 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTagLocation_0() CLASS StoreFront
        RETURN Self:f_tagLocation

    
METHOD getPackageLocation_0() CLASS StoreFront
        RETURN Self:f_packageLocation

    
METHOD getFtp_0() CLASS StoreFront
        RETURN Self:f_ftp

    
METHOD getFtpUserName_0() CLASS StoreFront
        RETURN Self:f_ftpUserName

    
METHOD getFtpPassword_0() CLASS StoreFront
        RETURN Self:f_ftpPassword

    
METHOD getTestFtp_0() CLASS StoreFront
        RETURN Self:f_testFtp

    
METHOD getTestFtpUserName_0() CLASS StoreFront
        RETURN Self:f_testFtpUserName

    
METHOD getTestFtpPassword_0() CLASS StoreFront
        RETURN Self:f_testFtpPassword

    
METHOD getFtpPath_0() CLASS StoreFront
        RETURN Self:f_ftpPath:toString_0()

    
METHOD getTestFtpPath_0() CLASS StoreFront
        RETURN Self:f_testFtpPath:toString_0()

    
METHOD getTimeCreated_0() CLASS StoreFront
        RETURN Self:f_timeCreated

    
METHOD getLastModified_0() CLASS StoreFront
        RETURN Self:f_lastModified

    
METHOD setName_1(l_value) CLASS StoreFront
        Self:f_name := l_value
    RETURN NIL

    
METHOD setBasketName_1(l_value) CLASS StoreFront
        Self:f_basketName := l_value
    RETURN NIL

    
METHOD setHomeHostName_1(l_value) CLASS StoreFront
        Self:f_homeHostName := l_value
    RETURN NIL

    
METHOD setHomeHostNamePath_1(l_value) CLASS StoreFront
        Self:f_homeHostNamePath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD setHostName_1(l_value) CLASS StoreFront
        Self:f_hostName := l_value
    RETURN NIL

    
METHOD setHostNamePath_1(l_value) CLASS StoreFront
        Self:f_hostNamePath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD setTestHomeHostName_1(l_value) CLASS StoreFront
        Self:f_testHomeHostName := l_value
    RETURN NIL

    
METHOD setTestHomeHostNamePath_1(l_value) CLASS StoreFront
        Self:f_testHomeHostNamePath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD setTestHostName_1(l_value) CLASS StoreFront
        Self:f_testHostName := l_value
    RETURN NIL

    
METHOD setTestHostNamePath_1(l_value) CLASS StoreFront
        Self:f_testHostNamePath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD setImagePath_1(l_value) CLASS StoreFront
        Self:f_imagePath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD setStaticPath_1(l_value) CLASS StoreFront
        Self:f_staticPath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD setCategoryPath_1(l_value) CLASS StoreFront
        Self:f_categoryPath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD setSubStores_1(l_value) CLASS StoreFront
        Self:f_subStores := l_value
    RETURN NIL

    
METHOD setTagLocation_1(l_value) CLASS StoreFront
        Self:f_tagLocation := l_value
    RETURN NIL

    
METHOD setPackageLocation_1(l_value) CLASS StoreFront
        Self:f_packageLocation := l_value
    RETURN NIL

    
METHOD setInventoryControl_1(l_value) CLASS StoreFront
        Self:f_inventoryControl := l_value
    RETURN NIL

    
METHOD getPackageLocation_1(l_value) CLASS StoreFront
        Self:f_packageLocation := l_value
    RETURN NIL

    
METHOD setFtp_1(l_value) CLASS StoreFront
        Self:f_ftp := l_value
    RETURN NIL

    
METHOD setFtpUserName_1(l_value) CLASS StoreFront
        Self:f_ftpUserName := l_value
    RETURN NIL

    
METHOD setFtpPassword_1(l_value) CLASS StoreFront
        Self:f_ftpPassword := l_value
    RETURN NIL

    
METHOD setTestFtp_1(l_value) CLASS StoreFront
        Self:f_testFtp := l_value
    RETURN NIL

    
METHOD setTestFtpUserName_1(l_value) CLASS StoreFront
        Self:f_testFtpUserName := l_value
    RETURN NIL

    
METHOD setTestFtpPassword_1(l_value) CLASS StoreFront
        Self:f_testFtpPassword := l_value
    RETURN NIL

    
METHOD setTimeCreated_1(l_value) CLASS StoreFront
        Self:f_timeCreated := l_value
    RETURN NIL

    
METHOD setLastModified_1(l_value) CLASS StoreFront
        Self:f_lastModified := l_value
    RETURN NIL

    
METHOD setFtpPath_1(l_value) CLASS StoreFront
        Self:f_ftpPath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD setTestFtpPath_1(l_value) CLASS StoreFront
        Self:f_testFtpPath := AbPath():jinit_AbPath_2( l_value, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
    RETURN NIL

    
METHOD createDirectories_0() CLASS StoreFront
   LOCAL l_storeAbPath
        l_storeAbPath := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getWebappPath_0() + JR_Str( ::getCurrentHomeHostNamePath_0() ) ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        IF ( ! Self:f_directory:create_1( l_storeAbPath ) )
            RETURN .F.
        ENDIF
        IF ( ! Self:f_directory:create_1( AbPath():jinit_AbPath_2( ( l_storeAbPath + ::getCategoryPath_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) ) )
            RETURN .F.
        ENDIF
        IF ( ! Self:f_directory:create_1( AbPath():jinit_AbPath_2( ( l_storeAbPath + ::getStaticPath_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) ) )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD install_2(l_current, l_total) CLASS StoreFront
   LOCAL l_stringBuffer, l_viewPath, l_fromDirectoryAbPath, l_fromSpecialDirectoryAbPath, l_toDirectoryAbPath, l_viewTotal, l_installTotal, l_file, l_halfViewTotal, jvcN92857, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ! ::createDirectories_0() )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Unable to create store directories" ) ) )
            ENDIF
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
            l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
            l_viewPath := l_stringBuffer:toString_0()
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_viewPath )
            l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_INSTALLPATH )
            l_fromDirectoryAbPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_viewPath )
            l_stringBuffer:append_1( e"special" )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
            l_fromSpecialDirectoryAbPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_viewPath )
            l_stringBuffer:append_1( ::getName_0() )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
            l_toDirectoryAbPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            IF ( l_current == 0 )
                IF ( ! Self:f_directory:create_1( l_toDirectoryAbPath ) )
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Unable to create store view directory: " + l_toDirectoryAbPath:toString_0() ) ) ) )
                ENDIF
            ENDIF
            l_viewTotal := JR_IDiv( (JR_I32( l_total * 85 )), 100 )
            l_installTotal := JR_IDiv( (JR_I32( l_total * 93 )), 100 )
            IF ( l_current < l_viewTotal )
                l_file := AbFile_jcls():createAbFileFromAbPath_1( l_fromSpecialDirectoryAbPath )
                IF l_file:isDirectory_0()
                    l_halfViewTotal := JR_IDiv( l_viewTotal, 2 )
                    IF ( l_current < l_halfViewTotal )
                        ::installViews_4( l_fromSpecialDirectoryAbPath, l_toDirectoryAbPath, l_current, l_halfViewTotal )
                    ELSEIF ( l_current < l_viewTotal )
                        ::installViews_4( l_fromDirectoryAbPath, l_toDirectoryAbPath, JR_I32( l_current - l_halfViewTotal ), JR_I32( l_viewTotal - l_halfViewTotal ) )
                    ENDIF
                ELSE
                    ::installViews_4( l_fromDirectoryAbPath, l_toDirectoryAbPath, l_current, l_viewTotal )
                ENDIF
            ELSEIF ( l_current < l_installTotal )
                ::installResources_3( l_fromDirectoryAbPath, JR_I32( l_current - l_viewTotal ), JR_I32( l_installTotal - l_viewTotal ) )
            ELSE
                ::installMedia_3( l_fromDirectoryAbPath, JR_I32( l_current - l_installTotal ), JR_I32( l_total - l_installTotal ) )
            ENDIF
        RECOVER USING jvcN92857
            IF ValType( jvcN92857 ) != "C"
                jvcN92857 := JR_Caught( jvcN92857 )
                IF JR_InstanceOf( jvcN92857, "Exception" )
                l_e := jvcN92857
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"install()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN92857 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD installViews_4(l_fromDirectoryAbPath, l_toDirectoryAbPath, l_current, l_total) CLASS StoreFront
        FileUtil_jcls():getInstance_0():copyDirectoryPortion_6( l_fromDirectoryAbPath, l_toDirectoryAbPath, .T., .F., l_current, l_total )
    RETURN NIL

    
METHOD installResources_3(l_fromDirectoryAbPath, l_current, l_total) CLASS StoreFront
   LOCAL l_stringBuffer, l_installCategoryAbPath, l_categoryAbPath
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_fromDirectoryAbPath:toString_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_stringBuffer:append_1( e"Resources" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_installCategoryAbPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( ::getCurrentHomeHostNamePath_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_stringBuffer:append_1( ::getCategoryPath_0() )
        l_categoryAbPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        FileUtil_jcls():getInstance_0():copyDirectoryPortion_6( l_installCategoryAbPath, l_categoryAbPath, .T., .F., l_current, l_total )
    RETURN NIL

    
METHOD installMedia_3(l_fromDirectoryAbPath, l_current, l_total) CLASS StoreFront
   LOCAL l_stringBuffer, l_viewStoreImagesDirectoryAbPath, l_storeAbPath
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_fromDirectoryAbPath:toString_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_TEMPLATEPATH )
        l_stringBuffer:append_1( e"images" )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_viewStoreImagesDirectoryAbPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_storeAbPath := AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getWebappPath_0() + JR_Str( ::getCurrentHomeHostNamePath_0() ) ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        FileUtil_jcls():getInstance_0():copyDirectoryPortion_6( l_viewStoreImagesDirectoryAbPath, l_storeAbPath, .T., .F., l_current, l_total )
    RETURN NIL

    
METHOD toVector_0() CLASS StoreFront
   LOCAL l_dataVector, l_contextConfigurationDomDocumentMapping, l_calendar, l_time
        l_dataVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_dataVector:add_1( Self:f_name )
        l_dataVector:add_1( Self:f_homeHostName )
        l_dataVector:add_1( Self:f_homeHostNamePath:toString_0() )
        l_dataVector:add_1( Self:f_hostName )
        l_dataVector:add_1( Self:f_hostNamePath:toString_0() )
        l_dataVector:add_1( Self:f_testHomeHostName )
        l_dataVector:add_1( Self:f_testHomeHostNamePath:toString_0() )
        l_dataVector:add_1( Self:f_testHostName )
        l_dataVector:add_1( Self:f_testHostNamePath:toString_0() )
        l_dataVector:add_1( Self:f_imagePath:toString_0() )
        l_dataVector:add_1( Self:f_staticPath:toString_0() )
        l_dataVector:add_1( Self:f_categoryPath:toString_0() )
        l_dataVector:add_1( Self:f_inventoryControl )
        l_contextConfigurationDomDocumentMapping := ContextConfigurationDomDocumentMapping():jinit_ContextConfigurationDomDoc_02e0afbc94( ::getContextConfigurationInterface_0() )
        l_dataVector:add_1( l_contextConfigurationDomDocumentMapping:toDomDocumentString_0() )
        l_dataVector:add_1( Self:f_subStores )
        l_dataVector:add_1( Self:f_tagLocation )
        l_dataVector:add_1( Self:f_packageLocation )
        l_dataVector:add_1( Self:f_ftp )
        l_dataVector:add_1( Self:f_ftpPath:toString_0() )
        l_dataVector:add_1( Self:f_ftpUserName )
        l_dataVector:add_1( Self:f_ftpPassword )
        l_dataVector:add_1( Self:f_testFtp )
        l_dataVector:add_1( Self:f_testFtpPath:toString_0() )
        l_dataVector:add_1( Self:f_testFtpUserName )
        l_dataVector:add_1( Self:f_testFtpPassword )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_dataVector:add_1( l_time )
        l_dataVector:add_1( l_time )
        RETURN l_dataVector

    
METHOD toHashMap_0() CLASS StoreFront
   LOCAL l_storeFrontData, l_dataHashMap, l_contextConfigurationDomDocumentMapping, l_calendar, l_time
        l_storeFrontData := StoreFrontData_jcls():getInstance_0()
        l_dataHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_dataHashMap:put_2( l_storeFrontData:f_NAME, Self:f_name )
        l_dataHashMap:put_2( l_storeFrontData:f_HOMEHOSTNAME, Self:f_homeHostName )
        l_dataHashMap:put_2( l_storeFrontData:f_HOMEHOSTNAMEPATH, Self:f_homeHostNamePath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_HOSTNAME, Self:f_hostName )
        l_dataHashMap:put_2( l_storeFrontData:f_HOSTNAMEPATH, Self:f_hostNamePath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_TESTHOMEHOSTNAME, Self:f_testHomeHostName )
        l_dataHashMap:put_2( l_storeFrontData:f_TESTHOMEHOSTNAMEPATH, Self:f_testHomeHostNamePath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_TESTHOSTNAME, Self:f_testHostName )
        l_dataHashMap:put_2( l_storeFrontData:f_TESTHOSTNAMEPATH, Self:f_testHostNamePath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_IMAGEPATH, Self:f_imagePath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_STATICPATH, Self:f_staticPath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_CATEGORYPATH, Self:f_categoryPath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_INVENTORYCONTROL, Self:f_inventoryControl )
        l_contextConfigurationDomDocumentMapping := ContextConfigurationDomDocumentMapping():jinit_ContextConfigurationDomDoc_02e0afbc94( ::getContextConfigurationInterface_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_CONFIGURATION, l_contextConfigurationDomDocumentMapping:toDomDocumentString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_SUBSTORES, Self:f_subStores )
        l_dataHashMap:put_2( l_storeFrontData:f_TAGLOCATION, Self:f_tagLocation )
        l_dataHashMap:put_2( l_storeFrontData:f_PACKAGELOCATION, Self:f_packageLocation )
        l_dataHashMap:put_2( l_storeFrontData:f_FTP, Self:f_ftp )
        l_dataHashMap:put_2( l_storeFrontData:f_FTPPATH, Self:f_ftpPath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_FTPUSERNAME, Self:f_ftpUserName )
        l_dataHashMap:put_2( l_storeFrontData:f_FTPPASSWORD, Self:f_ftpPassword )
        l_dataHashMap:put_2( l_storeFrontData:f_TESTFTP, Self:f_testFtp )
        l_dataHashMap:put_2( l_storeFrontData:f_TESTFTPPATH, Self:f_testFtpPath:toString_0() )
        l_dataHashMap:put_2( l_storeFrontData:f_TESTFTPUSERNAME, Self:f_testFtpUserName )
        l_dataHashMap:put_2( l_storeFrontData:f_TESTFTPPASSWORD, Self:f_testFtpPassword )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_dataHashMap:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_dataHashMap

    
METHOD getKey_0() CLASS StoreFront
        RETURN ::getName_0()

    
METHOD getContextConfigurationInterface_0() CLASS StoreFront
        RETURN Self:f_contextConfigurationInterface

    
METHOD setContextConfigurationInterface_1(l_contextConfigurationInterface) CLASS StoreFront
        Self:f_contextConfigurationInterface := l_contextConfigurationInterface
    RETURN NIL


METHOD jinit_StoreFront_1(a1) CLASS StoreFront
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::jinit_StoreFront_1_HttpServletRequest(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_StoreFront_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_StoreFront_1_HttpServletRequest(a1)


