// Generated Code Do Not Modify
// package views.admin.inventory.listings
#include "hbclass.ch"

CREATE CLASS ProductListing INHERIT JObject
   VAR f_logUtil
   VAR f_directory
   VAR f_basicItemData
   VAR f_storeFronts
   VAR f_staticPages
   VAR f_inventory_0
   VAR f_searchRequest
   VAR f_INVENTORY_9
   METHOD initFields_ProductListing()
   METHOD jifaces()
   METHOD jinit_ProductListing_1(l_searchRequest)
   METHOD getHashSet_1(l_storeFront)
   METHOD savePage_2(l_file, l_data)
   METHOD create_4(l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath)
   METHOD addStaticPageInfoToDatabase_2(l_storeFront, l_keywordFilenameHashMap)
   METHOD generateAll_0()
   METHOD generateAll_1(l_storeName)
ENDCLASS

CREATE CLASS ProductListing_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProductListing_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProductListing_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProductListing_jstatics
   RETURN Self

METHOD initFields_ProductListing() CLASS ProductListing
   ProductListing_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_directory := JDirectory_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
    ::f_INVENTORY_9 := e".InventoryView"
   RETURN Self

METHOD jifaces() CLASS ProductListing
   RETURN " ProductListingInterface " + ::JObject:jifaces()

    
METHOD jinit_ProductListing_1(l_searchRequest) CLASS ProductListing
   ::JObject:jinit_JObject_0()
   ::initFields_ProductListing()
        Self:f_searchRequest := l_searchRequest
        Self:f_storeFronts := StoreFrontsEntity():jinit_StoreFrontsEntity_0()
        Self:f_staticPages := StaticPagesEntity():jinit_StaticPagesEntity_0()
        Self:f_inventory_0 := InventoryEntity():jinit_InventoryEntity_0()
   RETURN Self

    
METHOD getHashSet_1(l_storeFront) CLASS ProductListing
   LOCAL l_inventoryColumnUtil, l_keywords, l_subStoreVector, l_size, l_index, jvforN79395, l_subStore, l_substoreKeywords, l_uniqueTokens, l_keywordHashSet
        l_inventoryColumnUtil := InventoryColumnUtil_jcls():getInstance_0()
        l_keywords := l_inventoryColumnUtil:getColumnWhereLike_3( Self:f_inventory_0, l_storeFront:getCategoryPath_0(), ::f_basicItemData:f_KEYWORDS )
        l_subStoreVector := l_storeFront:getSubStores_0()
        l_size := l_subStoreVector:size_0()
        l_index := 0
        jvforN79395 := .T.
        DO WHILE IIF( jvforN79395, ( jvforN79395 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_subStore := l_subStoreVector:get_1( l_index )
            l_substoreKeywords := l_inventoryColumnUtil:getColumnWhereLike_3( Self:f_inventory_0, ( AbPathData_jcls():getInstance_0():f_SEPARATOR + l_subStore ), ::f_basicItemData:f_CATEGORY )
            l_keywords:addAllList_1( l_substoreKeywords )
        ENDDO
        l_uniqueTokens := UniqueTokens():jinit_UniqueTokens_0()
        l_keywordHashSet := l_uniqueTokens:getWhithoutDashesAndSkipNumberOnlyTokens_1( l_keywords )
        RETURN l_keywordHashSet

    
METHOD savePage_2(l_file, l_data) CLASS ProductListing
   LOCAL l_newFile, l_idOutData
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_STATICPAGEGENERATIONLOGGING )
            Self:f_logUtil:putF_3( ( e"Creating File: " + l_file ), Self, e"generateAll()" )
        ENDIF
        l_newFile := AbFile_jcls():createAbFile_1( l_file )
        IF l_newFile:exists_0()
            l_newFile:delete_0()
        ENDIF
        l_newFile:createNewFile_0()
        IF l_newFile:exists_0()
            l_idOutData := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_newFile )
            l_idOutData:writeBytes_1( l_data )
            l_idOutData:flush_0()
            StreamUtil_jcls():getInstance_0():close_1( l_idOutData )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_STATICPAGEGENERATIONLOGGING )
                Self:f_logUtil:putF_3( ( e"Wrote Total Bytes: " + JR_Str( l_newFile:length_0() ) ), Self, e"generateAll()" )
            ENDIF
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Could Not Create: " + l_file ) ) ) )
        ENDIF
    RETURN NIL

    
