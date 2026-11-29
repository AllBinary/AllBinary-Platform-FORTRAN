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
! package org.allbinary.servlet
module MagicalImageServlet_m
  use JR_m
  use ByteArrayOutputStream_m
  use IOException_m
  use InputStream_m
  use URLGLOBALS_m
  use LogUtil_m
  use CloudStreamUtil_m
  use StreamUtil_m
  use AbFile_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BlisketServletUtil_m
  implicit none

  type, extends(HttpServlet) :: MagicalImageServlet
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_processRequest_2 => MagicalImageServlet_jm_processRequest_2
    procedure :: jm_doGet_2 => MagicalImageServlet_jm_doGet_2
    procedure :: jm_doPost_2 => MagicalImageServlet_jm_doPost_2
    procedure :: jm_getServletInfo_0 => MagicalImageServlet_jm_getServletInfo_0
  end type


contains

  function MagicalImageServlet_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MagicalImageServlet), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MagicalImageServlet)
      jresult => object
    end select
  end function

  function MagicalImageServlet_jnew_0() result(this)
    class(MagicalImageServlet), pointer :: this
    allocate(this)
    this%jclass = 'MagicalImageServlet'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
  end function

  recursive subroutine MagicalImageServlet_jm_processRequest_2(this, j_request, j_response)
    class(MagicalImageServlet), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(HttpServletResponse), target, optional :: j_response
    class(InputStream), pointer :: j_inputStream
    character(len=:), allocatable :: j_requestURI
    class(AbFile), pointer :: j_file
    class(ByteArrayOutputStream), pointer :: j_outputStream
    integer(4), allocatable :: j_byteArray(:)
    class(StreamUtil), pointer :: jtemp1
    class(StreamUtil), pointer :: jtemp2
    class(BlisketServletUtil), pointer :: jtemp3
    class(CloudStreamUtil), pointer :: jtemp4
    class(StreamUtil), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputStream => null()
        continue ! try
            jtemp3 => BlisketServletUtil_jm_getInstance_0()
            call jtemp3%jm_init_1(j_request)
            j_requestURI = j_request%jm_getRequestURI_0()
            j_file => AbFile_jm_createAbFile_1((URLGLOBALS_jm_getWebappPath_0() // j_requestURI))
            jtemp4 => CloudStreamUtil_jm_getInstance_0()
            j_inputStream => jtemp4%jm_getFileAnyWhere_1(j_file)
            j_outputStream => ByteArrayOutputStream_jnew_1(8000)
            jtemp5 => StreamUtil_jm_getInstance_0()
            j_byteArray = jtemp5%jm_getByteArray_3(j_inputStream, j_outputStream, JR_newIntArray(16384))
            call j_response%jm_setContentType_1('image/jpeg;charset=utf-8')
            jtemp6 => j_response%jm_getOutputStream_0()
            call jtemp6%jm_write_1b(j_byteArray)
            jtemp1 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp1%jm_close_1(j_response%jm_getOutputStream_0())
            jtemp2 => StreamUtil_jm_getInstance_0()
            if ((.not. jtemp2%jm_close_1(j_inputStream))) then
                call j_response%jm_sendError_1(HttpServletResponse_jstatic_SC_NOT_FOUND())
            end if
  end subroutine

  recursive subroutine MagicalImageServlet_jm_doGet_2(this, j_request, j_response)
    class(MagicalImageServlet), target :: this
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

  recursive subroutine MagicalImageServlet_jm_doPost_2(this, j_request, j_response)
    class(MagicalImageServlet), target :: this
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

  recursive function MagicalImageServlet_jm_getServletInfo_0(this) result(jresult)
    class(MagicalImageServlet), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Serves Up Image From Local or Cloud'
        return
  end function
end module MagicalImageServlet_m

function MagicalImageServlet_jnew_0_jext() result(this)
  use MagicalImageServlet_m, only: JObject, MagicalImageServlet_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => MagicalImageServlet_jnew_0()
end function

