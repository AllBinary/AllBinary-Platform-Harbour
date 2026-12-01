// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item.download
#include "hbclass.ch"

CREATE CLASS DownloadableItemView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_downloadableItem
   METHOD initFields_DownloadableItemView()
   METHOD jifaces()
   METHOD jinit_DownloadableItemView_1(l_downloadableItem)
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD view_0()
ENDCLASS

CREATE CLASS DownloadableItemView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadableItemView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadableItemView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadableItemView_jstatics
   RETURN Self

METHOD initFields_DownloadableItemView() CLASS DownloadableItemView
   DownloadableItemView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS DownloadableItemView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_DownloadableItemView_1(l_downloadableItem) CLASS DownloadableItemView
   ::JObject:jinit_JObject_0()
   ::initFields_DownloadableItemView()
        Self:f_downloadableItem := l_downloadableItem
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS DownloadableItemView
   LOCAL l_hashMap, l_totalTime, l_calendar, l_year, l_month, l_day, l_hour, l_minute, l_second, l_yearDelta, l_monthDelta, l_dayDelta, l_hourDelta, l_minuteDelta, l_secondDelta, l_keySet, l_node, l_stringUtil, l_nameArray, l_size, l_index, jvforN72098, l_name, l_value
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRODUCTSEARCHLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"toXmlNode" )
        ENDIF
        l_hashMap := Self:f_downloadableItem:toHashMap_0()
        l_totalTime := Self:f_downloadableItem:getValidTime_0():longValue_0()
        l_calendar := Calendar_jcls():getInstance_0()
        l_year := l_calendar:get_1( Calendar_jcls():f_YEAR )
        l_month := l_calendar:get_1( Calendar_jcls():f_MONTH )
        l_day := l_calendar:get_1( Calendar_jcls():f_DAY_OF_MONTH )
        l_hour := l_calendar:get_1( Calendar_jcls():f_HOUR )
        l_minute := l_calendar:get_1( Calendar_jcls():f_MINUTE )
        l_second := l_calendar:get_1( Calendar_jcls():f_SECOND )
        l_calendar:setTimeInMillis_1( JR_I64( l_calendar:getTimeInMillis_0() + l_totalTime ) )
        l_yearDelta := l_calendar:get_1( Calendar_jcls():f_YEAR )
        l_monthDelta := l_calendar:get_1( Calendar_jcls():f_MONTH )
        l_dayDelta := l_calendar:get_1( Calendar_jcls():f_DAY_OF_MONTH )
        l_hourDelta := l_calendar:get_1( Calendar_jcls():f_HOUR )
        l_minuteDelta := l_calendar:get_1( Calendar_jcls():f_MINUTE )
        l_secondDelta := l_calendar:get_1( Calendar_jcls():f_SECOND )
        l_hashMap:put_2( DownloadItemData_jcls():f_VALID_TIME_YEARS, Integer_jcls():valueOf_1( JR_I32( l_yearDelta - l_year ) ) )
        l_hashMap:put_2( DownloadItemData_jcls():f_VALID_TIME_MONTHS, Integer_jcls():valueOf_1( JR_I32( l_monthDelta - l_month ) ) )
        l_hashMap:put_2( DownloadItemData_jcls():f_VALID_TIME_DAYS, Integer_jcls():valueOf_1( JR_I32( l_dayDelta - l_day ) ) )
        l_hashMap:put_2( DownloadItemData_jcls():f_VALID_TIME_HOURS, Integer_jcls():valueOf_1( JR_I32( l_hourDelta - l_hour ) ) )
        l_hashMap:put_2( DownloadItemData_jcls():f_VALID_TIME_MINUTES, Integer_jcls():valueOf_1( JR_I32( l_minuteDelta - l_minute ) ) )
        l_hashMap:put_2( DownloadItemData_jcls():f_VALID_TIME_SECONDS, Integer_jcls():valueOf_1( JR_I32( l_secondDelta - l_second ) ) )
        l_keySet := l_hashMap:keySet_0()
        l_node := l_document:createElement_1( DownloadItemData_jcls():f_NAME )
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_nameArray := l_keySet:toArray_0()
        l_size := Len( l_nameArray )
        l_index := 0
        jvforN72098 := .T.
        DO WHILE IIF( jvforN72098, ( jvforN72098 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_name := l_nameArray[ l_index + 1 ]
            l_value := l_hashMap:get_1( l_name )
            l_value := l_stringUtil:getNonNull_1( l_value )
            l_node:appendChild_1( ModDomHelper_jcls():createNameValueNodes_3( l_document, l_name, l_value ) )
        ENDDO
        RETURN l_node

    
METHOD toXmlDoc_0() CLASS DownloadableItemView
        RETURN NIL

    
METHOD view_0() CLASS DownloadableItemView
        RETURN NIL



