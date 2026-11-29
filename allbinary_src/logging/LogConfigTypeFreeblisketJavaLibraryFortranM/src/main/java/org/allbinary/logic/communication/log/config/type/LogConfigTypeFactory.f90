! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot 
!   
! Generated Code Do Not Modify
! package org.allbinary.logic.communication.log.config.type
module LogConfigTypeFactory_m
  use JR_m
  use PreLogUtil_m
  use CommonStrings_m
  use LogConfigType_m
  implicit none

  type, extends(JObject) :: LogConfigTypeFactory
    character(len=:), allocatable :: f_NO_DESCRIPTION
    class(LogConfigType), pointer :: f_AUTHENTICATION => null()
    class(LogConfigType), pointer :: f_AUTHENTICATIONERROR => null()
    class(LogConfigType), pointer :: f_CATEGORY => null()
    class(LogConfigType), pointer :: f_CATEGORYERROR => null()
    class(LogConfigType), pointer :: f_CRYPT => null()
    class(LogConfigType), pointer :: f_CRYPTERROR => null()
    class(LogConfigType), pointer :: f_EMAILLOGGING => null()
    class(LogConfigType), pointer :: f_EMAILLOGGINGERROR => null()
    class(LogConfigType), pointer :: f_ENTITYFACTORYERROR => null()
    class(LogConfigType), pointer :: f_NETBEANS_MODULE => null()
    class(LogConfigType), pointer :: f_NETBEANS_MODULE_ERROR => null()
    class(LogConfigType), pointer :: f_FACTORYERROR => null()
    class(LogConfigType), pointer :: f_FILE => null()
    class(LogConfigType), pointer :: f_FILEERROR => null()
    class(LogConfigType), pointer :: f_HTTP => null()
    class(LogConfigType), pointer :: f_HTTPERROR => null()
    class(LogConfigType), pointer :: f_HTTPREQUEST => null()
    class(LogConfigType), pointer :: f_HTTPREQUESTERROR => null()
    class(LogConfigType), pointer :: f_IDLOGGING => null()
    class(LogConfigType), pointer :: f_JSPEXTRAOUTPUT => null()
    class(LogConfigType), pointer :: f_JSPTAGEXTRAOUTPUT => null()
    class(LogConfigType), pointer :: f_JSPTAG => null()
    class(LogConfigType), pointer :: f_JSPTAGERROR => null()
    class(LogConfigType), pointer :: f_LICENSING => null()
    class(LogConfigType), pointer :: f_LICENSINGERROR => null()
    class(LogConfigType), pointer :: f_LOADER => null()
    class(LogConfigType), pointer :: f_LOADERERROR => null()
    class(LogConfigType), pointer :: f_OS => null()
    class(LogConfigType), pointer :: f_OSERROR => null()
    class(LogConfigType), pointer :: f_PAYMENT => null()
    class(LogConfigType), pointer :: f_PAYMENTERROR => null()
    class(LogConfigType), pointer :: f_PRELOADER => null()
    class(LogConfigType), pointer :: f_PRELOADERERROR => null()
    class(LogConfigType), pointer :: f_PRODUCTSEARCHLOGGING => null()
    class(LogConfigType), pointer :: f_PRODUCTSEARCHLOGGINGERROR => null()
    class(LogConfigType), pointer :: f_SERVLET => null()
    class(LogConfigType), pointer :: f_SERVLETERROR => null()
    class(LogConfigType), pointer :: f_SHIPPINGERROR => null()
    class(LogConfigType), pointer :: f_SQLLOGGINGERROR => null()
    class(LogConfigType), pointer :: f_SQLLOGGING => null()
    class(LogConfigType), pointer :: f_SQLTAGS => null()
    class(LogConfigType), pointer :: f_SQLTAGSERROR => null()
    class(LogConfigType), pointer :: f_STYLE => null()
    class(LogConfigType), pointer :: f_STYLEERROR => null()
    class(LogConfigType), pointer :: f_TAGHELPER => null()
    class(LogConfigType), pointer :: f_TAGHELPERERROR => null()
    class(LogConfigType), pointer :: f_TAGHELPERFACTORY => null()
    class(LogConfigType), pointer :: f_TAGHELPERFACTORYERROR => null()
    class(LogConfigType), pointer :: f_TAX => null()
    class(LogConfigType), pointer :: f_TAXERROR => null()
    class(LogConfigType), pointer :: f_VALIDATION => null()
    class(LogConfigType), pointer :: f_VALIDATIONERROR => null()
    class(LogConfigType), pointer :: f_VIEW => null()
    class(LogConfigType), pointer :: f_VIEWERROR => null()
    class(LogConfigType), pointer :: f_VIEWFACTORYERROR => null()
    class(LogConfigType), pointer :: f_WORKFLOW => null()
    class(LogConfigType), pointer :: f_WORKFLOWERROR => null()
    class(LogConfigType), pointer :: f_XMLLOGGING => null()
    class(LogConfigType), pointer :: f_XMLLOGGINGERROR => null()
    class(LogConfigType), pointer :: f_XSLLOGGING => null()
    class(LogConfigType), pointer :: f_XSLLOGGINGERROR => null()
    class(LogConfigType), pointer :: f_REPLACE => null()
    class(LogConfigType), pointer :: f_REPLACE_INFO => null()
    class(LogConfigType), pointer :: f_REPLACEERROR => null()
    class(LogConfigType), pointer :: f_SQLLOGGINGPOOL => null()
    class(LogConfigType), pointer :: f_SQLLOGGINGPOOLERROR => null()
    class(LogConfigType), pointer :: f_STATICPAGEGENERATIONLOGGING => null()
    class(LogConfigType), pointer :: f_STATICPAGEGENERATIONLOGGINGERROR => null()
  end type

  class(LogConfigTypeFactory), pointer, save :: LogConfigTypeFactory_jcell_instance => null()
  logical, save :: LogConfigTypeFactory_jset_instance = .false.

