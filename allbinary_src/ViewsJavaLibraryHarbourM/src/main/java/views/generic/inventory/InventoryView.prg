// Generated Code Do Not Modify
// package views.generic.inventory
#include "hbclass.ch"

CREATE CLASS InventoryView INHERIT HttpStoreComponentView
   VAR f_logUtil
   METHOD initFields_InventoryView()
   METHOD jifaces()
   METHOD jinit_InventoryView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS InventoryView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryView_jstatics
   RETURN Self

METHOD initFields_InventoryView() CLASS InventoryView
   InventoryView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InventoryView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_InventoryView_1(l_transformInfoInterface) CLASS InventoryView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_InventoryView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS InventoryView
   LOCAL l_inventoryEntityInterface, l_inventoryNode, l_itemVector, l_size, l_index, jvforN75999, l_itemInterface, l_node, jvrv, jvx := "", jvcN75544, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Starting", Self, e"toXmlNode" )
            ENDIF
            l_inventoryEntityInterface := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
            l_inventoryNode := l_document:createElement_1( InventoryData_jcls():f_INVENTORY )
            l_itemVector := l_inventoryEntityInterface:getItems_1( StoreFrontFactory_jcls():getInstance_1( ::getTransformInfoInterface_0():getStoreName_0() ) )
            l_inventoryNode:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, SearchData_jcls():f_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, l_itemVector:size_0():toString_0() ) )
            l_size := l_itemVector:size_0()
            l_index := 0
            jvforN75999 := .T.
            DO WHILE IIF( jvforN75999, ( jvforN75999 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_itemInterface := l_itemVector:get_1( l_index )
                IF ( l_itemInterface != NIL )
                    l_node := BasicItemView():jinit_BasicItemView_2( l_itemInterface, BasicArrayListD():jinit_BasicArrayListD_0() ):toXmlNode_1( l_document )
                    l_inventoryNode:appendChild_1( l_node )
                ELSE
                    Self:f_logUtil:putF_3( e"Inventory", Self, e"toXmlNode" )
                ENDIF
            ENDDO
            jvrv := l_inventoryNode
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75544
            IF ValType( jvcN75544 ) != "C"
                jvcN75544 := JR_Caught( jvcN75544 )
                IF JR_InstanceOf( jvcN75544, "Exception" )
                l_e := jvcN75544
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN75544 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS InventoryView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS InventoryView
   LOCAL jvrv, jvx := "", jvcN76627, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76627
            IF ValType( jvcN76627 ) != "C"
                jvcN76627 := JR_Caught( jvcN76627 )
                IF JR_InstanceOf( jvcN76627, "Exception" )
                l_e := jvcN76627
            l_error := e"Failed to view Inventory"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN76627 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



