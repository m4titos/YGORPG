local s,id=GetID()
function s.initial_effect(c)
    local e1=Fusion.CreateSummonEff(c,aux.FilterBoolFunction(Card.IsCode,990000011))
    c:RegisterEffect(e1)
end
s.listed_names={990000011}
