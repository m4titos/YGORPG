-- Nexo Astral - Sentinela
local s,id=GetID()
local SET_NEXO=0xabc
function s.initial_effect(c)
 local e=Effect.CreateEffect(c)
 e:SetType(EFFECT_TYPE_FIELD)
 e:SetCode(EFFECT_CANNOT_BE_EFFECT_TARGET)
 e:SetProperty(EFFECT_FLAG_IGNORE_IMMUNE)
 e:SetRange(LOCATION_MZONE)
 e:SetTargetRange(LOCATION_MZONE,0)
 e:SetTarget(s.tgt)
 e:SetValue(aux.tgoval)
 c:RegisterEffect(e)
end
function s.tgt(e,c)
 return c~=e:GetHandler() and c:IsFaceup() and c:IsSetCard(SET_NEXO)
end
