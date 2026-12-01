// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.campaign.internal
#include "hbclass.ch"

CREATE CLASS AdvertisementCampaignInternalEntityFactory INHERIT JObject
   MESSAGE initFields_AdvertisementCampaign_2e7e128426 METHOD jm1()
   MESSAGE jinit_AdvertisementCampaignInter_6056261390 METHOD jm2()
ENDCLASS

CREATE CLASS AdvertisementCampaignInternalEntityFactory_jstatics
   VAR f_CLASSNAME INIT e"org.allbinary.data.tables.AdvertisementCampaignEntity"
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION AdvertisementCampaignInternalEntityFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCampaignInternalEntityFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCampaignInternalEntityFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementCampaignInternalEntityFactory
   AdvertisementCampaignInternalEntityFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS AdvertisementCampaignInternalEntityFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementCampaign_2e7e128426()
   RETURN Self

    
METHOD jm1() CLASS AdvertisementCampaignInternalEntityFactory_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN71133, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AdvertisementCampaignInternalEntity():jinit_AdvertisementCampaignInternalEntity_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71133
            IF ValType( jvcN71133 ) != "C"
                jvcN71133 := JR_Caught( jvcN71133 )
                IF JR_InstanceOf( jvcN71133, "Exception" )
                l_e := jvcN71133
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_ENTITYFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, e"AdvertisementCampaignEntityFactory", l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN71133 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



