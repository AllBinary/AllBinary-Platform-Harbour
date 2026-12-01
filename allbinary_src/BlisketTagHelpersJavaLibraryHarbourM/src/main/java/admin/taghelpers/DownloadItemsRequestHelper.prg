// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS DownloadItemsRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_downloadableItem
   MESSAGE initFields_DownloadItemsRequestHelper METHOD jm1()
   METHOD jinit_DownloadItemsRequestHelper_2(l_hashMap, l_pageContext)
   METHOD insert_0()
   METHOD delete_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS DownloadItemsRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsRequestHelper_jstatics
   RETURN Self

METHOD jm1() CLASS DownloadItemsRequestHelper
   DownloadItemsRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DownloadItemsRequestHelper_2(l_hashMap, l_pageContext) CLASS DownloadItemsRequestHelper
   LOCAL l_inventoryTag, l_inventoryItemViewParentTagHelper, l_downloadableInventoryItemView
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_DownloadItemsRequestHelper()
        l_inventoryTag := l_hashMap:get_1( AbTagData_jcls():f_PARENT )
        l_inventoryItemViewParentTagHelper := InventoryItemViewParentTagHelper_jcls():getInstance_0()
        l_downloadableInventoryItemView := l_inventoryItemViewParentTagHelper:getDownloadableInventoryItemView_1( l_inventoryTag )
        Self:f_downloadableItem := l_downloadableInventoryItemView:getDownloadableItem_0()
   RETURN Self

    
METHOD insert_0() CLASS DownloadItemsRequestHelper
   LOCAL l_vector, l_success, jvrv, jvx := "", jvcN71839, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_vector := Self:f_downloadableItem:toVector_0()
            DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0():insert_1( l_vector )
            l_success := ( ( e"Successfully inserted " + Self:f_downloadableItem:getId_0() ) + e" into downloaditems table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71839
            IF ValType( jvcN71839 ) != "C"
                jvcN71839 := JR_Caught( jvcN71839 )
                IF JR_InstanceOf( jvcN71839, "Exception" )
                l_e := jvcN71839
            l_error := ( ( e"Failed to insert " + Self:f_downloadableItem:getId_0() ) + e" into downloaditems table" )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"inserts()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71839 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS DownloadItemsRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN72382, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0():delete_1( Self:f_downloadableItem:getId_0() )
            l_success := e"Successfully deleted"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72382
            IF ValType( jvcN72382 ) != "C"
                jvcN72382 := JR_Caught( jvcN72382 )
                IF JR_InstanceOf( jvcN72382, "Exception" )
                l_e := jvcN72382
            l_error := e"Failed to delete"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72382 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS DownloadItemsRequestHelper
   LOCAL l_success, l_values, jvrv, jvx := "", jvcN72824, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Update Successful"
            l_values := Self:f_downloadableItem:toHashMap_0()
            DownloadItemsEntityFactory_jcls():getInstance_0():getDownloadItemsEntityInstance_0():update_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( ( ( Self:f_downloadableItem:getId_0() + CommonSeps_jcls():getInstance_0():f_SPACE ) + l_success ), Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72824
            IF ValType( jvcN72824 ) != "C"
                jvcN72824 := JR_Caught( jvcN72824 )
                IF JR_InstanceOf( jvcN72824, "Exception" )
                l_e := jvcN72824
            l_error := ( e"Failed to update: " + Self:f_downloadableItem:getId_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72824 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



