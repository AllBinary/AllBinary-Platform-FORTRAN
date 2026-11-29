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
module SelectedRTSLayersPlayerDowngradeGameInputProcessor_m
  use JR_m
  use GameKeyEvent_m
  use AllBinaryLayerManager_m
  use SelectedRTSLayersPlayerGameInputProcessor_m
  use SelectedRTSLayersPlayerGameInput_m
  implicit none

  type, extends(SelectedRTSLayersPlayerGameInputProcessor) :: SelectedRTSLayersPlayerDowngradeGameInputProcessor
  contains
    procedure :: jm_processEvent_2 => SelectedRTSLayersPlayerDowngradeGameInputProcessor_jm__8c104351
  end type


contains

  function SelectedRTSLayersPlayerDowngradeGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectedRTSLayersPlayerDowngradeGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectedRTSLayersPlayerDowngradeGameInputProcessor)
      jresult => object
    end select
  end function

  recursive function SelectedRTSLayersPlayerDowngradeGameInputProcessor_jnew_1(j_selectedRTSLayersPlayerGameInput) result(this)
    class(SelectedRTSLayersPlayerGameInput), target, optional :: j_selectedRTSLayersPlayerGameInput
    class(SelectedRTSLayersPlayerDowngradeGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'SelectedRTSLayersPlayerDowngradeGameInputProcessor'
        continue ! super()
  end function

  recursive subroutine SelectedRTSLayersPlayerDowngradeGameInputProcessor_jm__8c104351(this, j_allbinaryLayerManager, j_gameKeyEvent)
    class(SelectedRTSLayersPlayerDowngradeGameInputProcessor), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allbinaryLayerManager
    class(GameKeyEvent), target, optional :: j_gameKeyEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_selectedRTSLayersPlayerGameInput%jm_downgrade_0()
  end subroutine
end module SelectedRTSLayersPlayerDowngradeGameInputProcessor_m

