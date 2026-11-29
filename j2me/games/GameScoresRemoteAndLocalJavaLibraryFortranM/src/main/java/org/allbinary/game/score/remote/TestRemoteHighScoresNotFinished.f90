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
module TestRemoteHighScoresNotFinished_m
  use JR_m
  implicit none

  type, extends(JObject) :: TestRemoteHighScoresNotFinished
  end type

  character(len=:), allocatable, save :: TestRemoteHighScoresNotFinished_jcell_PATH
  logical, save :: TestRemoteHighScoresNotFinished_jset_PATH = .false.

contains

  function TestRemoteHighScoresNotFinished_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TestRemoteHighScoresNotFinished), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TestRemoteHighScoresNotFinished)
      jresult => object
    end select
  end function

  function TestRemoteHighScoresNotFinished_jstatic_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TestRemoteHighScoresNotFinished_jset_PATH) then
      TestRemoteHighScoresNotFinished_jset_PATH = .true.
      TestRemoteHighScoresNotFinished_jcell_PATH = JR_unescape('G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\')
    end if
    jresult = TestRemoteHighScoresNotFinished_jcell_PATH
  end function

  subroutine TestRemoteHighScoresNotFinished_jsetstatic_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    TestRemoteHighScoresNotFinished_jset_PATH = .true.
    TestRemoteHighScoresNotFinished_jcell_PATH = jvalue
  end subroutine

  recursive function TestRemoteHighScoresNotFinished_jnew_0() result(this)
    class(TestRemoteHighScoresNotFinished), pointer :: this
    allocate(this)
    this%jclass = 'TestRemoteHighScoresNotFinished'
        continue
  end function

  recursive subroutine TestRemoteHighScoresNotFinished_jm_main_1(j_args)
    type(JString) :: j_args(:)
        TestRemoteHighScoresNotFinished_jnew_0()
  end subroutine
end module TestRemoteHighScoresNotFinished_m

