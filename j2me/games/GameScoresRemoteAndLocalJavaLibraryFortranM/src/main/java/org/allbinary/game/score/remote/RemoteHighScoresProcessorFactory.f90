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
module RemoteHighScoresProcessorFactory_m
  use JR_m
  use RemoteHighScoresProcessor_m
  use RemoteHighScoresProcessorInterface_m
  implicit none

  type, extends(JObject) :: RemoteHighScoresProcessorFactory
  end type

  class(RemoteHighScoresProcessorInterface), pointer, save :: RemoteHighScoresProcessorFactory_jcell_SINGLETON => null()
  logical, save :: RemoteHighScoresProcessorFactory_jset_SINGLETON = .false.

contains

  function RemoteHighScoresProcessorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteHighScoresProcessorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteHighScoresProcessorFactory)
      jresult => object
    end select
  end function

  function RemoteHighScoresProcessorFactory_jstatic_SINGLETON() result(jresult)
    class(RemoteHighScoresProcessorInterface), pointer :: jresult
    if (.not. RemoteHighScoresProcessorFactory_jset_SINGLETON) then
      RemoteHighScoresProcessorFactory_jset_SINGLETON = .true.
      RemoteHighScoresProcessorFactory_jcell_SINGLETON => RemoteHighScoresProcessor_jnew_0()
    end if
    jresult => RemoteHighScoresProcessorFactory_jcell_SINGLETON
  end function

  subroutine RemoteHighScoresProcessorFactory_jsetstatic_SINGLETON(jvalue)
    class(RemoteHighScoresProcessorInterface), target, optional :: jvalue
    RemoteHighScoresProcessorFactory_jset_SINGLETON = .true.
    if (present(jvalue)) then
      RemoteHighScoresProcessorFactory_jcell_SINGLETON => jvalue
    else
      RemoteHighScoresProcessorFactory_jcell_SINGLETON => null()
    end if
  end subroutine

  function RemoteHighScoresProcessorFactory_jnew_0() result(this)
    class(RemoteHighScoresProcessorFactory), pointer :: this
    allocate(this)
    this%jclass = 'RemoteHighScoresProcessorFactory'
  end function

  recursive function RemoteHighScoresProcessorFactory_jm_getInstance_0() result(jresult)
    class(RemoteHighScoresProcessorInterface), pointer :: jresult
        jresult => RemoteHighScoresProcessorFactory_jstatic_SINGLETON()
        return
  end function
end module RemoteHighScoresProcessorFactory_m

