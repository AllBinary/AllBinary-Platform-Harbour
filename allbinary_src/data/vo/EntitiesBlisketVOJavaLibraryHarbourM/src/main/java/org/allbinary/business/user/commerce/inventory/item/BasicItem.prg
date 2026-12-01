// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS BasicItem INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_basicItemData
   VAR f_itemId
   VAR f_number
   VAR f_inBaskets
   VAR f_weight
   VAR f_enabled
   VAR f_newOrUsed
   VAR f_summary
   VAR f_distributor
   VAR f_idUsedByDistributor
   VAR f_producedBy
   VAR f_productionDate
   VAR f_startProductionDate
   VAR f_description
   VAR f_keywords
   VAR f_category
   VAR f_type
   VAR f_smallImage
   VAR f_mediumImage
   VAR f_largeImage
   VAR f_price
   VAR f_comment
   VAR f_customs
   VAR f_downloads
   VAR f_groups
   VAR f_options
   VAR f_permissions
   VAR f_specials
   VAR f_downloadable INIT .F.
   VAR f_timeEntered
   VAR f_lastModified
   METHOD initFields_BasicItem()
   METHOD jifaces()
   METHOD jinit_BasicItem_1(l_itemHashMap)
   METHOD jinit_BasicItem_0()
   METHOD setId_1(l_itemId)
   METHOD setNumber_1(l_number)
   METHOD setInBaskets_1(l_value)
   METHOD setWeight_1(l_value)
   METHOD setNewOrUsed_1(l_value)
   METHOD setSummary_1(l_value)
   METHOD setDistributor_1(l_value)
   METHOD setIdUsedByDistributor_1(l_value)
   METHOD setProducedBy_1(l_value)
   METHOD setProductionDate_1(l_value)
   METHOD setStartProductionDate_1(l_value)
   METHOD setDescription_1(l_value)
   METHOD setKeywords_1(l_value)
   METHOD setCategory_1(l_value)
   METHOD setType_1(l_value)
   METHOD setSmallImage_1(l_value)
   METHOD setMediumImage_1(l_value)
   METHOD setLargeImage_1(l_value)
   METHOD setTimeEntered_1(l_value)
   METHOD setLastModified_1(l_value)
   METHOD setPrice_1(l_value)
   METHOD setComment_1(l_value)
   METHOD setCustoms_1(l_value)
   METHOD setDownloads_1(l_value)
   METHOD setGroups_1(l_value)
   METHOD setOptions_1(l_value)
   METHOD setPermissions_1(l_value)
   METHOD setSpecials_1(l_value)
   METHOD setEnabled_1(l_value)
   METHOD getId_0()
   METHOD getNumber_0()
   METHOD getInBaskets_0()
   METHOD getWeight_0()
   METHOD getNewOrUsed_0()
   METHOD getSummary_0()
   METHOD getDistributor_0()
   METHOD getIdUsedByDistributor_0()
   METHOD getProducedBy_0()
   METHOD getProductionDate_0()
   METHOD getStartProductionDate_0()
   METHOD getDescription_0()
   METHOD getKeywords_0()
   METHOD getCategory_0()
   METHOD getType_0()
   METHOD getSmallImage_0()
   METHOD getMediumImage_0()
   METHOD getLargeImage_0()
   METHOD getTimeEntered_0()
   METHOD getLastModified_0()
   METHOD getPrice_0()
   METHOD getComment_0()
   METHOD getCustoms_0()
   METHOD getDownloads_0()
   METHOD getGroups_0()
   METHOD getOptions_0()
   METHOD getPermissions_0()
   METHOD getSpecials_0()
   METHOD setDownloadable_1(l_downloadable)
   METHOD isDownloadable_0()
   METHOD getEnabled_0()
   METHOD getTotal_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD getKey_0()
ENDCLASS

CREATE CLASS BasicItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicItem_jstatics
   RETURN Self

