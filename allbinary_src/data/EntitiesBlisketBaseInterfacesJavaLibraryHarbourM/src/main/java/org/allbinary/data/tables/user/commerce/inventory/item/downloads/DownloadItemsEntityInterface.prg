// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.inventory.item.downloads
#include "hbclass.ch"

CREATE CLASS DownloadItemsEntityInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_DownloadItemsEntityInterface_0 METHOD jm1()
   METHOD delete_1(l_value)
   METHOD insert_1(l_values)
   METHOD update_1(l_updatedValues)
ENDCLASS

CREATE CLASS DownloadItemsEntityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsEntityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsEntityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsEntityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS DownloadItemsEntityInterface
   RETURN " BasicDataTableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS DownloadItemsEntityInterface
   RETURN Self

    
METHOD delete_1(l_value) CLASS DownloadItemsEntityInterface
   Break( JR_AbstractMethod( "delete" ) )
   RETURN NIL

    
METHOD insert_1(l_values) CLASS DownloadItemsEntityInterface
   Break( JR_AbstractMethod( "insert" ) )
   RETURN NIL

    
METHOD update_1(l_updatedValues) CLASS DownloadItemsEntityInterface
   Break( JR_AbstractMethod( "update" ) )
   RETURN NIL



