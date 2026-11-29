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
module RemoteHighScoresSubmissionProcessorInterface_m
  use JR_m
  use HighScore_m
  use AbeClientInformationInterface_m
  use RemoteHighScores_m
  implicit none

  type, extends(JObject) :: RemoteHighScoresSubmissionProcessorInterface
  contains
    procedure :: jm_process_3 => RemoteHighScoresSubmissionProcessorInterface_jm_process_3
  end type


contains

  function RemoteHighScoresSubmissionProcessorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteHighScoresSubmissionProcessorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteHighScoresSubmissionProcessorInterface)
      jresult => object
    end select
  end function

  function RemoteHighScoresSubmissionProcessorInterface_jnew_0() result(this)
    class(RemoteHighScoresSubmissionProcessorInterface), pointer :: this
    allocate(this)
    this%jclass = 'RemoteHighScoresSubmissionProcessorInterface'
  end function

  recursive subroutine RemoteHighScoresSubmissionProcessorInterface_jm_process_3(this, j_remoteHighScores, j_abeClientInformation, j_highScore)
    class(RemoteHighScoresSubmissionProcessorInterface), target :: this
    class(RemoteHighScores), target, optional :: j_remoteHighScores
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HighScore), target, optional :: j_highScore
    error stop 'AbstractMethodError: RemoteHighScoresSubmissionProcessorInterface.process'
  end subroutine
end module RemoteHighScoresSubmissionProcessorInterface_m

