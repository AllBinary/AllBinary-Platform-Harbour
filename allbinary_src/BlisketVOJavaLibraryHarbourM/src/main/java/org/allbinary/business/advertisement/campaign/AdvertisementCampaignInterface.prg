// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.campaign
#include "hbclass.ch"

CREATE CLASS AdvertisementCampaignInterface INHERIT JObject
   MESSAGE jinit_AdvertisementCampaignInterface_0 METHOD jm1()
   METHOD getName_0()
   METHOD getComponent_0()
   METHOD setName_1(l_name)
   METHOD setComponentName_1(l_name)
   METHOD search_1(l_advertisementSearchInterface)
ENDCLASS

CREATE CLASS AdvertisementCampaignInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementCampaignInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCampaignInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCampaignInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementCampaignInterface
   RETURN Self

    
METHOD getName_0() CLASS AdvertisementCampaignInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL

    
METHOD getComponent_0() CLASS AdvertisementCampaignInterface
   Break( JR_AbstractMethod( "getComponent" ) )
   RETURN NIL

    
METHOD setName_1(l_name) CLASS AdvertisementCampaignInterface
   Break( JR_AbstractMethod( "setName" ) )
   RETURN NIL

    
METHOD setComponentName_1(l_name) CLASS AdvertisementCampaignInterface
   Break( JR_AbstractMethod( "setComponentName" ) )
   RETURN NIL

    
METHOD search_1(l_advertisementSearchInterface) CLASS AdvertisementCampaignInterface
   Break( JR_AbstractMethod( "search" ) )
   RETURN NIL



