! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.media.audio
module NullAudioFormat_m
  use JR_m
  implicit none

  type, extends(JObject) :: NullAudioFormat
  end type

  class(AudioFormat), pointer, save :: NullAudioFormat_jcell_NULL_AUDIO_FORMAT => null()
  logical, save :: NullAudioFormat_jset_NULL_AUDIO_FORMAT = .false.

contains

  function NullAudioFormat_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NullAudioFormat), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NullAudioFormat)
      jresult => object
    end select
  end function

  function NullAudioFormat_jstatic_NULL_AUDIO_FORMAT() result(jresult)
    class(AudioFormat), pointer :: jresult
    if (.not. NullAudioFormat_jset_NULL_AUDIO_FORMAT) then
      NullAudioFormat_jset_NULL_AUDIO_FORMAT = .true.
      NullAudioFormat_jcell_NULL_AUDIO_FORMAT => AudioFormat_jnew_7(jstatic_N65985%f_PCM_UNSIGNED, 0.0, 0, 0, 0, 0.0, .false.)
    end if
    jresult => NullAudioFormat_jcell_NULL_AUDIO_FORMAT
  end function

  subroutine NullAudioFormat_jsetstatic_NULL_AUDIO_FORMAT(jvalue)
    class(AudioFormat), target, optional :: jvalue
    NullAudioFormat_jset_NULL_AUDIO_FORMAT = .true.
    if (present(jvalue)) then
      NullAudioFormat_jcell_NULL_AUDIO_FORMAT => jvalue
    else
      NullAudioFormat_jcell_NULL_AUDIO_FORMAT => null()
    end if
  end subroutine

  function NullAudioFormat_jnew_0() result(this)
    class(NullAudioFormat), pointer :: this
    allocate(this)
    this%jclass = 'NullAudioFormat'
  end function
end module NullAudioFormat_m

