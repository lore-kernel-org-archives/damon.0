Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096043;
	b=Afi9+PlflL8zZORRD448I1Mjaip0HZ4cjIzldd8oX6LhFGePWhGOxOal8mEYk+cxnYdS
	 TDp2/r0txWSF7OmYZlzHEThs/SmMT9vcZmNr5affYwNkrXDD0PySob/vxy28NDtTj1wBN
	 UK10vwhjZAsMBG28q68foVdV6yD8COKpuFMyy+Rj8ivXYJtvwz005TryPM009HBGgOKjk
	 4TB2SbhpLKkIua/JKyfhOo3LJSfVbdOly6A/lYBDns/qmGcuqAJ8J4ZZv0v3Ueq/p8fp2
	 EQkCagVLGOxrsiM/3QkwXyedJC3vnzQSCVxLIEqMqSFCZa68ONHKDyRk6cKDAW1UOXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/b1uQcjSvQEuTE2RmVYkF3hD9NScPidR0VX0GQwspMk=;
	b=GtLZvRG4c/khKMASQC9mfLMOKpQ7MBJs2istJMIWSgWur1GmOlC0A2BCaqOlrKweK1BA
	 vJSTIEUHC2CCc1Dd2AF6x7cHsiHKpjJFl96QQTIY/eGFF7ovg24uGBh33N5YGo9MAs7dK
	 wogXFUk4Q3M0UqwSoGNVreVSIS8/H0B3d0cjvQCu2dzvJGZvAti/E/unOW3hD84h7rNUI
	 8AMD4MzoyPSUA5lNqO8rp/xGRuS1quy5/mqXQ8UzFSpWXJ+RoegNgRW4mrHMIcB9x/W5p
	 7Ps0mSmggzVU8kdZY3Nkx9HecdSZADwm5Kgm2Kye9wigIXouM/dxg4dd93sPXRYN/8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chttcT0n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8267F606A31A
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 03:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chttcT0n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD42F1F00893;
	Tue,  1 Dec 2026 03:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096043;
	bh=/b1uQcjSvQEuTE2RmVYkF3hD9NScPidR0VX0GQwspMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chttcT0niY/focnz4T+5JySHbcJUpsd/xqSX55ZC/nw8IbH83qvUoBo0DSLF9/oBC
	 +AdEj+ARX7IlZ5rdELcmvSGeOliWif3B4YdzRiUo98jaR5WIEENkzKrpNmYUBINWPA
	 8W84jNDeAETehD4TbjqL4EnQfUv7xiPUqTchKkn7/6M5ET1gPjxhC89Nzr2fZyGtyj
	 mFRdFem39upipRUbsuDY8u6XXnGeV//wXuyxLMGXqaJWXHtrDpUJL4NWxyuTLTpPaD
	 LN2lpRwaH/C1b9AmWxPGEeSY3IVUFJ2qin3tVL5uNqc47WKjSWMABWh99M7wOJUT4g
	 bJhTmkdGvJCRw==
Message-ID: <sashiko-outbox-242446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/2] mm/damon/ops-common: use probe hits weighted
 sum for hotness
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261201032655.123822-3-sj@kernel.org>
References: <20261201032655.123822-1-sj@kernel.org>
 <20261201032655.123822-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 03:34:02 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/damon: inverted damon_has_probe_weights() check in
  damon_freq_subscore()
--

commit b35ce43fc4795559b8ec097cb748e7d0f3b23b29
Author: SJ Park <sj@kernel.org>

mm/damon/ops-common: use probe hits weighted sum for hotness

This commit introduces damon_freq_subscore() to compute the frequency
subscore in damon_hot_score() from the probe hits weighted sum when
DAMON runs in attributes-only monitoring mode.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index 38720794c9fcf..f7fd35867505c 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -165,6 +165,25 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struc=
t *mm,
>  #define DAMON_MAX_SUBSCORE	(100)
>  #define DAMON_MAX_AGE_IN_LOG	(32)
> =20
> +static int damon_freq_subscore(struct damon_ctx *c,
> +		struct damon_region *r)
> +{
> +	unsigned int num, denom, samples_per_aggr;
> +	struct damon_probe *p;
> +
> +	samples_per_aggr =3D damon_nr_samples_per_aggr(&c->attrs);
> +	if (!damon_has_probe_weights(c)) {
> +		num =3D damon_probe_hits_wsum(r, false, true, c);
> +		denom =3D 0;
> +		damon_for_each_probe(p, c)
> +			denom +=3D samples_per_aggr * p->weight;
> +	} else {
> +		num =3D damon_nr_accesses_mvsum(r, c);
> +		denom =3D samples_per_aggr;
> +	}
> +	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
> +}

[Severity: High]
Is the damon_has_probe_weights(c) check inverted here?  When no probe has
a non-zero weight, damon_has_probe_weights(c) returns false, so denom
stays 0 and mult_frac() divides by zero; when probe weights are configured,
this takes the else branch and uses damon_nr_accesses_mvsum() instead of
damon_probe_hits_wsum().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201032655.1238=
22-1-sj@kernel.org?part=3D2
