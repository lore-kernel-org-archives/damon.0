Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368573;
	b=YTgUCw9AYWH1z/K8ttCzyme6joYiM3GVJzAB6ripY4pSGN6RtjsyVf8d5+w9X9S4yLs/
	 8uYbKvsuhbaBgEEFx78aIGP7N1ELcMSpWoUWh98YDIk+Mtv6mkGGH9wl+won0I9QF2CS6
	 hnJ1Ub+ZzGj4tJRdNJGviWLhzmTLB2pP9iIIj5nt/zKfHa6tjrWjSqgFz9b58bJTk69Tp
	 /KXtLDg2wcM6qmH3FAIO4fZpSmUBArHlC4utnoFG0t+at2tX58nNRucDc/3uafekAQYAX
	 S2cPf7jza4TL3uX0tdFT23uOvXQQuQ0PHVSp6bdcJsYmTbSKNdGYeReUznX8FPbw+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FQGCxS0OTOlZQLXqMgsnXCAJ3knUnePjNSHiffZvK60=;
	b=fgWGFQiCbctz/L/3ktaFu8JuTwOZnKFG5YQtrB5VuGFUSLLdLoCMR4wdRovuLKCTLwdc
	 FOqKZ7ahLGGtDnn53kiCevWCIZqJVoA9iN+MPom3tyVgAMMP3TfpBW+we1D0MQ7Q6djKw
	 tv3XkvvyRbK5VTkPstWWDII+41ttCKgh58OJLNmqatlR0G4GCF6Z+ymanbdzCTwJ3Flqm
	 JwC9uzZI+yokwnTfhGFJPz3DhRBTFnhPSArsdn7Bas6iUkE0RYIs/gJmbdlNkbS4hQBeg
	 CtkpqNI15xJsnDGqWS61yA26oM1u6xSy454dKcnEw5SmSr0aziHlKExWzdC4Yd7POZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KJuCM/QG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7550C606A322
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 07:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJuCM/QG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2241F000C2;
	Fri,  4 Dec 2026 07:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796368573;
	bh=FQGCxS0OTOlZQLXqMgsnXCAJ3knUnePjNSHiffZvK60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KJuCM/QGffAeovsukHVB5ZKbwtv9E0uDCDKT4lpTsWTjQMTAAJPjlmq2dI5IpjQKf
	 i7OziuvYQIYFFEjHMZf1L9n0/rKlU0/5BNOWA/+56JwGlsP86bKe0QrQQLr2SeK+9k
	 jJe8HterlI4ZeeME280hU+qVHpflEwE9Eq8PrOj2Ixu1Zkayvra2wfl7TtlTwNdDok
	 RHPa64jS0JCOL/qLZUmzgHZVORtsABywbmAlpd0M6GwvOWxkL30Mp+36JdT+331smQ
	 rqFijiGEhcZuzT0mfgP1c7mN9qVeIqk46u1O8bFlOfna2/5ROkjw/iNtVQyvFFDJb5
	 YFnpevF9QAKGg==
Message-ID: <sashiko-outbox-249303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/core: preserve deadlines when tuned intervals
 are unchanged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
References: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:16:12 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

> kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
> rounding leaves the sampling and aggregation intervals unchanged. This
> restarts the ops update and DAMOS apply deadlines. Repeated same-value
> tuning can keep deferring longer update and apply intervals.
>=20
> Return early when both intervals are unchanged.
>=20
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-damon-pres=
erve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com?part=3D1
