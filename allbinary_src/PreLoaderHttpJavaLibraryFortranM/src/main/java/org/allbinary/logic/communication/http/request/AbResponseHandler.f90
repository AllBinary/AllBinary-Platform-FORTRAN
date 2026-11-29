!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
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
! package org.allbinary.logic.communication.http.request
module AbResponseHandler_m
  use JR_m
  use FREEBLISKET_PATH_GLOBALS_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: AbResponseHandler
    class(LogUtil), pointer :: f_logUtil => null()
  end type


contains

  function AbResponseHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbResponseHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbResponseHandler)
      jresult => object
    end select
  end function

  recursive function AbResponseHandler_jnew_0() result(this)
    class(AbResponseHandler), pointer :: this
    allocate(this)
    this%jclass = 'AbResponseHandler'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive subroutine AbResponseHandler_jm_sendJspTagRedirect_2(j_pageContext, j_e)
    class(PageContext), target, optional :: j_pageContext
    class(JObject), target, optional :: j_e
    class(LogUtil), pointer :: j_logUtil
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            associate (jstatic_N68210 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N68210%jm_contains_1(jtemp1%f_JSPTAGERROR)) then
                call j_logUtil%jm_put_4('Jsp Tag Exception', JR_boxString('AbResponseHandler'), 'sendJspRedirect()', j_e)
            end if
            end associate
            jtemp2 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            call AbResponseHandler_jm_sendRedirect_2(j_pageContext, jtemp2%f_ERRORPAGE)
  end subroutine

  recursive subroutine AbResponseHandler_jm_sendServletRedirect_2(j_pageContext, j_e)
    class(PageContext), target, optional :: j_pageContext
    class(JObject), target, optional :: j_e
    class(LogUtil), pointer :: j_logUtil
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            associate (jstatic_N68674 => LogConfigTypes_jstatic_LOGGING())
            jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N68674%jm_contains_1(jtemp4%f_JSPTAGERROR)) then
                call j_logUtil%jm_put_4('Jsp Tag Exception', JR_boxString('AbResponseHandler'), 'sendJspRedirect()', j_e)
            end if
            end associate
            jtemp5 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            call AbResponseHandler_jm_sendRedirect_2(j_pageContext, jtemp5%f_ERRORPAGE)
  end subroutine

  recursive subroutine AbResponseHandler_jm_sendJspTagLicensingRedirect_2(j_pageContext, j_e)
    class(PageContext), target, optional :: j_pageContext
    class(JObject), target, optional :: j_e
    class(LogUtil), pointer :: j_logUtil
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            associate (jstatic_N69138 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69138%jm_contains_1(jtemp7%f_JSPTAGERROR)) then
                call j_logUtil%jm_put_4('Licensing Exception', JR_boxString('AbResponseHandler'), 'sendJspTagLicensingRedirect()', j_e)
            end if
            end associate
            jtemp8 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            call AbResponseHandler_jm_sendRedirect_2(j_pageContext, jtemp8%f_LICENSEERRORPAGE)
  end subroutine

  recursive subroutine AbResponseHandler_jm_sendServletLicensingRedirect_2(j_pageContext, j_e)
    class(PageContext), target, optional :: j_pageContext
    class(JObject), target, optional :: j_e
    class(LogUtil), pointer :: j_logUtil
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            associate (jstatic_N69602 => LogConfigTypes_jstatic_LOGGING())
            jtemp10 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69602%jm_contains_1(jtemp10%f_JSPTAGERROR)) then
                call j_logUtil%jm_put_4('Licensing Exception', JR_boxString('AbResponseHandler'), 'sendServletLicensingRedirect()', j_e)
            end if
            end associate
            jtemp11 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
            call AbResponseHandler_jm_sendRedirect_2(j_pageContext, jtemp11%f_LICENSEERRORPAGE)
  end subroutine

  recursive subroutine AbResponseHandler_jm_sendRedirect_2(j_pageContext, j_page)
    class(PageContext), target, optional :: j_pageContext
    character(len=*), intent(in) :: j_page
    class(HttpServletRequest), pointer :: j_request
    class(HttpServletResponse), pointer :: j_response
    class(RequestDispatcher), pointer :: j_requestDispatcher
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_request => HttpServletRequest_jcast(j_pageContext%jm_getRequest_0())
        j_response => HttpServletResponse_jcast(j_pageContext%jm_getResponse_0())
        j_requestDispatcher => j_request%jm_getRequestDispatcher_1(j_page)
        if (j_response%jm_isCommitted_0()) then
            call j_response%jm_sendRedirect_1(j_page)
        else
            continue ! try
                call j_requestDispatcher%jm_forward_2(j_request, j_response)
        end if
  end subroutine
end module AbResponseHandler_m

