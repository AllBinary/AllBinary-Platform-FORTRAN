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
! package servlet.request
module RequestHandler_m
  use JR_m
  use LicensingException_m
  use LogUtil_m
  use WorkFlowInterface_m
  use RequestWorkFlowFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use HttpServlet_m
  use ServletConfig_m
  use ServletException_m
  use PrintWriter_m
  use ServletRequest_m
  use ServletResponse_m
  use HttpServletRequest_m
  use HttpServletResponse_m
  use IOException_m
  implicit none

  type, extends(HttpServlet) :: RequestHandler
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_init_1 => RequestHandler_jm_init_1
    procedure :: jm_destroy_0 => RequestHandler_jm_destroy_0
    procedure :: jm_processRequest_2 => RequestHandler_jm_processRequest_2
    procedure :: jm_doGet_2 => RequestHandler_jm_doGet_2
    procedure :: jm_doPost_2 => RequestHandler_jm_doPost_2
    procedure :: jm_getServletInfo_0 => RequestHandler_jm_getServletInfo_0
  end type


contains

  function RequestHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RequestHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RequestHandler)
      jresult => object
    end select
  end function

  function RequestHandler_jnew_0() result(this)
    class(RequestHandler), pointer :: this
    allocate(this)
    this%jclass = 'RequestHandler'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive subroutine RequestHandler_jm_init_1(this, j_config)
    class(RequestHandler), target :: this
    class(ServletConfig), target, optional :: j_config
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%HttpServlet%jm_init_1(j_config)
  end subroutine

  recursive subroutine RequestHandler_jm_destroy_0(this)
    class(RequestHandler), target :: this
    continue
  end subroutine

  recursive subroutine RequestHandler_jm_processRequest_2(this, j_request, j_response)
    class(RequestHandler), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(HttpServletResponse), target, optional :: j_response
    class(PrintWriter), pointer :: j_out
    class(WorkFlowInterface), pointer :: j_workflowInterface
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call j_response%jm_setContentType_1('text/html')
            j_out => j_response%jm_getWriter_0()
            j_workflowInterface => RequestWorkFlowFactory_jm_getInstance_4(ServletRequest_jcast(j_request), ServletResponse_jcast(j_response), this%jm_getServletConfig_0(), this%jm_getServletContext_0())
            if (associated(j_workflowInterface)) then
                call j_out%jm_print_1(j_workflowInterface%jm_process_0())
            end if
            call j_out%jm_flush_0()
            call j_out%jm_close_0()
  end subroutine

  recursive subroutine RequestHandler_jm_doGet_2(this, j_request, j_response)
    class(RequestHandler), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(HttpServletResponse), target, optional :: j_response
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_processRequest_2(j_request, j_response)
  end subroutine

  recursive subroutine RequestHandler_jm_doPost_2(this, j_request, j_response)
    class(RequestHandler), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(HttpServletResponse), target, optional :: j_response
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_processRequest_2(j_request, j_response)
  end subroutine

  recursive function RequestHandler_jm_getServletInfo_0(this) result(jresult)
    class(RequestHandler), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'WorkFlow Request Handler'
        return
  end function
end module RequestHandler_m

function RequestHandler_jnew_0_jext() result(this)
  use RequestHandler_m, only: JObject, RequestHandler_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RequestHandler_jnew_0()
end function

