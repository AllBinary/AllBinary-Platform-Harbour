// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item.download
#include "hbclass.ch"

CREATE CLASS DownloadableItem INHERIT JObject
   VAR f_id
   VAR f_basicItemId
   VAR f_enabled
   VAR f_system
   VAR f_platform
   VAR f_specialName
   VAR f_version
   VAR f_changes
   VAR f_licenseFile
   VAR f_file
   VAR f_size
   VAR f_validTime
   VAR f_retries
   METHOD initFields_DownloadableItem()
   METHOD jinit_DownloadableItem_1_String(l_id)
   METHOD jinit_DownloadableItem_1_HashMap(l_hashMap)
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD getId_0()
   METHOD getSystem_0()
   METHOD getPlatform_0()
   METHOD getSpecialName_0()
   METHOD getVersion_0()
   METHOD getChanges_0()
   METHOD getLicenseFile_0()
   METHOD getFile_0()
   METHOD getSize_0()
   METHOD getValidTime_0()
   METHOD getRetries_0()
   METHOD jinit_DownloadableItem_1(a1)
ENDCLASS

CREATE CLASS DownloadableItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadableItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadableItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadableItem_jstatics
   RETURN Self

METHOD initFields_DownloadableItem() CLASS DownloadableItem
   DownloadableItem_jcls()
   RETURN Self

    
METHOD jinit_DownloadableItem_1_String(l_id) CLASS DownloadableItem
   LOCAL l_EMPTY_STRING
   ::JObject:jinit_JObject_0()
   ::initFields_DownloadableItem()
        l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        Self:f_id := ProductIdGenerator():jinit_ProductIdGenerator_0():getNext_0()
        Self:f_basicItemId := l_id
        Self:f_enabled := EntryData_jcls():getInstance_0():f_YES
        Self:f_system := e"Java"
        Self:f_platform := e"Android"
        Self:f_specialName := l_EMPTY_STRING
        Self:f_version := l_EMPTY_STRING
        Self:f_changes := l_EMPTY_STRING
        Self:f_licenseFile := l_EMPTY_STRING
        Self:f_file := l_EMPTY_STRING
        Self:f_size := Long_jcls():valueOf_1( 0 )
        Self:f_validTime := Long_jcls():valueOf_1( 0 )
        Self:f_retries := l_EMPTY_STRING
   RETURN Self

    
METHOD jinit_DownloadableItem_1_HashMap(l_hashMap) CLASS DownloadableItem
   LOCAL l_value, l_validTime, l_totalYears, l_totalMonths, l_totalDays, l_totalHours, l_totalMinutes, l_totalSeconds, l_totalTime
   ::JObject:jinit_JObject_0()
   ::initFields_DownloadableItem()
        Self:f_id := l_hashMap:get_1( DownloadItemData_jcls():f_ID )
        Self:f_basicItemId := l_hashMap:get_1( BasicItemData_jcls():getInstance_0():f_ID )
        Self:f_enabled := l_hashMap:get_1( EntryData_jcls():getInstance_0():f_ENABLE )
        Self:f_system := l_hashMap:get_1( DownloadItemData_jcls():f_SYSTEM )
        Self:f_platform := l_hashMap:get_1( DownloadItemData_jcls():f_PLATFORM )
        Self:f_specialName := l_hashMap:get_1( DownloadItemData_jcls():f_SPECIAL_NAME )
        Self:f_version := l_hashMap:get_1( DownloadItemData_jcls():f_VERSION )
        Self:f_changes := l_hashMap:get_1( DownloadItemData_jcls():f_CHANGES )
        Self:f_licenseFile := l_hashMap:get_1( DownloadItemData_jcls():f_LICENSE_FILE )
        Self:f_file := l_hashMap:get_1( DownloadItemData_jcls():f_FILE )
        l_value := l_hashMap:get_1( DownloadItemData_jcls():f_SIZE )
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_value ) )
            Self:f_size := Long_jcls():valueOf_1( l_value )
        ELSE
            Self:f_size := 0
        ENDIF
        l_validTime := l_hashMap:get_1( DownloadItemData_jcls():f_VALID_TIME )
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_validTime ) )
            Self:f_validTime := Long_jcls():valueOf_1( l_validTime )
        ELSE
            l_totalYears := l_hashMap:get_1( DownloadItemData_jcls():f_VALID_TIME_YEARS )
            l_totalMonths := l_hashMap:get_1( DownloadItemData_jcls():f_VALID_TIME_MONTHS )
            l_totalDays := l_hashMap:get_1( DownloadItemData_jcls():f_VALID_TIME_DAYS )
            l_totalHours := l_hashMap:get_1( DownloadItemData_jcls():f_VALID_TIME_HOURS )
            l_totalMinutes := l_hashMap:get_1( DownloadItemData_jcls():f_VALID_TIME_MINUTES )
            l_totalSeconds := l_hashMap:get_1( DownloadItemData_jcls():f_VALID_TIME_SECONDS )
            l_totalTime := TimeUtil_jcls():getInstance_0():getTotalTime_6( l_totalYears, l_totalMonths, l_totalDays, l_totalHours, l_totalMinutes, l_totalSeconds )
            Self:f_validTime := l_totalTime
        ENDIF
        Self:f_retries := l_hashMap:get_1( DownloadItemData_jcls():f_RETRIES )
   RETURN Self

    
