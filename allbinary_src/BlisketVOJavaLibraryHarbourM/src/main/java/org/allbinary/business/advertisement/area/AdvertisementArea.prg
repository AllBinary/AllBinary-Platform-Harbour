// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.area
#include "hbclass.ch"

CREATE CLASS AdvertisementArea INHERIT JObject
   VAR f_name
   VAR f_storeName
   VAR f_description
   VAR f_advertisementAreaConstraintsInterface
   VAR f_campaign
   METHOD initFields_AdvertisementArea()
   METHOD jifaces()
   METHOD jinit_AdvertisementArea_1(l_hashMap)
   METHOD getName_0()
   METHOD getStoreName_0()
   METHOD getDescription_0()
   METHOD getConstraints_0()
   METHOD getCampaign_0()
   METHOD setName_1(l_name)
   METHOD setStoreName_1(l_storeName)
   METHOD setDescription_1(l_description)
   METHOD setConstraints_1(l_advertisementConstraintsInterface)
   METHOD setCampaign_1(l_campaign)
ENDCLASS

CREATE CLASS AdvertisementArea_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementArea_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementArea_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementArea_jstatics
   RETURN Self

METHOD initFields_AdvertisementArea() CLASS AdvertisementArea
   AdvertisementArea_jcls()
   RETURN Self

METHOD jifaces() CLASS AdvertisementArea
   RETURN " AdvertisementAreaInterface " + ::JObject:jifaces()

    
METHOD jinit_AdvertisementArea_1(l_hashMap) CLASS AdvertisementArea
   LOCAL l_constraintsDomString, l_document
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementArea()
        Self:f_name := l_hashMap:get_1( AdvertisementAreaData_jcls():getInstance_0():f_NAME )
        Self:f_storeName := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        Self:f_description := l_hashMap:get_1( AdvertisementAreaData_jcls():getInstance_0():f_DESCRIPTION )
        l_constraintsDomString := l_hashMap:get_1( AdvertisementAreaData_jcls():getInstance_0():f_CONSTRAINTS )
        l_document := DomDocumentHelper_jcls():create_1( l_constraintsDomString )
        Self:f_advertisementAreaConstraintsInterface := AdvertisementAreaConstraints():jinit_AdvertisementAreaConstraints_1( l_document )
        Self:f_campaign := l_hashMap:get_1( AdvertisementCampaignData_jcls():getInstance_0():f_NAME )
   RETURN Self

    
METHOD getName_0() CLASS AdvertisementArea
        RETURN Self:f_name

    
METHOD getStoreName_0() CLASS AdvertisementArea
        RETURN Self:f_storeName

    
METHOD getDescription_0() CLASS AdvertisementArea
        RETURN Self:f_description

    
METHOD getConstraints_0() CLASS AdvertisementArea
        RETURN Self:f_advertisementAreaConstraintsInterface

    
METHOD getCampaign_0() CLASS AdvertisementArea
        RETURN Self:f_campaign

    
METHOD setName_1(l_name) CLASS AdvertisementArea
        Self:f_name := l_name
    RETURN NIL

    
METHOD setStoreName_1(l_storeName) CLASS AdvertisementArea
        Self:f_storeName := l_storeName
    RETURN NIL

    
METHOD setDescription_1(l_description) CLASS AdvertisementArea
        Self:f_description := l_description
    RETURN NIL

    
METHOD setConstraints_1(l_advertisementConstraintsInterface) CLASS AdvertisementArea
        Self:f_advertisementAreaConstraintsInterface := Self:f_advertisementAreaConstraintsInterface
    RETURN NIL

    
METHOD setCampaign_1(l_campaign) CLASS AdvertisementArea
        Self:f_campaign := l_campaign
    RETURN NIL



