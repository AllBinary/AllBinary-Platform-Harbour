// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.areas
#include "hbclass.ch"

CREATE CLASS AdvertisementAreasEntityFactory INHERIT JObject
   MESSAGE initFields_AdvertisementAreasEntityFactory METHOD jm1()
   MESSAGE jinit_AdvertisementAreasEntityFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS AdvertisementAreasEntityFactory_jstatics
   VAR f_CLASSNAME INIT e"org.allbinary.data.tables.AdvertisementEntity"
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdvertisementAreasEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementAreasEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementAreasEntityFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementAreasEntityFactory
   AdvertisementAreasEntityFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS AdvertisementAreasEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementAreasEntityFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AdvertisementAreasEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71070, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AdvertisementAreasEntity():jinit_AdvertisementAreasEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71070
            IF ValType( jvcN71070 ) != "C"
                jvcN71070 := JR_Caught( jvcN71070 )
                IF JR_InstanceOf( jvcN71070, "Exception" )
                l_e := jvcN71070
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"AdvertisementAreasEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71070 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



