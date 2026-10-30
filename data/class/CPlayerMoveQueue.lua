-- CPlayerMoveQueue in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x006EAC00, name = "CPlayerMoveQueue::HasEventBetween", size = 0x40 },
    { at = 0x006EB4E0, name = "CPlayerMoveQueue::FreeAllExceptTimeSync", size = 0xA1 },
    { at = 0x006EB590, name = "CPlayerMoveQueue::UnlinkEventById", size = 0xB2 },
    { at = 0x006EBC70, name = "CPlayerMoveQueue::AllocEvent", size = 0xB1 },
    { at = 0x006EC090, name = "CPlayerMoveQueue::Enqueue", size = 0xD4 },
    { at = 0x006EC170, name = "CPlayerMoveQueue::RequeueEntry", size = 0x7B },
    { at = 0x006EC1F0, name = "CPlayerMoveQueue::FreeAll", size = 0xC6 },
  },
  globals = {
    { at = 0x00ADA370, name = "CPlayerMoveQueue::s_freeList" },
  },
}