METHOD create_4(l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath) CLASS ProductListing
   LOCAL l_stringBuffer, l_hashMap, l_pageName, l_searchParams, l_abeClientInformation, l_inventorySearchUtil, l_productListingPages, l_index, jvforN81125, l_indexStr, l_file
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_hashMap := SpecialCharacterUtil_jcls():getHashMap_0()
        l_hashMap:put_2( CommonSeps_jcls():getInstance_0():f_SPACE, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_pageName := Replace():jinit_Replace_1( l_hashMap ):all_1( l_keywordData )
        l_searchParams := Self:f_searchRequest:getParams_0()
        l_searchParams:add_2( ::f_basicItemData:f_KEYWORDS, l_keywordData )
        l_searchParams:setStartPage_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_searchRequest:setParams_1( l_searchParams )
        Self:f_searchRequest:setFileBaseName_1( l_pageName )
        l_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
        l_inventorySearchUtil := InventorySearchUtil_jcls():getInstance_0()
        l_productListingPages := l_inventorySearchUtil:search_3( l_abeClientInformation, ::f_searchRequest, l_vector )
        l_index := 0
        jvforN81125 := .T.
        DO WHILE IIF( jvforN81125, ( jvforN81125 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_productListingPages ) ) )
            IF ( l_productListingPages[ l_index + 1 ] == NIL )
                EXIT
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_STATICPAGEGENERATIONLOGGING )
                Self:f_logUtil:putF_3( ( e"Saving Listing: " + JR_Str( l_index ) ), Self, e"generateAll()" )
            ENDIF
            l_indexStr := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF ( l_index > 0 )
                l_indexStr := l_index:toString_0()
            ENDIF
            l_keywordFilenameHashMap:put_2( l_keywordData, ( l_pageName + l_indexStr ) )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( l_staticPath:toString_0() )
            l_stringBuffer:append_1( l_pageName )
            l_stringBuffer:append_1( l_indexStr )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
            l_stringBuffer:append_1( InputOutputTypeData_jcls():getInstance_0():f_DEFAULT )
            l_file := l_stringBuffer:toString_0()
            IF ( ! Self:f_directory:create_1( l_staticPath ) )
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Could Not Create Directory: " + JR_Str( l_staticPath ) ) ) ) )
            ENDIF
            ::savePage_2( l_file, l_productListingPages[ l_index + 1 ] )
        ENDDO
    RETURN NIL

    
