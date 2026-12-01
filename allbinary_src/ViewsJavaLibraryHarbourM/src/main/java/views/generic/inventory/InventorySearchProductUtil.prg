// Generated Code Do Not Modify
// package views.generic.inventory
#include "hbclass.ch"

CREATE CLASS InventorySearchProductUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_ITEM_NOT_FOUND
   MESSAGE initFields_InventorySearchProductUtil METHOD jm1()
   METHOD jinit_InventorySearchProductUtil_0()
   METHOD getProduct_3(l_abeClientInformation, l_searchRequest, l_product)
ENDCLASS

CREATE CLASS InventorySearchProductUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InventorySearchProductUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventorySearchProductUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventorySearchProductUtil_jstatics
    ::f_instance := InventorySearchProductUtil():jinit_InventorySearchProductUtil_0()
   RETURN Self

METHOD jm1() CLASS InventorySearchProductUtil
   InventorySearchProductUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_ITEM_NOT_FOUND := e"Item Not Found."
   RETURN Self

METHOD jinit_InventorySearchProductUtil_0() CLASS InventorySearchProductUtil
   ::JObject:jinit_JObject_0()
   ::initFields_InventorySearchProductUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS InventorySearchProductUtil_jstatics
        RETURN InventorySearchProductUtil_jcls():f_instance

    
METHOD getProduct_3(l_abeClientInformation, l_searchRequest, l_product) CLASS InventorySearchProductUtil
   LOCAL l_inventoryEntityInterface, l_itemInterface, l_viewDocumentInterface, l_success, l_outputStr, jvrv, jvx := "", jvcN75712, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inventoryEntityInterface := InventoryEntityFactory_jcls():getInstance_0():getInventoryEntityInstance_0()
            l_itemInterface := l_inventoryEntityInterface:getItem_1( l_product )
            IF ( l_itemInterface != NIL )
                l_viewDocumentInterface := TransformStoreDocumentFactory_jcls():getInstance_1( l_searchRequest )
                l_viewDocumentInterface:getBaseNode_0():appendChild_1( BasicItemView():jinit_BasicItemView_2( l_itemInterface, BasicArrayListD():jinit_BasicArrayListD_0() ):toXmlNode_1( l_viewDocumentInterface:getDoc_0() ) )
                l_success := XmlDocumentHelper_jcls():toString_1( l_viewDocumentInterface:getDoc_0() )
                l_outputStr := StoreTransformer():jinit_StoreTransformer_2( l_abeClientInformation, TransformInfoHttpSearch():jinit_TransformInfoHttpSearch_1( l_searchRequest ) ):translate_1( l_success )
                jvrv := l_outputStr
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := Self:f_ITEM_NOT_FOUND
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN75712
            IF ValType( jvcN75712 ) != "C"
                jvcN75712 := JR_Caught( jvcN75712 )
                IF JR_InstanceOf( jvcN75712, "Exception" )
                l_e := jvcN75712
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"getProduct", l_e )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Failed to getProduct" ) ) )
                ELSE
                    Break( jvcN75712 )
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



