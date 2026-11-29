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
! package org.allbinary.business.context.configuration
module ContextConfigurationInterfaceFactory_m
  use JR_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use CryptFileReader_m
  use AbPath_m
  use Document_m
  use Node_m
  use ContextConfigurationData_m
  use ContextConfigurationView_m
  use ContextConfigurationInterface_m
  use ContextConfigurationPathUtil_m
  implicit none

  type, extends(JObject) :: ContextConfigurationInterfaceFactory
  contains
    procedure :: jm_getInstance_1 => ContextConfigurationInterfaceFactory_jm_getInstance_1
    procedure :: jm_getInstance_1b => ContextConfigurationInterfaceFactory_jm_getInstance_1b
  end type

  class(ContextConfigurationInterfaceFactory), pointer, save :: ContextConfigurationInterfaceFactory_jcell_instance => null()
  logical, save :: ContextConfigurationInterfaceFactory_jset_instance = .false.

contains

  function ContextConfigurationInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ContextConfigurationInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ContextConfigurationInterfaceFactory)
      jresult => object
    end select
  end function

  function ContextConfigurationInterfaceFactory_jstatic_instance() result(jresult)
    class(ContextConfigurationInterfaceFactory), pointer :: jresult
    if (.not. ContextConfigurationInterfaceFactory_jset_instance) then
      ContextConfigurationInterfaceFactory_jset_instance = .true.
      ContextConfigurationInterfaceFactory_jcell_instance => ContextConfigurationInterfaceFactory_jnew_0()
    end if
    jresult => ContextConfigurationInterfaceFactory_jcell_instance
  end function

  subroutine ContextConfigurationInterfaceFactory_jsetstatic_instance(jvalue)
    class(ContextConfigurationInterfaceFactory), target, optional :: jvalue
    ContextConfigurationInterfaceFactory_jset_instance = .true.
    if (present(jvalue)) then
      ContextConfigurationInterfaceFactory_jcell_instance => jvalue
    else
      ContextConfigurationInterfaceFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function ContextConfigurationInterfaceFactory_jnew_0() result(this)
    class(ContextConfigurationInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'ContextConfigurationInterfaceFactory'
        continue
  end function

  recursive function ContextConfigurationInterfaceFactory_jm_getInstance_0() result(jresult)
    class(ContextConfigurationInterfaceFactory), pointer :: jresult
        jresult => ContextConfigurationInterfaceFactory_jstatic_instance()
        return
  end function

  recursive function ContextConfigurationInterfaceFactory_jm_getInstance_1(this, j_document) result(jresult)
    class(ContextConfigurationInterfaceFactory), target :: this
    class(Document), target, optional :: j_document
    class(ContextConfigurationInterface), pointer :: jresult
    class(ContextConfigurationData), pointer :: j_contextConfigurationData
    class(Node), pointer :: j_contextConfigurationNode
    class(ContextConfigurationView), pointer :: jtemp1
        j_contextConfigurationData => ContextConfigurationData_jm_getInstance_0()
        j_contextConfigurationNode => DomSearchHelper_jm_getNode_2(j_contextConfigurationData%f_NAME, j_document%jm_getChildNodes_0())
        jtemp1 => ContextConfigurationView_jnew_1(j_contextConfigurationNode)
        jresult => ContextConfigurationInterface_jcast(jtemp1%jm_getContextConfigurationInterface_0())
        return
  end function

  recursive function ContextConfigurationInterfaceFactory_jm_getInstance_1b(this, j_contextName) result(jresult)
    class(ContextConfigurationInterfaceFactory), target :: this
    character(len=*), intent(in) :: j_contextName
    class(ContextConfigurationInterface), pointer :: jresult
    class(AbPath), pointer :: j_abPath
    class(ContextConfigurationData), pointer :: j_contextConfigurationData
    character(len=:), allocatable :: j_documentString
    class(Document), pointer :: j_document
    class(CryptFileReader), pointer :: jtemp2
        j_abPath => ContextConfigurationPathUtil_jm_getAbPath_1(j_contextName)
        j_contextConfigurationData => ContextConfigurationData_jm_getInstance_0()
        jtemp2 => CryptFileReader_jnew_2(j_contextConfigurationData%f_UNCRYPTED_EXTENSION, j_contextConfigurationData%f_ENCRYPTED_EXTENSION)
        j_documentString = jtemp2%jm_get_1(j_abPath)
        j_document => DomDocumentHelper_jm_create_1(j_documentString)
        jresult => this%jm_getInstance_1(j_document)
        return
  end function
end module ContextConfigurationInterfaceFactory_m

