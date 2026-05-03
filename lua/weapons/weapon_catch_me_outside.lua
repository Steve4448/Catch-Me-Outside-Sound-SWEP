if SERVER then
    AddCSLuaFile()
elseif CLIENT then
    SWEP.WepSelectIcon = surface.GetTextureID("entities/vetes/catch_me_outside_girl.vtf")
    SWEP.IconOverride = "entities/vetes/catch_me_outside_girl.vtf"
end

SWEP.PrintName = "Catch me outside"
SWEP.Author = "Vetes"
SWEP.Purpose = "Memes"
SWEP.Instructions = "Primary to play \"Catch me outside\"\nSecondary to play a remixed song."
SWEP.ViewModel = Model("models/weapons/v_hands.mdl")
SWEP.WorldModel = Model("models/vetes/catch_me_outside_wmodel.mdl")
SWEP.Weight = 5
SWEP.Slot = 0
SWEP.SlotPos = 10
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false
SWEP.Category = "Vetes' SWeps"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.HoldType = "normal"

SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"
SWEP.Primary.Sound			= Sound("weapons/vetes/catch_me_outside.wav")
SWEP.Primary.Delay = 4

SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none"
SWEP.Secondary.Sound			= Sound("weapons/vetes/catch_me_outside_song.mp3") -- https://www.youtube.com/watch?v=_IQUrR2qkj4
SWEP.Secondary.Delay = 190

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
    self:DrawShadow(false)
end

function SWEP:PrimaryAttack()
    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
    if (CLIENT) then return end
    self:GetOwner():EmitSound(self.Primary.Sound, 60, 100, 1)
end

function SWEP:SecondaryAttack()
    self:SetNextSecondaryFire(CurTime() + self.Secondary.Delay)
    if (CLIENT) then return end
    self:GetOwner():EmitSound(self.Secondary.Sound, 60, 100, 1)
end

function SWEP:DrawWorldModel()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end

function SWEP:DrawWorldModelTranslucent()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end

hook.Add("PlayerSwitchWeapon", "PlayerSwitchWeaponCatchMeOutsideStop", function(ply, oldWep, newWep)
    if IsValid(oldWep) and oldWep:GetClass() == "weapon_catch_me_outside" then
        ply:StopSound(oldWep.Secondary.Sound)
    end
end)