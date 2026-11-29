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
! package org.allbinary.servlet.file
module DownloadFileServlet_m
  use JR_m
  use IOException_m
  use InputStream_m
  use HashMap_m
  use AuthenticationHelper_m
  use AuthenticationHelperFactory_m
  use AuthenticationHelperUtil_m
  use URLGLOBALS_m
  use StdUtil_m
  use LogUtil_m
  use CloudStreamUtil_m
  use StreamUtil_m
  use AbFile_m
  use StringMaker_m
  use StringUtil_m
  use BlisketServletUtil_m
  use CommonSeps_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpServlet) :: DownloadFileServlet
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    character(len=:), allocatable :: f_DOWNLOAD
    integer(4) :: f_DEFAULT_BUFFER_SIZE = 0
  contains
    procedure :: jm_processRequest_2 => DownloadFileServlet_jm_processRequest_2
    procedure :: jm_doGet_2 => DownloadFileServlet_jm_doGet_2
    procedure :: jm_doPost_2 => DownloadFileServlet_jm_doPost_2
    procedure :: jm_getServletInfo_0 => DownloadFileServlet_jm_getServletInfo_0
  end type


contains

  function DownloadFileServlet_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadFileServlet), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadFileServlet)
      jresult => object
    end select
  end function

  function DownloadFileServlet_jnew_0() result(this)
    class(DownloadFileServlet), pointer :: this
    allocate(this)
    this%jclass = 'DownloadFileServlet'
    this%f_DOWNLOAD = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_DOWNLOAD = 'download'
    this%f_DEFAULT_BUFFER_SIZE = 16384
  end function

  recursive subroutine DownloadFileServlet_jm_processRequest_2(this, j_request, j_response)
    class(DownloadFileServlet), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(HttpServletResponse), target, optional :: j_response
    class(InputStream), pointer :: j_inputStream
    character(len=:), allocatable :: j_requestPath
    integer(4) :: j_beginIndex
    character(len=:), allocatable :: j_filePath
    class(AbFile), pointer :: j_file
    class(HashMap), pointer :: j_hashMap
    class(AuthenticationHelper), pointer :: j_authenticationHelper
    character(len=:), allocatable :: j_contentType
    class(StringMaker), pointer :: j_stringBuffer
    class(StreamUtil), pointer :: jtemp1
    class(StreamUtil), pointer :: jtemp2
    class(BlisketServletUtil), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    class(StdUtil), pointer :: jtemp5
    class(AuthenticationHelperFactory), pointer :: jtemp6
    class(AuthenticationHelperUtil), pointer :: jtemp7
    class(CloudStreamUtil), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(CommonSeps), pointer :: jtemp10
    class(StreamUtil), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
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
            j_requestPath = j_request%jm_getRequestURI_0()
            if (.false.) then
                call j_response%jm_sendError_1(HttpServletResponse_jstatic_SC_NOT_FOUND())
                return
            end if
            j_beginIndex = JR_indexOf(j_requestPath, this%f_DOWNLOAD)
            jtemp4 => StringUtil_jm_getInstance_0()
            j_filePath = jtemp4%f_EMPTY_STRING
            if ((j_beginIndex >= 0)) then
                j_filePath = JR_substring(j_requestPath, (j_beginIndex + len(this%f_DOWNLOAD)))
            else
                call j_response%jm_sendError_1(HttpServletResponse_jstatic_SC_NOT_FOUND())
            end if
            j_file => AbFile_jm_createAbFile_1((URLGLOBALS_jm_getWebappPath_0() // j_filePath))
            if ((.not. j_file%jm_exists_0())) then
                call j_response%jm_sendError_1(HttpServletResponse_jstatic_SC_NOT_FOUND())
                return
            end if
            jtemp5 => StdUtil_jm_getInstance_0()
            j_hashMap => jtemp5%jm_createHashMap_0()
            jtemp6 => AuthenticationHelperFactory_jnew_0()
            j_authenticationHelper => AuthenticationHelper_jcast(jtemp6%jm_getInstance_2(j_hashMap, j_request))
            if (j_authenticationHelper%jm_isAuthenticated_0()) then
                jtemp7 => AuthenticationHelperUtil_jm_getInstance_0()
                if (jtemp7%jm_isAuthorized_2(j_authenticationHelper, j_filePath)) then
                    jtemp8 => CloudStreamUtil_jm_getInstance_0()
                    j_inputStream => jtemp8%jm_getFile_1(j_file)
                    jtemp9 => this%jm_getServletContext_0()
                    j_contentType = jtemp9%jm_getMimeType_1(j_file%jm_getName_0())
                    if (.false.) then
                        j_contentType = 'application/octet-stream'
                    end if
                    call j_response%jm_reset_0()
                    call j_response%jm_setBufferSize_1(this%f_DEFAULT_BUFFER_SIZE)
                    call j_response%jm_setContentType_1(j_contentType)
                    call j_response%jm_setHeader_2('Content-Length', JR_intString(j_file%jm_length_0()))
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('attachment; filename=\"'))
                    jdiscardRef => j_stringBuffer%jm_append_1(j_file%jm_getName_0())
                    jtemp10 => CommonSeps_jm_getInstance_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp10%f_QUOTE)
                    call j_response%jm_setHeader_2('Content-Disposition', j_stringBuffer%jm_toString_0())
                    jtemp11 => StreamUtil_jm_getInstance_0()
                    jdiscardRef => jtemp11%jm_get_3(j_inputStream, j_response%jm_getOutputStream_0(), JR_newIntArray(16348))
                else
                    call j_response%jm_sendError_2(HttpServletResponse_jstatic_SC_UNAUTHORIZED(), 'You are not Authorized')
                end if
            else
                call j_response%jm_sendError_2(HttpServletResponse_jstatic_SC_UNAUTHORIZED(), 'Please Login')
            end if
            jtemp1 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp1%jm_close_1(j_response%jm_getOutputStream_0())
            jtemp2 => StreamUtil_jm_getInstance_0()
            if ((.not. jtemp2%jm_close_1(j_inputStream))) then
                continue
            end if
  end subroutine

  recursive subroutine DownloadFileServlet_jm_doGet_2(this, j_request, j_response)
    class(DownloadFileServlet), target :: this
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

  recursive subroutine DownloadFileServlet_jm_doPost_2(this, j_request, j_response)
    class(DownloadFileServlet), target :: this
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

  recursive function DownloadFileServlet_jm_getServletInfo_0(this) result(jresult)
    class(DownloadFileServlet), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Serves Up Cloud Files'
        return
  end function
end module DownloadFileServlet_m

function DownloadFileServlet_jnew_0_jext() result(this)
  use DownloadFileServlet_m, only: JObject, DownloadFileServlet_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => DownloadFileServlet_jnew_0()
end function

