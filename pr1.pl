% Facts: Symptoms for a patient
has_fever(john).
has_cough(john).
has_body_ache(john).
has_rash(anna).
has_fever(anna).
has_joint_pain(anna).

% Rules for diagnosis
has_flu(Patient) :- has_fever(Patient), has_cough(Patient), has_body_ache(Patient).

has_dengue(Patient) :- has_fever(Patient), has_rash(Patient), has_joint_pain(Patient).

has_cold(Patient) :- has_cough(Patient), \+ has_fever(Patient).       
