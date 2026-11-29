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
! package org.allbinary.game.input
module ScrollMapGameInputProcessor_m
  use JR_m
  use GameInputProcessor_m
  use ScrollMapPlayerGameInput_m
  implicit none

  type, extends(GameInputProcessor) :: ScrollMapGameInputProcessor
    class(ScrollMapPlayerGameInput), pointer :: f_scrollMapPlayerGameInput => null()
  end type


contains

  function ScrollMapGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ScrollMapGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ScrollMapGameInputProcessor)
      jresult => object
    end select
  end function

  recursive function ScrollMapGameInputProcessor_jnew_1(j_scrollMapPlayerGameInput) result(this)
    class(ScrollMapPlayerGameInput), target, optional :: j_scrollMapPlayerGameInput
    class(ScrollMapGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ScrollMapGameInputProcessor'
    
        this%f_scrollMapPlayerGameInput => j_scrollMapPlayerGameInput
  end function
end module ScrollMapGameInputProcessor_m

