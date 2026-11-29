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
module FtpConfiguration_m
  use JR_m
  use HashMap_m
  use FtpConfigurationInterface_m
  use FtpConfigurationData_m
  implicit none

  type, extends(FtpConfigurationInterface) :: FtpConfiguration
    character(len=:), allocatable :: f_ftpServer
    character(len=:), allocatable :: f_ftpPath
    character(len=:), allocatable :: f_ftpUserName
    character(len=:), allocatable :: f_ftpPassword
  contains
    procedure :: jm_getServer_0 => FtpConfiguration_jm_getServer_0
    procedure :: jm_getPath_0 => FtpConfiguration_jm_getPath_0
    procedure :: jm_getUserName_0 => FtpConfiguration_jm_getUserName_0
    procedure :: jm_getPassword_0 => FtpConfiguration_jm_getPassword_0
    procedure :: jm_setServer_1 => FtpConfiguration_jm_setServer_1
    procedure :: jm_setPath_1 => FtpConfiguration_jm_setPath_1
    procedure :: jm_setUserName_1 => FtpConfiguration_jm_setUserName_1
    procedure :: jm_setPassword_1 => FtpConfiguration_jm_setPassword_1
  end type


contains

  function FtpConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FtpConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FtpConfiguration)
      jresult => object
    end select
  end function

  recursive function FtpConfiguration_jnew_0() result(this)
    class(FtpConfiguration), pointer :: this
    allocate(this)
    this%jclass = 'FtpConfiguration'
    this%f_ftpServer = ''
    this%f_ftpPath = ''
    this%f_ftpUserName = ''
    this%f_ftpPassword = ''
    
    
    
    
        continue
  end function

  recursive function FtpConfiguration_jnew_1(j_hashMap) result(this)
    class(HashMap), target, optional :: j_hashMap
    class(FtpConfiguration), pointer :: this
    allocate(this)
    this%jclass = 'FtpConfiguration'
    this%f_ftpServer = ''
    this%f_ftpPath = ''
    this%f_ftpUserName = ''
    this%f_ftpPassword = ''
    
    
    
    
        this%f_ftpServer = JR_toString(j_hashMap%jm_get_1(FtpConfigurationData_jstatic_SERVER()))
        this%f_ftpPath = JR_toString(j_hashMap%jm_get_1(FtpConfigurationData_jstatic_PATH()))
        this%f_ftpUserName = JR_toString(j_hashMap%jm_get_1(FtpConfigurationData_jstatic_USERNAME()))
        this%f_ftpPassword = JR_toString(j_hashMap%jm_get_1(FtpConfigurationData_jstatic_PASSWORD()))
  end function

  recursive function FtpConfiguration_jm_getServer_0(this) result(jresult)
    class(FtpConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpServer
        return
  end function

  recursive function FtpConfiguration_jm_getPath_0(this) result(jresult)
    class(FtpConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpPath
        return
  end function

  recursive function FtpConfiguration_jm_getUserName_0(this) result(jresult)
    class(FtpConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpUserName
        return
  end function

  recursive function FtpConfiguration_jm_getPassword_0(this) result(jresult)
    class(FtpConfiguration), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_ftpPassword
        return
  end function

  recursive subroutine FtpConfiguration_jm_setServer_1(this, j_value)
    class(FtpConfiguration), target :: this
    character(len=*), intent(in) :: j_value
        this%f_ftpServer = j_value
  end subroutine

  recursive subroutine FtpConfiguration_jm_setPath_1(this, j_value)
    class(FtpConfiguration), target :: this
    character(len=*), intent(in) :: j_value
        this%f_ftpPath = j_value
  end subroutine

  recursive subroutine FtpConfiguration_jm_setUserName_1(this, j_value)
    class(FtpConfiguration), target :: this
    character(len=*), intent(in) :: j_value
        this%f_ftpUserName = j_value
  end subroutine

  recursive subroutine FtpConfiguration_jm_setPassword_1(this, j_value)
    class(FtpConfiguration), target :: this
    character(len=*), intent(in) :: j_value
        this%f_ftpPassword = j_value
  end subroutine
end module FtpConfiguration_m