contains

  function LogConfigTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogConfigTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogConfigTypeFactory)
      jresult => object
    end select
  end function

  function LogConfigTypeFactory_jstatic_instance() result(jresult)
    class(LogConfigTypeFactory), pointer :: jresult
    if (.not. LogConfigTypeFactory_jset_instance) then
      LogConfigTypeFactory_jset_instance = .true.
      LogConfigTypeFactory_jcell_instance => LogConfigTypeFactory_jnew_0()
    end if
    jresult => LogConfigTypeFactory_jcell_instance
  end function

  subroutine LogConfigTypeFactory_jsetstatic_instance(jvalue)
    class(LogConfigTypeFactory), target, optional :: jvalue
    LogConfigTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      LogConfigTypeFactory_jcell_instance => jvalue
    else
      LogConfigTypeFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function LogConfigTypeFactory_jnew_0() result(this)
    class(LogConfigTypeFactory), pointer :: this
    class(CommonStrings), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LogConfigTypeFactory'
    this%f_NO_DESCRIPTION = ''
    this%f_NO_DESCRIPTION = 'No Description'
    this%f_AUTHENTICATION => LogConfigType_jnew_2('Authentication', this%f_NO_DESCRIPTION)
    this%f_AUTHENTICATIONERROR => LogConfigType_jnew_2('Authentication Error', this%f_NO_DESCRIPTION)
    this%f_CATEGORY => LogConfigType_jnew_2('Category', this%f_NO_DESCRIPTION)
    this%f_CATEGORYERROR => LogConfigType_jnew_2('Category Error', this%f_NO_DESCRIPTION)
    this%f_CRYPT => LogConfigType_jnew_2('Crypt', this%f_NO_DESCRIPTION)
    this%f_CRYPTERROR => LogConfigType_jnew_2('Crypt Error', this%f_NO_DESCRIPTION)
    this%f_EMAILLOGGING => LogConfigType_jnew_2('Email', this%f_NO_DESCRIPTION)
    this%f_EMAILLOGGINGERROR => LogConfigType_jnew_2('Email Error', this%f_NO_DESCRIPTION)
    this%f_ENTITYFACTORYERROR => LogConfigType_jnew_2('Entity Factory Error', this%f_NO_DESCRIPTION)
    this%f_NETBEANS_MODULE => LogConfigType_jnew_2('NetBeans Module', this%f_NO_DESCRIPTION)
    this%f_NETBEANS_MODULE_ERROR => LogConfigType_jnew_2('NetBeans Module Error', this%f_NO_DESCRIPTION)
    this%f_FACTORYERROR => LogConfigType_jnew_2('General Factory Error', this%f_NO_DESCRIPTION)
    this%f_FILE => LogConfigType_jnew_2('File', this%f_NO_DESCRIPTION)
    this%f_FILEERROR => LogConfigType_jnew_2('File Error', this%f_NO_DESCRIPTION)
    this%f_HTTP => LogConfigType_jnew_2('HTTP', this%f_NO_DESCRIPTION)
    this%f_HTTPERROR => LogConfigType_jnew_2('HTTP Error', this%f_NO_DESCRIPTION)
    this%f_HTTPREQUEST => LogConfigType_jnew_2('Http Request', this%f_NO_DESCRIPTION)
    this%f_HTTPREQUESTERROR => LogConfigType_jnew_2('Http Request Error', this%f_NO_DESCRIPTION)
    this%f_IDLOGGING => LogConfigType_jnew_2('ID Logging', this%f_NO_DESCRIPTION)
    this%f_JSPEXTRAOUTPUT => LogConfigType_jnew_2('JSP Extra Output', this%f_NO_DESCRIPTION)
    this%f_JSPTAGEXTRAOUTPUT => LogConfigType_jnew_2('JSP Tag Extra Output', this%f_NO_DESCRIPTION)
    this%f_JSPTAG => LogConfigType_jnew_2('JSP Tag', this%f_NO_DESCRIPTION)
    this%f_JSPTAGERROR => LogConfigType_jnew_2('JSP Tag Error', this%f_NO_DESCRIPTION)
    this%f_LICENSING => LogConfigType_jnew_2('Licensing', this%f_NO_DESCRIPTION)
    this%f_LICENSINGERROR => LogConfigType_jnew_2('Licensing Error', this%f_NO_DESCRIPTION)
    this%f_LOADER => LogConfigType_jnew_2('Loader', this%f_NO_DESCRIPTION)
    this%f_LOADERERROR => LogConfigType_jnew_2('Loader Error', this%f_NO_DESCRIPTION)
    this%f_OS => LogConfigType_jnew_2('OS', this%f_NO_DESCRIPTION)
    this%f_OSERROR => LogConfigType_jnew_2('OS Error', this%f_NO_DESCRIPTION)
    this%f_PAYMENT => LogConfigType_jnew_2('Payment', this%f_NO_DESCRIPTION)
    this%f_PAYMENTERROR => LogConfigType_jnew_2('Payment Error', this%f_NO_DESCRIPTION)
    this%f_PRELOADER => LogConfigType_jnew_2('PreLoader', this%f_NO_DESCRIPTION)
    this%f_PRELOADERERROR => LogConfigType_jnew_2('PreLoader Error', this%f_NO_DESCRIPTION)
    this%f_PRODUCTSEARCHLOGGING => LogConfigType_jnew_2('Product Search Logging', this%f_NO_DESCRIPTION)
    this%f_PRODUCTSEARCHLOGGINGERROR => LogConfigType_jnew_2('Product Search Logging Error', this%f_NO_DESCRIPTION)
    this%f_SERVLET => LogConfigType_jnew_2('Servlet', this%f_NO_DESCRIPTION)
    this%f_SERVLETERROR => LogConfigType_jnew_2('Servlet Error', this%f_NO_DESCRIPTION)
    this%f_SHIPPINGERROR => LogConfigType_jnew_2('Shipping Error', this%f_NO_DESCRIPTION)
    this%f_SQLLOGGINGERROR => LogConfigType_jnew_2('SQL Error', this%f_NO_DESCRIPTION)
    this%f_SQLLOGGING => LogConfigType_jnew_2('SQL Logging', this%f_NO_DESCRIPTION)
    this%f_SQLTAGS => LogConfigType_jnew_2('SQL Tag Logging', this%f_NO_DESCRIPTION)
    this%f_SQLTAGSERROR => LogConfigType_jnew_2('SQL Tag Error', this%f_NO_DESCRIPTION)
    this%f_STYLE => LogConfigType_jnew_2('Style', this%f_NO_DESCRIPTION)
    this%f_STYLEERROR => LogConfigType_jnew_2('Style Error', this%f_NO_DESCRIPTION)
    this%f_TAGHELPER => LogConfigType_jnew_2('Tag Helper', this%f_NO_DESCRIPTION)
    this%f_TAGHELPERERROR => LogConfigType_jnew_2('Tag Helper Error', this%f_NO_DESCRIPTION)
    this%f_TAGHELPERFACTORY => LogConfigType_jnew_2('Tag Helper Factory', this%f_NO_DESCRIPTION)
    this%f_TAGHELPERFACTORYERROR => LogConfigType_jnew_2('Tag Helper Factory Error', this%f_NO_DESCRIPTION)
    this%f_TAX => LogConfigType_jnew_2('Tax', this%f_NO_DESCRIPTION)
    this%f_TAXERROR => LogConfigType_jnew_2('Tax Error', this%f_NO_DESCRIPTION)
    this%f_VALIDATION => LogConfigType_jnew_2('Validation', this%f_NO_DESCRIPTION)
    this%f_VALIDATIONERROR => LogConfigType_jnew_2('Validation Error', this%f_NO_DESCRIPTION)
    this%f_VIEW => LogConfigType_jnew_2('View', this%f_NO_DESCRIPTION)
    this%f_VIEWERROR => LogConfigType_jnew_2('View Error', this%f_NO_DESCRIPTION)
    this%f_VIEWFACTORYERROR => LogConfigType_jnew_2('View Factory Error', this%f_NO_DESCRIPTION)
    this%f_WORKFLOW => LogConfigType_jnew_2('Workflow', this%f_NO_DESCRIPTION)
    this%f_WORKFLOWERROR => LogConfigType_jnew_2('Workflow Error', this%f_NO_DESCRIPTION)
    this%f_XMLLOGGING => LogConfigType_jnew_2('XML Logging', this%f_NO_DESCRIPTION)
    this%f_XMLLOGGINGERROR => LogConfigType_jnew_2('XML Logging Error', this%f_NO_DESCRIPTION)
    this%f_XSLLOGGING => LogConfigType_jnew_2('XSL Logging', this%f_NO_DESCRIPTION)
    this%f_XSLLOGGINGERROR => LogConfigType_jnew_2('XSL Logging Error', this%f_NO_DESCRIPTION)
    this%f_REPLACE => LogConfigType_jnew_2('Replace', this%f_NO_DESCRIPTION)
    this%f_REPLACE_INFO => LogConfigType_jnew_2('Replace Info', this%f_NO_DESCRIPTION)
    this%f_REPLACEERROR => LogConfigType_jnew_2('Replace Error', this%f_NO_DESCRIPTION)
    this%f_SQLLOGGINGPOOL => LogConfigType_jnew_2('SQL Pool', this%f_NO_DESCRIPTION)
    this%f_SQLLOGGINGPOOLERROR => LogConfigType_jnew_2('SQL Pool Error', this%f_NO_DESCRIPTION)
    this%f_STATICPAGEGENERATIONLOGGING => LogConfigType_jnew_2('Static Page Generation Logging', this%f_NO_DESCRIPTION)
    this%f_STATICPAGEGENERATIONLOGGINGERROR => LogConfigType_jnew_2('Static Page Generation Logging Error', this%f_NO_DESCRIPTION)
        jtemp1 => CommonStrings_jm_getInstance_0()
        call PreLogUtil_jm_put_3('FreeBlisket', this, jtemp1%f_CONSTRUCTOR)
  end function

  recursive function LogConfigTypeFactory_jm_getInstance_0() result(jresult)
    class(LogConfigTypeFactory), pointer :: jresult
        jresult => LogConfigTypeFactory_jstatic_instance()
        return
  end function
end module LogConfigTypeFactory_m

