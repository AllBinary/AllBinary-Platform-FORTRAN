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
module RemoteHighScores_m
  use JR_m
  use Enumeration_m
  use BasicArrayList_m
  use GameInfo_m
  use HighScore_m
  use HighScores_m
  use RemoteErrorHighScoresSingletonFactory_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use SoftwareInformation_m
  use AbeClientInformationInterface_m
  use CommonLabels_m
  use CommonStrings_m
  use ABHashtable_m
  use EnumerationUtil_m
  use Long_m
  use Boolean_m
  use RemoteHighScoresProcessorFactory_m
  use RemoteHighScoresSubmissionProcessorFactory_m
  use RemoteHighScoresData_m
  use RemoteHighScoresProcessorInterface_m
  use RemoteHighScoresSubmissionProcessorInterface_m
  implicit none

  type, extends(HighScores) :: RemoteHighScores
    class(LogUtil), pointer :: f_logUtil => null()
    class(EnumerationUtil), pointer :: f_enumerationUtil => null()
    class(AbeClientInformationInterface), pointer :: f_abeClientInformation => null()
    class(SoftwareInformation), pointer :: f_softwareInformation => null()
    logical :: f_ascending_u0 = .false.
    character(len=:), allocatable :: f_ASCENDING_u9
  contains
    procedure :: jm_addHighScore_1 => RemoteHighScores_jm_addHighScore_1
    procedure :: jm_update_1 => RemoteHighScores_jm_update_1
    procedure :: jm_setAscending_1 => RemoteHighScores_jm_setAscending_1
    procedure :: jm_getAscending_0 => RemoteHighScores_jm_getAscending_0
    procedure :: jm_getSoftwareInformation_0 => RemoteHighScores_jm_getSoftwareInformation_0
  end type

  class(ABHashtable), pointer, save :: RemoteHighScores_jcell_hashTable => null()
  logical, save :: RemoteHighScores_jset_hashTable = .false.

