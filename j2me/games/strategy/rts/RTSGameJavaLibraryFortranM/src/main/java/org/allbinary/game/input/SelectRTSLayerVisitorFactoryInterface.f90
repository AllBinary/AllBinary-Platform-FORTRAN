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
module SelectRTSLayerVisitorFactoryInterface_m
  use JR_m
  use Visitor_m
  use SelectedRTSLayersPlayerGameInput_m
  implicit none

  type, extends(JObject) :: SelectRTSLayerVisitorFactoryInterface
  contains
    procedure :: jm_create_1 => SelectRTSLayerVisitorFactoryInterface_jm_create_1
  end type


contains

  function SelectRTSLayerVisitorFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectRTSLayerVisitorFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectRTSLayerVisitorFactoryInterface)
      jresult => object
    end select
  end function

  function SelectRTSLayerVisitorFactoryInterface_jnew_0() result(this)
    class(SelectRTSLayerVisitorFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'SelectRTSLayerVisitorFactoryInterface'
  end function

  recursive function SelectRTSLayerVisitorFactoryInterface_jm_create_1(this, j_selectedRTSLayersPlayerGameInput) result(jresult)
    class(SelectRTSLayerVisitorFactoryInterface), target :: this
    class(SelectedRTSLayersPlayerGameInput), target, optional :: j_selectedRTSLayersPlayerGameInput
    class(Visitor), pointer :: jresult
    error stop 'AbstractMethodError: SelectRTSLayerVisitorFactoryInterface.create'
  end function
end module SelectRTSLayerVisitorFactoryInterface_m