METHOD initFields_BasicItem() CLASS BasicItem
   BasicItem_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicItem
   RETURN " ItemInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicItem_1(l_itemHashMap) CLASS BasicItem
   ::JObject:jinit_JObject_0()
   ::initFields_BasicItem()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"Constructor(HashMap)" )
        ENDIF
        Self:f_itemId := l_itemHashMap:get_1( ::f_basicItemData:f_ID )
        Self:f_number := l_itemHashMap:get_1( ::f_basicItemData:f_NUMBER )
        Self:f_inBaskets := l_itemHashMap:get_1( ::f_basicItemData:f_INBASKETS )
        Self:f_weight := l_itemHashMap:get_1( ::f_basicItemData:f_WEIGHT )
        Self:f_enabled := l_itemHashMap:get_1( EntryData_jcls():getInstance_0():f_ENABLE )
        Self:f_newOrUsed := l_itemHashMap:get_1( ::f_basicItemData:f_NEWORUSED )
        Self:f_summary := l_itemHashMap:get_1( ::f_basicItemData:f_SUMMARY )
        Self:f_distributor := l_itemHashMap:get_1( ::f_basicItemData:f_DISTRIBUTOR )
        Self:f_idUsedByDistributor := l_itemHashMap:get_1( ::f_basicItemData:f_IDUSEDBYDISTRIBUTOR )
        Self:f_producedBy := l_itemHashMap:get_1( ::f_basicItemData:f_PRODUCEDBY )
        Self:f_productionDate := l_itemHashMap:get_1( ::f_basicItemData:f_PRODUCTIONDATE )
        Self:f_startProductionDate := l_itemHashMap:get_1( ::f_basicItemData:f_STARTPRODUCTIONDATE )
        Self:f_description := l_itemHashMap:get_1( ::f_basicItemData:f_DESCRIPTION )
        Self:f_keywords := l_itemHashMap:get_1( ::f_basicItemData:f_KEYWORDS )
        Self:f_category := l_itemHashMap:get_1( ::f_basicItemData:f_CATEGORY )
        Self:f_type := l_itemHashMap:get_1( ::f_basicItemData:f_TYPE )
        Self:f_smallImage := l_itemHashMap:get_1( ::f_basicItemData:f_SMALLIMAGE )
        Self:f_mediumImage := l_itemHashMap:get_1( ::f_basicItemData:f_MEDIUMIMAGE )
        Self:f_largeImage := l_itemHashMap:get_1( ::f_basicItemData:f_LARGEIMAGE )
        Self:f_timeEntered := l_itemHashMap:get_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        Self:f_lastModified := l_itemHashMap:get_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
        Self:f_price := Money():jinit_Money_1( l_itemHashMap:get_1( ::f_basicItemData:f_PRICE ) )
        Self:f_comment := l_itemHashMap:get_1( ::f_basicItemData:f_COMMENT )
        Self:f_customs := l_itemHashMap:get_1( ::f_basicItemData:f_CUSTOMS )
        ::setDownloads_1( l_itemHashMap:get_1( ::f_basicItemData:f_DOWNLOADS ) )
        Self:f_groups := l_itemHashMap:get_1( ::f_basicItemData:f_GROUPS )
        Self:f_options := l_itemHashMap:get_1( ::f_basicItemData:f_OPTIONS )
        Self:f_permissions := l_itemHashMap:get_1( ::f_basicItemData:f_PERMISSIONS )
        Self:f_specials := l_itemHashMap:get_1( ::f_basicItemData:f_SPECIALS )
   RETURN Self

    
METHOD jinit_BasicItem_0() CLASS BasicItem
   LOCAL l_EMPTY
   ::JObject:jinit_JObject_0()
   ::initFields_BasicItem()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        l_EMPTY := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        Self:f_itemId := ProductIdGenerator():jinit_ProductIdGenerator_0():getNext_0()
        Self:f_number := CommonPhoneStrings_jcls():getInstance_0():f_ZERO
        Self:f_inBaskets := l_EMPTY
        Self:f_weight := l_EMPTY
        Self:f_enabled := l_EMPTY
        Self:f_newOrUsed := l_EMPTY
        Self:f_summary := l_EMPTY
        Self:f_distributor := l_EMPTY
        Self:f_idUsedByDistributor := l_EMPTY
        Self:f_producedBy := l_EMPTY
        Self:f_productionDate := l_EMPTY
        Self:f_startProductionDate := l_EMPTY
        Self:f_description := l_EMPTY
        Self:f_keywords := l_EMPTY
        Self:f_category := l_EMPTY
        Self:f_type := l_EMPTY
        Self:f_smallImage := l_EMPTY
        Self:f_mediumImage := l_EMPTY
        Self:f_largeImage := l_EMPTY
        Self:f_timeEntered := l_EMPTY
        Self:f_lastModified := l_EMPTY
        Self:f_price := Money():jinit_Money_0()
        Self:f_comment := l_EMPTY
        Self:f_customs := l_EMPTY
        ::setDownloads_1( l_EMPTY )
        Self:f_groups := l_EMPTY
        Self:f_options := l_EMPTY
        Self:f_permissions := l_EMPTY
        Self:f_specials := l_EMPTY
   RETURN Self

    
