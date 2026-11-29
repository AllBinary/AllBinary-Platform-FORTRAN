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
module UploadFileServlet_m
  use JR_m
  use IOException_m
  use InputStream_m
  use HashMap_m
  use AuthenticationHelper_m
  use AuthenticationHelperFactory_m
  use AuthenticationHelperUtil_m
  use URLGLOBALS_m
  use StdUtil_m
  use FileUploadData_m
  use HttpFileUploadUtil_m
  use HttpRequestUtil_m
  use MultipartRequestParams_m
  use LogUtil_m
  use AbFileOutputStream_m
  use StreamUtil_m
  use AbFile_m
  use StringMaker_m
  use BlisketServletUtil_m
  use CommonStrings_m
  use FileItem_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpServlet) :: UploadFileServlet
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(HashMap), pointer :: f_requestHashMap => null()
    character(len=:), allocatable :: f_fileName
  contains
    procedure :: jm_processRequest_2 => UploadFileServlet_jm_processRequest_2
    procedure :: jm_saveFile_1 => UploadFileServlet_jm_saveFile_1
    procedure :: jm_doGet_2 => UploadFileServlet_jm_doGet_2
    procedure :: jm_doPost_2 => UploadFileServlet_jm_doPost_2
    procedure :: jm_getServletInfo_0 => UploadFileServlet_jm_getServletInfo_0
  end type


