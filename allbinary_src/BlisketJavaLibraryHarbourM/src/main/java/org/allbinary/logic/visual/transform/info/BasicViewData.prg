// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS BasicViewData INHERIT JObject
   VAR f_GENERICDIR
   VAR f_USERDIR
   VAR f_ADDRESSDIR
   VAR f_BILLINGADDRESSDIR
   VAR f_SHIPPINGADDRESSDIR
   VAR f_COMMERCEDIR
   VAR f_INVENTORYDIR
   VAR f_BASKETDIR
   VAR f_ITEMDIR
   VAR f_MONEYDIR
   VAR f_SHIPPINGDIR
   VAR f_ORDERDIR
   VAR f_ORDEREMAILDIR
   VAR f_ORDERHISTORYDIR
   VAR f_ORDERREVIEWDIR
   VAR f_PAYMENTDIR
   VAR f_GENERATIONDIR
   VAR f_PRODUCTSDIR
   VAR f_IGNOREXMLXSL
   VAR f_REVIEWORDERVIEWXSL
   VAR f_ORDERVIEWXSL
   VAR f_INVENTORYXSL
   VAR f_BASKETXSL
   VAR f_CHECKOUTBASKETXSL
   VAR f_MINIBASKETXSL
   VAR f_BILLINGADDRESSCHANGEFORMXSL
   VAR f_BILLINGADDRESSINPUTFORMXSL
   VAR f_BILLINGADDRESSVIEWXSL
   VAR f_SHIPPINGADDRESSCHANGEFORMXSL
   VAR f_SHIPPINGADDRESSINPUTFORMXSL
   VAR f_SHIPPINGADDRESSVIEWXSL
   VAR f_NEWTAXADDRESSXSL
   VAR f_EDITTAXADDRESSXSL
   VAR f_SHIPPINGMETHODSXSL
   VAR f_ORDERCUSTOMEREMAILVIEWXSL
   VAR f_ORDERMANAGEREMAILVIEWXSL
   VAR f_EDITCUSTOMERXSL
   VAR f_ORDERHISTORYXSL
   VAR f_PAYMENTVIEWXSL
   VAR f_SUMMARYXSL
   VAR f_PAYMENTGATEWAYOPTIONSXSL
   VAR f_MAKEPAYMENTVIEWXSL
   METHOD initFields_BasicViewData()
   METHOD jinit_BasicViewData_0()
ENDCLASS

CREATE CLASS BasicViewData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicViewData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicViewData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicViewData_jstatics
    ::f_instance := BasicViewData():jinit_BasicViewData_0()
   RETURN Self

