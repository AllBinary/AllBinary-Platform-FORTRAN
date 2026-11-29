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
module AbeHttpRequestInfoData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AbeHttpRequestInfoData
    character(len=:), allocatable :: f_HTTP_USER_AGENT
    character(len=:), allocatable :: f_REMOTE_ADDRESS
    character(len=:), allocatable :: f_REMOTE_HOST
    character(len=:), allocatable :: f_REMOTE_HOST_BY_ADDRESS
    character(len=:), allocatable :: f_REMOTE_PORT
    character(len=:), allocatable :: f_REQUEST_FILE_PATH
  end type

  class(AbeHttpRequestInfoData), pointer, save :: AbeHttpRequestInfoData_jcell_instance => null()
  logical, save :: AbeHttpRequestInfoData_jset_instance = .false.

contains

  function AbeHttpRequestInfoData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeHttpRequestInfoData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeHttpRequestInfoData)
      jresult => object
    end select
  end function

  function AbeHttpRequestInfoData_jstatic_instance() result(jresult)
    class(AbeHttpRequestInfoData), pointer :: jresult
    if (.not. AbeHttpRequestInfoData_jset_instance) then
      AbeHttpRequestInfoData_jset_instance = .true.
      AbeHttpRequestInfoData_jcell_instance => AbeHttpRequestInfoData_jnew_0()
    end if
    jresult => AbeHttpRequestInfoData_jcell_instance
  end function

  subroutine AbeHttpRequestInfoData_jsetstatic_instance(jvalue)
    class(AbeHttpRequestInfoData), target, optional :: jvalue
    AbeHttpRequestInfoData_jset_instance = .true.
    if (present(jvalue)) then
      AbeHttpRequestInfoData_jcell_instance => jvalue
    else
      AbeHttpRequestInfoData_jcell_instance => null()
    end if
  end subroutine

  recursive function AbeHttpRequestInfoData_jnew_0() result(this)
    class(AbeHttpRequestInfoData), pointer :: this
    allocate(this)
    this%jclass = 'AbeHttpRequestInfoData'
    this%f_HTTP_USER_AGENT = ''
    this%f_REMOTE_ADDRESS = ''
    this%f_REMOTE_HOST = ''
    this%f_REMOTE_HOST_BY_ADDRESS = ''
    this%f_REMOTE_PORT = ''
    this%f_REQUEST_FILE_PATH = ''
    this%f_HTTP_USER_AGENT = 'HTTP_USER_AGENT'
    this%f_REMOTE_ADDRESS = 'REMOTE_ADDRESS'
    this%f_REMOTE_HOST = 'REMOTE_HOST'
    this%f_REMOTE_HOST_BY_ADDRESS = 'REMOTE_HOST_BY_ADDRESS'
    this%f_REMOTE_PORT = 'REMOTE_PORT'
    this%f_REQUEST_FILE_PATH = 'REQUEST_FILE_PATH'
        continue
  end function

  recursive function AbeHttpRequestInfoData_jm_getInstance_0() result(jresult)
    class(AbeHttpRequestInfoData), pointer :: jresult
        jresult => AbeHttpRequestInfoData_jstatic_instance()
        return
  end function
end module AbeHttpRequestInfoData_m

