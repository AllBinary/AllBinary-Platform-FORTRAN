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
! package org.allbinary.game.input
module SelectRTSLayerVisitorFactory_m
  use JR_m
  use Visitor_m
  use SelectRTSLayerVisitorFactoryInterface_m
  use SelectRTSLayerVisitor_m
  use SelectedRTSLayersPlayerGameInput_m
  implicit none

  type, extends(SelectRTSLayerVisitorFactoryInterface) :: SelectRTSLayerVisitorFactory
  contains
    procedure :: jm_create_1 => SelectRTSLayerVisitorFactory_jm_create_1
  end type

  class(SelectRTSLayerVisitorFactory), pointer, save :: SelectRTSLayerVisitorFactory_jcell_instance => null()
  logical, save :: SelectRTSLayerVisitorFactory_jset_instance = .false.

contains

  function SelectRTSLayerVisitorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectRTSLayerVisitorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectRTSLayerVisitorFactory)
      jresult => object
    end select
  end function

  function SelectRTSLayerVisitorFactory_jstatic_instance() result(jresult)
    class(SelectRTSLayerVisitorFactory), pointer :: jresult
    if (.not. SelectRTSLayerVisitorFactory_jset_instance) then
      SelectRTSLayerVisitorFactory_jset_instance = .true.
      SelectRTSLayerVisitorFactory_jcell_instance => SelectRTSLayerVisitorFactory_jnew_0()
    end if
    jresult => SelectRTSLayerVisitorFactory_jcell_instance
  end function

  subroutine SelectRTSLayerVisitorFactory_jsetstatic_instance(jvalue)
    class(SelectRTSLayerVisitorFactory), target, optional :: jvalue
    SelectRTSLayerVisitorFactory_jset_instance = .true.
    if (present(jvalue)) then
      SelectRTSLayerVisitorFactory_jcell_instance => jvalue
    else
      SelectRTSLayerVisitorFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function SelectRTSLayerVisitorFactory_jnew_0() result(this)
    class(SelectRTSLayerVisitorFactory), pointer :: this
    allocate(this)
    this%jclass = 'SelectRTSLayerVisitorFactory'
        continue
  end function

  recursive function SelectRTSLayerVisitorFactory_jm_getInstance_0() result(jresult)
    class(SelectRTSLayerVisitorFactory), pointer :: jresult
        jresult => SelectRTSLayerVisitorFactory_jstatic_instance()
        return
  end function

  recursive function SelectRTSLayerVisitorFactory_jm_create_1(this, j_selectedRTSLayersPlayerGameInput) result(jresult)
    class(SelectRTSLayerVisitorFactory), target :: this
    class(SelectedRTSLayersPlayerGameInput), target, optional :: j_selectedRTSLayersPlayerGameInput
    class(Visitor), pointer :: jresult
        jresult => SelectRTSLayerVisitor_jnew_0()
        return
  end function
end module SelectRTSLayerVisitorFactory_m

