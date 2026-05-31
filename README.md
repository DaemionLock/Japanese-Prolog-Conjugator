Queries:
japanese(X, [conjugation, Y]).
  // Conjugates all programmed verbs in all conjugations.

japanese(X, [conjugation, {some conjugation type}]).
  // Conjugates all verbs in the specified conjugation type.
	// (ex: japanese(X, [conjugation, dictionary]) for all verbs in their dictionary form)
	// The types possible are: dictionary, present_affirmative, past_affirmative,
	// short_affirmative, pastshort_affirmative, present_negative, past_negative,
	// short_nergative, pastshort_negative, potential, volitional, te.
