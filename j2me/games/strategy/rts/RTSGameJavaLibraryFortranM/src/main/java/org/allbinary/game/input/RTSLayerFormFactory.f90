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
module RTSLayerFormFactory_m
  use JR_m
  use RTSLayer_m
  use ScrollSelectionForm_m
  use RTSLayerFormFactoryInterface_m
  implicit none

  type, extends(RTSLayerFormFactoryInterface) :: RTSLayerFormFactory
  contains
    procedure :: jm_getInstance_1 => RTSLayerFormFactory_jm_getInstance_1
  end type


contains

  function RTSLayerFormFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerFormFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerFormFactory)
      jresult => object
    end select
  end function

  function RTSLayerFormFactory_jnew_0() result(this)
    class(RTSLayerFormFactory), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayerFormFactory'
  end function

  recursive function RTSLayerFormFactory_jm_getInstance_1(this, j_rtsLayer) result(jresult)
    class(RTSLayerFormFactory), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(ScrollSelectionForm), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module RTSLayerFormFactory_m