METHOD initFields_BasicViewData() CLASS BasicViewData
   BasicViewData_jcls()
    ::f_GENERICDIR := e"generic/"
    ::f_USERDIR := ( Self:f_GENERICDIR + e"user/" )
    ::f_ADDRESSDIR := ( Self:f_USERDIR + e"address/" )
    ::f_BILLINGADDRESSDIR := ( Self:f_ADDRESSDIR + e"billing/" )
    ::f_SHIPPINGADDRESSDIR := ( Self:f_ADDRESSDIR + e"shipping/" )
    ::f_COMMERCEDIR := ( Self:f_USERDIR + e"commerce/" )
    ::f_INVENTORYDIR := ( Self:f_COMMERCEDIR + e"inventory/" )
    ::f_BASKETDIR := ( Self:f_INVENTORYDIR + e"basket/" )
    ::f_ITEMDIR := ( Self:f_INVENTORYDIR + e"item/" )
    ::f_MONEYDIR := ( Self:f_COMMERCEDIR + e"money/" )
    ::f_SHIPPINGDIR := ( Self:f_COMMERCEDIR + e"shipping/" )
    ::f_ORDERDIR := ( Self:f_INVENTORYDIR + e"order/" )
    ::f_ORDEREMAILDIR := ( Self:f_ORDERDIR + e"email/" )
    ::f_ORDERHISTORYDIR := ( Self:f_ORDERDIR + e"history/" )
    ::f_ORDERREVIEWDIR := ( Self:f_ORDERDIR + e"review/" )
    ::f_PAYMENTDIR := ( Self:f_MONEYDIR + e"payment/" )
    ::f_GENERATIONDIR := ( Self:f_GENERICDIR + e"generation/" )
    ::f_PRODUCTSDIR := ( Self:f_GENERICDIR + e"products/" )
    ::f_IGNOREXMLXSL := ( Self:f_GENERICDIR + e"ignoreXmlView.xsl" )
    ::f_REVIEWORDERVIEWXSL := ( Self:f_ORDERREVIEWDIR + e"reviewOrderView.xsl" )
    ::f_ORDERVIEWXSL := Self:f_REVIEWORDERVIEWXSL
    ::f_INVENTORYXSL := ( Self:f_INVENTORYDIR + e"inventory.xsl" )
    ::f_BASKETXSL := ( Self:f_BASKETDIR + e"basket.xsl" )
    ::f_CHECKOUTBASKETXSL := ( Self:f_BASKETDIR + e"staticBasket.xsl" )
    ::f_MINIBASKETXSL := ( Self:f_BASKETDIR + e"miniBasket.xsl" )
    ::f_BILLINGADDRESSCHANGEFORMXSL := ( Self:f_BILLINGADDRESSDIR + e"billingAddressChangeForm.xsl" )
    ::f_BILLINGADDRESSINPUTFORMXSL := ( Self:f_BILLINGADDRESSDIR + e"billingAddressInputForm.xsl" )
    ::f_BILLINGADDRESSVIEWXSL := ( Self:f_BILLINGADDRESSDIR + e"billingAddressView.xsl" )
    ::f_SHIPPINGADDRESSCHANGEFORMXSL := ( Self:f_SHIPPINGADDRESSDIR + e"shippingAddressChangeForm.xsl" )
    ::f_SHIPPINGADDRESSINPUTFORMXSL := ( Self:f_SHIPPINGADDRESSDIR + e"shippingAddressInputForm.xsl" )
    ::f_SHIPPINGADDRESSVIEWXSL := ( Self:f_SHIPPINGADDRESSDIR + e"shippingAddressView.xsl" )
    ::f_NEWTAXADDRESSXSL := ( Self:f_SHIPPINGADDRESSDIR + e"newTaxAddressView.xsl" )
    ::f_EDITTAXADDRESSXSL := ( Self:f_SHIPPINGADDRESSDIR + e"editTaxAddressView.xsl" )
    ::f_SHIPPINGMETHODSXSL := ( Self:f_SHIPPINGDIR + e"shippingMethods.xsl" )
    ::f_ORDERCUSTOMEREMAILVIEWXSL := ( Self:f_ORDEREMAILDIR + e"orderCustomerEmailView.xsl" )
    ::f_ORDERMANAGEREMAILVIEWXSL := ( Self:f_ORDEREMAILDIR + e"orderManagerEmailView.xsl" )
    ::f_EDITCUSTOMERXSL := ( Self:f_USERDIR + e"editCustomerInputForm.xsl" )
    ::f_ORDERHISTORYXSL := ( Self:f_ORDERHISTORYDIR + e"orderHistory.xsl" )
    ::f_PAYMENTVIEWXSL := ( Self:f_PAYMENTDIR + e"paymentView.xsl" )
    ::f_SUMMARYXSL := ( Self:f_ITEMDIR + e"summary/summary.xsl" )
    ::f_PAYMENTGATEWAYOPTIONSXSL := ( Self:f_PAYMENTDIR + e"paymentGatewayOptions.xsl" )
    ::f_MAKEPAYMENTVIEWXSL := ( ( Self:f_PAYMENTDIR + e"invoice/" ) + e"makePayment.xsl" )
   RETURN Self

    
METHOD getInstance_0() CLASS BasicViewData_jstatics
        RETURN BasicViewData_jcls():f_instance

    
METHOD jinit_BasicViewData_0() CLASS BasicViewData
   ::JObject:jinit_JObject_0()
   ::initFields_BasicViewData()
   RETURN Self



