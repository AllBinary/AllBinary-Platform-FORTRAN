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
! package org.allbinary.game.score
module BasicHighScoresFactory_m
  use JR_m
  use ARunnable_m
  use BasicHighScoresGameInfoFactory_m
  use GameInfo_m
  use GameType_m
  use GameTypeFactory_m
  use RemoteHighScores_m
  use LogUtil_m
  use BooleanFactory_m
  use SoftwareInformation_m
  use AbeClientInformationInterface_m
  use SecondaryThreadPool_m
  use HighScoresBase_m
  use HighScores_m
  use HighScoresResultsListener_m
  use RecordStoreHighScores_m
  use ScoreComparator_m
  use LastFetchHighScoresFactory_m
  use HighScoresHelper2_m
  use HighScoresHelperBaseInterface_m
  use ThreadPool_m
  implicit none

  type, extends(HighScoresBase) :: BasicHighScoresFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(SoftwareInformation), pointer :: f_softwareInformation => null()
    type(JRef), allocatable :: f_highScoresArray(:)
    character(len=:), allocatable :: f_TOP
    character(len=:), allocatable :: f_SCORES
    character(len=:), allocatable :: f_PERSONAL_HIGH_SCORES
    character(len=:), allocatable :: f_WORLD_TOP_SCORES
    character(len=:), allocatable :: f_FETCH
  contains
    procedure :: jm_fetchHighScores_2 => BasicHighScoresFactory_jm_fetchHighScores_2
    procedure :: jm_fetchHighScoresPreload_3 => BasicHighScoresFactory_jm_fetchHighScoresPreload_3
    procedure :: jm_createHighScoresHelper_0 => BasicHighScoresFactory_jm_createHighScoresHelper_0
  end type


contains

  function BasicHighScoresFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicHighScoresFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicHighScoresFactory)
      jresult => object
    end select
  end function

  recursive function BasicHighScoresFactory_jnew_2(j_abeClientInformation, j_softwareInformation) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(SoftwareInformation), target, optional :: j_softwareInformation
    class(BasicHighScoresFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicHighScoresFactory'
    this%f_TOP = ''
    this%f_SCORES = ''
    this%f_PERSONAL_HIGH_SCORES = ''
    this%f_WORLD_TOP_SCORES = ''
    this%f_FETCH = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    this%f_highScoresArray = JR_newRefArray(2)
    this%f_TOP = 'Top'
    this%f_SCORES = 'Scores'
    this%f_PERSONAL_HIGH_SCORES = 'Personal Top Scores'
    this%f_WORLD_TOP_SCORES = 'World Top Scores'
    this%f_FETCH = 'fetchHighScores'
        this%f_abeClientInformation => j_abeClientInformation
        this%f_softwareInformation => j_softwareInformation
  end function

  recursive subroutine BasicHighScoresFactory_jm_fetchHighScores_2(this, j_gameInfo, j_highScoresResultsListener)
    class(BasicHighScoresFactory), target :: this
    class(GameInfo), target, optional :: j_gameInfo
    class(HighScoresResultsListener), target, optional :: j_highScoresResultsListener
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3('Getting Remote/Local HighScores', this, this%f_FETCH)
        call this%jm_fetchHighScoresPreload_3(j_gameInfo, j_highScoresResultsListener, .true.)
  end subroutine

  recursive subroutine BasicHighScoresFactory_jm_fetchHighScoresPreload_3(this, j_gameInfo, j_highScoresResultsListener, j_preload)
    class(BasicHighScoresFactory), target :: this
    class(GameInfo), target, optional :: j_gameInfo
    class(HighScoresResultsListener), target, optional :: j_highScoresResultsListener
    logical, value :: j_preload
    class(LogUtil), pointer :: j_logUtil
    class(GameType), pointer :: j_gameType
    class(GameTypeFactory), pointer :: j_gameTypeFactory
    class(GameInfo), pointer :: j_gameInfo2
    class(ThreadPool), pointer :: jtemp1
    class(BasicHighScoresGameInfoFactory), pointer :: jtemp2
    class(BasicHighScoresGameInfoFactory), pointer :: jtemp3
    class(BooleanFactory), pointer :: jtemp4
    class(LastFetchHighScoresFactory), pointer :: jtemp5
    logical :: jsc_N71191
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => SecondaryThreadPool_jm_getInstance_0()
        call jtemp1%jm_runTask_1(ARunnable_jnew_0())
  end subroutine

  recursive function BasicHighScoresFactory_jm_createHighScoresHelper_0(this) result(jresult)
    class(BasicHighScoresFactory), target :: this
    class(HighScoresHelperBaseInterface), pointer :: jresult
        jresult => HighScoresHelper2_jnew_0()
        return
  end function

  recursive function BasicHighScoresFactory_jm_loaded_1(j_index2) result(jresult)
    integer(4), value :: j_index2
    logical :: jresult
        if ((j_index2 >= 0)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module BasicHighScoresFactory_m

