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
! package org.allbinary.logic.java.help
module JavaHelpUtil_m
  use JR_m
  use ActionEvent_m
  use File_m
  use URI_m
  use URL_m
  use LogUtil_m
  use CommonStrings_m
  use Point_m
  use Dimension_m
  use JLabel_m
  implicit none

  type, extends(JObject) :: JavaHelpUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(Point), pointer :: f_point => null()
    class(Dimension), pointer :: f_dimension => null()
    class(ActionEvent), pointer :: f_contextSensitiveHelpActionEvent => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getHelpSet_1 => JavaHelpUtil_jm_getHelpSet_1
    procedure :: jm_getHelpSet_1b => JavaHelpUtil_jm_getHelpSet_1b
    procedure :: jm_show_1 => JavaHelpUtil_jm_show_1
  end type

  class(JavaHelpUtil), pointer, save :: JavaHelpUtil_jcell_instance => null()
  logical, save :: JavaHelpUtil_jset_instance = .false.

contains

  function JavaHelpUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JavaHelpUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JavaHelpUtil)
      jresult => object
    end select
  end function

  function JavaHelpUtil_jstatic_instance() result(jresult)
    class(JavaHelpUtil), pointer :: jresult
    if (.not. JavaHelpUtil_jset_instance) then
      JavaHelpUtil_jset_instance = .true.
      JavaHelpUtil_jcell_instance => JavaHelpUtil_jnew_0()
    end if
    jresult => JavaHelpUtil_jcell_instance
  end function

  subroutine JavaHelpUtil_jsetstatic_instance(jvalue)
    class(JavaHelpUtil), target, optional :: jvalue
    JavaHelpUtil_jset_instance = .true.
    if (present(jvalue)) then
      JavaHelpUtil_jcell_instance => jvalue
    else
      JavaHelpUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function JavaHelpUtil_jnew_0() result(this)
    class(JavaHelpUtil), pointer :: this
    allocate(this)
    this%jclass = 'JavaHelpUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_point => Point_jnew_2(0, 0)
    this%f_dimension => Dimension_jnew_2(640, 480)
    this%f_contextSensitiveHelpActionEvent => ActionEvent_jnew_3(JLabel_jnew_0(), ActionEvent_jstatic_ACTION_FIRST(), null())
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function JavaHelpUtil_jm_getInstance_0() result(jresult)
    class(JavaHelpUtil), pointer :: jresult
        jresult => JavaHelpUtil_jstatic_instance()
        return
  end function

  recursive function JavaHelpUtil_jm_getHelpSet_1(this, j_filePath) result(jresult)
    class(JavaHelpUtil), target :: this
    character(len=*), intent(in) :: j_filePath
    class(HelpSet), pointer :: jresult
    class(URI), pointer :: j_helpSetURI
    class(URL), pointer :: j_helpSetURL
    class(File), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => File_jnew_1(j_filePath)
            j_helpSetURI => jtemp1%jm_toURI_0()
            j_helpSetURL => j_helpSetURI%jm_toURL_0()
            jresult => this%jm_getHelpSet_1b(j_helpSetURL)
            return
  end function

  recursive function JavaHelpUtil_jm_getHelpSet_1b(this, j_url) result(jresult)
    class(JavaHelpUtil), target :: this
    class(URL), target, optional :: j_url
    class(HelpSet), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => HelpSet_jnew_2(null(), j_url)
            return
  end function

  recursive subroutine JavaHelpUtil_jm_show_1(this, j_helpSet)
    class(JavaHelpUtil), target :: this
    class(HelpSet), target, optional :: j_helpSet
    class(HelpBroker), pointer :: j_helpBroker
    class(DisplayHelpFromSource), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_helpBroker => j_helpSet%jm_createHelpBroker_0()
            call j_helpBroker%jm_setLocation_1(this%f_point)
            call j_helpBroker%jm_setSize_1(this%f_dimension)
            jtemp2 => DisplayHelpFromSource_jnew_1(j_helpBroker)
            call jtemp2%jm_actionPerformed_1(this%f_contextSensitiveHelpActionEvent)
            call this%f_logUtil%jm_putF_3('CSH Action', JavaHelpUtil_jm_getInstance_0(), 'show')
  end subroutine

  recursive subroutine JavaHelpUtil_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(JavaHelpUtil), pointer :: j_javaHelpUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_javaHelpUtil => JavaHelpUtil_jm_getInstance_0()
            call j_javaHelpUtil%jm_show_1(j_javaHelpUtil%jm_getHelpSet_1('G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs'))
  end subroutine
end module JavaHelpUtil_m

