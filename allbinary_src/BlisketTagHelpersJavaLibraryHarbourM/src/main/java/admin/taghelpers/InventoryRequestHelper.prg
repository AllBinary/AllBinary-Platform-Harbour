// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_basicItemData
   VAR f_itemInterface
   METHOD initFields_InventoryRequestHelper()
   METHOD jinit_InventoryRequestHelper_2(l_propertiesHashMap, l_pageContext)
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
   METHOD getItemInterface_0()
ENDCLASS

CREATE CLASS InventoryRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryRequestHelper_jstatics
   RETURN Self

METHOD initFields_InventoryRequestHelper() CLASS InventoryRequestHelper
   InventoryRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InventoryRequestHelper_2(l_propertiesHashMap, l_pageContext) CLASS InventoryRequestHelper
   LOCAL l_inventoryTag, l_itemView
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_InventoryRequestHelper()
        l_inventoryTag := l_propertiesHashMap:get_1( AbTagData_jcls():f_PARENT )
        l_itemView := InventoryItemViewParentTagHelper_jcls():getInstance_0():getInventoryItemView_1( l_inventoryTag )
        Self:f_itemInterface := l_itemView:getItemInterface_0()
   RETURN Self

    
METHOD insert_0() CLASS InventoryRequestHelper
   LOCAL l_dataMappingInterface, l_values, l_success, jvrv, jvx := "", jvcN71948, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dataMappingInterface := ::getItemInterface_0()
            l_values := l_dataMappingInterface:toVector_0()
            InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():insert_1( l_values )
            l_success := e"Successfully Added Product"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71948
            IF ValType( jvcN71948 ) != "C"
                jvcN71948 := JR_Caught( jvcN71948 )
                IF JR_InstanceOf( jvcN71948, "Exception" )
                l_e := jvcN71948
            l_error := e"Failed to add item to Inventory"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insert()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71948 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS InventoryRequestHelper
   LOCAL l_dataMappingInterface, l_id, l_stringBuffer, l_success, jvrv, jvx := "", jvcN72483, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dataMappingInterface := ::getItemInterface_0()
            l_id := l_dataMappingInterface:getKey_0()
            InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0():deleteWhere_2( ::f_basicItemData:f_ID, l_id )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Successfully Removed the item with " )
            l_stringBuffer:append_1( ::f_basicItemData:f_ID )
            l_stringBuffer:append_1( e"=" )
            l_stringBuffer:append_1( l_id )
            l_stringBuffer:append_1( e" from to the Inventory table" )
            l_success := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72483
            IF ValType( jvcN72483 ) != "C"
                jvcN72483 := JR_Caught( jvcN72483 )
                IF JR_InstanceOf( jvcN72483, "Exception" )
                l_e := jvcN72483
            l_error := e"Failed to remove item with from Inventory"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, ::f_tagStrings:f_DO_START_TAG, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72483 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS InventoryRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN73261, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::delete_0()
            ::insert_0()
            l_success := e"Item Successfully Updated"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73261
            IF ValType( jvcN73261 ) != "C"
                jvcN73261 := JR_Caught( jvcN73261 )
                IF JR_InstanceOf( jvcN73261, "Exception" )
                l_e := jvcN73261
            l_error := e"Failed To Update Item"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73261 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getItemInterface_0() CLASS InventoryRequestHelper
        RETURN Self:f_itemInterface



