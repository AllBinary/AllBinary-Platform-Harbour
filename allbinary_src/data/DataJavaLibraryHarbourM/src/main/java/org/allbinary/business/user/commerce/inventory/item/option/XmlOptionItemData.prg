// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item.option
#include "hbclass.ch"

CREATE CLASS XmlOptionItemData INHERIT JObject
   METHOD initFields_XmlOptionItemData()
   METHOD jinit_XmlOptionItemData_0()
ENDCLASS

CREATE CLASS XmlOptionItemData_jstatics
   VAR f_XML_FILE_STATUS INIT e"XMLOPTIONITEM_XML_FILE_STATUS"
   VAR f_OPTION_XML_FILE INIT e"XMLOPTIONITEM_OPTION_XML_FILE"
   METHOD jclinit()
ENDCLASS

FUNCTION XmlOptionItemData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlOptionItemData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlOptionItemData_jstatics
   RETURN Self

METHOD initFields_XmlOptionItemData() CLASS XmlOptionItemData
   XmlOptionItemData_jcls()
   RETURN Self

METHOD jinit_XmlOptionItemData_0() CLASS XmlOptionItemData
   ::JObject:jinit_JObject_0()
   ::initFields_XmlOptionItemData()
   RETURN Self



