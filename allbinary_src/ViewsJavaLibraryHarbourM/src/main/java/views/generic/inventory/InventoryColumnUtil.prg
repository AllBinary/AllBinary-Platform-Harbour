// Generated Code Do Not Modify
// package views.generic.inventory
#include "hbclass.ch"

CREATE CLASS InventoryColumnUtil INHERIT JObject
   VAR f_logUtil
   VAR f_basicItemData
   METHOD initFields_InventoryColumnUtil()
   METHOD jinit_InventoryColumnUtil_0()
   METHOD getColumnWhereLike_3(l_inventoryEntity, l_category, l_column)
ENDCLASS

CREATE CLASS InventoryColumnUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InventoryColumnUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryColumnUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryColumnUtil_jstatics
    ::f_instance := InventoryColumnUtil():jinit_InventoryColumnUtil_0()
   RETURN Self

METHOD initFields_InventoryColumnUtil() CLASS InventoryColumnUtil
   InventoryColumnUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicItemData := BasicItemData_jcls():getInstance_0()
   RETURN Self

METHOD jinit_InventoryColumnUtil_0() CLASS InventoryColumnUtil
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryColumnUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS InventoryColumnUtil_jstatics
        RETURN InventoryColumnUtil_jcls():f_instance

    
METHOD getColumnWhereLike_3(l_inventoryEntity, l_category, l_column) CLASS InventoryColumnUtil
   LOCAL l_keywords, l_vectorOfHashMaps, l_size, l_index, jvforN71721, l_hashMap, l_categoryName
        Self:f_logUtil:putF_3( ( e"Start Category: " + l_category ), Self, e"getKeywords" )
        l_keywords := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vectorOfHashMaps := l_inventoryEntity:getAllRows_0()
        l_size := l_vectorOfHashMaps:size_0()
        l_index := 0
        jvforN71721 := .T.
        DO WHILE IIF( jvforN71721, ( jvforN71721 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_hashMap := l_vectorOfHashMaps:get_1( l_index )
            l_categoryName := l_hashMap:get_1( ::f_basicItemData:f_CATEGORY )
            IF ( ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_categoryName ) ) .AND. l_categoryName:startsWith_1( l_category ) )
                l_keywords:add_1( l_hashMap:get_1( l_column ) )
            ENDIF
        ENDDO
        RETURN l_keywords



