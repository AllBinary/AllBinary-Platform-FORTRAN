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
! package org.allbinary.business.user
module UserInterface_m
  use JR_m
  use HashMap_m
  use UserConfigurationInterface_m
  use UserRole_m
  use TableMappingInterface_m
  use WeblisketSessionInterface_m
  use ValidationInterface_m
  use Boolean_m
  implicit none

  type, extends(TableMappingInterface) :: UserInterface
  contains
    procedure :: jm_setUserName_1 => UserInterface_jm_setUserName_1
    procedure :: jm_setPrefixName_1 => UserInterface_jm_setPrefixName_1
    procedure :: jm_setFirstName_1 => UserInterface_jm_setFirstName_1
    procedure :: jm_setLastName_1 => UserInterface_jm_setLastName_1
    procedure :: jm_setMiddleName_1 => UserInterface_jm_setMiddleName_1
    procedure :: jm_setSuffixName_1 => UserInterface_jm_setSuffixName_1
    procedure :: jm_setCompany_1 => UserInterface_jm_setCompany_1
    procedure :: jm_setPositionAtCompany_1 => UserInterface_jm_setPositionAtCompany_1
    procedure :: jm_setMainEmail_1 => UserInterface_jm_setMainEmail_1
    procedure :: jm_setSecondaryEmail_1 => UserInterface_jm_setSecondaryEmail_1
    procedure :: jm_setHomePhone_1 => UserInterface_jm_setHomePhone_1
    procedure :: jm_setCellPhone_1 => UserInterface_jm_setCellPhone_1
    procedure :: jm_setWorkPhone_1 => UserInterface_jm_setWorkPhone_1
    procedure :: jm_setOtherContact_1 => UserInterface_jm_setOtherContact_1
    procedure :: jm_setElectronicContact_1 => UserInterface_jm_setElectronicContact_1
    procedure :: jm_setFax_1 => UserInterface_jm_setFax_1
    procedure :: jm_setRole_1 => UserInterface_jm_setRole_1
    procedure :: jm_setEncryption_1 => UserInterface_jm_setEncryption_1
    procedure :: jm_setSecret_1 => UserInterface_jm_setSecret_1
    procedure :: jm_setPassword_1 => UserInterface_jm_setPassword_1
    procedure :: jm_setPermissions_1 => UserInterface_jm_setPermissions_1
    procedure :: jm_enable_0 => UserInterface_jm_enable_0
    procedure :: jm_setEnable_1 => UserInterface_jm_setEnable_1
    procedure :: jm_getUserName_0 => UserInterface_jm_getUserName_0
    procedure :: jm_getPrefixName_0 => UserInterface_jm_getPrefixName_0
    procedure :: jm_getFirstName_0 => UserInterface_jm_getFirstName_0
    procedure :: jm_getLastName_0 => UserInterface_jm_getLastName_0
    procedure :: jm_getMiddleName_0 => UserInterface_jm_getMiddleName_0
    procedure :: jm_getSuffixName_0 => UserInterface_jm_getSuffixName_0
    procedure :: jm_getCompany_0 => UserInterface_jm_getCompany_0
    procedure :: jm_getPositionAtCompany_0 => UserInterface_jm_getPositionAtCompany_0
    procedure :: jm_getMainEmail_0 => UserInterface_jm_getMainEmail_0
    procedure :: jm_getSecondaryEmail_0 => UserInterface_jm_getSecondaryEmail_0
    procedure :: jm_getHomePhone_0 => UserInterface_jm_getHomePhone_0
    procedure :: jm_getCellPhone_0 => UserInterface_jm_getCellPhone_0
    procedure :: jm_getWorkPhone_0 => UserInterface_jm_getWorkPhone_0
    procedure :: jm_getOtherContact_0 => UserInterface_jm_getOtherContact_0
    procedure :: jm_getElectronicContact_0 => UserInterface_jm_getElectronicContact_0
    procedure :: jm_getFax_0 => UserInterface_jm_getFax_0
    procedure :: jm_getRole_0 => UserInterface_jm_getRole_0
    procedure :: jm_getEncryption_0 => UserInterface_jm_getEncryption_0
    procedure :: jm_getSecret_0 => UserInterface_jm_getSecret_0
    procedure :: jm_getPassword_0 => UserInterface_jm_getPassword_0
    procedure :: jm_getPermissions_0 => UserInterface_jm_getPermissions_0
    procedure :: jm_getUserConfigurationInterface_0 => UserInterface_jm_getUserConfigurationInterface_0
    procedure :: jm_setUserConfigurationInterface_1 => UserInterface_jm_setUserConfigurationInterface_1
    procedure :: jm_toPasswordHashMap_0 => UserInterface_jm_toPasswordHashMap_0
    procedure :: jm_validateSession_1 => UserInterface_jm_validateSession_1
    procedure :: jm_updateSession_1 => UserInterface_jm_updateSession_1
    procedure :: jm_isSessionValid_0 => UserInterface_jm_isSessionValid_0
  end type


