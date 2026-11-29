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
module SelectedRTSLayersPlayerGameInputProcessor_m
  use JR_m
  use GameInputProcessor_m
  use SelectedRTSLayersPlayerGameInput_m
  implicit none

  type, extends(GameInputProcessor) :: SelectedRTSLayersPlayerGameInputProcessor
    class(SelectedRTSLayersPlayerGameInput), pointer :: f_selectedRTSLayersPlayerGameInput => null()
  end type


contains

  function SelectedRTSLayersPlayerGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectedRTSLayersPlayerGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectedRTSLayersPlayerGameInputProcessor)
      jresult => object
    end select
  end function

  recursive function SelectedRTSLayersPlayerGameInputProcessor_jnew_1(j_selectedRTSLayersPlayerGameInput) result(this)
    class(SelectedRTSLayersPlayerGameInput), target, optional :: j_selectedRTSLayersPlayerGameInput
    class(SelectedRTSLayersPlayerGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'SelectedRTSLayersPlayerGameInputProcessor'
    
        this%f_selectedRTSLayersPlayerGameInput => j_selectedRTSLayersPlayerGameInput
  end function
end module SelectedRTSLayersPlayerGameInputProcessor_m

