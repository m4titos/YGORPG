-- Nexo Astral - Arconte
local s,id=GetID()
local SET_NEXO=0xabc
function s.initial_effect(c)
 c:EnableReviveLimit()
 Link.AddProcedure(c,aux.FilterBoolFunction(Card.IsSetCard,SET_NEXO),2,3)
 local e=Effect.CreateEffect(c)
 e:SetDescription(aux.Stringid(id,0))
 e:SetCategory(CATEGORY_NEGATE)
 e:SetType(EFFECT_TYPE_QUICK_O)
 e:SetCode(EVENT_CHAINING)
 e:SetRange(LOCATION_MZONE)
 e:SetCountLimit(1,id)
 e:SetCondition(s.con)
 e:SetCost(s.cost)
 e:SetTarget(s.tg)
 e:SetOperation(s.op)
 c:RegisterEffect(e)
end
function s.con(e,tp,eg,ep,ev,re,r,rp)
 local phase=Duel.GetCurrentPhase()
 return phase~=PHASE_DAMAGE and phase~=PHASE_DAMAGE_CAL and rp==1-tp and re:IsActiveType(TYPE_MONSTER) and Duel.IsChainNegatable(ev)
end
function s.rmfilter(c)
 return c:IsSetCard(SET_NEXO) and c:IsAbleToRemoveAsCost()
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
 if chk==0 then return Duel.IsExistingMatchingCard(s.rmfilter,tp,LOCATION_GRAVE,0,1,nil) end
 Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
 local g=Duel.SelectMatchingCard(tp,s.rmfilter,tp,LOCATION_GRAVE,0,1,1,nil)
 Duel.Remove(g,POS_FACEUP,REASON_COST)
end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk)
 if chk==0 then return true end
 Duel.SetOperationInfo(0,CATEGORY_NEGATE,eg,1,0,0)
end
function s.op(e,tp,eg,ep,ev,re,r,rp)
 Duel.NegateActivation(ev)
end
