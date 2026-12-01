function [T, XT, YT, LT, CLG, Guards] = sm_function(X0, simT, TU, U)
% SM_FUNCTION Test-only copy of ARIsTEO/sm_function.m (for MATLAB versions
% other than 7.11) that waits ARISTEO_TEST_SM_DELAY seconds per evaluation of
% the surrogate, to make the search on the surrogate slow (test T11).
global abstractedmodel;
global ARISTEO_TEST_SM_DELAY %#ok<GVMIS>
global aristeo_surrogate_evaluations;
if isempty(aristeo_surrogate_evaluations)
    aristeo_surrogate_evaluations = 0;
end
aristeo_surrogate_evaluations = aristeo_surrogate_evaluations + 1;
if ~isempty(ARISTEO_TEST_SM_DELAY) && ARISTEO_TEST_SM_DELAY > 0
    pause(ARISTEO_TEST_SM_DELAY);
end
XT = [];
LT = [];
CLG = [];
Guards = [];
if ~isempty(X0)
    simOut = sim(abstractedmodel, U, simOptions('InitialCondition', X0));
else
    simOut = sim(abstractedmodel, U);
end
YT = simOut;
T = TU;
end