METHOD setId_1(l_itemId) CLASS BasicItem
        Self:f_itemId := l_itemId
    RETURN NIL

    
METHOD setNumber_1(l_number) CLASS BasicItem
        Self:f_number := l_number
    RETURN NIL

    
METHOD setInBaskets_1(l_value) CLASS BasicItem
        Self:f_inBaskets := l_value
    RETURN NIL

    
METHOD setWeight_1(l_value) CLASS BasicItem
        Self:f_weight := l_value
    RETURN NIL

    
METHOD setNewOrUsed_1(l_value) CLASS BasicItem
        Self:f_newOrUsed := l_value
    RETURN NIL

    
METHOD setSummary_1(l_value) CLASS BasicItem
        Self:f_summary := l_value
    RETURN NIL

    
METHOD setDistributor_1(l_value) CLASS BasicItem
        Self:f_distributor := l_value
    RETURN NIL

    
METHOD setIdUsedByDistributor_1(l_value) CLASS BasicItem
        Self:f_idUsedByDistributor := l_value
    RETURN NIL

    
METHOD setProducedBy_1(l_value) CLASS BasicItem
        Self:f_producedBy := l_value
    RETURN NIL

    
METHOD setProductionDate_1(l_value) CLASS BasicItem
        Self:f_productionDate := l_value
    RETURN NIL

    
METHOD setStartProductionDate_1(l_value) CLASS BasicItem
        Self:f_startProductionDate := l_value
    RETURN NIL

    
METHOD setDescription_1(l_value) CLASS BasicItem
        Self:f_description := l_value
    RETURN NIL

    
METHOD setKeywords_1(l_value) CLASS BasicItem
        Self:f_keywords := l_value
    RETURN NIL

    
METHOD setCategory_1(l_value) CLASS BasicItem
        Self:f_category := l_value
    RETURN NIL

    
METHOD setType_1(l_value) CLASS BasicItem
        Self:f_type := l_value
    RETURN NIL

    
METHOD setSmallImage_1(l_value) CLASS BasicItem
        Self:f_smallImage := l_value
    RETURN NIL

    
METHOD setMediumImage_1(l_value) CLASS BasicItem
        Self:f_mediumImage := l_value
    RETURN NIL

    
METHOD setLargeImage_1(l_value) CLASS BasicItem
        Self:f_largeImage := l_value
    RETURN NIL

    
METHOD setTimeEntered_1(l_value) CLASS BasicItem
        Self:f_timeEntered := l_value
    RETURN NIL

    
METHOD setLastModified_1(l_value) CLASS BasicItem
        Self:f_lastModified := l_value
    RETURN NIL

    
METHOD setPrice_1(l_value) CLASS BasicItem
        Self:f_price := l_value
    RETURN NIL

    
METHOD setComment_1(l_value) CLASS BasicItem
        Self:f_comment := l_value
    RETURN NIL

    
METHOD setCustoms_1(l_value) CLASS BasicItem
        Self:f_customs := l_value
    RETURN NIL

    
METHOD setDownloads_1(l_value) CLASS BasicItem
   LOCAL l_downloadInteger
        Self:f_downloads := l_value
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_downloads ) )
            l_downloadInteger := Integer_jcls():valueOf_1( Self:f_downloads )
            IF ( l_downloadInteger:intValue_0() != 0 )
                ::setDownloadable_1( .T. )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD setGroups_1(l_value) CLASS BasicItem
        Self:f_groups := l_value
    RETURN NIL

    
METHOD setOptions_1(l_value) CLASS BasicItem
        Self:f_options := l_value
    RETURN NIL

    
METHOD setPermissions_1(l_value) CLASS BasicItem
        Self:f_permissions := l_value
    RETURN NIL

    
