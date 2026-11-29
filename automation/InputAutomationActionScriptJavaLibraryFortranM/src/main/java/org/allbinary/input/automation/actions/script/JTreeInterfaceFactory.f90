! 
! To change this license header, choose License Headers in Project Properties. 
! To change this template file, choose Tools | Templates 
! and open the template in the editor.  
! Generated Code Do Not Modify
! package org.allbinary.input.automation.actions.script
module JTreeInterfaceFactory_m
  use JR_m
  use JTreeInterface_m
  implicit none

  type, extends(JObject) :: JTreeInterfaceFactory
    class(JTreeInterface), pointer :: f_jTreeInterface => null()
  contains
    procedure :: jm_set_1 => JTreeInterfaceFactory_jm_set_1
    procedure :: jm_getJTreeInterface_0 => JTreeInterfaceFactory_jm_getJTreeInterface_0
  end type

  class(JTreeInterfaceFactory), pointer, save :: JTreeInterfaceFactory_jcell_instance => null()
  logical, save :: JTreeInterfaceFactory_jset_instance = .false.

contains

  function JTreeInterfaceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JTreeInterfaceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JTreeInterfaceFactory)
      jresult => object
    end select
  end function

  function JTreeInterfaceFactory_jstatic_instance() result(jresult)
    class(JTreeInterfaceFactory), pointer :: jresult
    if (.not. JTreeInterfaceFactory_jset_instance) then
      JTreeInterfaceFactory_jset_instance = .true.
      JTreeInterfaceFactory_jcell_instance => JTreeInterfaceFactory_jnew_0()
    end if
    jresult => JTreeInterfaceFactory_jcell_instance
  end function

  subroutine JTreeInterfaceFactory_jsetstatic_instance(jvalue)
    class(JTreeInterfaceFactory), target, optional :: jvalue
    JTreeInterfaceFactory_jset_instance = .true.
    if (present(jvalue)) then
      JTreeInterfaceFactory_jcell_instance => jvalue
    else
      JTreeInterfaceFactory_jcell_instance => null()
    end if
  end subroutine

  function JTreeInterfaceFactory_jnew_0() result(this)
    class(JTreeInterfaceFactory), pointer :: this
    allocate(this)
    this%jclass = 'JTreeInterfaceFactory'
    
  end function

  recursive function JTreeInterfaceFactory_jm_getInstance_0() result(jresult)
    class(JTreeInterfaceFactory), pointer :: jresult
        jresult => JTreeInterfaceFactory_jstatic_instance()
        return
  end function

  recursive subroutine JTreeInterfaceFactory_jm_set_1(this, j_jTreeInterface)
    class(JTreeInterfaceFactory), target :: this
    class(JTreeInterface), target, optional :: j_jTreeInterface
        this%f_jTreeInterface => j_jTreeInterface
  end subroutine

  recursive function JTreeInterfaceFactory_jm_getJTreeInterface_0(this) result(jresult)
    class(JTreeInterfaceFactory), target :: this
    class(JTreeInterface), pointer :: jresult
        jresult => this%f_jTreeInterface
        return
  end function
end module JTreeInterfaceFactory_m

