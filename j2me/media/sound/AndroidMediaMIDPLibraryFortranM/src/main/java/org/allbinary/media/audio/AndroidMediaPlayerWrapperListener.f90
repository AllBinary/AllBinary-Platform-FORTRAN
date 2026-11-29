! Generated Code Do Not Modify
! package org.allbinary.media.audio
module AndroidMediaPlayerWrapperListener_m
  use JR_m
  use PlayerListener_m
  use MediaPlayer_m
  use LogUtil_m
  use StringMaker_m
  use CommonLabels_m
  use CommonStrings_m
  use AndroidMediaPlayerWrapper_m
  implicit none

  type, extends(JObject) :: AndroidMediaPlayerWrapperListener
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(AndroidMediaPlayerWrapper), pointer :: f_androidMediaPlayerWrapper => null()
    class(OnBufferingUpdateListener), pointer :: f_mOnBufferingUpdateListener => null()
    class(OnPreparedListener), pointer :: f_mOnPreparedListener => null()
    class(OnErrorListener), pointer :: f_mOnErrorListener => null()
    class(OnCompletionListener), pointer :: f_mOnCompletionListener => null()
  end type


contains

  function AndroidMediaPlayerWrapperListener_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidMediaPlayerWrapperListener), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidMediaPlayerWrapperListener)
      jresult => object
    end select
  end function

  recursive function AndroidMediaPlayerWrapperListener_jnew_1(j_androidMediaPlayerWrapper) result(this)
    class(AndroidMediaPlayerWrapper), target, optional :: j_androidMediaPlayerWrapper
    class(AndroidMediaPlayerWrapperListener), pointer :: this
    class(MediaPlayer), pointer :: j_mediaPlayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AndroidMediaPlayerWrapperListener'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_androidMediaPlayerWrapper => AndroidMediaPlayerWrapper_jstatic_NULL_ANDROID_MEDIA_P_89fbef4f()
    this%f_mOnBufferingUpdateListener => AndroidMediaPlayerOnBufferingUpdateListener_jnew_1(this)
    this%f_mOnPreparedListener => AndroidMediaPlayerOnPreparedListener_jnew_1(this)
    this%f_mOnErrorListener => AndroidMediaPlayerOnErrorListener_jnew_1(this)
    this%f_mOnCompletionListener => AndroidMediaPlayerOnCompletionListener_jnew_1(this)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
            this%f_androidMediaPlayerWrapper => j_androidMediaPlayerWrapper
            j_mediaPlayer => j_androidMediaPlayerWrapper%jm_getMediaPlayer_0()
            call j_mediaPlayer%jm_setOnCompletionListener_1(this%f_mOnCompletionListener)
            call j_mediaPlayer%jm_setOnBufferingUpdateListener_1(this%f_mOnBufferingUpdateListener)
            call j_mediaPlayer%jm_setOnPreparedListener_1(this%f_mOnPreparedListener)
            call j_mediaPlayer%jm_setOnErrorListener_1(this%f_mOnErrorListener)
  end function
end module AndroidMediaPlayerWrapperListener_m

