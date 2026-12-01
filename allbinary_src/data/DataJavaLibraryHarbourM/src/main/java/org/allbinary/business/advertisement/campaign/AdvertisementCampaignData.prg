// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.campaign
#include "hbclass.ch"

CREATE CLASS AdvertisementCampaignData INHERIT JObject
   VAR f_NAME
   VAR f_DESCRIPTION
   VAR f_CONFIG
   METHOD initFields_AdvertisementCampaignData()
   METHOD jinit_AdvertisementCampaignData_0()
ENDCLASS

CREATE CLASS AdvertisementCampaignData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdvertisementCampaignData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementCampaignData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementCampaignData_jstatics
    ::f_instance := AdvertisementCampaignData():jinit_AdvertisementCampaignData_0()
   RETURN Self

METHOD initFields_AdvertisementCampaignData() CLASS AdvertisementCampaignData
   AdvertisementCampaignData_jcls()
    ::f_NAME := e"ADVERTISEMENTCAMPAIGN_NAME"
    ::f_DESCRIPTION := e"ADVERTISEMENTCAMPAIGN_DESCRIPTION"
    ::f_CONFIG := e"ADVERTISEMENTCAMPAIGN_CONFIG"
   RETURN Self

    
METHOD getInstance_0() CLASS AdvertisementCampaignData_jstatics
        RETURN AdvertisementCampaignData_jcls():f_instance

    
METHOD jinit_AdvertisementCampaignData_0() CLASS AdvertisementCampaignData
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementCampaignData()
   RETURN Self



