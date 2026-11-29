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
module FtpConfigurationInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: FtpConfigurationInterface
  contains
    procedure :: jm_getServer_0 => FtpConfigurationInterface_jm_getServer_0
    procedure :: jm_getPath_0 => FtpConfigurationInterface_jm_getPath_0
    procedure :: jm_getUserName_0 => FtpConfigurationInterface_jm_getUserName_0
    procedure :: jm_getPassword_0 => FtpConfigurationInterface_jm_getPassword_0
    procedure :: jm_setServer_1 => FtpConfigurationInterface_jm_setServer_1
    procedure :: jm_setPath_1 => FtpConfigurationInterface_jm_setPath_1
    procedure :: jm_setUserName_1 => FtpConfigurationInterface_jm_setUserName_1
    procedure :: jm_setPassword_1 => FtpConfigurationInterface_jm_setPassword_1
  end type


contains

  function FtpConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FtpConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FtpConfigurationInterface)
      jresult => object
    end select
  end function

  function FtpConfigurationInterface_jnew_0() result(this)
    class(FtpConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'FtpConfigurationInterface'
  end function

  recursive function FtpConfigurationInterface_jm_getServer_0(this) result(jresult)
    class(FtpConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: FtpConfigurationInterface.getServer'
  end function

  recursive function FtpConfigurationInterface_jm_getPath_0(this) result(jresult)
    class(FtpConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: FtpConfigurationInterface.getPath'
  end function

  recursive function FtpConfigurationInterface_jm_getUserName_0(this) result(jresult)
    class(FtpConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: FtpConfigurationInterface.getUserName'
  end function

  recursive function FtpConfigurationInterface_jm_getPassword_0(this) result(jresult)
    class(FtpConfigurationInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: FtpConfigurationInterface.getPassword'
  end function

  recursive subroutine FtpConfigurationInterface_jm_setServer_1(this, j_value)
    class(FtpConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: FtpConfigurationInterface.setServer'
  end subroutine

  recursive subroutine FtpConfigurationInterface_jm_setPath_1(this, j_value)
    class(FtpConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: FtpConfigurationInterface.setPath'
  end subroutine

  recursive subroutine FtpConfigurationInterface_jm_setUserName_1(this, j_value)
    class(FtpConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: FtpConfigurationInterface.setUserName'
  end subroutine

  recursive subroutine FtpConfigurationInterface_jm_setPassword_1(this, j_value)
    class(FtpConfigurationInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: FtpConfigurationInterface.setPassword'
  end subroutine
end module FtpConfigurationInterface_m

