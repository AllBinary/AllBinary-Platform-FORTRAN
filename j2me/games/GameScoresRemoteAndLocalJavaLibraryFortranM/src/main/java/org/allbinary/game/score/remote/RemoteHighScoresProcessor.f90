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
module RemoteHighScoresProcessor_m
  use JR_m
  use GameInfo_m
  use GameInfoData_m
  use GameConfigurationCentral_m
  use DisplayInfoSingleton_m
  use LogUtil_m
  use XmlRpcAbeClient_m
  use BooleanFactory_m
  use NoCrypt_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use ABHashtable_m
  use HashtableUtil_m
  use RemoteHighScoresProcessorInterface_m
  use RemoteHighScoresData_m
  use XmlRpcRemoteHighScoresClient_m
  use RemoteHighScores_m
  use SoftwareInformation_m
  use Boolean_m
  implicit none

  type, extends(RemoteHighScoresProcessorInterface) :: RemoteHighScoresProcessor
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(NoCrypt), pointer :: f_noCrypt => null()
  contains
    procedure :: jm_process_3 => RemoteHighScoresProcessor_jm_process_3
  end type


contains

  function RemoteHighScoresProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteHighScoresProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteHighScoresProcessor)
      jresult => object
    end select
  end function

  recursive function RemoteHighScoresProcessor_jnew_0() result(this)
    class(RemoteHighScoresProcessor), pointer :: this
    allocate(this)
    this%jclass = 'RemoteHighScoresProcessor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_noCrypt => NoCrypt_jnew_0()
        continue
  end function

  recursive subroutine RemoteHighScoresProcessor_jm_process_3(this, j_remoteHighScores, j_abeClientInformation, j_gameInfo)
    class(RemoteHighScoresProcessor), target :: this
    class(RemoteHighScores), target, optional :: j_remoteHighScores
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(GameInfo), target, optional :: j_gameInfo
    class(GameInfoData), pointer :: j_gameInfoData
    class(ABHashtable), pointer :: j_hashtable
    class(DisplayInfoSingleton), pointer :: j_displayInfoSingleton
    class(ABHashtable), pointer :: j_resultHashtable
    class(HashtableUtil), pointer :: jtemp1
    class(SoftwareInformation), pointer :: jtemp2
    logical :: jtemp3
    class(BooleanFactory), pointer :: jtemp4
    class(RemoteHighScoresData), pointer :: jtemp5
    class(GameConfigurationCentral), pointer :: jtemp6
    class(XmlRpcRemoteHighScoresClient), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('Begin Remote HighScores Retrieval', this, this%f_commonStrings%f_PROCESS)
        j_gameInfoData => GameInfoData_jm_getInstance_0()
        j_hashtable => j_abeClientInformation%jm_toHashtable_0()
        jtemp1 => HashtableUtil_jm_getInstance_0()
        call jtemp1%jm_putAll_2(j_gameInfo%jm_toHashtable_0(), j_hashtable)
        jtemp2 => j_remoteHighScores%jm_getSoftwareInformation_0()
        jdiscardRef => j_hashtable%jm_put_2(j_gameInfoData%f_SOFTWARE_INFORMATION, jtemp2%jm_toString_0())
        jtemp3 = j_remoteHighScores%jm_getAscending_0()
        jdiscardRef => j_hashtable%jm_put_2(j_remoteHighScores%f_ASCENDING_u9, JR_toString(jtemp3))
        j_displayInfoSingleton => DisplayInfoSingleton_jm_getInstance_0()
        jtemp4 => BooleanFactory_jm_getInstance_0()
        jdiscardRef => j_hashtable%jm_put_2(j_displayInfoSingleton%f_ORIENTATION, jtemp4%jm_toStringb_1(j_displayInfoSingleton%jm_isPortrait_0()))
        jtemp5 => RemoteHighScoresData_jm_getInstance_0()
        jtemp6 => GameConfigurationCentral_jm_getInstance_0()
        jdiscardRef => j_hashtable%jm_put_2(jtemp5%f_GAME_CONFIGURATION, jtemp6%jm_toString_0())
        if (XmlRpcAbeClient_jstatic_isOnline()) then
            jtemp7 => XmlRpcRemoteHighScoresClient_jnew_3(j_abeClientInformation, 'highscoresservicessl.php', 'HighScoresService.process')
            j_resultHashtable => ABHashtable_jcast(jtemp7%jm_get_2(j_hashtable, this%f_noCrypt))
            call j_remoteHighScores%jm_update_1(j_resultHashtable)
        end if
  end subroutine
end module RemoteHighScoresProcessor_m

