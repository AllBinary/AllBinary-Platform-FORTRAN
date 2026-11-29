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
module RTSLayerFormFactoryInterface_m
  use JR_m
  use RTSLayer_m
  use ScrollSelectionForm_m
  implicit none

  type, extends(JObject) :: RTSLayerFormFactoryInterface
  contains
    procedure :: jm_getInstance_1 => RTSLayerFormFactoryInterface_jm_getInstance_1
  end type


contains

  function RTSLayerFormFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerFormFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerFormFactoryInterface)
      jresult => object
    end select
  end function

  function RTSLayerFormFactoryInterface_jnew_0() result(this)
    class(RTSLayerFormFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayerFormFactoryInterface'
  end function

  recursive function RTSLayerFormFactoryInterface_jm_getInstance_1(this, j_rtsLayer) result(jresult)
    class(RTSLayerFormFactoryInterface), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(ScrollSelectionForm), pointer :: jresult
    error stop 'AbstractMethodError: RTSLayerFormFactoryInterface.getInstance'
  end function
end module RTSLayerFormFactoryInterface_m

