// Generated Code Do Not Modify
// package views.admin.inventory
#include "hbclass.ch"

CREATE CLASS AddFileValidationView INHERIT InventoryItemView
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
   METHOD validationInfo_4(l_stringBuffer, l_fileName, l_fileItemFieldName, l_size)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS AddFileValidationView_jstatics
   VAR f_ADDPRODUCT INIT e"Add Product"
   VAR f_NEXTSTEP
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
    ::f_NEXTSTEP := ( CommonLabels_jcls():getInstance_0():f_NEXT + e" Step" )
   RETURN Self

METHOD initFields_AddFileValidationView() CLASS AddFileValidationView
   AddFileValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AddFileValidationView
   RETURN " ValidationComponentInterface " + ::InventoryItemView:jifaces()

    
METHOD jinit_AddFileValidationView_1(l_transformInfoInterface) CLASS AddFileValidationView
        ::InventoryItemView:jinit_InventoryItemView_1( l_transformInfoInterface )
        ::initFields_AddFileValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS AddFileValidationView
   LOCAL l_command, l_stringBuffer, jvrv, jvx := "", l_basicItemValidation, l_storeFrontInterface, l_fullCategory, l_categoryFile, l_imageFileItemObject, l_fileItem, l_fileName, l_size, jvcN75554, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_command := ::getRequestHashMap_0():get_1( GLOBALS2_jcls():f_ADMINCOMMAND )
            IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_command ) .OR. (( ( l_command:compareTo_1( AddFileValidationView_jcls():f_ADDPRODUCT ) != 0 ) .AND. ( l_command:compareTo_1( AddFileValidationView_jcls():f_NEXTSTEP ) != 0 ) )) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"Invalid AdminCommand: " )
                    l_stringBuffer:append_1( l_command )
                    l_stringBuffer:append_1( e" must be: " )
                    l_stringBuffer:append_1( AddFileValidationView_jcls():f_ADDPRODUCT )
                    l_stringBuffer:append_1( e" or " )
                    l_stringBuffer:append_1( AddFileValidationView_jcls():f_NEXTSTEP )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_basicItemValidation := BasicItemValidation():jinit_BasicItemValidation_1( Self:f_itemInterface )
            IF ( JR_Eq( l_basicItemValidation:isValid_0(), .F. ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( l_basicItemValidation:validationInfo_0(), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getWeblisketSession_0():getStoreName_0() )
            Self:f_itemInterface:setCategory_1( ( l_storeFrontInterface:getCategoryPath_0() + Self:f_itemInterface:getCategory_0() ) )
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
            IF ( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_itemInterface:getId_0() ) != NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Item Already Exists", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_imageFileItemObject := ::getRequestHashMap_0():get_1( ::f_basicItemData:f_IMAGE )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_imageFileItemObject )
                l_fileItem := l_imageFileItemObject
                l_fileName := l_fileItem:getName_0()
                l_size := l_fileItem:getSize_0()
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
        RECOVER USING jvcN75554
            IF ValType( jvcN75554 ) != "C"
                jvcN75554 := JR_Caught( jvcN75554 )
                IF JR_InstanceOf( jvcN75554, "Exception" )
                l_e := jvcN75554
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Exception in validation", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75554 )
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

    
METHOD toValidationInfoDoc_0() CLASS AddFileValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS AddFileValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS AddFileValidationView
   LOCAL l_stringBuffer, l_command, jvrv, jvx := "", l_basicItemValidation, l_storeFrontInterface, l_fullCategory, l_categoryFile, jvcN78736, l_e, l_anyType, l_fileItem, l_fileName, l_fileItemFieldName, l_size, jvcN77787
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_command := ::getRequestHashMap_0():get_1( GLOBALS2_jcls():f_ADMINCOMMAND )
            IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_command ) .OR. (( ( l_command:compareTo_1( AddFileValidationView_jcls():f_ADDPRODUCT ) != 0 ) .AND. ( l_command:compareTo_1( AddFileValidationView_jcls():f_NEXTSTEP ) != 0 ) )) )
                jvrv := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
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
                l_stringBuffer:append_1( e" does not exist.<br />" )
            ENDIF
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_itemInterface:getId_0() ) != NIL )
                    l_stringBuffer:append_1( e"Id is already in use. Refresh the page for a valid id.<br/>" )
                ENDIF
            RECOVER USING jvcN78736
                IF ValType( jvcN78736 ) != "C"
                    jvcN78736 := JR_Caught( jvcN78736 )
                    IF JR_InstanceOf( jvcN78736, "MoneyException" )
                    l_e := jvcN78736
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"Existing Item With MoneyException", Self, e"validationInfo()" )
                ENDIF
                    ELSE
                        Break( jvcN78736 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_anyType := ::getRequestHashMap_0():get_1( ::f_basicItemData:f_IMAGE )
            IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_anyType )
                l_fileItem := l_anyType
                l_fileName := l_fileItem:getName_0()
                l_fileItemFieldName := l_fileItem:getFieldName_0()
                l_size := l_fileItem:getSize_0()
                ::validationInfo_4( l_stringBuffer, l_fileName, l_fileItemFieldName, l_size )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77787
            IF ValType( jvcN77787 ) != "C"
                jvcN77787 := JR_Caught( jvcN77787 )
                IF JR_InstanceOf( jvcN77787, "Exception" )
                l_e := jvcN77787
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN77787 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isValid_2(l_fileName, l_size) CLASS AddFileValidationView
   LOCAL l_fileData, l_pathData, l_extension, l_uploadMedia, l_stringBuffer
        l_fileData := FileData_jcls():getInstance_0()
        IF ( l_size > l_fileData:f_MINIMAGEFILESIZE )
            IF ( l_size < l_fileData:f_MAXIMAGEFILESIZE )
                IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( l_fileName, l_fileData:f_MINLEN, l_fileData:f_MAXLEN ) )
                    RETURN .F.
                ELSE
                    l_pathData := AbPathData_jcls():getInstance_0()
                    l_extension := l_pathData:getExtension_1( l_fileName )
                    l_uploadMedia := UploadMediaSingleton_jcls():getInstance_0()
                    IF ( ( ! l_uploadMedia:isWriterSupported_1( l_extension ) ) .AND. ( ! l_uploadMedia:isReaderSupported_1( l_extension ) ) )
                        RETURN .F.
                    ENDIF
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
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"File Size To Small: " )
                l_stringBuffer:appendlong_1( l_size )
                l_stringBuffer:append_1( e">" )
                l_stringBuffer:appendint_1( l_fileData:f_MINIMAGEFILESIZE )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD validationInfo_4(l_stringBuffer, l_fileName, l_fileItemFieldName, l_size) CLASS AddFileValidationView
   LOCAL l_fileData, l_pathData, l_extension, l_uploadMedia
        l_fileData := FileData_jcls():getInstance_0()
        IF ( l_size > l_fileData:f_MINIMAGEFILESIZE )
            IF ( l_fileItemFieldName:compareTo_1( ::f_basicItemData:f_IMAGE ) == 0 )
                IF ( l_size < l_fileData:f_MAXIMAGEFILESIZE )
                    IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( l_fileName, l_fileData:f_MINLEN, l_fileData:f_MAXLEN ) )
                        l_stringBuffer:append_1( e"FileName must be >" )
                        l_stringBuffer:appendint_1( l_fileData:f_MINLEN )
                        l_stringBuffer:append_1( e" and <" )
                        l_stringBuffer:appendint_1( l_fileData:f_MAXLEN )
                        l_stringBuffer:append_1( e"<br/>" )
                    ELSE
                        l_pathData := AbPathData_jcls():getInstance_0()
                        l_extension := l_pathData:getExtension_1( l_fileName )
                        l_uploadMedia := UploadMediaSingleton_jcls():getInstance_0()
                        IF ( ( ! l_uploadMedia:isWriterSupported_1( l_extension ) ) .AND. ( ! l_uploadMedia:isReaderSupported_1( l_extension ) ) )
                            l_stringBuffer:append_1( e"Image type: " )
                            l_stringBuffer:append_1( l_extension )
                            l_stringBuffer:append_1( e" not supported.<br />" )
                        ENDIF
                    ENDIF
                ELSE
                    l_stringBuffer:append_1( e"Image File Is To Large. " )
                    l_stringBuffer:appendint_1( l_fileData:f_MINIMAGEFILESIZE )
                    l_stringBuffer:append_1( e" < > " )
                    l_stringBuffer:appendint_1( l_fileData:f_MAXIMAGEFILESIZE )
                    l_stringBuffer:append_1( e"<br/>" )
                ENDIF
            ENDIF
        ELSE
            l_stringBuffer:append_1( e"Image File Is To Small. " )
            l_stringBuffer:appendint_1( l_fileData:f_MINIMAGEFILESIZE )
            l_stringBuffer:append_1( e" < > " )
            l_stringBuffer:appendint_1( l_fileData:f_MAXIMAGEFILESIZE )
            l_stringBuffer:append_1( e"<br/>" )
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS AddFileValidationView
        RETURN ::InventoryItemView:getTransformInfoInterface_0()