contains

  function RemoteHighScores_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RemoteHighScores), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RemoteHighScores)
      jresult => object
    end select
  end function

  function RemoteHighScores_jstatic_hashTable() result(jresult)
    class(ABHashtable), pointer :: jresult
    class(StdUtil), pointer :: jtemp1
    if (.not. RemoteHighScores_jset_hashTable) then
      RemoteHighScores_jset_hashTable = .true.
      jtemp1 => StdUtil_jm_getInstance_0()
    RemoteHighScores_jcell_hashTable => jtemp1%jm_createHashtable_0()
    end if
    jresult => RemoteHighScores_jcell_hashTable
  end function

  subroutine RemoteHighScores_jsetstatic_hashTable(jvalue)
    class(ABHashtable), target, optional :: jvalue
    RemoteHighScores_jset_hashTable = .true.
    if (present(jvalue)) then
      RemoteHighScores_jcell_hashTable => jvalue
    else
      RemoteHighScores_jcell_hashTable => null()
    end if
  end subroutine

  recursive function RemoteHighScores_jnew_7(j_abeClientInformation, j_softwareInformation, j_gameInfo, j_heading, j_columnTwoHeading, j_ascending, j_preload) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(SoftwareInformation), target, optional :: j_softwareInformation
    class(GameInfo), target, optional :: j_gameInfo
    character(len=*), intent(in) :: j_heading
    character(len=*), intent(in) :: j_columnTwoHeading
    logical, value :: j_ascending
    logical, value :: j_preload
    class(RemoteHighScores), pointer :: this
    class(RemoteHighScoresProcessorInterface), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RemoteHighScores'
    this%f_ASCENDING_u9 = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_enumerationUtil => EnumerationUtil_jm_getInstance_0()
    
    
    
    this%f_ASCENDING_u9 = 'ASCENDING'
        continue ! super()
        this%f_abeClientInformation => j_abeClientInformation
        this%f_softwareInformation => j_softwareInformation
        call this%jm_setAscending_1(j_ascending)
        if (j_preload) then
            jtemp2 => RemoteHighScoresProcessorFactory_jm_getInstance_0()
            call jtemp2%jm_process_3(this, this%f_abeClientInformation, j_gameInfo)
        end if
  end function

  recursive function RemoteHighScores_jm_getInstance_6(j_abeClientInformation, j_softwareInformation, j_gameInfo, j_heading, j_columnTwoHeading, j_isAscending) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(SoftwareInformation), target, optional :: j_softwareInformation
    class(GameInfo), target, optional :: j_gameInfo
    character(len=*), intent(in) :: j_heading
    character(len=*), intent(in) :: j_columnTwoHeading
    logical, value :: j_isAscending
    class(HighScores), pointer :: jresult
        jresult => RemoteHighScores_jm_getInstancePreload_7(j_abeClientInformation, j_softwareInformation, j_gameInfo, j_heading, j_columnTwoHeading, j_isAscending, .true.)
        return
  end function

  recursive function RemoteHighScores_jm_getInstancePreload_7(j_abeClientInformation, j_softwareInformation, j_gameInfo, j_heading, j_columnTwoHeading, j_isAscending, j_preload) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(SoftwareInformation), target, optional :: j_softwareInformation
    class(GameInfo), target, optional :: j_gameInfo
    character(len=*), intent(in) :: j_heading
    character(len=*), intent(in) :: j_columnTwoHeading
    logical, value :: j_isAscending
    logical, value :: j_preload
    class(HighScores), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(HighScores), pointer :: j_highScores
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            associate (jstaticref1 => RemoteHighScores_jstatic_hashTable())
            j_highScores => HighScores_jcast(jstaticref1%jm_get_1(j_gameInfo))
            end associate
            if ((.not. associated(j_highScores))) then
                j_highScores => RemoteHighScores_jnew_7(j_abeClientInformation, j_softwareInformation, j_gameInfo, j_heading, j_columnTwoHeading, j_isAscending, j_preload)
                associate (jstaticref2 => RemoteHighScores_jstatic_hashTable())
                jdiscardRef => jstaticref2%jm_put_2(j_gameInfo, j_highScores)
                end associate
            end if
            jresult => j_highScores
            return
  end function

  recursive subroutine RemoteHighScores_jm_addHighScore_1(this, j_newHighScore)
    class(RemoteHighScores), target :: this
    class(HighScore), target, optional :: j_newHighScore
    class(RemoteHighScoresSubmissionProcessorInterface), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => RemoteHighScoresSubmissionProcessorFactory_jm_getInstance_0()
        call jtemp3%jm_process_3(this, this%f_abeClientInformation, j_newHighScore)
  end subroutine

  recursive subroutine RemoteHighScores_jm_update_1(this, j_hashtable)
    class(RemoteHighScores), target :: this
    class(ABHashtable), target, optional :: j_hashtable
    class(BasicArrayList), pointer :: j_vector
    character(len=:), allocatable :: j_NEXT_ELEMENT
    class(CommonStrings), pointer :: j_commonStrings
    class(Enumeration), pointer :: j_enumeration
    class(JObject), pointer :: j_nextElement
    integer(4) :: j_size
    class(BasicArrayList), pointer :: j_highScoreVector
    character(len=:), allocatable :: j_displayName
    character(len=:), allocatable :: j_score
    integer(8) :: j_longScore
    class(HighScore), pointer :: j_highScore
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp4
    class(RemoteHighScoresData), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(CommonLabels), pointer :: jtemp9
    class(BasicArrayList), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => this%jm_getList_0()
        call jtemp4%jm_clear_0()
        jtemp5 => RemoteHighScoresData_jm_getInstance_0()
        j_vector => BasicArrayList_jcast(j_hashtable%jm_get_1(jtemp5%f_HIGH_SCORES))
        if (associated(j_vector)) then
            j_size = j_vector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_highScoreVector => BasicArrayList_jcast(j_vector%jm_get_1(j_index))
                j_displayName = JR_toString(j_highScoreVector%jm_get_1(0))
                j_score = JR_toString(j_highScoreVector%jm_get_1(1))
                j_longScore = Long_jm_parseLong_1(j_score)
                j_highScore => HighScore_jnew_4((-1), j_displayName, null(), j_longScore)
                jtemp10 => this%jm_getList_0()
                jdiscardBoolean = jtemp10%jm_add_1(j_highScore)
                j_index = j_index + 1
            end do
        else
            jtemp9 => CommonLabels_jm_getInstance_0()
            jtemp8 => StringMaker_jnew_0()
            jtemp7 => jtemp8%jm_append_1(jtemp9%f_NEXT)
            jtemp6 => jtemp7%jm_append_1('Element: ')
            j_NEXT_ELEMENT = jtemp6%jm_toString_0()
            j_commonStrings => CommonStrings_jm_getInstance_0()
            j_enumeration => j_hashtable%jm_elements_0()
            continue
            do while (this%f_enumerationUtil%jm_hasMoreElements_1(j_enumeration))
                j_nextElement => this%f_enumerationUtil%jm_nextElement_1(j_enumeration)
                call this%f_logUtil%jm_putF_3((j_NEXT_ELEMENT // JR_toString(j_nextElement)), this, j_commonStrings%f_PROCESS)
            end do
        end if
  end subroutine

  recursive subroutine RemoteHighScores_jm_setAscending_1(this, j_ascending)
    class(RemoteHighScores), target :: this
    logical, value :: j_ascending
        this%f_ascending_u0 = j_ascending
  end subroutine

  recursive function RemoteHighScores_jm_getAscending_0(this) result(jresult)
    class(RemoteHighScores), target :: this
    logical :: jresult
        jresult = this%f_ascending_u0
        return
  end function

  recursive function RemoteHighScores_jm_getSoftwareInformation_0(this) result(jresult)
    class(RemoteHighScores), target :: this
    class(SoftwareInformation), pointer :: jresult
        jresult => this%f_softwareInformation
        return
  end function
end module RemoteHighScores_m

