// Generated Code Do Not Modify
// package views.admin.inventory
#include "hbclass.ch"

CREATE CLASS UpdateFileValidationView INHERIT InventoryItemView
   VAR f_logUtil
   METHOD initFields_UpdateFileValidationView()
   METHOD jifaces()
   METHOD jinit_UpdateFileValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD isValid_2(l_fileName, l_size)
   METHOD validationInfo_4(l_stringBuffer, l_fileName, l_fileItemFieldName, l_size)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS UpdateFileValidationView_jstatics
   VAR f_UPDATEPRODUCT
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateFileValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateFileValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateFileValidationView_jstatics
    ::f_UPDATEPRODUCT := CommonStrings_jcls():getInstance_0():f_UPDATE
   RETURN Self

METHOD initFields_UpdateFileValidationView() CLASS UpdateFileValidationView
   UpdateFileValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UpdateFileValidationView
   RETURN " ValidationComponentInterface " + ::InventoryItemView:jifaces()

    
METHOD jinit_UpdateFileValidationView_1(l_transformInfoInterface) CLASS UpdateFileValidationView
        ::InventoryItemView:jinit_InventoryItemView_1( l_transformInfoInterface )
        ::initFields_UpdateFileValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS UpdateFileValidationView
   LOCAL l_command, jvrv, jvx := "", l_storeFrontInterface, l_stringBuffer, l_fullCategory, l_categoryFile, l_inventoryEntity, l_anyType, l_fileItem, l_size, l_fileName, jvcN77575, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_command := ::getRequestHashMap_0():get_1( GLOBALS2_jcls():f_ADMINCOMMAND )
            IF ( ( l_command == NIL ) .OR. ( l_command:compareTo_1( UpdateFileValidationView_jcls():f_UPDATEPRODUCT ) != 0 ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( ( e"Invalid AdminCommand=" + l_command ), Self, Self:f_commonStrings:f_IS_VALID )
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
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
            l_stringBuffer:append_1( l_storeFrontInterface:getCurrentHostNamePath_0() )
            l_stringBuffer:append_1( Self:f_itemInterface:getCategory_0() )
            l_fullCategory := l_stringBuffer:toString_0()
            l_categoryFile := AbFile_jcls():createAbFile_1( l_fullCategory )
            IF ( ! l_categoryFile:isDirectory_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( ( e"Category Does Not Exist: " + l_fullCategory ), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_inventoryEntity := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
            IF ( l_inventoryEntity:getItem_1( Self:f_itemInterface:getId_0() ) == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_anyType := ::getRequestHashMap_0():get_1( ::f_basicItemData:f_IMAGE )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_anyType )
                l_fileItem := l_anyType
                l_size := l_fileItem:getSize_0()
                l_fileName := l_fileItem:getName_0()
                HttpFileUploadUtil_jcls():log_1( l_fileItem )
                IF ( JR_Eq( ::isValid_2( l_fileName, l_size ), .F. ) )
                    jvrv := .F.
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77575
            IF ValType( jvcN77575 ) != "C"
                jvcN77575 := JR_Caught( jvcN77575 )
                IF JR_InstanceOf( jvcN77575, "Exception" )
                l_e := jvcN77575
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:put_4( e"Exception in validation", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN77575 )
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
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS UpdateFileValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS UpdateFileValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS UpdateFileValidationView
   LOCAL l_stringBuffer, l_command, l_storeFrontInterface, l_fullCategory, jvcN79949, l_e, l_anyType, l_fileItem, l_size, l_fileName, l_fileItemFieldName
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_command := ::getRequestHashMap_0():get_1( GLOBALS2_jcls():f_ADMINCOMMAND )
        IF ( ( l_command == NIL ) .OR. ( l_command:compareTo_1( UpdateFileValidationView_jcls():f_UPDATEPRODUCT ) != 0 ) )
            RETURN CommonSeps_jcls():getInstance_0():f_SPACE
        ENDIF
        l_stringBuffer:append_1( BasicItemValidation():jinit_BasicItemValidation_1( Self:f_itemInterface ):validationInfo_0() )
        l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getWeblisketSession_0():getStoreName_0() )
        l_fullCategory := ( ( JR_Str( URLGLOBALS_jcls():getWebappPath_0() ) + l_storeFrontInterface:getCurrentHostNamePath_0() ) + Self:f_itemInterface:getCategory_0() )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Category: " + l_fullCategory ), Self, e"validationInfo()" )
        ENDIF
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_itemInterface:getId_0() ) == NIL )
                l_stringBuffer:append_1( e"Item does not exist.<br>" )
            ENDIF
        RECOVER USING jvcN79949
            IF ValType( jvcN79949 ) != "C"
                jvcN79949 := JR_Caught( jvcN79949 )
                IF JR_InstanceOf( jvcN79949, "MoneyException" )
                l_e := jvcN79949
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Existing Item With MoneyException", Self, e"validationInfo()" )
            ENDIF
                ELSE
                    Break( jvcN79949 )
                ENDIF
            ENDIF
        END SEQUENCE
        l_anyType := ::getRequestHashMap_0():get_1( ::f_basicItemData:f_IMAGE )
        IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_anyType )
            l_fileItem := l_anyType
            l_size := l_fileItem:getSize_0()
            l_fileName := l_fileItem:getName_0()
            l_fileItemFieldName := l_fileItem:getFieldName_0()
            ::validationInfo_4( l_stringBuffer, l_fileName, l_fileItemFieldName, l_size )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD isValid_2(l_fileName, l_size) CLASS UpdateFileValidationView
   LOCAL l_fileData, l_stringBuffer
        l_fileData := FileData_jcls():getInstance_0()
        IF ( l_size > l_fileData:f_MINIMAGEFILESIZE )
            IF ( l_size < l_fileData:f_MAXIMAGEFILESIZE )
                IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( l_fileName, l_fileData:f_MINLEN, l_fileData:f_MAXLEN ) )
                    RETURN .F.
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"File Size To Large: " )
                    l_stringBuffer:appendlong_1( l_size )
                    l_stringBuffer:append_1( e">" )
                    l_stringBuffer:appendint_1( l_fileData:f_MAXIMAGEFILESIZE )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                RETURN .F.
            ENDIF
            ::processImageFiles_0()
        ENDIF
        RETURN .T.

    
