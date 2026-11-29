! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
module SelectAdvancedRTSLayerVisitorFactory_m
  use JR_m
  use Visitor_m
  use SelectRTSLayerVisitorFactoryInterface_m
  use SelectAdvancedRTSLayerVisitor_m
  use SelectedRTSLayersPlayerGameInput_m
  implicit none

  type, extends(SelectRTSLayerVisitorFactoryInterface) :: SelectAdvancedRTSLayerVisitorFactory
  contains
    procedure :: jm_create_1 => SelectAdvancedRTSLayerVisitorFactory_jm_create_1
  end type

  class(SelectAdvancedRTSLayerVisitorFactory), pointer, save :: SelectAdvancedRTSLayerVisitorFactory_jcell_instance => null()
  logical, save :: SelectAdvancedRTSLayerVisitorFactory_jset_instance = .false.

contains

  function SelectAdvancedRTSLayerVisitorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectAdvancedRTSLayerVisitorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectAdvancedRTSLayerVisitorFactory)
      jresult => object
    end select
  end function

  function SelectAdvancedRTSLayerVisitorFactory_jstatic_instance() result(jresult)
    class(SelectAdvancedRTSLayerVisitorFactory), pointer :: jresult
    if (.not. SelectAdvancedRTSLayerVisitorFactory_jset_instance) then
      SelectAdvancedRTSLayerVisitorFactory_jset_instance = .true.
      SelectAdvancedRTSLayerVisitorFactory_jcell_instance => SelectAdvancedRTSLayerVisitorFactory_jnew_0()
    end if
    jresult => SelectAdvancedRTSLayerVisitorFactory_jcell_instance
  end function

  subroutine SelectAdvancedRTSLayerVisitorFactory_jsetstatic_instance(jvalue)
    class(SelectAdvancedRTSLayerVisitorFactory), target, optional :: jvalue
    SelectAdvancedRTSLayerVisitorFactory_jset_instance = .true.
    if (present(jvalue)) then
      SelectAdvancedRTSLayerVisitorFactory_jcell_instance => jvalue
    else
      SelectAdvancedRTSLayerVisitorFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function SelectAdvancedRTSLayerVisitorFactory_jnew_0() result(this)
    class(SelectAdvancedRTSLayerVisitorFactory), pointer :: this
    allocate(this)
    this%jclass = 'SelectAdvancedRTSLayerVisitorFactory'
        continue
  end function

  recursive function SelectAdvancedRTSLayerVisitorFactory_jm_getInstance_0() result(jresult)
    class(SelectAdvancedRTSLayerVisitorFactory), pointer :: jresult
        jresult => SelectAdvancedRTSLayerVisitorFactory_jstatic_instance()
        return
  end function

  recursive function SelectAdvancedRTSLayerVisitorFactory_jm_create_1(this, j_selectedRTSLayersPlayerGameInput) result(jresult)
    class(SelectAdvancedRTSLayerVisitorFactory), target :: this
    class(SelectedRTSLayersPlayerGameInput), target, optional :: j_selectedRTSLayersPlayerGameInput
    class(Visitor), pointer :: jresult
        jresult => SelectAdvancedRTSLayerVisitor_jnew_1(j_selectedRTSLayersPlayerGameInput)
        return
  end function
end module SelectAdvancedRTSLayerVisitorFactory_m

