// Generated Code Do Not Modify
// package views.admin.inventory
#include "hbclass.ch"

CREATE CLASS DeleteFileValidationView INHERIT InventoryItemView
   VAR f_id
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
   RETURN " ValidationComponentInterface " + ::InventoryItemView:jifaces()

    
METHOD jinit_DeleteFileValidationView_1(l_transformInfoInterface) CLASS DeleteFileValidationView
        ::InventoryItemView:jinit_InventoryItemView_2( l_transformInfoInterface, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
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
    RETURN NIL

    
METHOD isValid_0() CLASS DeleteFileValidationView
   LOCAL jvrv, jvx := "", jvcN71044, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ( Self:f_id == NIL ) .OR. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( Self:f_id ) ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Self:f_itemInterface := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_id )
            IF ( Self:f_itemInterface == NIL )
                jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71044
            IF ValType( jvcN71044 ) != "C"
                jvcN71044 := JR_Caught( jvcN71044 )
                IF JR_InstanceOf( jvcN71044, "Exception" )
                l_e := jvcN71044
            RETURN .F.
                ELSE
                    Break( jvcN71044 )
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

    
METHOD toValidationInfoDoc_0() CLASS DeleteFileValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS DeleteFileValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS DeleteFileValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71460, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( ( Self:f_id == NIL ) .OR. ( ! StringValidationUtil_jcls():getInstance_0():isNumber_1( Self:f_id ) ) )
                l_stringBuffer:append_1( e"Id is not valid.<br />" )
            ENDIF
            IF ( InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():getItem_1( Self:f_id ) == NIL )
                l_stringBuffer:append_1( e"Item does not exist.<br />" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71460
            IF ValType( jvcN71460 ) != "C"
                jvcN71460 := JR_Caught( jvcN71460 )
                IF JR_InstanceOf( jvcN71460, "Exception" )
                l_e := jvcN71460
            RETURN e"Unkown Validation Error.<br />"
                ELSE
                    Break( jvcN71460 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS DeleteFileValidationView
        RETURN ::InventoryItemView:getTransformInfoInterface_0()



