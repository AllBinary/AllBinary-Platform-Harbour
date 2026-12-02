// Generated Code Do Not Modify
// package org.allbinary.util
#include "hbclass.ch"

CREATE CLASS ABVector INHERIT Vector
   METHOD initFields_ABVector()
   METHOD jinit_ABVector_0()
   METHOD ensureCapacity_1(l_minCapacity)
   METHOD capacity_0()
   METHOD size_0()
   METHOD isEmpty_0()
   METHOD contains_1(l_obj)
   METHOD indexOf_1(l_obj)
   METHOD lastIndexOf_1(l_obj)
   METHOD elementAt_1(l_index)
   METHOD firstElement_0()
   METHOD lastElement_0()
   METHOD setElementAt_2_E_int(l_obj, l_index)
   METHOD removeElementAt_1(l_index)
   METHOD addElement_1_E(l_obj)
   METHOD insertElementAt_2_E_int(l_obj, l_index)
   METHOD removeElement_1(l_obj)
   METHOD removeAllElements_0()
   METHOD clone_0()
   METHOD toArray_0()
   METHOD set_2(l_index, l_element)
   METHOD add_1(l_element)
   METHOD remove_1_Any(l_obj)
   METHOD add_2(l_index, l_element)
   METHOD remove_1_int(l_index)
   METHOD clear_0()
   METHOD equals_1(l_obj)
   METHOD hashCode_0()
   METHOD toString_0()
   METHOD removeRange_2(l_fromIndex, l_toIndex)
   METHOD setElementAt_2_Any_int(a1, a2)
   METHOD setElementAt_2(a1, a2)
   METHOD addElement_1_Any(a1)
   METHOD addElement_1(a1)
   METHOD insertElementAt_2_Any_int(a1, a2)
   METHOD insertElementAt_2(a1, a2)
   METHOD remove_1(a1)
ENDCLASS

CREATE CLASS ABVector_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABVector_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABVector_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABVector_jstatics
   RETURN Self

METHOD initFields_ABVector() CLASS ABVector
   ABVector_jcls()
   RETURN Self

METHOD jinit_ABVector_0() CLASS ABVector
   ::Vector:jinit_Vector_0()
   ::initFields_ABVector()
   RETURN Self

    
METHOD ensureCapacity_1(l_minCapacity) CLASS ABVector
        ::Vector:ensureCapacity_1( l_minCapacity )
    RETURN NIL

    
METHOD capacity_0() CLASS ABVector
        RETURN ::Vector:capacity_0()

    
METHOD size_0() CLASS ABVector
        RETURN ::Vector:size_0()

    
METHOD isEmpty_0() CLASS ABVector
        RETURN ::Vector:isEmpty_0()

    
METHOD contains_1(l_obj) CLASS ABVector
        RETURN ::Vector:contains_1( l_obj )

    
METHOD indexOf_1(l_obj) CLASS ABVector
        RETURN ::Vector:indexOf_1( l_obj )

    
METHOD lastIndexOf_1(l_obj) CLASS ABVector
        RETURN ::Vector:lastIndexOf_1( l_obj )

    
METHOD elementAt_1(l_index) CLASS ABVector
        RETURN ::Vector:elementAt_1( l_index )

    
METHOD firstElement_0() CLASS ABVector
        RETURN ::Vector:firstElement_0()

    
METHOD lastElement_0() CLASS ABVector
        RETURN ::Vector:lastElement_0()

    
METHOD setElementAt_2_E_int(l_obj, l_index) CLASS ABVector
        ::Vector:setElementAt_2( l_obj, l_index )
    RETURN NIL

    
METHOD removeElementAt_1(l_index) CLASS ABVector
        ::Vector:removeElementAt_1( l_index )
    RETURN NIL

    
METHOD addElement_1_E(l_obj) CLASS ABVector
        ::Vector:addElement_1( l_obj )
    RETURN NIL

    
METHOD insertElementAt_2_E_int(l_obj, l_index) CLASS ABVector
        ::Vector:insertElementAt_2( l_obj, l_index )
    RETURN NIL

    
METHOD removeElement_1(l_obj) CLASS ABVector
        RETURN ::Vector:removeElement_1( l_obj )

    
METHOD removeAllElements_0() CLASS ABVector
        ::Vector:removeAllElements_0()
    RETURN NIL

    
METHOD clone_0() CLASS ABVector
        RETURN ::Vector:clone_0()

    
METHOD toArray_0() CLASS ABVector
        RETURN ::Vector:toArray_0()

    
METHOD set_2(l_index, l_element) CLASS ABVector
        RETURN ::Vector:set_2( l_index, l_element )

    
METHOD add_1(l_element) CLASS ABVector
        RETURN ::Vector:add_1( l_element )

    
METHOD remove_1_Any(l_obj) CLASS ABVector
        RETURN ::Vector:remove_1( l_obj )

    
METHOD add_2(l_index, l_element) CLASS ABVector
        ::Vector:add_2( l_index, l_element )
    RETURN NIL

    
METHOD remove_1_int(l_index) CLASS ABVector
        RETURN ::Vector:remove_1( l_index )

    
METHOD clear_0() CLASS ABVector
        ::Vector:clear_0()
    RETURN NIL

    
METHOD equals_1(l_obj) CLASS ABVector
        RETURN ::Vector:equals_1( l_obj )

    
METHOD hashCode_0() CLASS ABVector
        RETURN ::Vector:hashCode_0()

    
METHOD toString_0() CLASS ABVector
        RETURN ::Vector:toString_0()

    
METHOD removeRange_2(l_fromIndex, l_toIndex) CLASS ABVector
        ::Vector:removeRange_2( l_fromIndex, l_toIndex )
    RETURN NIL


METHOD setElementAt_2_Any_int(a1, a2) CLASS ABVector
    RETURN __objSendMsg( ::Vector, "setElementAt_2", a1, a2 )

METHOD setElementAt_2(a1, a2) CLASS ABVector
    IF JR_IsInt(a2)
        RETURN ::setElementAt_2_E_int(a1, a2)
    ENDIF
    IF JR_IsInt(a2)
        RETURN ::setElementAt_2_Any_int(a1, a2)
    ENDIF
    RETURN ::setElementAt_2_E_int(a1, a2)

METHOD addElement_1_Any(a1) CLASS ABVector
    RETURN __objSendMsg( ::Vector, "addElement_1", a1 )

METHOD addElement_1(a1) CLASS ABVector
    RETURN ::addElement_1_E(a1)

METHOD insertElementAt_2_Any_int(a1, a2) CLASS ABVector
    RETURN __objSendMsg( ::Vector, "insertElementAt_2", a1, a2 )

METHOD insertElementAt_2(a1, a2) CLASS ABVector
    IF JR_IsInt(a2)
        RETURN ::insertElementAt_2_E_int(a1, a2)
    ENDIF
    IF JR_IsInt(a2)
        RETURN ::insertElementAt_2_Any_int(a1, a2)
    ENDIF
    RETURN ::insertElementAt_2_E_int(a1, a2)

METHOD remove_1(a1) CLASS ABVector
    IF JR_IsInt(a1)
        RETURN ::remove_1_int(a1)
    ENDIF
    RETURN ::remove_1_Any(a1)


