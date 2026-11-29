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
! package org.allbinary.logic.control.workflow
module RequestWorkFlowFactory_m
  use JR_m
  use HashMap_m
  use WorkFlowEntityFactory_m
  use WeblisketSession_m
  use AbPathData_m
  use LicensingException_m
  use WorkFlowInterface_m
  use WorkFlowData_m
  use WorkFlowEntity_m
  implicit none

  type, extends(JObject) :: RequestWorkFlowFactory
  end type


contains

  function RequestWorkFlowFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RequestWorkFlowFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RequestWorkFlowFactory)
      jresult => object
    end select
  end function

  recursive function RequestWorkFlowFactory_jnew_0() result(this)
    class(RequestWorkFlowFactory), pointer :: this
    allocate(this)
    this%jclass = 'RequestWorkFlowFactory'
        continue
  end function

  recursive function RequestWorkFlowFactory_jm_getInstance_4(j_request, j_response, j_servletConfig, j_servletContext) result(jresult)
    class(ServletRequest), target, optional :: j_request
    class(ServletResponse), target, optional :: j_response
    class(ServletConfig), target, optional :: j_servletConfig
    class(ServletContext), target, optional :: j_servletContext
    class(WorkFlowInterface), pointer :: jresult
    class(HttpServletRequest), pointer :: j_httpRequest
    character(len=:), allocatable :: j_requestCommand
    integer(4) :: j_index
    character(len=:), allocatable :: j_storeName
    character(len=:), allocatable :: j_requestName
    class(AbPathData), pointer :: jtemp1
    class(WorkFlowEntity), pointer :: jtemp2
    class(WorkFlowEntityFactory), pointer :: jtemp3
        j_httpRequest => HttpServletRequest_jcast(j_request)
        j_requestCommand = j_httpRequest%jm_getPathInfo_0()
        jtemp1 => AbPathData_jm_getInstance_0()
        j_index = JR_indexOf(j_requestCommand, jtemp1%f_SEPARATOR)
        j_storeName = JR_substring(j_requestCommand, 0, j_index)
        j_requestName = JR_substring(j_requestCommand, j_index, len(j_requestCommand))
        jtemp3 => WorkFlowEntityFactory_jm_getInstance_0()
        jtemp2 => jtemp3%jm_create2_0()
        jresult => jtemp2%jm_get_2(j_requestName, j_storeName)
        return
  end function

  recursive function RequestWorkFlowFactory_jm_getInstance_2(j_hashMap, j_pageContext) result(jresult)
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(WorkFlowInterface), pointer :: jresult
    character(len=:), allocatable :: j_workFlowName
    class(WeblisketSession), pointer :: j_weblisketSession
    character(len=:), allocatable :: j_storeName
    class(JObject), pointer :: jtemp4
    class(WorkFlowData), pointer :: jtemp5
    class(WorkFlowEntity), pointer :: jtemp6
    class(WorkFlowEntityFactory), pointer :: jtemp7
        jtemp5 => WorkFlowData_jm_getInstance_0()
        jtemp4 => j_pageContext%jm_getRequest_0()
        j_workFlowName = JR_toString(jtemp4%jm_getParameter_1(jtemp5%f_NAME))
        j_weblisketSession => WeblisketSession_jnew_2(j_hashMap, j_pageContext)
        j_storeName = j_weblisketSession%jm_getStoreName_0()
        jtemp7 => WorkFlowEntityFactory_jm_getInstance_0()
        jtemp6 => jtemp7%jm_create2_0()
        jresult => jtemp6%jm_get_2(j_workFlowName, j_storeName)
        return
  end function
end module RequestWorkFlowFactory_m

