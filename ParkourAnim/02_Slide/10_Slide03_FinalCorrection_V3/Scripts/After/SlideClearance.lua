-- Slide clearance (V3). Lets the player slide under solid things the body really fits under.
-- Why it is needed: head, chest and hips already go down with the pose, but the invisible root box stays
-- 1.97 to 3.97 studs over the floor, so it hit every solid beam lower than about 4 studs.
-- During a slide the root box stops colliding and a shorter box takes its place, with the same width and depth.
-- Walls, posts, floors and beams still collide. The root box comes back only when there is room for it.
-- The root box is not resized: the camera reads its size, so that would move the view.
-- Runs on the player's own computer, which is where Roblox simulates the character's physics.
local TOP=2.9        -- top of the short box over the floor. Nothing lower than this can be slid under
local STAND=4.8      -- room needed to run, same number the controller uses for climbing
local CROUCH=4.45    -- room needed for the normal crouch
local HOLD=.47       -- the pose waits here (lowest part of the slide) while something low is overhead
local CATCH=1.25     -- how fast the pose catches up after waiting
local END=.9
local UP=Vector3.yAxis
return function(character,humanoid,root)
 local self={low=false,holding=false,ceiling=nil}
 local params=RaycastParams.new()
 params.FilterType=Enum.RaycastFilterType.Exclude
 params.FilterDescendantsInstances={character}
 params.RespectCanCollide=true
 local overlap=OverlapParams.new()
 overlap.FilterType=Enum.RaycastFilterType.Exclude
 overlap.FilterDescendantsInstances={character}
 overlap.RespectCanCollide=true
 local box
 local function half() return humanoid.HipHeight+root.Size.Y*.5 end
 local function lower()
  if not box then
   local bottom=half()-root.Size.Y*.5
   box=Instance.new("Part")
   box.Name="SlideBox"
   box.Size=Vector3.new(root.Size.X,TOP-bottom,root.Size.Z)
   box.Transparency=1 box.CanQuery=false box.CanTouch=false box.Massless=true box.CastShadow=false
   box.CustomPhysicalProperties=root.CurrentPhysicalProperties
   local w=Instance.new("Weld")
   w.Part0,w.Part1=root,box
   w.C0=CFrame.new(0,(TOP+bottom)*.5-half(),0)
   w.Parent=box
   box.Parent=character
  end
  root.CanCollide=false
 end
 -- nothing solid may be inside the root box when it comes back
 local function rootFits()
  local probe=Instance.new("Part")
  probe.Size=root.Size-Vector3.new(.1,.1,.1)
  probe.CFrame=root.CFrame
  probe.CanCollide=false probe.Anchored=true probe.Transparency=1
  probe.Parent=character
  local n=#workspace:GetPartsInPart(probe,overlap)
  probe:Destroy()
  return n==0
 end
 local function raise()
  root.CanCollide=true
  if box then box:Destroy() box=nil end
  if self.low then humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,true) end
  self.low,self.holding,self.ceiling=false,false,nil
 end
 -- lowest solid thing over the body, from behind the head to `ahead` studs in front, up to STAND over the floor
 local function overhead(dir,ahead)
  local feet=root.Position-UP*half()
  local side=dir:Cross(UP)
  local wall=workspace:Raycast(feet+UP*1.6,dir*ahead,params)
  if wall then ahead=math.max(0,wall.Distance-.2) end
  local best
  local z=-1.3
  while true do
   for _,x in {-.7,0,.7} do
    local from=feet+dir*z+side*x+UP*1
    local hit=workspace:Raycast(from,UP*(STAND-1),params)
    if hit then local y=hit.Position.Y-feet.Y best=math.min(best or y,y) end
   end
   if z>=ahead then break end
   z=math.min(z+.6,ahead)
  end
  return best
 end
 self.overhead=overhead
 function self:begin()
  self.p,self.holding,self.behind=0,false,false
  lower()
 end
 -- pose time for this frame of the slide. The movement keeps its own clock, only the pose waits
 function self:pose(dt,t,dir,speed)
  local p=self.p or 0
  self.ceiling=nil
  if t>=HOLD-.12 and p<END then self.ceiling=overhead(dir,math.min(speed*.35,4)) end
  self.holding=self.ceiling~=nil and p>=HOLD-.05 and p<HOLD+.1
  self.behind=p<t-dt*1.5
  if self.holding then p=math.max(p,math.min(t,HOLD)) else p=math.min(t,p+dt*(self.behind and CATCH or 1)) end
  self.p=p
  return p
 end
 -- how fast the pose is playing, for the other players
 function self:rate() return self.holding and 0 or self.behind and CATCH or nil end
 -- the slide movement is over: stand up, or stay low when there is no room
 function self:finish(dir,speed)
  self.ceiling=overhead(dir,0)
  if self.ceiling or not rootFits() then
   self.low=true
   humanoid.Jump=false
   humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,false)
  else raise() end
 end
 -- every frame after a slide that ended low. Returns true while the player has to stay down
 function self:check(crouched)
  if not self.low then return false end
  local v=root.AssemblyLinearVelocity*Vector3.new(1,0,1)
  local dir=v.Magnitude>.5 and v.Unit or (root.CFrame.LookVector*Vector3.new(1,0,1)).Unit
  self.ceiling=overhead(dir,math.min(v.Magnitude*.3,2))
  if (not self.ceiling or (crouched and self.ceiling>CROUCH)) and rootFits() then raise() end
  return self.low
 end
 function self:reset() raise() self.p=nil end
 return self
end
