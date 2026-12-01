// Generated Code Do Not Modify
// package views.admin.inventory.listings
#include "hbclass.ch"

CREATE CLASS ProductListingFactory INHERIT JObject
   METHOD initFields_ProductListingFactory()
   METHOD jinit_ProductListingFactory_0()
ENDCLASS

CREATE CLASS ProductListingFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_searchRequest)
ENDCLASS

FUNCTION ProductListingFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProductListingFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProductListingFactory_jstatics
   RETURN Self

METHOD initFields_ProductListingFactory() CLASS ProductListingFactory
   ProductListingFactory_jcls()
   RETURN Self

    
METHOD jinit_ProductListingFactory_0() CLASS ProductListingFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ProductListingFactory()
   RETURN Self

    
METHOD getInstance_1(l_searchRequest) CLASS ProductListingFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN70455, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ProductListing():jinit_ProductListing_1( l_searchRequest )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70455
            IF ValType( jvcN70455 ) != "C"
                jvcN70455 := JR_Caught( jvcN70455 )
                IF JR_InstanceOf( jvcN70455, "Exception" )
                l_e := jvcN70455
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_FACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"ProductListingFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70455 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



