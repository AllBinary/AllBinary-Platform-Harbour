// Generated Code Do Not Modify
// package views.admin.inventory.download
#include "hbclass.ch"

CREATE CLASS AddFileValidationView INHERIT DownloadableInventoryItemView
   VAR f_logUtil
   VAR f_basicItemData
   METHOD initFields_AddFileValidationView()
   METHOD jifaces()
   METHOD jinit_AddFileValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD isValid_2(l_fileName, l_size)
   METHOD validationInfo_3(l_stringBuffer, l_fileName, l_size)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS AddFileValidationView_jstatics
   VAR f_ADDPRODUCT INIT e"Finish"
   VAR f_ADDANOTHERDOWNLOADABLE INIT e"Add Another"
   METHOD jclinit()
ENDCLASS

FUNCTION AddFileValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AddFileValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AddFileValidationView_jstatics
   RETURN Self

METHOD initFields_AddFileValidationView() CLASS AddFileValidationView
   AddFileValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AddFileValidationView
   RETURN " ValidationComponentInterface " + ::DownloadableInventoryItemView:jifaces()

    
METHOD jinit_AddFileValidationView_1(l_transformInfoInterface) CLASS AddFileValidationView
        ::DownloadableInventoryItemView:jinit_DownloadableInventoryItemView_1( l_transformInfoInterface )
        ::initFields_AddFileValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS AddFileValidationView
   LOCAL l_command, jvrv, jvx := "", l_inventoryEntity, jvcN78475, l_e, l_storeFrontInterface, l_fullCategory, l_categoryFile, l_downloadableFileObject, l_fileItem, l_fileName, l_size, l_licenseFileObject, l_extraFilesObject, l_hashMap, l_licenseObject, l_fileObject, l_downloadableItemValidation, jvcN78103
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_command := ::getRequestHashMap_0():get_1( GLOBALS2_jcls():f_ADMINCOMMAND )
            IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_command ) .OR. (( ( l_command:compareTo_1( AddFileValidationView_jcls():f_ADDPRODUCT ) != 0 ) .AND. ( l_command:compareTo_1( AddFileValidationView_jcls():f_ADDANOTHERDOWNLOADABLE ) != 0 ) )) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( ( e"Invalid AdminCommand=" + l_command ), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_inventoryEntity := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
                Self:f_itemInterface := l_inventoryEntity:getItem_1( Self:f_id )
            RECOVER USING jvcN78475
                IF ValType( jvcN78475 ) != "C"
                    jvcN78475 := JR_Caught( jvcN78475 )
                    IF JR_InstanceOf( jvcN78475, "MoneyException" )
                    l_e := jvcN78475
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:put_4( e"Existing Item With MoneyException", Self, Self:f_commonStrings:f_IS_VALID, l_e )
                ENDIF
                    ELSE
                        Break( jvcN78475 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF ( Self:f_itemInterface == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Item Does Not Exist", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( JR_Eq( BasicItemValidation():jinit_BasicItemValidation_1( Self:f_itemInterface ):isValid_0(), .F. ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"BasicItem is not valid", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getWeblisketSession_0():getStoreName_0() )
            l_fullCategory := StringMaker():jinit_StringMaker_0():append_1( URLGLOBALS_jcls():getWebappPath_0() ):append_1( l_storeFrontInterface:getCurrentHostNamePath_0() ):append_1( Self:f_itemInterface:getCategory_0() ):toString_0()
            l_categoryFile := AbFile_jcls():createAbFile_1( l_fullCategory )
            IF ( ! l_categoryFile:isDirectory_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( ( e"Category Does Not Exist: " + l_fullCategory ), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_downloadableFileObject := ::getRequestHashMap_0():get_1( DownloadItemData_jcls():f_FILE )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_downloadableFileObject )
                l_fileItem := l_downloadableFileObject
                l_fileName := l_fileItem:getName_0()
                l_size := l_fileItem:getSize_0()
                HttpFileUploadUtil_jcls():log_1( l_fileItem )
                IF ( JR_Eq( ::isValid_2( l_fileName, l_size ), .F. ) )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    ::processFile_1( l_fileItem )
                    ::getRequestHashMap_0():put_2( DownloadItemData_jcls():f_SIZE, Long_jcls():toString_1( l_size ) )
                ENDIF
            ELSE
                ::getRequestHashMap_0():remove_1( DownloadItemData_jcls():f_FILE )
            ENDIF
            l_licenseFileObject := ::getRequestHashMap_0():get_1( DownloadItemData_jcls():f_LICENSE_FILE )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_licenseFileObject )
                l_fileItem := l_licenseFileObject
                l_fileName := l_fileItem:getName_0()
                l_size := l_fileItem:getSize_0()
                HttpFileUploadUtil_jcls():log_1( l_fileItem )
                IF ( JR_Eq( ::isValid_2( l_fileName, l_size ), .F. ) )
                ELSE
                    ::processFile_1( l_fileItem )
                ENDIF
            ELSE
                ::getRequestHashMap_0():remove_1( DownloadItemData_jcls():f_LICENSE_FILE )
            ENDIF
            l_extraFilesObject := ::getRequestHashMap_0():get_1( DownloadItemData_jcls():f_EXTRA_FILES )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_extraFilesObject )
                l_fileItem := l_extraFilesObject
                l_fileName := l_fileItem:getName_0()
                l_size := l_fileItem:getSize_0()
                HttpFileUploadUtil_jcls():log_1( l_fileItem )
                IF ( JR_Eq( ::isValid_2( l_fileName, l_size ), .F. ) )
                ELSE
                    ::processFile_1( l_fileItem )
                    ::unzip_1( l_fileItem )
                ENDIF
            ELSE
                ::getRequestHashMap_0():remove_1( DownloadItemData_jcls():f_EXTRA_FILES )
            ENDIF
            l_hashMap := ::getRequestHashMap_0()
            l_hashMap:put_2( ::f_basicItemData:f_ID, Self:f_itemInterface:getId_0() )
            l_licenseObject := l_hashMap:get_1( DownloadItemData_jcls():f_LICENSE_FILE )
            IF ( l_licenseObject != NIL )
                l_hashMap:put_2( DownloadItemData_jcls():f_LICENSE_FILE, (l_licenseObject):getName_0() )
            ELSE
                l_hashMap:put_2( DownloadItemData_jcls():f_LICENSE_FILE, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            ENDIF
            l_fileObject := l_hashMap:get_1( DownloadItemData_jcls():f_FILE )
            IF ( l_fileObject != NIL )
                l_hashMap:put_2( DownloadItemData_jcls():f_FILE, (l_fileObject):getName_0() )
            ELSE
                l_hashMap:put_2( DownloadItemData_jcls():f_FILE, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            ENDIF
            Self:f_downloadableItem := DownloadableItem():jinit_DownloadableItem_1( l_hashMap )
            l_downloadableItemValidation := DownloadableItemValidation():jinit_DownloadableItemValidation_1( Self:f_downloadableItem )
            IF ( JR_Eq( l_downloadableItemValidation:isValid_0(), .F. ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"DownloadableItem is not valid", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78103
            IF ValType( jvcN78103 ) != "C"
                jvcN78103 := JR_Caught( jvcN78103 )
                IF JR_InstanceOf( jvcN78103, "Exception" )
                l_e := jvcN78103
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Exception in validation", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN78103 )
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
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS AddFileValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS AddFileValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS AddFileValidationView
   LOCAL l_stringBuffer, l_command, jvrv, jvx := "", l_ITEM_NOT_FOUND, l_basicItemValidation, l_storeFrontInterface, l_fullCategory, l_categoryFile, l_downloadableFileObject, l_fileItem, l_fileName, l_size, l_licenseFileObject, l_extraFilesObject, l_downloadableItemValidation, l_log, jvcN82054, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_command := ::getRequestHashMap_0():get_1( GLOBALS2_jcls():f_ADMINCOMMAND )
            IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_command ) .OR. (( ( l_command:compareTo_1( AddFileValidationView_jcls():f_ADDPRODUCT ) != 0 ) .AND. ( l_command:compareTo_1( AddFileValidationView_jcls():f_ADDANOTHERDOWNLOADABLE ) != 0 ) )) )
                jvrv := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( Self:f_itemInterface == NIL )
                l_ITEM_NOT_FOUND := e"Item Does Not Exist"
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( l_ITEM_NOT_FOUND, Self, e"validationInfo()" )
                ENDIF
                jvrv := l_ITEM_NOT_FOUND
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_basicItemValidation := BasicItemValidation():jinit_BasicItemValidation_1( Self:f_itemInterface )
            IF ( JR_Eq( l_basicItemValidation:isValid_0(), .F. ) )
                l_stringBuffer:append_1( l_basicItemValidation:validationInfo_0() )
                l_stringBuffer:append_1( e"<br/>" )
            ENDIF
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getWeblisketSession_0():getStoreName_0() )
            l_fullCategory := StringMaker():jinit_StringMaker_0():append_1( URLGLOBALS_jcls():getWebappPath_0() ):append_1( l_storeFrontInterface:getCurrentHostNamePath_0() ):append_1( Self:f_itemInterface:getCategory_0() ):toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Category: " + l_fullCategory ), Self, e"validationInfo()" )
            ENDIF
            l_categoryFile := AbFile_jcls():createAbFile_1( l_fullCategory )
            IF ( ! l_categoryFile:isDirectory_0() )
                l_stringBuffer:append_1( e"Category " )
                l_stringBuffer:append_1( Self:f_itemInterface:getCategory_0() )
                l_stringBuffer:append_1( e" does not exist." )
                l_stringBuffer:append_1( e"<br />" )
            ENDIF
            l_downloadableFileObject := ::getRequestHashMap_0():get_1( DownloadItemData_jcls():f_FILE )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_downloadableFileObject )
                l_fileItem := l_downloadableFileObject
                l_fileName := l_fileItem:getName_0()
                l_size := l_fileItem:getSize_0()
                ::validationInfo_3( l_stringBuffer, l_fileName, l_size )
            ELSE
                l_stringBuffer:append_1( e"Download File Missing" )
                l_stringBuffer:append_1( e"<br/>" )
            ENDIF
            l_licenseFileObject := ::getRequestHashMap_0():get_1( DownloadItemData_jcls():f_LICENSE_FILE )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_licenseFileObject )
                l_fileItem := l_licenseFileObject
                l_fileName := l_fileItem:getName_0()
                l_size := l_fileItem:getSize_0()
                ::validationInfo_3( l_stringBuffer, l_fileName, l_size )
            ELSE
            ENDIF
            l_extraFilesObject := ::getRequestHashMap_0():get_1( DownloadItemData_jcls():f_EXTRA_FILES )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_extraFilesObject )
                l_fileItem := l_extraFilesObject
                l_fileName := l_fileItem:getName_0()
                l_size := l_fileItem:getSize_0()
                ::validationInfo_3( l_stringBuffer, l_fileName, l_size )
            ELSE
            ENDIF
            IF ( Self:f_downloadableItem != NIL )
                l_downloadableItemValidation := DownloadableItemValidation():jinit_DownloadableItemValidation_1( Self:f_downloadableItem )
                IF ( JR_Eq( l_downloadableItemValidation:isValid_0(), .F. ) )
                    l_log := l_downloadableItemValidation:validationInfo_0()
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                        Self:f_logUtil:putF_3( l_log, Self, Self:f_commonStrings:f_IS_VALID )
                    ENDIF
                    l_stringBuffer:append_1( l_log )
                    l_stringBuffer:append_1( e"<br/>" )
                ENDIF
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN82054
            IF ValType( jvcN82054 ) != "C"
                jvcN82054 := JR_Caught( jvcN82054 )
                IF JR_InstanceOf( jvcN82054, "Exception" )
                l_e := jvcN82054
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN82054 )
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
    RETURN NIL

    
