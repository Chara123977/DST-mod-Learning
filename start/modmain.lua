--print("Dont Starve Together Mod")

AddRecipe2("krampus_sack", 
    {Ingredient("pocketwatch_dismantler", 0), Ingredient("twigs", 4), Ingredient("rope", 2), Ingredient("pocketwatch_parts", 10)},
    GLOBAL.TECH.MAGIC_THREE,{no_deconstruction=true,nounlock=true},{"CONTAINERS"})

AddRecipe2("alterguardianhatshard",
    {Ingredient("purebrilliance", 20), Ingredient("moonglass", 40), Ingredient("moonstorm_spark", 5)},
    GLOBAL.TECH.LUNARFORGING_TWO,{nounlock=true},{"LIGHT"})

AddRecipe2("alterguardianhat",
    {Ingredient("alterguardianhatshard", 5), Ingredient("opalpreciousgem", 3), Ingredient("purebrilliance", 10), Ingredient("moonstorm_static_item", 1)},
    GLOBAL.TECH.LUANRFORGING_TWO,{nounlock=true},{"LIGHT","CLOTHING"})

AddPrefabPostInit("armordreadstone",function(inst)
    if not GLOBAL.TheWorld.ismastersim then
        return
    end
    if not inst:HasTag("heavyarmor") then
        inst:AddTag("heavyarmor")
    end    
end)

AddPrefabPostInit("yellowamulet", function(inst)
    if not GLOBAL.TheWorld.ismastersim then
        return
    end
    if inst.components.fueled then
        inst:RemoveComponent("fueled")
    end
end)

AddPrefabPostInit("tentaclespike", function(inst)
    if not GLOBAL.TheWorld.ismastersim then
        return
    end
    if inst.components.finiteuses then
        inst:RemoveComponent("finiteuses")
    end
end)

AddPrefabPostInit("alterguardianhat_projectile",function(inst)
    if not GLOBAL.TheWorld.ismastersim then
        return
    end
    if inst.components.combat then
        inst.components.combat:SetDefaultDamage(0)
        inst:AddComponent("planardamage")
        inst.components.planardamage:SetBaseDamage(TUNING.ALTERGUARDIANHAT_GESTALT_DAMAGE)
    end
end)

AddPrefabPostInit("alterguardianhat", function(inst)
    if not GLOBAL.TheWorld.ismastersim then
        return
    end
    if inst.components.equippable then
        local oldonequip = inst.components.equippable.SetOnEquip
        local oldonupequip = inst.components.equippable.SetOnUnequip
        inst.components.equippable:SetOnEquip(function(inst, owner)
            print(owner.userid .. " equipped the Alter Guardian Hat")
            oldonequip(inst, owner)
            if owner:HasTag("player") and owner.components.hunger~=nil then
                owner:AddDebuff("hungerregenbuff", "hungerregenbuff")
            end
        inst.components.equippable.SetOnUnequip = function(inst, owner)
            oldonupequip(inst, owner)
            if owner:HasTag("player") and owner.components.hunger~=nil then     
                    owner:RemoveDebuff("hungerregenbuff")
                end
            end
        end)
    end
    --还要把5宝珠的伤害计算逻辑改一下
end)