METHOD validationInfo_4(l_stringBuffer, l_fileName, l_fileItemFieldName, l_size) CLASS UpdateFileValidationView
   LOCAL l_fileData
        l_fileData := FileData_jcls():getInstance_0()
        IF ( l_size > l_fileData:f_MINIMAGEFILESIZE )
            IF ( l_fileItemFieldName:compareTo_1( ::f_basicItemData:f_IMAGE ) == 0 )
                IF ( l_size < l_fileData:f_MAXIMAGEFILESIZE )
                    IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( l_fileName, l_fileData:f_MINLEN, l_fileData:f_MAXLEN ) )
                        l_stringBuffer:append_1( e"FileName must be >" )
                        l_stringBuffer:appendint_1( l_fileData:f_MINLEN )
                        l_stringBuffer:append_1( e"and <" )
                        l_stringBuffer:appendint_1( l_fileData:f_MAXLEN )
                        l_stringBuffer:append_1( e"<br />" )
                    ENDIF
                ELSE
                    l_stringBuffer:append_1( e"Image File Is Not The Right Size. " )
                    l_stringBuffer:appendint_1( l_fileData:f_MINIMAGEFILESIZE )
                    l_stringBuffer:append_1( e"< > " )
                    l_stringBuffer:appendint_1( l_fileData:f_MAXIMAGEFILESIZE )
                    l_stringBuffer:append_1( e"<br />" )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS UpdateFileValidationView
        RETURN ::InventoryItemView:getTransformInfoInterface_0()