contains

  function UserInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserInterface)
      jresult => object
    end select
  end function

  function UserInterface_jnew_0() result(this)
    class(UserInterface), pointer :: this
    allocate(this)
    this%jclass = 'UserInterface'
  end function

  recursive subroutine UserInterface_jm_setUserName_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setUserName'
  end subroutine

  recursive subroutine UserInterface_jm_setPrefixName_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setPrefixName'
  end subroutine

  recursive subroutine UserInterface_jm_setFirstName_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setFirstName'
  end subroutine

  recursive subroutine UserInterface_jm_setLastName_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setLastName'
  end subroutine

  recursive subroutine UserInterface_jm_setMiddleName_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setMiddleName'
  end subroutine

  recursive subroutine UserInterface_jm_setSuffixName_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setSuffixName'
  end subroutine

  recursive subroutine UserInterface_jm_setCompany_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setCompany'
  end subroutine

  recursive subroutine UserInterface_jm_setPositionAtCompany_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setPositionAtCompany'
  end subroutine

  recursive subroutine UserInterface_jm_setMainEmail_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setMainEmail'
  end subroutine

  recursive subroutine UserInterface_jm_setSecondaryEmail_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setSecondaryEmail'
  end subroutine

  recursive subroutine UserInterface_jm_setHomePhone_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setHomePhone'
  end subroutine

  recursive subroutine UserInterface_jm_setCellPhone_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setCellPhone'
  end subroutine

  recursive subroutine UserInterface_jm_setWorkPhone_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setWorkPhone'
  end subroutine

  recursive subroutine UserInterface_jm_setOtherContact_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setOtherContact'
  end subroutine

  recursive subroutine UserInterface_jm_setElectronicContact_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setElectronicContact'
  end subroutine

  recursive subroutine UserInterface_jm_setFax_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setFax'
  end subroutine

  recursive subroutine UserInterface_jm_setRole_1(this, j_aRole)
    class(UserInterface), target :: this
    class(UserRole), target, optional :: j_aRole
    error stop 'AbstractMethodError: UserInterface.setRole'
  end subroutine

  recursive subroutine UserInterface_jm_setEncryption_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setEncryption'
  end subroutine

  recursive subroutine UserInterface_jm_setSecret_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setSecret'
  end subroutine

  recursive subroutine UserInterface_jm_setPassword_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setPassword'
  end subroutine

  recursive subroutine UserInterface_jm_setPermissions_1(this, j_value)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_value
    error stop 'AbstractMethodError: UserInterface.setPermissions'
  end subroutine

  recursive subroutine UserInterface_jm_enable_0(this)
    class(UserInterface), target :: this
    error stop 'AbstractMethodError: UserInterface.enable'
  end subroutine

  recursive subroutine UserInterface_jm_setEnable_1(this, j_enable)
    class(UserInterface), target :: this
    character(len=*), intent(in) :: j_enable
    error stop 'AbstractMethodError: UserInterface.setEnable'
  end subroutine

  recursive function UserInterface_jm_getUserName_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getUserName'
  end function

  recursive function UserInterface_jm_getPrefixName_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getPrefixName'
  end function

  recursive function UserInterface_jm_getFirstName_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getFirstName'
  end function

  recursive function UserInterface_jm_getLastName_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getLastName'
  end function

  recursive function UserInterface_jm_getMiddleName_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getMiddleName'
  end function

  recursive function UserInterface_jm_getSuffixName_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getSuffixName'
  end function

  recursive function UserInterface_jm_getCompany_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getCompany'
  end function

  recursive function UserInterface_jm_getPositionAtCompany_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getPositionAtCompany'
  end function

  recursive function UserInterface_jm_getMainEmail_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getMainEmail'
  end function

  recursive function UserInterface_jm_getSecondaryEmail_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getSecondaryEmail'
  end function

  recursive function UserInterface_jm_getHomePhone_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getHomePhone'
  end function

  recursive function UserInterface_jm_getCellPhone_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getCellPhone'
  end function

  recursive function UserInterface_jm_getWorkPhone_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getWorkPhone'
  end function

  recursive function UserInterface_jm_getOtherContact_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getOtherContact'
  end function

  recursive function UserInterface_jm_getElectronicContact_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getElectronicContact'
  end function

  recursive function UserInterface_jm_getFax_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getFax'
  end function

  recursive function UserInterface_jm_getRole_0(this) result(jresult)
    class(UserInterface), target :: this
    class(UserRole), pointer :: jresult
    error stop 'AbstractMethodError: UserInterface.getRole'
  end function

  recursive function UserInterface_jm_getEncryption_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getEncryption'
  end function

  recursive function UserInterface_jm_getSecret_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getSecret'
  end function

  recursive function UserInterface_jm_getPassword_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getPassword'
  end function

  recursive function UserInterface_jm_getPermissions_0(this) result(jresult)
    class(UserInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: UserInterface.getPermissions'
  end function

  recursive function UserInterface_jm_getUserConfigurationInterface_0(this) result(jresult)
    class(UserInterface), target :: this
    class(UserConfigurationInterface), pointer :: jresult
    error stop 'AbstractMethodError: UserInterface.getUserConfigurationInterface'
  end function

  recursive subroutine UserInterface_jm_setUserConfigurationInterface_1(this, j_userConfigurationInterface)
    class(UserInterface), target :: this
    class(UserConfigurationInterface), target, optional :: j_userConfigurationInterface
    error stop 'AbstractMethodError: UserInterface.setUserConfigurationInterface'
  end subroutine

  recursive function UserInterface_jm_toPasswordHashMap_0(this) result(jresult)
    class(UserInterface), target :: this
    class(HashMap), pointer :: jresult
    error stop 'AbstractMethodError: UserInterface.toPasswordHashMap'
  end function

  recursive subroutine UserInterface_jm_validateSession_1(this, j_weblisketSession)
    class(UserInterface), target :: this
    class(WeblisketSessionInterface), target, optional :: j_weblisketSession
    error stop 'AbstractMethodError: UserInterface.validateSession'
  end subroutine

  recursive subroutine UserInterface_jm_updateSession_1(this, j_weblisketSession)
    class(UserInterface), target :: this
    class(WeblisketSessionInterface), target, optional :: j_weblisketSession
    error stop 'AbstractMethodError: UserInterface.updateSession'
  end subroutine

  recursive function UserInterface_jm_isSessionValid_0(this) result(jresult)
    class(UserInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: UserInterface.isSessionValid'
  end function
end module UserInterface_m

