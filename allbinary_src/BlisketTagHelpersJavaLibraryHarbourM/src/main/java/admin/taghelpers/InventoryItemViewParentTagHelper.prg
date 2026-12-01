// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryItemViewParentTagHelper INHERIT JObject
   MESSAGE initFields_InventoryItemViewParentTagHelper METHOD jm1()
   MESSAGE jinit_InventoryItemViewParentTagHelper_0 METHOD jm2()
   METHOD getInventoryItemView_1(l_inventoryTag)
   MESSAGE getDownloadableInventoryItemView_1 METHOD jm3(l_inventoryTag)
   METHOD getRequestMapInterface_1(l_inventoryTag)
   METHOD checkForValidationViewHelper_1(l_helperObject)
ENDCLASS

CREATE CLASS InventoryItemViewParentTagHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InventoryItemViewParentTagHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryItemViewParentTagHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryItemViewParentTagHelper_jstatics
    ::f_instance := InventoryItemViewParentTagHelper():jinit_InventoryItemViewParentTagHelper_0()
   RETURN Self

METHOD jm1() CLASS InventoryItemViewParentTagHelper
   InventoryItemViewParentTagHelper_jcls()
   RETURN Self

METHOD jm2() CLASS InventoryItemViewParentTagHelper
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryItemViewParentTagHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS InventoryItemViewParentTagHelper_jstatics
        RETURN InventoryItemViewParentTagHelper_jcls():f_instance

    
METHOD getInventoryItemView_1(l_inventoryTag) CLASS InventoryItemViewParentTagHelper
   LOCAL l_validationViewHelper, l_viewObject, l_stringBuffer
        IF ( l_inventoryTag != NIL )
            ::checkForValidationViewHelper_1( l_inventoryTag:getHelper_0() )
            l_validationViewHelper := l_inventoryTag:getHelper_0()
            l_viewObject := l_validationViewHelper:getViewObject_0()
            IF ( l_viewObject:getTypeId_0() != InventoryItemView_jcls():f_TYPE_ID )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Must have " )
                l_stringBuffer:append_1( e"InventoryItemView and not: " )
                l_stringBuffer:append_1( JR_GetClass( l_inventoryTag:getHelper_0() ):getName_0() )
                Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:toString_0() ) ) )
            ENDIF
            RETURN l_viewObject
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Must have parent tag." ) ) )
        ENDIF
    RETURN NIL

    
METHOD jm3(l_inventoryTag) CLASS InventoryItemViewParentTagHelper
   LOCAL l_validationViewHelper, l_viewObject, l_stringBuffer
        IF ( l_inventoryTag != NIL )
            ::checkForValidationViewHelper_1( l_inventoryTag:getHelper_0() )
            l_validationViewHelper := l_inventoryTag:getHelper_0()
            l_viewObject := l_validationViewHelper:getViewObject_0()
            IF ( l_viewObject:getTypeId_0() != DownloadableInventoryItemView_jcls():f_TYPE_ID )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Must have " )
                l_stringBuffer:append_1( e"DownloadableInventoryItemView and not: " )
                l_stringBuffer:append_1( JR_GetClass( l_inventoryTag:getHelper_0() ):getName_0() )
                Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:toString_0() ) ) )
            ENDIF
            RETURN l_viewObject
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Must have parent tag." ) ) )
        ENDIF
    RETURN NIL

    
METHOD getRequestMapInterface_1(l_inventoryTag) CLASS InventoryItemViewParentTagHelper
   LOCAL l_validationViewHelper, l_viewObject, l_stringBuffer
        IF ( l_inventoryTag != NIL )
            ::checkForValidationViewHelper_1( l_inventoryTag:getHelper_0() )
            l_validationViewHelper := l_inventoryTag:getHelper_0()
            l_viewObject := l_validationViewHelper:getViewObject_0()
            IF ( ( l_viewObject:getTypeId_0() != InventoryItemView_jcls():f_TYPE_ID ) .AND. ( l_viewObject:getTypeId_0() != DownloadableInventoryItemView_jcls():f_TYPE_ID ) )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Must have " )
                l_stringBuffer:append_1( e"specific TYPE_ID and not: " )
                l_stringBuffer:append_1( JR_GetClass( l_inventoryTag:getHelper_0() ):getName_0() )
                Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:toString_0() ) ) )
            ENDIF
            RETURN l_viewObject
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Must have parent tag." ) ) )
        ENDIF
    RETURN NIL

    
METHOD checkForValidationViewHelper_1(l_helperObject) CLASS InventoryItemViewParentTagHelper
   LOCAL l_stringBuffer
        IF ( ! (JR_InstanceOf( l_helperObject, "ValidationViewHelper" )) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Must have " )
            l_stringBuffer:append_1( e"ValidationViewHelper" )
            l_stringBuffer:append_1( e"and not: " )
            l_stringBuffer:append_1( JR_GetClass( l_helperObject ):getName_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:toString_0() ) ) )
        ENDIF
    RETURN NIL



