// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS BasicItemData INHERIT JObject
   VAR f_ITEM
   VAR f_TOTAL
   VAR f_ID
   VAR f_NUMBER
   VAR f_INBASKETS
   VAR f_WEIGHT
   VAR f_NEWORUSED
   VAR f_SUMMARY
   VAR f_DISTRIBUTOR
   VAR f_IDUSEDBYDISTRIBUTOR
   VAR f_PRODUCEDBY
   VAR f_PRODUCTIONDATE
   VAR f_STARTPRODUCTIONDATE
   VAR f_DESCRIPTION
   VAR f_KEYWORDS
   VAR f_CATEGORY
   VAR f_TYPE
   VAR f_IMAGE
   VAR f_SMALLIMAGE
   VAR f_MEDIUMIMAGE
   VAR f_LARGEIMAGE
   VAR f_PRICE
   VAR f_COMMENT
   VAR f_CUSTOMS
   VAR f_DOWNLOADS
   VAR f_GROUPS
   VAR f_OPTIONS
   VAR f_PERMISSIONS
   VAR f_SPECIALS
   METHOD initFields_BasicItemData()
   METHOD jinit_BasicItemData_0()
ENDCLASS

CREATE CLASS BasicItemData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicItemData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicItemData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicItemData_jstatics
    ::f_instance := BasicItemData():jinit_BasicItemData_0()
   RETURN Self

METHOD initFields_BasicItemData() CLASS BasicItemData
   BasicItemData_jcls()
    ::f_ITEM := e"BASICITEM"
    ::f_TOTAL := e"BASICITEM_TOTAL"
    ::f_ID := e"BASICITEM_ID"
    ::f_NUMBER := e"BASICITEM_NUMBER"
    ::f_INBASKETS := e"BASICITEM_IN_BASKETS"
    ::f_WEIGHT := e"BASICITEM_WEIGHT"
    ::f_NEWORUSED := e"BASICITEM_NEW_OR_USED"
    ::f_SUMMARY := e"BASICITEM_SUMMARY"
    ::f_DISTRIBUTOR := e"BASICITEM_DISTRIBUTOR"
    ::f_IDUSEDBYDISTRIBUTOR := e"BASICITEM_IDUSEDBYDISTRIBUTOR"
    ::f_PRODUCEDBY := e"BASICITEM_PRODUCEDBY"
    ::f_PRODUCTIONDATE := e"BASICITEM_PRODUCTIONDATE"
    ::f_STARTPRODUCTIONDATE := e"BASICITEM_STARTPRODUCTIONDATE"
    ::f_DESCRIPTION := e"BASICITEM_DESCRIPTION"
    ::f_KEYWORDS := e"BASICITEM_KEYWORDS"
    ::f_CATEGORY := e"BASICITEM_CATEGORY"
    ::f_TYPE := e"BASICITEM_TYPE"
    ::f_IMAGE := e"BASICITEM_IMG"
    ::f_SMALLIMAGE := e"BASICITEM_SMALL_IMG"
    ::f_MEDIUMIMAGE := e"BASICITEM_MEDIUM_IMG"
    ::f_LARGEIMAGE := e"BASICITEM_LARGE_IMG"
    ::f_PRICE := e"BASICITEM_PRICE"
    ::f_COMMENT := e"BASICITEM_COMMENT"
    ::f_CUSTOMS := e"BASICITEM_CUSTOMS"
    ::f_DOWNLOADS := e"BASICITEM_DOWNLOADS"
    ::f_GROUPS := e"BASICITEM_GROUPS"
    ::f_OPTIONS := e"BASICITEM_OPTIONS"
    ::f_PERMISSIONS := e"BASICITEM_PERMISSIONS"
    ::f_SPECIALS := e"BASICITEM_SPECIALS"
   RETURN Self

METHOD jinit_BasicItemData_0() CLASS BasicItemData
   ::JObject:jinit_JObject_0()
   ::initFields_BasicItemData()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicItemData_jstatics
        RETURN BasicItemData_jcls():f_instance



