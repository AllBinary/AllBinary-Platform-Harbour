// Generated Code Do Not Modify
// package views.admin.inventory.download
#include "hbclass.ch"

CREATE CLASS DeleteFileValidationView INHERIT DownloadableInventoryItemView
   VAR f_downloadItemId
   METHOD initFields_DeleteFileValidationView()
   METHOD jifaces()
   METHOD jinit_DeleteFileValidationView_1(l_transformInfoInterface)
   METHOD getFormData_0()
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS DeleteFileValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DeleteFileValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DeleteFileValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DeleteFileValidationView_jstatics
   RETURN Self

METHOD initFields_DeleteFileValidationView() CLASS DeleteFileValidationView
   DeleteFileValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS DeleteFileValidationView
   RETURN " ValidationComponentInterface " + ::DownloadableInventoryItemView:jifaces()

    
METHOD jinit_DeleteFileValidationView_1(l_transformInfoInterface) CLASS DeleteFileValidationView
        ::DownloadableInventoryItemView:jinit_DownloadableInventoryItemView_2( l_transformInfoInterface, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::initFields_DeleteFileValidationView()
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS DeleteFileValidationView
   LOCAL l_hashMap
        l_hashMap := RequestParams():jinit_RequestParams_1( ::f_request ):toHashMap_0()
        IF ( l_hashMap == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Request Params Found" ) ) )
        ENDIF
        Self:f_id := l_hashMap:get_1( ::f_basicItemData:f_ID )
        Self:f_downloadItemId := l_hashMap:get_1( DownloadItemData_jcls():f_ID )
    RETURN NIL

    
METHOD isValid_0() CLASS DeleteFileValidationView
   LOCAL jvrv, jvx := "", l_inventoryEntity, l_downloadItemsEntity, l_vector, jvcN74321, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ( ::f_id == NIL ) .OR. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( Self:f_id ) ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_inventoryEntity := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
            Self:f_itemInterface := l_inventoryEntity:getItem_1( Self:f_id )
            IF ( Self:f_itemInterface == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_downloadItemsEntity := DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0()
            l_vector := l_downloadItemsEntity:getForItem_2( Self:f_id, Self:f_downloadItemId )
            IF ( l_vector:size_0() != 1 )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74321
            IF ValType( jvcN74321 ) != "C"
                jvcN74321 := JR_Caught( jvcN74321 )
                IF JR_InstanceOf( jvcN74321, "Exception" )
                l_e := jvcN74321
            RETURN .F.
                ELSE
                    Break( jvcN74321 )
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
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS DeleteFileValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS DeleteFileValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS DeleteFileValidationView
   LOCAL l_stringBuffer, l_downloadItemsEntity, l_vector, jvrv, jvx := "", jvcN74951, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( ( Self:f_id == NIL ) .OR. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( Self:f_id ) ) )
                l_stringBuffer:append_1( e"Id is not valid.<br />" )
            ENDIF
            IF ( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_id ) == NIL )
                l_stringBuffer:append_1( e"Item does not exist.<br />" )
            ENDIF
            l_downloadItemsEntity := DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0()
            l_vector := l_downloadItemsEntity:getForItem_2( Self:f_id, Self:f_downloadItemId )
            IF ( l_vector:size_0() == 0 )
                l_stringBuffer:append_1( e"DownloadItem does not exist.<br />" )
            ENDIF
            IF ( l_vector:size_0() > 1 )
                l_stringBuffer:append_1( e"To Many DownloadItems exist.<br />" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74951
            IF ValType( jvcN74951 ) != "C"
                jvcN74951 := JR_Caught( jvcN74951 )
                IF JR_InstanceOf( jvcN74951, "Exception" )
                l_e := jvcN74951
            RETURN e"Unkown Validation Error.<br />"
                ELSE
                    Break( jvcN74951 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS DeleteFileValidationView
        RETURN ::DownloadableInventoryItemView:getTransformInfoInterface_0()