METHOD isValid_2(l_fileName, l_size) CLASS AddFileValidationView
   LOCAL l_fileData, l_stringBuffer
        l_fileData := FileData_jcls():getInstance_0()
        IF ( l_size > l_fileData:f_MINDOWNLOADABLEFILESIZE )
            IF ( l_size < l_fileData:f_MAXDOWNLOADABLEFILESIZE )
                IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( l_fileName, l_fileData:f_MINLEN, l_fileData:f_MAXLEN ) )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                        l_stringBuffer := StringMaker():jinit_StringMaker_0()
                        l_stringBuffer:append_1( e"File name is not valid: " )
                        l_stringBuffer:append_1( l_fileName )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                    ENDIF
                    RETURN .F.
                ELSE
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"File Size To Large: " )
                    l_stringBuffer:appendlong_1( l_size )
                    l_stringBuffer:append_1( e">" )
                    l_stringBuffer:appendint_1( l_fileData:f_MAXDOWNLOADABLEFILESIZE )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                RETURN .F.
            ENDIF
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"File Size To Small: " )
                l_stringBuffer:appendlong_1( l_size )
                l_stringBuffer:append_1( e">" )
                l_stringBuffer:appendint_1( l_fileData:f_MINDOWNLOADABLEFILESIZE )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD validationInfo_3(l_stringBuffer, l_fileName, l_size) CLASS AddFileValidationView
   LOCAL l_fileData
        l_fileData := FileData_jcls():getInstance_0()
        IF ( l_size > l_fileData:f_MINDOWNLOADABLEFILESIZE )
            IF ( l_size < l_fileData:f_MAXDOWNLOADABLEFILESIZE )
                IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( l_fileName, l_fileData:f_MINLEN, l_fileData:f_MAXLEN ) )
                    l_stringBuffer:append_1( e"File Name must be more than " )
                    l_stringBuffer:appendint_1( l_fileData:f_MINLEN )
                    l_stringBuffer:append_1( e" and less than " )
                    l_stringBuffer:appendint_1( l_fileData:f_MAXLEN )
                    l_stringBuffer:append_1( e" characters in length: " )
                    l_stringBuffer:append_1( l_fileName )
                    l_stringBuffer:append_1( e"<br/>" )
                ELSE
                ENDIF
            ELSE
                l_stringBuffer:append_1( e"File Is Not The Right Size. " )
                l_stringBuffer:appendint_1( l_fileData:f_MINDOWNLOADABLEFILESIZE )
                l_stringBuffer:append_1( e"< >" )
                l_stringBuffer:appendint_1( l_fileData:f_MAXDOWNLOADABLEFILESIZE )
                l_stringBuffer:append_1( e"<br/>" )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS AddFileValidationView
        RETURN ::DownloadableInventoryItemView:getTransformInfoInterface_0()



