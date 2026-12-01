// Generated Code Do Not Modify
// package views.generic.inventory
#include "hbclass.ch"

CREATE CLASS InventorySearchLoopInfo INHERIT JObject
   VAR f_lastPage INIT 0
   VAR f_currentPage INIT 0
   VAR f_numberOfResultsOnCurrentPage INIT 0
   VAR f_numberOfResults INIT 0
   VAR f_CURRENT
   VAR f_NUM
   VAR f_LAST
   METHOD initFields_InventorySearchLoopInfo()
   METHOD jinit_InventorySearchLoopInfo_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS InventorySearchLoopInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventorySearchLoopInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventorySearchLoopInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventorySearchLoopInfo_jstatics
   RETURN Self

METHOD initFields_InventorySearchLoopInfo() CLASS InventorySearchLoopInfo
   InventorySearchLoopInfo_jcls()
    ::f_lastPage := JR_I32( - ( 1 ) )
    ::f_currentPage := JR_I32( - ( 1 ) )
    ::f_numberOfResultsOnCurrentPage := 0
    ::f_numberOfResults := 0
    ::f_CURRENT := e"current: "
    ::f_NUM := e" num: "
    ::f_LAST := e" last: "
   RETURN Self

METHOD jinit_InventorySearchLoopInfo_0() CLASS InventorySearchLoopInfo
   ::JObject:jinit_JObject_0()
   ::initFields_InventorySearchLoopInfo()
   RETURN Self

    
METHOD toString_0() CLASS InventorySearchLoopInfo
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_CURRENT )
        l_stringBuffer:appendint_1( Self:f_currentPage )
        l_stringBuffer:append_1( Self:f_NUM )
        l_stringBuffer:appendint_1( Self:f_numberOfResults )
        l_stringBuffer:append_1( Self:f_LAST )
        l_stringBuffer:appendint_1( Self:f_lastPage )
        RETURN l_stringBuffer:toString_0()



