! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer.capital.event
module CapitalEventHandlerFactory_m
  use JR_m
  use Group_m
  use CapitalEventHandler_m
  implicit none

  type, extends(JObject) :: CapitalEventHandlerFactory
  end type

  type(JRef), allocatable, save :: CapitalEventHandlerFactory_jcell_capitalEventHandlerArray(:)
  logical, save :: CapitalEventHandlerFactory_jset_capitalEventHandlerArray = .false.

contains

  function CapitalEventHandlerFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CapitalEventHandlerFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CapitalEventHandlerFactory)
      jresult => object
    end select
  end function

  function CapitalEventHandlerFactory_jstatic_capitalEventHandlerArray() result(jresult)
    type(JRef), allocatable :: jresult(:)
    if (.not. CapitalEventHandlerFactory_jset_capitalEventHandlerArray) then
      CapitalEventHandlerFactory_jset_capitalEventHandlerArray = .true.
      CapitalEventHandlerFactory_jcell_capitalEventHandlerArray = JR_newRefArray(10)
    end if
    jresult = CapitalEventHandlerFactory_jcell_capitalEventHandlerArray
  end function

  subroutine CapitalEventHandlerFactory_jsetstatic_capitalEventHandlerArray(jvalue)
    type(JRef) :: jvalue(:)
    CapitalEventHandlerFactory_jset_capitalEventHandlerArray = .true.
    CapitalEventHandlerFactory_jcell_capitalEventHandlerArray = jvalue
  end subroutine

  function CapitalEventHandlerFactory_jnew_0() result(this)
    class(CapitalEventHandlerFactory), pointer :: this
    allocate(this)
    this%jclass = 'CapitalEventHandlerFactory'
  end function

  recursive function CapitalEventHandlerFactory_jm_getInstance_1(j_groupInterface) result(jresult)
    class(Group), target, optional :: j_groupInterface
    class(CapitalEventHandler), pointer :: jresult
    integer(4) :: j_groupId
        j_groupId = j_groupInterface%jm_getGroupId_0()
        associate (jstaticref1 => CapitalEventHandlerFactory_jstatic_capitalEventHandlerArray())
        jresult => CapitalEventHandler_jcast(jstaticref1((j_groupId) + 1)%v)
        end associate
        return
  end function

  recursive subroutine CapitalEventHandlerFactory_jm_removeAll_0()
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = (size(CapitalEventHandlerFactory_jstatic_capitalEventHandlerArray(), 1) - 1)
        do while ((j_index >= 0))
            associate (jstaticref2 => CapitalEventHandler_jcast(CapitalEventHandlerFactory_jstatic_capitalEventHandlerArray()((j_index) + 1)%v))
            call jstaticref2%jm_removeAllListeners_0()
            end associate
            j_index = j_index - 1
        end do
  end subroutine
end module CapitalEventHandlerFactory_m

