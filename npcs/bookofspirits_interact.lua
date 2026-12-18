local oldInteract = interact

function interact(args)
  local myId = entity.id()
  local typeName = world.entityTypeName(myId)
  world.sendEntityMessage(args.sourceId,"bookOfSpiritsNPCInteract",myId)
  return oldInteract(args)
end