contains

  function UploadFileServlet_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UploadFileServlet), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UploadFileServlet)
      jresult => object
    end select
  end function

  function UploadFileServlet_jnew_0() result(this)
    class(UploadFileServlet), pointer :: this
    allocate(this)
    this%jclass = 'UploadFileServlet'
    this%f_fileName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
  end function

  recursive subroutine UploadFileServlet_jm_processRequest_2(this, j_request, j_response)
    class(UploadFileServlet), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(HttpServletResponse), target, optional :: j_response
    logical :: j_isError
    class(InputStream), pointer :: j_inputStream
    character(len=:), allocatable :: j_filePath
    class(HashMap), pointer :: j_hashMap
    class(AuthenticationHelper), pointer :: j_authenticationHelper
    class(StreamUtil), pointer :: jtemp1
    class(StreamUtil), pointer :: jtemp2
    class(BlisketServletUtil), pointer :: jtemp3
    class(MultipartRequestParams), pointer :: jtemp4
    class(FileUploadData), pointer :: jtemp5
    class(StdUtil), pointer :: jtemp6
    class(AuthenticationHelperFactory), pointer :: jtemp7
    class(AuthenticationHelperUtil), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_isError = .false.
        j_inputStream => null()
        continue ! try
            jtemp3 => BlisketServletUtil_jm_getInstance_0()
            call jtemp3%jm_init_1(j_request)
            jtemp4 => MultipartRequestParams_jnew_1(j_request)
            this%f_requestHashMap => jtemp4%jm_toHashMap_0()
            jtemp5 => FileUploadData_jm_getInstance_0()
            j_filePath = JR_toString(this%f_requestHashMap%jm_get_1(jtemp5%f_UPLOAD_TO_FILE_PATH))
            if (.false.) then
                j_isError = .true.
                call j_response%jm_sendError_1(HttpServletResponse_jstatic_SC_NOT_FOUND())
                return
            end if
            jtemp6 => StdUtil_jm_getInstance_0()
            j_hashMap => jtemp6%jm_createHashMap_0()
            jtemp7 => AuthenticationHelperFactory_jnew_0()
            j_authenticationHelper => AuthenticationHelper_jcast(jtemp7%jm_getInstance_2(j_hashMap, j_request))
            if (j_authenticationHelper%jm_isAuthenticated_0()) then
                jtemp8 => AuthenticationHelperUtil_jm_getInstance_0()
                if (jtemp8%jm_isAuthorized_2(j_authenticationHelper, j_filePath)) then
                    call this%jm_saveFile_1(j_filePath)
                    call j_response%jm_setContentType_1('text/plain')
                    jtemp9 => j_response%jm_getOutputStream_0()
                    call jtemp9%jm_write_1b(JR_getBytes('OK!'))
                else
                    j_isError = .true.
                    call j_response%jm_sendError_2(HttpServletResponse_jstatic_SC_UNAUTHORIZED(), 'You are not Authorized')
                end if
            else
                j_isError = .true.
                call j_response%jm_sendError_2(HttpServletResponse_jstatic_SC_UNAUTHORIZED(), 'Please Login')
            end if
            if ((.not. j_isError)) then
                jtemp1 => StreamUtil_jm_getInstance_0()
                jdiscardBoolean = jtemp1%jm_close_1(j_response%jm_getOutputStream_0())
            end if
            jtemp2 => StreamUtil_jm_getInstance_0()
            if ((.not. jtemp2%jm_close_1(j_inputStream))) then
                continue
            end if
  end subroutine

  recursive subroutine UploadFileServlet_jm_saveFile_1(this, j_filePath_jin)
    class(UploadFileServlet), target :: this
    character(len=*), intent(in) :: j_filePath_jin
    character(len=:), allocatable :: j_filePath
    class(AbFileOutputStream), pointer :: j_fileOutputStream
    class(FileItem), pointer :: j_fileItem
    class(AbFile), pointer :: j_file
    class(StringMaker), pointer :: j_stringBuffer
    integer(4), allocatable :: j_byteArray(:)
    class(FileUploadData), pointer :: jtemp11
    class(HttpRequestUtil), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    logical :: jsc_N74761
    logical :: jsc_N74878
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_filePath = j_filePath_jin
        j_fileOutputStream => null()
        continue ! try
            jtemp11 => FileUploadData_jm_getInstance_0()
            j_fileItem => FileItem_jcast(this%f_requestHashMap%jm_get_1(jtemp11%f_FILE_DATA))
            jsc_N74761 = associated(j_fileItem)
            if (jsc_N74761) then
                jsc_N74761 = (j_fileItem%jm_getSize_0() > 1)
            end if
            if (jsc_N74761) then
                jtemp12 => HttpRequestUtil_jm_getInstance_0()
                this%f_fileName = jtemp12%jm_generateFileName_1(j_fileItem%jm_getName_0())
                jsc_N74878 = JR_endsWith(j_filePath, '/')
                if (.not. jsc_N74878) then
                    jsc_N74878 = JR_endsWith(j_filePath, JR_unescape('\\'))
                end if
                if (jsc_N74878) then
                    j_filePath = (j_filePath // this%f_fileName)
                end if
                j_file => AbFile_jm_createAbFile_1((URLGLOBALS_jm_getWebappPath_0() // j_filePath))
                associate (jstatic_N75070 => LogConfigTypes_jstatic_LOGGING())
                jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75070%jm_contains_1(jtemp13%f_HTTPREQUEST)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('Uploaded File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_fileName)
                    jdiscardRef => j_stringBuffer%jm_append_1(' New File: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_file%jm_getPath_0())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'saveFile()')
                end if
                end associate
                call HttpFileUploadUtil_jm_log_1(j_fileItem)
                j_byteArray = JR_unboxIntArray(j_fileItem%jm_get_0())
                if (j_file%jm_isFile_0()) then
                    jdiscardBoolean = j_file%jm_delete_0()
                    jdiscardBoolean = j_file%jm_createNewFile_0()
                end if
                j_fileOutputStream => AbFileOutputStream_jm_createFromAbFile_1(j_file)
                call j_fileOutputStream%jm_write_1b(j_byteArray)
            end if
            if (associated(j_fileOutputStream)) then
                call j_fileOutputStream%jm_close_0()
            end if
  end subroutine

  recursive subroutine UploadFileServlet_jm_doGet_2(this, j_request, j_response)
    class(UploadFileServlet), target :: this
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

  recursive subroutine UploadFileServlet_jm_doPost_2(this, j_request, j_response)
    class(UploadFileServlet), target :: this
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

  recursive function UploadFileServlet_jm_getServletInfo_0(this) result(jresult)
    class(UploadFileServlet), target :: this
    character(len=:), allocatable :: jresult
        jresult = 'Upload Cloud Files'
        return
  end function
end module UploadFileServlet_m

function UploadFileServlet_jnew_0_jext() result(this)
  use UploadFileServlet_m, only: JObject, UploadFileServlet_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UploadFileServlet_jnew_0()
end function

