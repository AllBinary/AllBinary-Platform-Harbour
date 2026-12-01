// Generated Code Do Not Modify
// package views.admin.inventory
#include "hbclass.ch"

CREATE CLASS InventoryItemView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_request
   VAR f_imageFileName
   VAR f_mediaData
   VAR f_itemInterface
   VAR f_downloadableItemVector
   VAR f_requestHashMap
   METHOD initFields_InventoryItemView()
   METHOD jifaces()
   METHOD jinit_InventoryItemView_1(l_transformInfoInterface)
   METHOD jinit_InventoryItemView_2(l_transformInfoInterface, l_empty)
   METHOD getTypeId_0()
   METHOD getFormData_0()
   METHOD addDomNodeInterfaces_0()
   METHOD getItemInterface_0()
   METHOD view_0()
   METHOD processImageFiles_0()
   METHOD setRequestHashMap_1(l_requestHashMap)
   METHOD getRequestHashMap_0()
ENDCLASS

CREATE CLASS InventoryItemView_jstatics
   VAR f_TYPE_ID INIT 10
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryItemView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryItemView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryItemView_jstatics
   RETURN Self

METHOD initFields_InventoryItemView() CLASS InventoryItemView
   InventoryItemView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InventoryItemView
   RETURN " RequestMapInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_InventoryItemView_1(l_transformInfoInterface) CLASS InventoryItemView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_InventoryItemView()
        Self:f_request := ::getPageContext_0():getRequest_0()
        ::getFormData_0()
   RETURN Self

    
METHOD jinit_InventoryItemView_2(l_transformInfoInterface, l_empty) CLASS InventoryItemView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_InventoryItemView()
        Self:f_request := ::getPageContext_0():getRequest_0()
   RETURN Self

    
METHOD getTypeId_0() CLASS InventoryItemView
        RETURN InventoryItemView_jcls():f_TYPE_ID

    
METHOD getFormData_0() CLASS InventoryItemView
   LOCAL l_imageFileItemObject, l_fileItem, l_pathData, l_pathUtil, l_stringBuffer
        ::setRequestHashMap_1( MultipartRequestParams():jinit_MultipartRequestParams_1( Self:f_request ):toHashMap_0() )
        l_imageFileItemObject := ::getRequestHashMap_0():get_1( ::f_basicItemData:f_IMAGE )
        IF HttpFileUploadUtil_jcls():getInstance_0():isValid_1( l_imageFileItemObject )
            l_fileItem := l_imageFileItemObject
            IF ( ( l_fileItem != NIL ) .AND. ( l_fileItem:getSize_0() > 1 ) )
                Self:f_imageFileName := HttpRequestUtil_jcls():getInstance_0():generateFileName_1( l_fileItem:getName_0() )
                l_pathData := AbPathData_jcls():getInstance_0()
                l_pathUtil := PathUtil_jcls():getInstance_0()
                Self:f_mediaData := MediaData_jcls():get_1( l_pathData:getExtension_1( Self:f_imageFileName ) )
                Self:f_imageFileName := l_pathUtil:getWithoutExtension_1( Self:f_imageFileName )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"Uploaded File Data: " )
                    l_stringBuffer:append_1( Self:f_imageFileName )
                    l_stringBuffer:append_1( e" Extension: " )
                    l_stringBuffer:append_1( Self:f_mediaData:getName_0() )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"getFormData()" )
                ENDIF
            ENDIF
        ENDIF
        Self:f_itemInterface := BasicItem():jinit_BasicItem_1( ::getRequestHashMap_0() )
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS InventoryItemView
   LOCAL l_vector, l_downloadableItem, l_size, l_index, jvforN76525
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_downloadableItem := NIL
        l_size := Self:f_downloadableItemVector:size_0()
        l_index := 0
        jvforN76525 := .T.
        DO WHILE IIF( jvforN76525, ( jvforN76525 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_downloadableItem := Self:f_downloadableItemVector:get_1( l_index )
            l_vector:add_1( DownloadableItemView():jinit_DownloadableItemView_1( l_downloadableItem ) )
        ENDDO
        ::addDomNodeInterface_1( BasicItemView():jinit_BasicItemView_2( Self:f_itemInterface, l_vector ) )
    RETURN NIL

    
METHOD getItemInterface_0() CLASS InventoryItemView
        RETURN Self:f_itemInterface

    
METHOD view_0() CLASS InventoryItemView
   LOCAL jvrv, jvx := "", jvcN76828, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76828
            IF ValType( jvcN76828 ) != "C"
                jvcN76828 := JR_Caught( jvcN76828 )
                IF JR_InstanceOf( jvcN76828, "Exception" )
                l_e := jvcN76828
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN76828 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD processImageFiles_0() CLASS InventoryItemView
   LOCAL l_set, l_fieldNameArray, l_size, l_index, jvforN77227, l_fieldName, l_storeFrontInterface, l_inventoryUploadMediaUtil, l_fileItem
        l_set := ::getRequestHashMap_0():keySet_0()
        l_fieldNameArray := l_set:toArray_0()
        l_size := Len( l_fieldNameArray )
        l_index := 0
        jvforN77227 := .T.
        DO WHILE IIF( jvforN77227, ( jvforN77227 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_fieldName := l_fieldNameArray[ l_index + 1 ]
            IF ( l_fieldName:compareTo_1( ::f_basicItemData:f_IMAGE ) == 0 )
                l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getWeblisketSession_0():getStoreName_0() )
                l_inventoryUploadMediaUtil := InventoryUploadMediaUtil():jinit_InventoryUploadMediaUtil_2( l_storeFrontInterface, Self:f_itemInterface )
                l_fileItem := ::getRequestHashMap_0():get_1( ::f_basicItemData:f_IMAGE )
                Self:f_itemInterface := l_inventoryUploadMediaUtil:saveFiles_3( l_fileItem:get_0(), Self:f_imageFileName, Self:f_mediaData )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD setRequestHashMap_1(l_requestHashMap) CLASS InventoryItemView
        Self:f_requestHashMap := l_requestHashMap
    RETURN NIL

    
METHOD getRequestHashMap_0() CLASS InventoryItemView
        RETURN Self:f_requestHashMap



