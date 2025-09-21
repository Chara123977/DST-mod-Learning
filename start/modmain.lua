--print("Dont Starve Together Mod")

AddPrefabPostInit("tentaclespike", function(inst)
    if not GLOBAL.TheWorld.ismastersim then
        return
    end
    if inst.components.finiteuses then
        inst:RemoveComponent("finiteuses")
    end
end)

AddRecipe2("krampus_sack", 
    {Ingredient("pocketwatch_dismantler", 0), Ingredient("twigs", 4), Ingredient("rope", 2), Ingredient("pocketwatch_parts", 10)},
    GLOBAL.TECH.MAGIC_THREE,{no_deconstruction=true,nounlock=true},{"CONTAINERS"})

AddRecipe2("alterguardianhatshard",
    {Ingredient("purebrilliance", 20), Ingredient("moonglass", 40), Ingredient("moonstorm_spark", 5)},
    GLOBAL.TECH.LUNARFORGING_TWO,{nounlock=true},{"LIGHT"})

AddRecipe2("alterguardianhat",
    {Ingredient("alterguardianhatshard", 5), Ingredient("opalpreciousgem", 3), Ingredient("purebrilliance", 10), Ingredient("moonstorm_static_item", 1)},
    GLOBAL.TECH.LUANRFORGING_TWO,{nounlock=true},{"LIGHT","CLOTHING"})
