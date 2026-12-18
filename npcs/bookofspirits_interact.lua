local oldInteract = interact

function interact(args)
  local myId = entity.id()
  world.sendEntityMessage(args.sourceId,"bookOfSpiritsNPCInteract",myId)
  return oldInteract(args)
end
