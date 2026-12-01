// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement
#include "hbclass.ch"

CREATE CLASS AdvertisementsEntityFactory INHERIT JObject
   MESSAGE initFields_AdvertisementsEntityFactory METHOD jm1()
   METHOD jinit_AdvertisementsEntityFactory_0()
ENDCLASS

CREATE CLASS AdvertisementsEntityFactory_jstatics
   VAR f_CLASSNAME INIT e"org.allbinary.data.tables.AdvertisementEntity"
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdvertisementsEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementsEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementsEntityFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementsEntityFactory
   AdvertisementsEntityFactory_jcls()
   RETURN Self

    
METHOD jinit_AdvertisementsEntityFactory_0() CLASS AdvertisementsEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementsEntityFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AdvertisementsEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71058, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AdvertisementsEntity():jinit_AdvertisementsEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71058
            IF ValType( jvcN71058 ) != "C"
                jvcN71058 := JR_Caught( jvcN71058 )
                IF JR_InstanceOf( jvcN71058, "Exception" )
                l_e := jvcN71058
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"AdvertisementEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71058 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



