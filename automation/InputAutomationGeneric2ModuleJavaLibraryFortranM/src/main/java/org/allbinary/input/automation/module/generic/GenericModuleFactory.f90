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
! package org.allbinary.input.automation.module.generic
module GenericModuleFactory_m
  use JR_m
  use AbstractInputAutomationFactory_m
  use InputAutomationActionInterface_m
  use InputAutomationModuleData_m
  use GenericModuleConfigurationJPanel_m
  use GenericProfile_m
  use NoImageComparatorConstraints_m
  use NoMotionRectangleConstraints_m
  use RunnableInterface_m
  use GenericInputAutomationAction_m
  use GenericInputAutomationWorker_m
  implicit none

  type, extends(AbstractInputAutomationFactory) :: GenericModuleFactory
  contains
    procedure :: jm_getInstance_0 => GenericModuleFactory_jm_getInstance_0
  end type

  character(len=:), allocatable, save :: GenericModuleFactory_jcell_NAME
  logical, save :: GenericModuleFactory_jset_NAME = .false.

contains

  function GenericModuleFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericModuleFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericModuleFactory)
      jresult => object
    end select
  end function

  function GenericModuleFactory_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericModuleFactory_jset_NAME) then
      GenericModuleFactory_jset_NAME = .true.
      GenericModuleFactory_jcell_NAME = ('Generic' // InputAutomationModuleData_jstatic_MODULE_NAME_END())
    end if
    jresult = GenericModuleFactory_jcell_NAME
  end function

  subroutine GenericModuleFactory_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericModuleFactory_jset_NAME = .true.
    GenericModuleFactory_jcell_NAME = jvalue
  end subroutine

  recursive function GenericModuleFactory_jnew_0() result(this)
    class(GenericModuleFactory), pointer :: this
    allocate(this)
    this%jclass = 'GenericModuleFactory'
        continue ! super()
  end function

  recursive function GenericModuleFactory_jm_getInstance_0(this) result(jresult)
    class(GenericModuleFactory), target :: this
    class(RunnableInterface), pointer :: jresult
    class(GenericProfile), pointer :: j_genericProfile
    class(InputAutomationActionInterface), pointer :: j_inputAutomationActionInterface
        associate (jstatic_N69360 => GenericModuleConfigurationJPanel_jcast(this%jm_getConfigurationJPanel_0()))
        j_genericProfile => jstatic_N69360%jm_getSelectedGenericProfile_0()
        end associate
        j_inputAutomationActionInterface => InputAutomationActionInterface_jcast(GenericInputAutomationAction_jnew_0())
        jresult => RunnableInterface_jcast(GenericInputAutomationWorker_jnew_4(j_inputAutomationActionInterface, j_genericProfile, NoMotionRectangleConstraints_jnew_0(), NoImageComparatorConstraints_jnew_0()))
        return
  end function
end module GenericModuleFactory_m

function GenericModuleFactory_jnew_0_jext() result(this)
  use GenericModuleFactory_m, only: JObject, GenericModuleFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GenericModuleFactory_jnew_0()
end function

