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
module RemoteHighScoresData_m
  use JR_m
  implicit none

  type, extends(JObject) :: RemoteHighScoresData
    character(len=:), allocatable :: f_HIGH_SCORES
    character(len=:), allocatable :: f_CUSTOMER_USER_NAME
    character(len=:), allocatable :: f_DISPLAY_NAME
    character(len=:), allocatable :: f_SCORE
    character(len=:), allocatable :: f_GAME_INFO
    character(len=:), allocatable :: f_GAME_CONFIGURATION
  end type

  class(RemoteHighScoresData), pointer, save :: RemoteHighScoresData_jcell_SINGLETON => null()
  logical, save :: RemoteHighScoresData_jset_SINGLETON = .false.

contains

  function RemoteHighScoresData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteHighScoresData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteHighScoresData)
      jresult => object
    end select
  end function

  function RemoteHighScoresData_jstatic_SINGLETON() result(jresult)
    class(RemoteHighScoresData), pointer :: jresult
    if (.not. RemoteHighScoresData_jset_SINGLETON) then
      RemoteHighScoresData_jset_SINGLETON = .true.
      RemoteHighScoresData_jcell_SINGLETON => RemoteHighScoresData_jnew_0()
    end if
    jresult => RemoteHighScoresData_jcell_SINGLETON
  end function

  subroutine RemoteHighScoresData_jsetstatic_SINGLETON(jvalue)
    class(RemoteHighScoresData), target, optional :: jvalue
    RemoteHighScoresData_jset_SINGLETON = .true.
    if (present(jvalue)) then
      RemoteHighScoresData_jcell_SINGLETON => jvalue
    else
      RemoteHighScoresData_jcell_SINGLETON => null()
    end if
  end subroutine

  function RemoteHighScoresData_jnew_0() result(this)
    class(RemoteHighScoresData), pointer :: this
    allocate(this)
    this%jclass = 'RemoteHighScoresData'
    this%f_HIGH_SCORES = ''
    this%f_CUSTOMER_USER_NAME = ''
    this%f_DISPLAY_NAME = ''
    this%f_SCORE = ''
    this%f_GAME_INFO = ''
    this%f_GAME_CONFIGURATION = ''
    this%f_HIGH_SCORES = 'HIGH_SCORES'
    this%f_CUSTOMER_USER_NAME = 'CUSTOMER_USER_NAME'
    this%f_DISPLAY_NAME = 'DISPLAY_NAME'
    this%f_SCORE = 'SCORE'
    this%f_GAME_INFO = 'GAME_INFO'
    this%f_GAME_CONFIGURATION = 'GAME_CONFIGURATION'
  end function

  recursive function RemoteHighScoresData_jm_getInstance_0() result(jresult)
    class(RemoteHighScoresData), pointer :: jresult
        jresult => RemoteHighScoresData_jstatic_SINGLETON()
        return
  end function
end module RemoteHighScoresData_m

