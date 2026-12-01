// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.campaign
#include "hbclass.ch"

CREATE CLASS AdvertisementCampaigns INHERIT JObject
   VAR f_advertisementsVector
   METHOD initFields_AdvertisementCampaigns()
   METHOD jifaces()
   METHOD jinit_AdvertisementCampaigns_1(l_vector)
   METHOD add_1(l_advertisementInterface)
   METHOD get_1(l_index)
   METHOD size_0()
   METHOD isEnabled_0()
   METHOD search_1(l_advertisementSearchInterface)
ENDCLASS

CREATE CLASS AdvertisementCampaigns_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementCampaigns_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCampaigns_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCampaigns_jstatics
   RETURN Self

METHOD initFields_AdvertisementCampaigns() CLASS AdvertisementCampaigns
   AdvertisementCampaigns_jcls()
   RETURN Self

METHOD jifaces() CLASS AdvertisementCampaigns
   RETURN " AdvertisementCampaignsInterface " + ::JObject:jifaces()

    
METHOD jinit_AdvertisementCampaigns_1(l_vector) CLASS AdvertisementCampaigns
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementCampaigns()
        Self:f_advertisementsVector := Self:f_advertisementsVector
   RETURN Self

    
METHOD add_1(l_advertisementInterface) CLASS AdvertisementCampaigns
        Self:f_advertisementsVector:add_1( l_advertisementInterface )
    RETURN NIL

    
METHOD get_1(l_index) CLASS AdvertisementCampaigns
        RETURN Self:f_advertisementsVector:get_1( l_index )

    
METHOD size_0() CLASS AdvertisementCampaigns
        RETURN Self:f_advertisementsVector:size_0()

    
METHOD isEnabled_0() CLASS AdvertisementCampaigns
        RETURN .T.

    
METHOD search_1(l_advertisementSearchInterface) CLASS AdvertisementCampaigns
        RETURN NIL



