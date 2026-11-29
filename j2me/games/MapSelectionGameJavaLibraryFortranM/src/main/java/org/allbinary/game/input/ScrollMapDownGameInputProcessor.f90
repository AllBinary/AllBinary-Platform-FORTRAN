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
module ScrollMapDownGameInputProcessor_m
  use JR_m
  use GameKeyEvent_m
  use AllBinaryLayerManager_m
  use ScrollMapGameInputProcessor_m
  use ScrollMapPlayerGameInput_m
  implicit none

  type, extends(ScrollMapGameInputProcessor) :: ScrollMapDownGameInputProcessor
  contains
    procedure :: jm_processEvent_2 => ScrollMapDownGameInputProcessor_jm_processEvent_2
  end type


contains

  function ScrollMapDownGameInputProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ScrollMapDownGameInputProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ScrollMapDownGameInputProcessor)
      jresult => object
    end select
  end function

  recursive function ScrollMapDownGameInputProcessor_jnew_1(j_scrollMapPlayerGameInput) result(this)
    class(ScrollMapPlayerGameInput), target, optional :: j_scrollMapPlayerGameInput
    class(ScrollMapDownGameInputProcessor), pointer :: this
    allocate(this)
    this%jclass = 'ScrollMapDownGameInputProcessor'
        continue ! super()
  end function

  recursive subroutine ScrollMapDownGameInputProcessor_jm_processEvent_2(this, j_allbinaryLayerManager, j_gameKeyEvent)
    class(ScrollMapDownGameInputProcessor), target :: this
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
        call this%f_scrollMapPlayerGameInput%jm_down_0()
  end subroutine
end module ScrollMapDownGameInputProcessor_m