METHOD setSpecials_1(l_value) CLASS BasicItem
        Self:f_specials := l_value
    RETURN NIL

    
METHOD setEnabled_1(l_value) CLASS BasicItem
        Self:f_enabled := l_value
    RETURN NIL

    
METHOD getId_0() CLASS BasicItem
        RETURN Self:f_itemId

    
METHOD getNumber_0() CLASS BasicItem
        RETURN Self:f_number

    
METHOD getInBaskets_0() CLASS BasicItem
        RETURN Self:f_inBaskets

    
METHOD getWeight_0() CLASS BasicItem
        RETURN Self:f_weight

    
METHOD getNewOrUsed_0() CLASS BasicItem
        RETURN Self:f_newOrUsed

    
METHOD getSummary_0() CLASS BasicItem
        RETURN Self:f_summary

    
METHOD getDistributor_0() CLASS BasicItem
        RETURN Self:f_distributor

    
METHOD getIdUsedByDistributor_0() CLASS BasicItem
        RETURN Self:f_idUsedByDistributor

    
METHOD getProducedBy_0() CLASS BasicItem
        RETURN Self:f_producedBy

    
METHOD getProductionDate_0() CLASS BasicItem
        RETURN Self:f_productionDate

    
METHOD getStartProductionDate_0() CLASS BasicItem
        RETURN Self:f_startProductionDate

    
METHOD getDescription_0() CLASS BasicItem
        RETURN Self:f_description

    
METHOD getKeywords_0() CLASS BasicItem
        RETURN Self:f_keywords

    
METHOD getCategory_0() CLASS BasicItem
        RETURN Self:f_category

    
METHOD getType_0() CLASS BasicItem
        RETURN Self:f_type

    
METHOD getSmallImage_0() CLASS BasicItem
        RETURN Self:f_smallImage

    
METHOD getMediumImage_0() CLASS BasicItem
        RETURN Self:f_mediumImage

    
METHOD getLargeImage_0() CLASS BasicItem
        RETURN Self:f_largeImage

    
METHOD getTimeEntered_0() CLASS BasicItem
        RETURN Self:f_timeEntered

    
METHOD getLastModified_0() CLASS BasicItem
        RETURN Self:f_lastModified

    
METHOD getPrice_0() CLASS BasicItem
        RETURN Self:f_price

    
METHOD getComment_0() CLASS BasicItem
        RETURN Self:f_comment

    
METHOD getCustoms_0() CLASS BasicItem
        RETURN Self:f_customs

    
METHOD getDownloads_0() CLASS BasicItem
        RETURN Self:f_downloads

    
METHOD getGroups_0() CLASS BasicItem
        RETURN Self:f_groups

    
METHOD getOptions_0() CLASS BasicItem
        RETURN Self:f_options

    
METHOD getPermissions_0() CLASS BasicItem
        RETURN Self:f_permissions

    
METHOD getSpecials_0() CLASS BasicItem
        RETURN Self:f_specials

    
METHOD setDownloadable_1(l_downloadable) CLASS BasicItem
        Self:f_downloadable := l_downloadable
    RETURN NIL

    
METHOD isDownloadable_0() CLASS BasicItem
        RETURN Self:f_downloadable

    
METHOD getEnabled_0() CLASS BasicItem
        RETURN Self:f_enabled

    
METHOD getTotal_0() CLASS BasicItem
   LOCAL l_itemTotal
        l_itemTotal := Money():jinit_Money_1( Self:f_price )
        l_itemTotal:multiply_1( Self:f_number:intValue_0() )
        RETURN l_itemTotal

    
