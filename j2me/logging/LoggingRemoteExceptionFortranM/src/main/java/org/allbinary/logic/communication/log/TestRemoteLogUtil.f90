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
! package org.allbinary.logic.communication.log
module TestRemoteLogUtil_m
  use JR_m
  use Globals_m
  use CommonStrings_m
  use LogUtil_m
  implicit none

  type, extends(JObject) :: TestRemoteLogUtil
  end type

  character(len=:), allocatable, save :: TestRemoteLogUtil_jcell_PATH
  logical, save :: TestRemoteLogUtil_jset_PATH = .false.

contains

  function TestRemoteLogUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TestRemoteLogUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TestRemoteLogUtil)
      jresult => object
    end select
  end function

  function TestRemoteLogUtil_jstatic_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. TestRemoteLogUtil_jset_PATH) then
      TestRemoteLogUtil_jset_PATH = .true.
      TestRemoteLogUtil_jcell_PATH = JR_unescape('G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\')
    end if
    jresult = TestRemoteLogUtil_jcell_PATH
  end function

  subroutine TestRemoteLogUtil_jsetstatic_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    TestRemoteLogUtil_jset_PATH = .true.
    TestRemoteLogUtil_jcell_PATH = jvalue
  end subroutine

  recursive function TestRemoteLogUtil_jnew_0() result(this)
    class(TestRemoteLogUtil), pointer :: this
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    class(Globals), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TestRemoteLogUtil'
        jtemp2 = JR_className(this)
        jtemp1 => Globals_jm_getInstance_0()
        call jtemp1%jm_init_2(jtemp2%jm_getClassLoader_0(), TestRemoteLogUtil_jstatic_PATH())
        j_logUtil => LogUtil_jm_getInstance_0()
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call j_logUtil%jm_put_4(j_commonStrings%f_EXCEPTION, JR_boxString('Test'), 'TestClass', JR_newJObject('Exception'))
  end function

  recursive subroutine TestRemoteLogUtil_jm_main_1(j_args)
    type(JString) :: j_args(:)
        TestRemoteLogUtil_jnew_0()
  end subroutine
end module TestRemoteLogUtil_m

