// Generated Code Do Not Modify
// package views.generic.advertisement.area
#include "hbclass.ch"

CREATE CLASS AdvertisementAreaView INHERIT HttpStoreComponentView
   VAR f_logUtil
   VAR f_advertisementAreaName
   METHOD initFields_AdvertisementAreaView()
   METHOD jifaces()
   METHOD jinit_AdvertisementAreaView_1(l_transformInfoInterface)
   METHOD toXmlNode_1(l_document)
   METHOD addDomNodeInterfaces_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS AdvertisementAreaView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementAreaView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementAreaView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementAreaView_jstatics
   RETURN Self

METHOD initFields_AdvertisementAreaView() CLASS AdvertisementAreaView
   AdvertisementAreaView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AdvertisementAreaView
   RETURN " DomNodeInterface " + ::HttpStoreComponentView:jifaces()

    
METHOD jinit_AdvertisementAreaView_1(l_transformInfoInterface) CLASS AdvertisementAreaView
        ::HttpStoreComponentView:jinit_HttpStoreComponentView_1( l_transformInfoInterface )
        ::initFields_AdvertisementAreaView()
        Self:f_advertisementAreaName := ::getPropertiesHashMap_0():get_1( AdvertisementAreaData_jcls():getInstance_0():f_NAME )
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS AdvertisementAreaView
   LOCAL l_advertisementAreasEntityInterface, l_advertisementAreaInterface, jvrv, jvx := "", jvcN70474, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_advertisementAreasEntityInterface := AdvertisementAreasEntityFactory_jcls():getInstance_0()
            l_advertisementAreaInterface := l_advertisementAreasEntityInterface:get_2( ::getTransformInfoInterface_0():getStoreName_0(), Self:f_advertisementAreaName )
            jvrv := NIL
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70474
            IF ValType( jvcN70474 ) != "C"
                jvcN70474 := JR_Caught( jvcN70474 )
                IF JR_InstanceOf( jvcN70474, "Exception" )
                l_e := jvcN70474
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"toXmlNode", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70474 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addDomNodeInterfaces_0() CLASS AdvertisementAreaView
        ::addDomNodeInterface_1( Self )
    RETURN NIL

    
METHOD view_0() CLASS AdvertisementAreaView
   LOCAL jvrv, jvx := "", jvcN70905, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::addDomNodeInterfaces_0()
            jvrv := ::HttpStoreComponentView:view_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70905
            IF ValType( jvcN70905 ) != "C"
                jvcN70905 := JR_Caught( jvcN70905 )
                IF JR_InstanceOf( jvcN70905, "Exception" )
                l_e := jvcN70905
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70905 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



