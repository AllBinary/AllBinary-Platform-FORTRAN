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
module RemoteHighScoresSubmissionProcessor_m
  use JR_m
  use GameInfoData_m
  use GameConfigurationCentral_m
  use HighScore_m
  use DisplayInfoSingleton_m
  use LogUtil_m
  use XmlRpcAbeClient_m
  use BooleanFactory_m
  use NoCrypt_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use ABHashtable_m
  use HashtableUtil_m
  use Long_m
  use RemoteHighScoresSubmissionProcessorInterface_m
  use RemoteHighScoresData_m
  use XmlRpcRemoteHighScoresClient_m
  use RemoteHighScores_m
  use GameInfo_m
  use SoftwareInformation_m
  use Boolean_m
  implicit none

  type, extends(RemoteHighScoresSubmissionProcessorInterface) :: RemoteHighScoresSubmissionProcessor
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(NoCrypt), pointer :: f_noCrypt => null()
  contains
    procedure :: jm_process_3 => RemoteHighScoresSubmissionProcessor_jm_process_3
  end type


contains

  function RemoteHighScoresSubmissionProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteHighScoresSubmissionProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteHighScoresSubmissionProcessor)
      jresult => object
    end select
  end function

  recursive function RemoteHighScoresSubmissionProcessor_jnew_0() result(this)
    class(RemoteHighScoresSubmissionProcessor), pointer :: this
    allocate(this)
    this%jclass = 'RemoteHighScoresSubmissionProcessor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_noCrypt => NoCrypt_jnew_0()
        continue
  end function

  recursive subroutine RemoteHighScoresSubmissionProcessor_jm_process_3(this, j_remoteHighScores, j_abeClientInformation, j_highScore)
    class(RemoteHighScoresSubmissionProcessor), target :: this
    class(RemoteHighScores), target, optional :: j_remoteHighScores
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(HighScore), target, optional :: j_highScore
    class(GameInfoData), pointer :: j_gameInfoData
    class(ABHashtable), pointer :: j_hashtable
    class(DisplayInfoSingleton), pointer :: j_displayInfoSingleton
    class(ABHashtable), pointer :: j_resultHashtable
    class(HashtableUtil), pointer :: jtemp1
    class(GameInfo), pointer :: jtemp2
    class(RemoteHighScoresData), pointer :: jtemp3
    class(RemoteHighScoresData), pointer :: jtemp4
    class(SoftwareInformation), pointer :: jtemp5
    logical :: jtemp6
    class(BooleanFactory), pointer :: jtemp7
    class(RemoteHighScoresData), pointer :: jtemp8
    class(GameConfigurationCentral), pointer :: jtemp9
    class(RemoteHighScoresData), pointer :: jtemp10
    class(XmlRpcRemoteHighScoresClient), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3('Begin Remote HighScores Submission', this, this%f_commonStrings%f_PROCESS)
            j_gameInfoData => GameInfoData_jm_getInstance_0()
            j_hashtable => j_abeClientInformation%jm_toHashtable_0()
            jtemp2 => j_highScore%jm_getGameInfo_0()
            jtemp1 => HashtableUtil_jm_getInstance_0()
            call jtemp1%jm_putAll_2(jtemp2%jm_toHashtable_0(), j_hashtable)
            jtemp3 => RemoteHighScoresData_jm_getInstance_0()
            jdiscardRef => j_hashtable%jm_put_2(jtemp3%f_CUSTOMER_USER_NAME, 'None')
            jtemp4 => RemoteHighScoresData_jm_getInstance_0()
            jdiscardRef => j_hashtable%jm_put_2(jtemp4%f_DISPLAY_NAME, j_highScore%jm_getName_0())
            jtemp5 => j_remoteHighScores%jm_getSoftwareInformation_0()
            jdiscardRef => j_hashtable%jm_put_2(j_gameInfoData%f_SOFTWARE_INFORMATION, jtemp5%jm_toString_0())
            jtemp6 = j_remoteHighScores%jm_getAscending_0()
            jdiscardRef => j_hashtable%jm_put_2(j_remoteHighScores%f_ASCENDING_u9, JR_toString(jtemp6))
            j_displayInfoSingleton => DisplayInfoSingleton_jm_getInstance_0()
            jtemp7 => BooleanFactory_jm_getInstance_0()
            jdiscardRef => j_hashtable%jm_put_2(j_displayInfoSingleton%f_ORIENTATION, jtemp7%jm_toStringb_1(j_displayInfoSingleton%jm_isPortrait_0()))
            jtemp8 => RemoteHighScoresData_jm_getInstance_0()
            jtemp9 => GameConfigurationCentral_jm_getInstance_0()
            jdiscardRef => j_hashtable%jm_put_2(jtemp8%f_GAME_CONFIGURATION, jtemp9%jm_toString_0())
            jtemp10 => RemoteHighScoresData_jm_getInstance_0()
            jdiscardRef => j_hashtable%jm_put_2(jtemp10%f_SCORE, JR_longString(j_highScore%jm_getScore_0()))
            if (XmlRpcAbeClient_jstatic_isOnline()) then
                jtemp11 => XmlRpcRemoteHighScoresClient_jnew_3(j_abeClientInformation, 'highscoresubmissionservicessl.php', 'HighScoreSubmissionService.process')
                j_resultHashtable => ABHashtable_jcast(jtemp11%jm_get_2(j_hashtable, this%f_noCrypt))
                call j_remoteHighScores%jm_update_1(j_resultHashtable)
            end if
  end subroutine
end module RemoteHighScoresSubmissionProcessor_m

