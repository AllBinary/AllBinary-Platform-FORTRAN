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
module RemoteHighScoresSubmissionProcessorFactory_m
  use JR_m
  use RemoteHighScoresSubmissionProcessor_m
  use RemoteHighScoresSubmissionProcessorInterface_m
  implicit none

  type, extends(JObject) :: RemoteHighScoresSubmissionProcessorFactory
  end type

  class(RemoteHighScoresSubmissionProcessorInterface), pointer, save :: RemoteHighScoresSubmissionProcessorFactory_jcell_SINGLETON => null()
  logical, save :: RemoteHighScoresSubmissionProcessorFactory_jset_SINGLETON = .false.

contains

  function RemoteHighScoresSubmissionProcessorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteHighScoresSubmissionProcessorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteHighScoresSubmissionProcessorFactory)
      jresult => object
    end select
  end function

  function RemoteHighScoresSubmissionProcessorFactory_jstatic_SINGLETON() result(jresult)
    class(RemoteHighScoresSubmissionProcessorInterface), pointer :: jresult
    if (.not. RemoteHighScoresSubmissionProcessorFactory_jset_SINGLETON) then
      RemoteHighScoresSubmissionProcessorFactory_jset_SINGLETON = .true.
      RemoteHighScoresSubmissionProcessorFactory_jcell_SINGLETON => RemoteHighScoresSubmissionProcessor_jnew_0()
    end if
    jresult => RemoteHighScoresSubmissionProcessorFactory_jcell_SINGLETON
  end function

  subroutine RemoteHighScoresSubmissionProcessorFactory_jsetstatic_SINGLETON(jvalue)
    class(RemoteHighScoresSubmissionProcessorInterface), target, optional :: jvalue
    RemoteHighScoresSubmissionProcessorFactory_jset_SINGLETON = .true.
    if (present(jvalue)) then
      RemoteHighScoresSubmissionProcessorFactory_jcell_SINGLETON => jvalue
    else
      RemoteHighScoresSubmissionProcessorFactory_jcell_SINGLETON => null()
    end if
  end subroutine

  function RemoteHighScoresSubmissionProcessorFactory_jnew_0() result(this)
    class(RemoteHighScoresSubmissionProcessorFactory), pointer :: this
    allocate(this)
    this%jclass = 'RemoteHighScoresSubmissionProcessorFactory'
  end function

  recursive function RemoteHighScoresSubmissionProcessorFactory_jm_getInstance_0() result(jresult)
    class(RemoteHighScoresSubmissionProcessorInterface), pointer :: jresult
        jresult => RemoteHighScoresSubmissionProcessorFactory_jstatic_SINGLETON()
        return
  end function
end module RemoteHighScoresSubmissionProcessorFactory_m

