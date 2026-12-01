// Generated Code Do Not Modify
// package views.admin.inventory.download
#include "hbclass.ch"

CREATE CLASS EditValidationView INHERIT DownloadableInventoryItemView
   VAR f_downloadItemId
   METHOD initFields_EditValidationView()
   METHOD jifaces()
   METHOD jinit_EditValidationView_1(l_transformInfoInterface)
   METHOD getFormData_0()
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditValidationView_jstatics
   RETURN Self

METHOD initFields_EditValidationView() CLASS EditValidationView
   EditValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS EditValidationView
   RETURN " ValidationComponentInterface " + ::DownloadableInventoryItemView:jifaces()

    
METHOD jinit_EditValidationView_1(l_transformInfoInterface) CLASS EditValidationView
        ::DownloadableInventoryItemView:jinit_DownloadableInventoryItemView_2( l_transformInfoInterface, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::initFields_EditValidationView()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS EditValidationView
   LOCAL l_hashMap
        l_hashMap := RequestParams():jinit_RequestParams_1( ::f_request ):toHashMap_0()
        IF ( l_hashMap == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Request Params Found" ) ) )
        ENDIF
        Self:f_id := l_hashMap:get_1( ::f_basicItemData:f_ID )
        Self:f_downloadItemId := l_hashMap:get_1( DownloadItemData_jcls():f_ID )
    RETURN NIL

    
METHOD isValid_0() CLASS EditValidationView
   LOCAL l_downloadable, l_downloadItemsEntity, l_vector
        IF ( ( ::f_id == NIL ) .OR. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( Self:f_id ) ) )
            RETURN .F.
        ENDIF
        Self:f_itemInterface := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_id )
        IF ( Self:f_itemInterface == NIL )
            RETURN .F.
        ENDIF
        l_downloadable := Integer_jcls():parseInt_1( Self:f_itemInterface:getDownloads_0() )
        IF ( l_downloadable != 0 )
            l_downloadItemsEntity := DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0()
            l_vector := l_downloadItemsEntity:getForItem_2( Self:f_id, Self:f_downloadItemId )
            IF ( l_vector:size_0() != 1 )
                RETURN .F.
            ENDIF
            Self:f_downloadableItem := l_vector:get_1( 0 )
        ELSE
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS EditValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS EditValidationView
   LOCAL l_stringBuffer, l_downloadable
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( ( Self:f_id == NIL ) .OR. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( Self:f_id ) ) )
            l_stringBuffer:append_1( e"Id is not valid.<br />" )
        ENDIF
        IF ( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_id ) == NIL )
            l_stringBuffer:append_1( e"Item does not exist.<br />" )
        ENDIF
        l_downloadable := Integer_jcls():parseInt_1( Self:f_itemInterface:getDownloads_0() )
        IF ( l_downloadable != 0 )
            IF ( Self:f_downloadableItem == NIL )
                l_stringBuffer:append_1( e"DownloadableItem does not exist for item.<br />" )
            ENDIF
        ELSE
            l_stringBuffer:append_1( e"Item should not have DownloadableItem.<br />" )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD getTransformInfoInterface_0() CLASS EditValidationView
        RETURN ::DownloadableInventoryItemView:getTransformInfoInterface_0()