METHOD toVector_0() CLASS DownloadableItem
   LOCAL l_calendar, l_time, l_values
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := l_calendar:getTimeInMillis_0():toString_0()
        l_values := BasicArrayListD():jinit_BasicArrayListD_0()
        l_values:add_1( ::getId_0() )
        l_values:add_1( Self:f_basicItemId )
        l_values:add_1( Self:f_enabled )
        l_values:add_1( ::getSpecialName_0() )
        l_values:add_1( ::getVersion_0() )
        l_values:add_1( ::getChanges_0() )
        l_values:add_1( ::getSystem_0() )
        l_values:add_1( ::getPlatform_0() )
        l_values:add_1( ::getLicenseFile_0() )
        l_values:add_1( ::getFile_0() )
        l_values:add_1( ::getSize_0():toString_0() )
        l_values:add_1( ::getValidTime_0():toString_0() )
        l_values:add_1( ::getRetries_0() )
        l_values:add_1( l_time )
        l_values:add_1( l_time )
        RETURN l_values

    
METHOD toHashMap_0() CLASS DownloadableItem
   LOCAL l_values, l_calendar, l_time
        l_values := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_values:put_2( DownloadItemData_jcls():f_ID, ::getId_0() )
        l_values:put_2( BasicItemData_jcls():getInstance_0():f_ID, Self:f_basicItemId )
        l_values:put_2( EntryData_jcls():getInstance_0():f_ENABLE, Self:f_enabled )
        l_values:put_2( DownloadItemData_jcls():f_SYSTEM, ::getSystem_0() )
        l_values:put_2( DownloadItemData_jcls():f_PLATFORM, ::getPlatform_0() )
        l_values:put_2( DownloadItemData_jcls():f_SPECIAL_NAME, ::getSpecialName_0() )
        l_values:put_2( DownloadItemData_jcls():f_VERSION, ::getVersion_0() )
        l_values:put_2( DownloadItemData_jcls():f_CHANGES, ::getChanges_0() )
        l_values:put_2( DownloadItemData_jcls():f_LICENSE_FILE, ::getLicenseFile_0() )
        l_values:put_2( DownloadItemData_jcls():f_FILE, ::getFile_0() )
        l_values:put_2( DownloadItemData_jcls():f_SIZE, ::getSize_0():toString_0() )
        l_values:put_2( DownloadItemData_jcls():f_VALID_TIME, ::getValidTime_0():toString_0() )
        l_values:put_2( DownloadItemData_jcls():f_RETRIES, ::getRetries_0() )
        l_calendar := Calendar_jcls():getInstance_0()
        l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
        l_values:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED, l_time )
        RETURN l_values

    
METHOD getId_0() CLASS DownloadableItem
        RETURN Self:f_id

    
METHOD getSystem_0() CLASS DownloadableItem
        RETURN Self:f_system

    
METHOD getPlatform_0() CLASS DownloadableItem
        RETURN Self:f_platform

    
METHOD getSpecialName_0() CLASS DownloadableItem
        RETURN Self:f_specialName

    
METHOD getVersion_0() CLASS DownloadableItem
        RETURN Self:f_version

    
METHOD getChanges_0() CLASS DownloadableItem
        RETURN Self:f_changes

    
METHOD getLicenseFile_0() CLASS DownloadableItem
        RETURN Self:f_licenseFile

    
METHOD getFile_0() CLASS DownloadableItem
        RETURN Self:f_file

    
METHOD getSize_0() CLASS DownloadableItem
        RETURN Self:f_size

    
METHOD getValidTime_0() CLASS DownloadableItem
        RETURN Self:f_validTime

    
METHOD getRetries_0() CLASS DownloadableItem
        RETURN Self:f_retries


METHOD jinit_DownloadableItem_1(a1) CLASS DownloadableItem
    IF JR_IsStr(a1)
        RETURN ::jinit_DownloadableItem_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_DownloadableItem_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_DownloadableItem_1_String(a1)


