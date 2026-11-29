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
! package org.allbinary.business.init.db
module DatabaseConnectionInfoInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: DatabaseConnectionInfoInterface
  contains
    procedure :: jm_getUrl_0 => DatabaseConnectionInfoInterface_jm_getUrl_0
    procedure :: jm_getJdbcDriver_0 => DatabaseConnectionInfoInterface_jm_getJdbcDriver_0
    procedure :: jm_getName_0 => DatabaseConnectionInfoInterface_jm_getName_0
    procedure :: jm_getUserName_0 => DatabaseConnectionInfoInterface_jm_getUserName_0
    procedure :: jm_getPassword_0 => DatabaseConnectionInfoInterface_jm_getPassword_0
    procedure :: jm_getHost_0 => DatabaseConnectionInfoInterface_jm_getHost_0
    procedure :: jm_getSchema_0 => DatabaseConnectionInfoInterface_jm_getSchema_0
    procedure :: jm_getServer_0 => DatabaseConnectionInfoInterface_jm_getServer_0
    procedure :: jm_getPort_0 => DatabaseConnectionInfoInterface_jm_getPort_0
    procedure :: jm_setJdbcDriver_1 => DatabaseConnectionInfoInterface_jm_setJdbcDriver_1
    procedure :: jm_setName_1 => DatabaseConnectionInfoInterface_jm_setName_1
    procedure :: jm_setUserName_1 => DatabaseConnectionInfoInterface_jm_setUserName_1
    procedure :: jm_setPassword_1 => DatabaseConnectionInfoInterface_jm_setPassword_1
    procedure :: jm_setSchema_1 => DatabaseConnectionInfoInterface_jm_setSchema_1
    procedure :: jm_setServer_1 => DatabaseConnectionInfoInterface_jm_setServer_1
    procedure :: jm_setPort_1 => DatabaseConnectionInfoInterface_jm_setPort_1
    procedure :: jm_getUserNameKey_0 => DatabaseConnectionInfoInterface_jm_getUserNameKey_0
    procedure :: jm_getPasswordKey_0 => DatabaseConnectionInfoInterface_jm_getPasswordKey_0
  end type


contains

  function DatabaseConnectionInfoInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DatabaseConnectionInfoInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DatabaseConnectionInfoInterface)
      jresult => object
    end select
  end function

  function DatabaseConnectionInfoInterface_jnew_0() result(this)
    class(DatabaseConnectionInfoInterface), pointer :: this
    allocate(this)
    this%jclass = 'DatabaseConnectionInfoInterface'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getUrl_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getUrl'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getJdbcDriver_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getJdbcDriver'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getName_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getName'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getUserName_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getUserName'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getPassword_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getPassword'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getHost_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getHost'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getSchema_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getSchema'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getServer_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getServer'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getPort_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getPort'
  end function

  recursive subroutine DatabaseConnectionInfoInterface_jm_setJdbcDriver_1(this, j_value)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.setJdbcDriver'
  end subroutine

  recursive subroutine DatabaseConnectionInfoInterface_jm_setName_1(this, j_value)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.setName'
  end subroutine

  recursive subroutine DatabaseConnectionInfoInterface_jm_setUserName_1(this, j_value)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.setUserName'
  end subroutine

  recursive subroutine DatabaseConnectionInfoInterface_jm_setPassword_1(this, j_value)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.setPassword'
  end subroutine

  recursive subroutine DatabaseConnectionInfoInterface_jm_setSchema_1(this, j_value)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.setSchema'
  end subroutine

  recursive subroutine DatabaseConnectionInfoInterface_jm_setServer_1(this, j_value)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.setServer'
  end subroutine

  recursive subroutine DatabaseConnectionInfoInterface_jm_setPort_1(this, j_value)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.setPort'
  end subroutine

  recursive function DatabaseConnectionInfoInterface_jm_getUserNameKey_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getUserNameKey'
  end function

  recursive function DatabaseConnectionInfoInterface_jm_getPasswordKey_0(this) result(jresult)
    class(DatabaseConnectionInfoInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DatabaseConnectionInfoInterface.getPasswordKey'
  end function
end module DatabaseConnectionInfoInterface_m

