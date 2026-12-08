-- MapaDrops.lua
-- Mapeia: "Nome do material" -> "Prefixo do nome do NPC"
-- O script procura qualquer inimigo cujo nome COMECE com esse prefixo.

local MapaDrops = {
    -- ===== SOLMAR ISLAND =====
    ["Raw Metal"]    = "Marine Recruit",
    ["Hemp Rope"]    = "Marine Recruit",
    ["Canvas Scrap"] = "Marine Recruit",
    ["Pine Tar"]     = "Marine Recruit",
    ["Seashell"]     = "Marine Recruit",

    -- Adicione conforme for descobrindo outros NPCs:
    -- ["Iron Rivets"] = "Marine Corporal",
    -- ["Wood"]        = "Forest Spirit",
    -- etc...
}

-- Retorna o prefixo de NPC que dropa o material, ou nil
function MapaDrops.ObterNPC(NomeMaterial)
    return MapaDrops[NomeMaterial]
end

-- Verifica se um objeto do workspace é o NPC desejado
function MapaDrops.CombinaNome(NomeObjeto, Prefixo)
    if not NomeObjeto or not Prefixo then return false end
    -- "Marine Recruit_397" começa com "Marine Recruit"
    return string.sub(NomeObjeto, 1, #Prefixo) == Prefixo
end

return MapaDrops
