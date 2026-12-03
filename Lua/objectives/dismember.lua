local objective = Traitormod.RoleManager.Objectives.Objective:new()

objective.Name = "Dismember"
objective.JobFilter = { ["medicaldoctor"] = true }
objective.AmountPoints = 1400

local function IsLimbSevered(character, limbType)
    for limb in character.AnimController.Limbs do
        if limb.type == limbType and limb.IsSevered then
            return true
        end
    end

    return false
end

function objective:Start(target)
    self.Target = target

    if self.Target == nil then return false end

    if not self:AllowedForCharacter(self.Character) then
        Traitormod.Debug("Dismember is only available for medics.")
        return false
    end

    self.Text = string.format(Traitormod.Language.ObjectiveDismember, self.Target.Name)

    return true
end

function objective:IsCompleted()
    if self.Target == nil or self.Target.IsDead or self.Target.Removed then return false end

    local bothArms = IsLimbSevered(self.Target, LimbType.LeftForearm) and IsLimbSevered(self.Target, LimbType.RightForearm)
    local bothLegs = IsLimbSevered(self.Target, LimbType.LeftLeg) and IsLimbSevered(self.Target, LimbType.RightLeg)

    return bothArms or bothLegs
end

function objective:IsFailed()
    if self.Target == nil then return false end

    return self.Target.IsDead or self.Target.Removed
end

function objective:TargetPreference(character)
    return not character.IsCaptain
end

return objective
