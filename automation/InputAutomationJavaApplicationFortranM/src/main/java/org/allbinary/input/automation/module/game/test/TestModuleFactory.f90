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
! package org.allbinary.input.automation.module.game.test
module TestModuleFactory_m
  use JR_m
  use AbstractInputAutomationFactory_m
  use InputAutomationModuleData_m
  use BlankModuleConfigurationJPanel_m
  use RunnableInterface_m
  use JPanel_m
  implicit none

  type, extends(AbstractInputAutomationFactory) :: TestModuleFactory
    class(BlankModuleConfigurationJPanel), pointer :: f_blankModuleConfigurationJPanel => null()
  contains
    procedure :: jm_getName_0 => TestModuleFactory_jm_getName_0
    procedure :: jm_getConfigurationJPanel_0 => TestModuleFactory_jm_getConfigurationJPanel_0
    procedure :: jm_getInstance_0 => TestModuleFactory_jm_getInstance_0
  end type

  character(len=:), allocatable, save :: TestModuleFactory_jcell_NAME
  logical, save :: TestModuleFactory_jset_NAME = .false.

contains

  function TestModuleFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TestModuleFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TestModuleFactory)
      jresult => object
    end select
  end function

  function TestModuleFactory_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TestModuleFactory_jset_NAME) then
      TestModuleFactory_jset_NAME = .true.
      TestModuleFactory_jcell_NAME = ('Test New Game' // InputAutomationModuleData_jstatic_MODULE_NAME_END())
    end if
    jresult = TestModuleFactory_jcell_NAME
  end function

  subroutine TestModuleFactory_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    TestModuleFactory_jset_NAME = .true.
    TestModuleFactory_jcell_NAME = jvalue
  end subroutine

  recursive function TestModuleFactory_jnew_0() result(this)
    class(TestModuleFactory), pointer :: this
    allocate(this)
    this%jclass = 'TestModuleFactory'
    
        continue ! super()
  end function

  recursive function TestModuleFactory_jm_getName_0(this) result(jresult)
    class(TestModuleFactory), target :: this
    character(len=:), allocatable :: jresult
        jresult = TestModuleFactory_jstatic_NAME()
        return
  end function

  recursive function TestModuleFactory_jm_getConfigurationJPanel_0(this) result(jresult)
    class(TestModuleFactory), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_blankModuleConfigurationJPanel
        return
  end function

  recursive function TestModuleFactory_jm_getInstance_0(this) result(jresult)
    class(TestModuleFactory), target :: this
    class(RunnableInterface), pointer :: jresult
        jresult => null()
        return
  end function
end module TestModuleFactory_m

function TestModuleFactory_jnew_0_jext() result(this)
  use TestModuleFactory_m, only: JObject, TestModuleFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TestModuleFactory_jnew_0()
end function

