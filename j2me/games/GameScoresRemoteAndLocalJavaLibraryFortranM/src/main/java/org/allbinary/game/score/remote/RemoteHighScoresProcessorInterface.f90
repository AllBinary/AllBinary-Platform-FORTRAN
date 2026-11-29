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
! package org.allbinary.game.score.remote
module RemoteHighScoresProcessorInterface_m
  use JR_m
  use GameInfo_m
  use AbeClientInformationInterface_m
  use RemoteHighScores_m
  implicit none

  type, extends(JObject) :: RemoteHighScoresProcessorInterface
  contains
    procedure :: jm_process_3 => RemoteHighScoresProcessorInterface_jm_process_3
  end type


contains

  function RemoteHighScoresProcessorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteHighScoresProcessorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteHighScoresProcessorInterface)
      jresult => object
    end select
  end function

  function RemoteHighScoresProcessorInterface_jnew_0() result(this)
    class(RemoteHighScoresProcessorInterface), pointer :: this
    allocate(this)
    this%jclass = 'RemoteHighScoresProcessorInterface'
  end function

  recursive subroutine RemoteHighScoresProcessorInterface_jm_process_3(this, j_remoteHighScores, j_abeClientInformation, j_gameInfo)
    class(RemoteHighScoresProcessorInterface), target :: this
    class(RemoteHighScores), target, optional :: j_remoteHighScores
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(GameInfo), target, optional :: j_gameInfo
    error stop 'AbstractMethodError: RemoteHighScoresProcessorInterface.process'
  end subroutine
end module RemoteHighScoresProcessorInterface_m