METHOD addStaticPageInfoToDatabase_2(l_storeFront, l_keywordFilenameHashMap) CLASS ProductListing
   LOCAL l_keywordHashSet, l_keywordArray, l_size, l_index, jvforN82209, l_insertVector, l_keywordData, l_fileName
        l_keywordHashSet := l_keywordFilenameHashMap:keySet_0()
        l_keywordArray := l_keywordHashSet:toArray_0()
        l_size := Len( l_keywordArray )
        l_index := 0
        jvforN82209 := .T.
        DO WHILE IIF( jvforN82209, ( jvforN82209 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_insertVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_keywordData := l_keywordArray[ l_index + 1 ]
            l_fileName := l_keywordFilenameHashMap:get_1( l_keywordData )
            l_insertVector:add_1( l_storeFront:getName_0() )
            l_insertVector:add_1( l_keywordData )
            l_insertVector:add_1( l_fileName )
            Self:f_staticPages:insert_1( l_insertVector )
        ENDDO
    RETURN NIL

    
METHOD generateAll_0() CLASS ProductListing
   LOCAL l_storeFront, l_stringBuffer, l_staticPath, l_keywordHashSet, l_keywordArray, l_size, l_keywordFilenameHashMap, jvrv, jvx := "", l_inventorySearchUtil, l_vector, l_index, jvforN83635, l_keywordData, jvcN82645, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_storeFront := Self:f_searchRequest:getStoreFront_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
            l_stringBuffer:append_1( l_storeFront:getName_0() )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
            l_stringBuffer:append_1( l_storeFront:getStaticPath_0() )
            l_staticPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_STATICPAGEGENERATIONLOGGING )
                Self:f_logUtil:putF_3( ( e"Store Static Pages Path: " + JR_Str( l_staticPath ) ), Self, e"generateAll()" )
            ENDIF
            l_keywordHashSet := ::getHashSet_1( l_storeFront )
            l_keywordArray := l_keywordHashSet:toArray_0()
            l_size := Len( l_keywordArray )
            l_keywordFilenameHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            IF ( l_size == 0 )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( e"Products For " )
                l_stringBuffer:append_1( l_storeFront:getName_0() )
                l_stringBuffer:append_1( e" Store Not Found" )
                jvrv := l_stringBuffer:toString_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_inventorySearchUtil := InventorySearchUtil_jcls():getInstance_0()
            l_vector := l_inventorySearchUtil:getBasicItemIdColumn_1( Self:f_searchRequest )
            l_index := 0
            jvforN83635 := .T.
            DO WHILE IIF( jvforN83635, ( jvforN83635 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_keywordData := l_keywordArray[ l_index + 1 ]
                IF ( l_keywordData:length_0() > 1 )
                    ::create_4( l_keywordData, l_keywordFilenameHashMap, l_vector, l_staticPath )
                ENDIF
            ENDDO
            ::addStaticPageInfoToDatabase_2( l_storeFront, l_keywordFilenameHashMap )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( e"Static Files Generated Successfully For " )
            l_stringBuffer:append_1( l_storeFront:getName_0() )
            l_stringBuffer:append_1( e" it used packages " )
            l_stringBuffer:append_1( l_storeFront:getPackageLocation_0() )
            l_stringBuffer:append_1( Self:f_INVENTORY_9 )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN82645
            IF ValType( jvcN82645 ) != "C"
                jvcN82645 := JR_Caught( jvcN82645 )
                IF JR_InstanceOf( jvcN82645, "Exception" )
                l_e := jvcN82645
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN82645 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD generateAll_1(l_storeName) CLASS ProductListing
   LOCAL l_stringBuffer, l_storeFrontVector, l_size, l_index, jvforN84435, jvrv, jvx := "", jvcN84205, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( l_storeName != NIL )
                IF ( l_storeName:compareTo_1( GLOBALS2_jcls():f_GENERATEALLSTORES ) != 0 )
                    Self:f_searchRequest:setStoreFront_1( Self:f_storeFronts:getStoreFrontInterface_1( l_storeName ) )
                    l_stringBuffer:append_1( ::generateAll_0() )
                    l_stringBuffer:append_1( e"<br />" )
                ELSE
                    l_storeFrontVector := Self:f_storeFronts:getStoreFrontNames_0()
                    l_size := l_storeFrontVector:size_0()
                    l_index := 0
                    jvforN84435 := .T.
                    DO WHILE IIF( jvforN84435, ( jvforN84435 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                        l_storeName := l_storeFrontVector:get_1( l_index )
                        Self:f_searchRequest:setStoreFront_1( Self:f_storeFronts:getStoreFrontInterface_1( l_storeName ) )
                        l_stringBuffer:append_1( ::generateAll_0() )
                        l_stringBuffer:append_1( e"<br />" )
                    ENDDO
                ENDIF
            ELSE
                jvrv := e"Generation Failed No Store Specified<br/>"
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_stringBuffer:append_1( e"All Static Pages Generated<br/>" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN84205
            IF ValType( jvcN84205 ) != "C"
                jvcN84205 := JR_Caught( jvcN84205 )
                IF JR_InstanceOf( jvcN84205, "Exception" )
                l_e := jvcN84205
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN84205 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



