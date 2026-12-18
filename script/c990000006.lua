-- Protótipo Zeta
local s,id=GetID()
function s.initial_effect(c)
 local e=Effect.CreateEffect(c)
 e:SetType(EFFECT_TYPE_ACTIVATE)
 e:SetCode(EVENT_ATTACK_ANNOUNCE)
 e:SetCondition(s.con)
 e:SetOperation(s.op)
 c:RegisterEffect(e)
end
function s.con(e,tp,eg,ep,ev,re,r,rp)
 return Duel.IsTurnPlayer(1-tp)
end
function s.op(e,tp,eg,ep,ev,re,r,rp)
 Duel.NegateAttack()
end
