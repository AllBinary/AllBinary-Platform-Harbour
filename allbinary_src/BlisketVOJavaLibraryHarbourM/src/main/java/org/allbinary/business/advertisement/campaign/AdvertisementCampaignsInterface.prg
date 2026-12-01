// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.campaign
#include "hbclass.ch"

CREATE CLASS AdvertisementCampaignsInterface INHERIT JObject
   MESSAGE jinit_AdvertisementCampaignsInterface_0 METHOD jm1()
   METHOD add_1(l_advertisementInterface)
   METHOD get_1(l_index)
   METHOD size_0()
   METHOD isEnabled_0()
ENDCLASS

CREATE CLASS AdvertisementCampaignsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementCampaignsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCampaignsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCampaignsInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementCampaignsInterface
   RETURN Self

    
METHOD add_1(l_advertisementInterface) CLASS AdvertisementCampaignsInterface
   Break( JR_AbstractMethod( "add" ) )
   RETURN NIL

    
METHOD get_1(l_index) CLASS AdvertisementCampaignsInterface
   Break( JR_AbstractMethod( "get" ) )
   RETURN NIL

    
METHOD size_0() CLASS AdvertisementCampaignsInterface
   Break( JR_AbstractMethod( "size" ) )
   RETURN NIL

    
METHOD isEnabled_0() CLASS AdvertisementCampaignsInterface
   Break( JR_AbstractMethod( "isEnabled" ) )
   RETURN NIL



