// Generated Code Do Not Modify
// package org.allbinary.data.tables.advertisement.campaign.internal
#include "hbclass.ch"

CREATE CLASS AdvertisementCampaignInternalEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AdvertisementCampaignInter_66d69afebf METHOD jm1()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS AdvertisementCampaignInternalEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementCampaignInternalEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCampaignInternalEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCampaignInternalEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AdvertisementCampaignInternalEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AdvertisementCampaignInternalEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS AdvertisementCampaignInternalEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS AdvertisementCampaignInternalEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS AdvertisementCampaignInternalEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



