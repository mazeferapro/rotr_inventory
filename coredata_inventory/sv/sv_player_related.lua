local meta = FindMetaTable('Player')
local metagive = meta.GiveAmmo
local metawep = meta.Give
hook.Add('OnEntityCreated', 'ArcCW_DefaultClipOVERRIDE', function(ent)
    if not ent.ArcCW then return end
    ent.Primary.DefaultClip = 0
end)

function meta:Give(class, noammo, direct)
    if not direct then
        metawep(self, class, noammo)
        return
    end

    self:GetInventory():Add(sup_inv.GetByName(class))
end

function meta:GiveAmmo(amount, type, hidePopup, direct)
    if not direct then
        metagive(self, amount, type, hidePopup)
        return
    end

    self:GetInventory():Add(sup_inv.GetByName(type), amount)
end