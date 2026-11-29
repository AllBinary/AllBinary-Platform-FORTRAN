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
! package org.allbinary.game.layer.unit
module UnitGameInputProcessor_m
  use JR_m
  use GameInputProcessor_m
  use UnitLayer_m
  implicit none

  type, extends(GameInputProcessor) :: UnitGameInputProcessor
    class(UnitLayer), pointer :: f_unitLayer => null()
  end type


contains

  function UnitGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitGameInputProcessor)
      jresult => object
    end select
  end function

  recursive function UnitGameInputProcessor_jnew_1(j_unitLayer) result(this)
    class(UnitLayer), target, optional :: j_unitLayer
    class(UnitGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'UnitGameInputProcessor'
    
        this%f_unitLayer => j_unitLayer
  end function
end module UnitGameInputProcessor_m

