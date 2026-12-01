// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ItemPaintableFactory INHERIT ItemPaintable
   METHOD initFields_ItemPaintableFactory()
   METHOD jinit_ItemPaintableFactory_0()
   METHOD getInstanceItemPaintable_1(l_paintableForm)
ENDCLASS

CREATE CLASS ItemPaintableFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ItemPaintableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemPaintableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemPaintableFactory_jstatics
    ::f_instance := ItemPaintableFactory():jinit_ItemPaintableFactory_0()
   RETURN Self

METHOD initFields_ItemPaintableFactory() CLASS ItemPaintableFactory
   ItemPaintableFactory_jcls()
   RETURN Self

METHOD jinit_ItemPaintableFactory_0() CLASS ItemPaintableFactory
   ::ItemPaintable:jinit_ItemPaintable_0()
   ::initFields_ItemPaintableFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ItemPaintableFactory_jstatics
        RETURN ItemPaintableFactory_jcls():f_instance

    
METHOD getInstanceItemPaintable_1(l_paintableForm) CLASS ItemPaintableFactory
        RETURN ItemPaintableFactory_jcls():f_instance



