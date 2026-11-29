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
module RTSPlayerFireGameInputProcessor_m
  use JR_m
  use GameKeyEvent_m
  use AllBinaryLayerManager_m
  use RTSPlayerGameInputProcessor_m
  use RTSPlayerGameInput_m
  implicit none

  type, extends(RTSPlayerGameInputProcessor) :: RTSPlayerFireGameInputProcessor
  contains
    procedure :: jm_processEvent_2 => RTSPlayerFireGameInputProcessor_jm_processEvent_2
  end type


contains

  function RTSPlayerFireGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSPlayerFireGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSPlayerFireGameInputProcessor)
      jresult => object
    end select
  end function

  recursive function RTSPlayerFireGameInputProcessor_jnew_1(j_rtsPlayerGameInput) result(this)
    class(RTSPlayerGameInput), target, optional :: j_rtsPlayerGameInput
    class(RTSPlayerFireGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'RTSPlayerFireGameInputProcessor'
        continue ! super()
  end function

  recursive subroutine RTSPlayerFireGameInputProcessor_jm_processEvent_2(this, j_allbinaryLayerManager, j_gameKeyEvent)
    class(RTSPlayerFireGameInputProcessor), target :: this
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
        call this%f_rtsPlayerGameInput%jm_addForRemoval_1(j_gameKeyEvent)
  end subroutine
end module RTSPlayerFireGameInputProcessor_m

