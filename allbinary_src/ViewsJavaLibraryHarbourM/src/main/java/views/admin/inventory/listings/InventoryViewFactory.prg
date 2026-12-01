// Generated Code Do Not Modify
// package views.admin.inventory.listings
#include "hbclass.ch"

CREATE CLASS InventoryViewFactory INHERIT JObject
   METHOD initFields_InventoryViewFactory()
   METHOD jinit_InventoryViewFactory_0()
ENDCLASS

CREATE CLASS InventoryViewFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_searchRequest)
ENDCLASS

FUNCTION InventoryViewFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryViewFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryViewFactory_jstatics
   RETURN Self

METHOD initFields_InventoryViewFactory() CLASS InventoryViewFactory
   InventoryViewFactory_jcls()
   RETURN Self

    
METHOD jinit_InventoryViewFactory_0() CLASS InventoryViewFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryViewFactory()
   RETURN Self

    
METHOD getInstance_1(l_searchRequest) CLASS InventoryViewFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN69570, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := InventorySearch():jinit_InventorySearch_1( l_searchRequest )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69570
            IF ValType( jvcN69570 ) != "C"
                jvcN69570 := JR_Caught( jvcN69570 )
                IF JR_InstanceOf( jvcN69570, "Exception" )
                l_e := jvcN69570
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"InventoryViewFactory", e"getInstance(SearchRequest)", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN69570 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



