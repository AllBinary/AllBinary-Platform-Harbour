// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.campaign
#include "hbclass.ch"

CREATE CLASS AdvertisementCampaign INHERIT JObject
   VAR f_hashMap
   METHOD initFields_AdvertisementCampaign()
   METHOD jifaces()
   METHOD jinit_AdvertisementCampaign_1(l_hashMap)
   METHOD getComponent_0()
   METHOD getName_0()
   METHOD setComponentName_1(l_name)
   METHOD setName_1(l_name)
   METHOD search_1(l_advertisementSearchInterface)
ENDCLASS

CREATE CLASS AdvertisementCampaign_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementCampaign_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCampaign_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCampaign_jstatics
   RETURN Self

METHOD initFields_AdvertisementCampaign() CLASS AdvertisementCampaign
   AdvertisementCampaign_jcls()
   RETURN Self

METHOD jifaces() CLASS AdvertisementCampaign
   RETURN " AdvertisementCampaignInterface " + ::JObject:jifaces()

    
METHOD jinit_AdvertisementCampaign_1(l_hashMap) CLASS AdvertisementCampaign
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementCampaign()
        Self:f_hashMap := l_hashMap
   RETURN Self

    
METHOD getComponent_0() CLASS AdvertisementCampaign
        RETURN NIL

    
METHOD getName_0() CLASS AdvertisementCampaign
        RETURN Self:f_hashMap:get_1( AdvertisementCampaignData_jcls():getInstance_0():f_NAME )

    
METHOD setComponentName_1(l_name) CLASS AdvertisementCampaign
        Self:f_hashMap:put_2( DynamicObjectData_jcls():f_NAME, l_name )
    RETURN NIL

    
METHOD setName_1(l_name) CLASS AdvertisementCampaign
        Self:f_hashMap:put_2( AdvertisementCampaignData_jcls():getInstance_0():f_NAME, l_name )
    RETURN NIL

    
METHOD search_1(l_advertisementSearchInterface) CLASS AdvertisementCampaign
        RETURN NIL



