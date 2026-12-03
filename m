Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312265;
	b=sDo2Lh+PMaJ3BJab1bpEY7kFUEF+BzLBO+iZFVB7ihcqzPjKg/f72a4RN1yWqyZNOBb4
	 QfpoFfU0SKNl0Lv5A3sYgEGtKY0epQHQ3Hhzw25HV+FrvrVWk+u5XN1lCqmHu5VE1vQ+m
	 LJujDBSdnMFhJuLnBxIYn4qPoO2aUo106MdmI3Ra182AgD+pDU6eFsowai7jRgpr/JzH7
	 4c7DU2Lr+eeAtsiDDUBpxUsCYpbIB2ohwbnRhNPuXyxjhrJRKTbCq1wxDXIADieESrxpU
	 O1Q7TbisnPCXz6UYM0P1/NS6eMEulCIwCDJmT37/7u2GMbBEb5/nRizuK6PTCtceJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wsKSENjWKQRm4S7YysAUZVQHXZBu3ud4UHXDdO59RKU=;
	b=2rxIBFBpogM+9vVe1pX+0kAR8cbE9LZY20Km3Ww7ZmR73OAFD4mcQhIotJf7dmvyH+GP
	 p5f8LMxB3IudvVYYK69nUukyuE63WtTScrnU9AbWI/xQEj3otVY8iiuV4WCrSSxfNZh09
	 rvx+Fvq7lVCsBtOr/BrelL27J4CVqMARnnSjKspuiBC6RBaShqb/CEzJPVnLcZV8PoCn5
	 8NMPOReN3R3ZOUv3bWy8QIxnLvueIwg4qPNL2aAG3rbT8IlYlZdAoXD/x7zR6g2o00Ie8
	 7IZbuIS4jttmiMFcM6jb6kUOlybxr/icTgXU6whOeKO5ky//ei8/33hDcDNu5p1a7eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh29VMfe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA98C606A337
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh29VMfe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341151F008A0;
	Thu,  3 Dec 2026 15:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312265;
	bh=wsKSENjWKQRm4S7YysAUZVQHXZBu3ud4UHXDdO59RKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hh29VMfekTOGoW8NLgCFlyNizegPPcbsO8QxE1jVBZVPpWvrZMvBFn7ksR7sV1xMO
	 6tS++HpaVsvuGBIdTL9eNvcIAL8PdvKZHSVXIEJTnthV+nBnI1JrgMWVrVqAz6RDyo
	 nmekXc8h4sb9hcz5yH62l0TCOZiJ9o09I72wPMw5wuTXbz19n4Qrf/wfmNj+Ek87k2
	 ky+pJAo4pEhJ6gGqA+TVVcacf7/F1iaZzk8Gzb44TAajCEXGBTxwf1fLMYH08CNlGE
	 dh6s2bWdXXhuJiOZAA7icghg34bPRCXUiGH3gaZeNnksRj6xcpjt7as50GBy5nL/YI
	 JaCDFEzDf3fGg==
Message-ID: <sashiko-outbox-248130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm/damon/ops-common: use probe hits weighted sum in
 damon_hot_score()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261203151352.731319-3-sj@kernel.org>
References: <20261203151352.731319-1-sj@kernel.org>
 <20261203151352.731319-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:37:44 +0000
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
- [Medium] mm/damon: 32-bit overflow in mult_frac() inside
  damon_freq_subscore()
--

commit 3b171ba030ec37fe884a6ae50ff0018c6075df31
Author: SJ Park <sj@kernel.org>

mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()

This commit adds damon_freq_subscore() so damon_hot_score() uses the
weighted sum of probe hits instead of nr_accesses when probe weights are
configured.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index 38720794c9fcf..adbdba6dc6da0 100644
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
> +	if (damon_has_probe_weights(c)) {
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

[Severity: Medium]
As reported by Aveline Noir on RFC v3 [1], can mult_frac() overflow 32-bit
arithmetic here?

Because num is an unsigned int, mult_frac() computes (num % denom) * 100
in 32 bits and wraps whenever num % denom exceeds UINT_MAX / 100.
damon_valid_probe_params() allows denom up to UINT_MAX, so with
samples_per_aggr =3D 100 and weight =3D 1,000,000, 43 hits wraps to 0.

When freq_subscore wraps to 0, damon_hot_score() negates age_in_log and
scores hot long-lived regions as coldest, inverting DAMOS quota
prioritization.  Using div_u64((u64)num * DAMON_MAX_SUBSCORE, denom)
avoids the overflow.

[1] https://lore.kernel.org/r/179623279152.18.12629425945716322074.b4-reply=
@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203151352.7313=
19-1-sj@kernel.org?part=3D2