METHOD toHashMap_0() CLASS BasicItem
   LOCAL l_hashMap, l_calendar, l_time
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"toHashMap" )
        ENDIF
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( ::f_basicItemData:f_ID, Self:f_itemId )
        l_hashMap:put_2( ::f_basicItemData:f_NUMBER, Self:f_number )
        l_hashMap:put_2( ::f_basicItemData:f_INBASKETS, Self:f_inBaskets )
        l_hashMap:put_2( ::f_basicItemData:f_WEIGHT, Self:f_weight )
        l_hashMap:put_2( EntryData_jcls():getInstance_0():f_ENABLE, Self:f_enabled )
        l_hashMap:put_2( ::f_basicItemData:f_NEWORUSED, Self:f_newOrUsed )
        l_hashMap:put_2( ::f_basicItemData:f_SUMMARY, Self:f_summary )
        l_hashMap:put_2( ::f_basicItemData:f_DISTRIBUTOR, Self:f_distributor )
        l_hashMap:put_2( ::f_basicItemData:f_IDUSEDBYDISTRIBUTOR, Self:f_idUsedByDistributor )
        l_hashMap:put_2( ::f_basicItemData:f_PRODUCEDBY, Self:f_producedBy )
        l_hashMap:put_2( ::f_basicItemData:f_PRODUCTIONDATE, Self:f_productionDate )
        l_hashMap:put_2( ::f_basicItemData:f_STARTPRODUCTIONDATE, Self:f_startProductionDate )
        l_hashMap:put_2( ::f_basicItemData:f_DESCRIPTION, Self:f_description )
        l_hashMap:put_2( ::f_basicItemData:f_KEYWORDS, Self:f_keywords )
        l_hashMap:put_2( ::f_basicItemData:f_CATEGORY, Self:f_category )
        l_hashMap:put_2( ::f_basicItemData:f_TYPE, Self:f_type )
        l_hashMap:put_2( ::f_basicItemData:f_SMALLIMAGE, Self:f_smallImage )
        l_hashMap:put_2( ::f_basicItemData:f_MEDIUMIMAGE, Self:f_mediumImage )
        l_hashMap:put_2( ::f_basicItemData:f_LARGEIMAGE, Self:f_largeImage )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := l_calendar:getTimeInMillis_0():toString_0()
        l_hashMap:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        l_hashMap:put_2( ::f_basicItemData:f_PRICE, Self:f_price:toString_0() )
        l_hashMap:put_2( ::f_basicItemData:f_COMMENT, Self:f_comment )
        l_hashMap:put_2( ::f_basicItemData:f_CUSTOMS, Self:f_customs )
        l_hashMap:put_2( ::f_basicItemData:f_DOWNLOADS, ::getDownloads_0() )
        l_hashMap:put_2( ::f_basicItemData:f_GROUPS, Self:f_groups )
        l_hashMap:put_2( ::f_basicItemData:f_OPTIONS, Self:f_options )
        l_hashMap:put_2( ::f_basicItemData:f_PERMISSIONS, Self:f_permissions )
        l_hashMap:put_2( ::f_basicItemData:f_SPECIALS, Self:f_specials )
        RETURN l_hashMap

    
METHOD toVector_0() CLASS BasicItem
   LOCAL l_values, l_calendar, l_time
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"toVector" )
        ENDIF
        l_values := BasicArrayListD():jinit_BasicArrayListD_0()
        l_values:add_1( Self:f_itemId )
        l_values:add_1( Self:f_number )
        l_values:add_1( Self:f_inBaskets )
        l_values:add_1( Self:f_weight )
        l_values:add_1( Self:f_enabled )
        l_values:add_1( Self:f_newOrUsed )
        l_values:add_1( Self:f_summary )
        l_values:add_1( Self:f_distributor )
        l_values:add_1( Self:f_idUsedByDistributor )
        l_values:add_1( Self:f_producedBy )
        l_values:add_1( Self:f_productionDate )
        l_values:add_1( Self:f_startProductionDate )
        l_values:add_1( Self:f_description )
        l_values:add_1( Self:f_keywords )
        l_values:add_1( Self:f_category )
        l_values:add_1( Self:f_type )
        l_values:add_1( ::getSmallImage_0() )
        l_values:add_1( ::getMediumImage_0() )
        l_values:add_1( ::getLargeImage_0() )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := l_calendar:getTimeInMillis_0():toString_0()
        l_values:add_1( l_time )
        l_values:add_1( l_time )
        l_values:add_1( Self:f_price:toString_0() )
        l_values:add_1( Self:f_comment )
        l_values:add_1( Self:f_customs )
        l_values:add_1( ::getDownloads_0() )
        l_values:add_1( Self:f_groups )
        l_values:add_1( Self:f_options )
        l_values:add_1( Self:f_permissions )
        l_values:add_1( Self:f_specials )
        RETURN l_values

    
METHOD getKey_0() CLASS BasicItem
        RETURN ::getId_0()



