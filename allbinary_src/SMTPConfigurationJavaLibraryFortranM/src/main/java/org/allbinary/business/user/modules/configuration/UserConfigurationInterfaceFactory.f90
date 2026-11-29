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
! package org.allbinary.business.user.modules.configuration
module UserConfigurationInterfaceFactory_m
  use JR_m
  use UserRole_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use CryptFileReader_m
  use AbPath_m
  use AbPathData_m
  use Document_m
  use Node_m
  use UserConfigurationData_m
  use UserConfigurationView_m
  use UserConfigurationInterface_m
  use UserConfiguration_m
  implicit none

  type, extends(JObject) :: UserConfigurationInterfaceFactory
  end type

  character(len=:), allocatable, save :: UserConfigurationInterfaceFactory_jcell_configurationName
  logical, save :: UserConfigurationInterfaceFactory_jset_configurationName = .false.

contains

  function UserConfigurationInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserConfigurationInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserConfigurationInterfaceFactory)
      jresult => object
    end select
  end function

  function UserConfigurationInterfaceFactory_jstatic_configurationName() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserConfigurationInterfaceFactory_jset_configurationName) then
      UserConfigurationInterfaceFactory_jset_configurationName = .true.
      UserConfigurationInterfaceFactory_jcell_configurationName = 'DefaultUserConfiguration'
    end if
    jresult = UserConfigurationInterfaceFactory_jcell_configurationName
  end function

  subroutine UserConfigurationInterfaceFactory_jsetstatic_configurationName(jvalue)
    character(len=*), intent(in) :: jvalue
    UserConfigurationInterfaceFactory_jset_configurationName = .true.
    UserConfigurationInterfaceFactory_jcell_configurationName = jvalue
  end subroutine

  recursive function UserConfigurationInterfaceFactory_jnew_0() result(this)
    class(UserConfigurationInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'UserConfigurationInterfaceFactory'
        continue
  end function

  recursive function UserConfigurationInterfaceFactory_jm_getInstance_1(j_document) result(jresult)
    class(Document), target, optional :: j_document
    class(UserConfigurationInterface), pointer :: jresult
    class(Node), pointer :: j_configurationNode
    class(UserConfigurationView), pointer :: jtemp1
        j_configurationNode => DomSearchHelper_jm_getNode_2(UserConfigurationData_jstatic_NAME(), j_document%jm_getChildNodes_0())
        jtemp1 => UserConfigurationView_jnew_1(j_configurationNode)
        jresult => UserConfigurationInterface_jcast(jtemp1%jm_getUserConfigurationInterface_0())
        return
  end function

  recursive function UserConfigurationInterfaceFactory_jm_getInstance_1b(j_userRole) result(jresult)
    class(UserRole), target, optional :: j_userRole
    class(UserConfigurationInterface), pointer :: jresult
    class(AbPath), pointer :: j_abPath
    character(len=:), allocatable :: j_documentString
    class(Document), pointer :: j_document
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp2
    class(AbPathData), pointer :: jtemp3
    class(CryptFileReader), pointer :: jtemp4
        jtemp3 => AbPathData_jm_getInstance_0()
        jtemp2 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        j_abPath => AbPath_jnew_2((URLGLOBALS_jm_getMainPath_0() // jtemp2%f_USERCONFIGURATIONPATH), (((UserConfigurationInterfaceFactory_jstatic_configurationName() // j_userRole%jm_toString_0()) // jtemp3%f_EXTENSION_SEP) // UserConfigurationData_jstatic_UNCRYPTED_EXTENSION()))
        jtemp4 => CryptFileReader_jnew_2(UserConfigurationData_jstatic_UNCRYPTED_EXTENSION(), UserConfigurationData_jstatic_ENCRYPTED_EXTENSION())
        j_documentString = jtemp4%jm_get_1(j_abPath)
        j_document => DomDocumentHelper_jm_create_1(j_documentString)
        jresult => UserConfigurationInterfaceFactory_jm_getInstance_1(j_document)
        return
  end function

  recursive function UserConfigurationInterfaceFactory_jm_getInstance_0() result(jresult)
    class(UserConfigurationInterface), pointer :: jresult
        jresult => UserConfiguration_jnew_0()
        return
  end function
end module UserConfigurationInterfaceFactory_m

