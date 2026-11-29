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
! package org.allbinary.logic.communication.ftp.configuration
module FtpConfigurationData_m
  use JR_m
  implicit none

  type, extends(JObject) :: FtpConfigurationData
  end type

  character(len=:), allocatable, save :: FtpConfigurationData_jcell_NAME
  logical, save :: FtpConfigurationData_jset_NAME = .false.
  character(len=:), allocatable, save :: FtpConfigurationData_jcell_SERVER
  logical, save :: FtpConfigurationData_jset_SERVER = .false.
  character(len=:), allocatable, save :: FtpConfigurationData_jcell_PATH
  logical, save :: FtpConfigurationData_jset_PATH = .false.
  character(len=:), allocatable, save :: FtpConfigurationData_jcell_USERNAME
  logical, save :: FtpConfigurationData_jset_USERNAME = .false.
  character(len=:), allocatable, save :: FtpConfigurationData_jcell_PASSWORD
  logical, save :: FtpConfigurationData_jset_PASSWORD = .false.

contains

  function FtpConfigurationData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FtpConfigurationData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FtpConfigurationData)
      jresult => object
    end select
  end function

  function FtpConfigurationData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FtpConfigurationData_jset_NAME) then
      FtpConfigurationData_jset_NAME = .true.
      FtpConfigurationData_jcell_NAME = 'FTP_NAME'
    end if
    jresult = FtpConfigurationData_jcell_NAME
  end function

  subroutine FtpConfigurationData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    FtpConfigurationData_jset_NAME = .true.
    FtpConfigurationData_jcell_NAME = jvalue
  end subroutine

  function FtpConfigurationData_jstatic_SERVER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FtpConfigurationData_jset_SERVER) then
      FtpConfigurationData_jset_SERVER = .true.
      FtpConfigurationData_jcell_SERVER = 'FTP_SERVER'
    end if
    jresult = FtpConfigurationData_jcell_SERVER
  end function

  subroutine FtpConfigurationData_jsetstatic_SERVER(jvalue)
    character(len=*), intent(in) :: jvalue
    FtpConfigurationData_jset_SERVER = .true.
    FtpConfigurationData_jcell_SERVER = jvalue
  end subroutine

  function FtpConfigurationData_jstatic_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FtpConfigurationData_jset_PATH) then
      FtpConfigurationData_jset_PATH = .true.
      FtpConfigurationData_jcell_PATH = 'FTP_PATH'
    end if
    jresult = FtpConfigurationData_jcell_PATH
  end function

  subroutine FtpConfigurationData_jsetstatic_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    FtpConfigurationData_jset_PATH = .true.
    FtpConfigurationData_jcell_PATH = jvalue
  end subroutine

  function FtpConfigurationData_jstatic_USERNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FtpConfigurationData_jset_USERNAME) then
      FtpConfigurationData_jset_USERNAME = .true.
      FtpConfigurationData_jcell_USERNAME = 'FTP_USERNAME'
    end if
    jresult = FtpConfigurationData_jcell_USERNAME
  end function

  subroutine FtpConfigurationData_jsetstatic_USERNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    FtpConfigurationData_jset_USERNAME = .true.
    FtpConfigurationData_jcell_USERNAME = jvalue
  end subroutine

  function FtpConfigurationData_jstatic_PASSWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. FtpConfigurationData_jset_PASSWORD) then
      FtpConfigurationData_jset_PASSWORD = .true.
      FtpConfigurationData_jcell_PASSWORD = 'FTP_PASSWORD'
    end if
    jresult = FtpConfigurationData_jcell_PASSWORD
  end function

  subroutine FtpConfigurationData_jsetstatic_PASSWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    FtpConfigurationData_jset_PASSWORD = .true.
    FtpConfigurationData_jcell_PASSWORD = jvalue
  end subroutine

  recursive function FtpConfigurationData_jnew_0() result(this)
    class(FtpConfigurationData), pointer :: this
    allocate(this)
    this%jclass = 'FtpConfigurationData'
        continue
  end function
end module FtpConfigurationData_m

