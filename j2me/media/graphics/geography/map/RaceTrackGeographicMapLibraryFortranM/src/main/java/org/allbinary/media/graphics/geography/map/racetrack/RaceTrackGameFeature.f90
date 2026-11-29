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
! package org.allbinary.media.graphics.geography.map.racetrack
module RaceTrackGameFeature_m
  use JR_m
  use GameFeature_m
  implicit none

  type, extends(GameFeature) :: RaceTrackGameFeature
  end type

  class(GameFeature), pointer, save :: RaceTrackGameFeature_jcell_MINI_MAP => null()
  logical, save :: RaceTrackGameFeature_jset_MINI_MAP = .false.
  class(GameFeature), pointer, save :: RaceTrackGameFeature_jcell_AUTO_FINISH_AI => null()
  logical, save :: RaceTrackGameFeature_jset_AUTO_FINISH_AI = .false.

contains

  function RaceTrackGameFeature_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackGameFeature), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackGameFeature)
      jresult => object
    end select
  end function

  function RaceTrackGameFeature_jstatic_MINI_MAP() result(jresult)
    class(GameFeature), pointer :: jresult
    if (.not. RaceTrackGameFeature_jset_MINI_MAP) then
      RaceTrackGameFeature_jset_MINI_MAP = .true.
      RaceTrackGameFeature_jcell_MINI_MAP => RaceTrackGameFeature_jnew_1('Mini Map')
    end if
    jresult => RaceTrackGameFeature_jcell_MINI_MAP
  end function

  subroutine RaceTrackGameFeature_jsetstatic_MINI_MAP(jvalue)
    class(GameFeature), target, optional :: jvalue
    RaceTrackGameFeature_jset_MINI_MAP = .true.
    if (present(jvalue)) then
      RaceTrackGameFeature_jcell_MINI_MAP => jvalue
    else
      RaceTrackGameFeature_jcell_MINI_MAP => null()
    end if
  end subroutine

  function RaceTrackGameFeature_jstatic_AUTO_FINISH_AI() result(jresult)
    class(GameFeature), pointer :: jresult
    if (.not. RaceTrackGameFeature_jset_AUTO_FINISH_AI) then
      RaceTrackGameFeature_jset_AUTO_FINISH_AI = .true.
      RaceTrackGameFeature_jcell_AUTO_FINISH_AI => RaceTrackGameFeature_jnew_1('Auto Finish AI')
    end if
    jresult => RaceTrackGameFeature_jcell_AUTO_FINISH_AI
  end function

  subroutine RaceTrackGameFeature_jsetstatic_AUTO_FINISH_AI(jvalue)
    class(GameFeature), target, optional :: jvalue
    RaceTrackGameFeature_jset_AUTO_FINISH_AI = .true.
    if (present(jvalue)) then
      RaceTrackGameFeature_jcell_AUTO_FINISH_AI => jvalue
    else
      RaceTrackGameFeature_jcell_AUTO_FINISH_AI => null()
    end if
  end subroutine

  recursive function RaceTrackGameFeature_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(RaceTrackGameFeature), pointer :: this
    allocate(this)
    this%jclass = 'RaceTrackGameFeature'
        continue ! super()
  end function
end module RaceTrackGameFeature_m

function RaceTrackGameFeature_jnew_1_jext(p1) result(this)
  use RaceTrackGameFeature_m, only: JObject, RaceTrackGameFeature_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => RaceTrackGameFeature_jnew_1(p1)
end function

