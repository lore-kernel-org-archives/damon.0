Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311608;
	b=GjU+QpvTYbVKkhbut/C4IHFKUPUGWK4zIwCvfmWUDzfnOIAJaLeM4cYP31pPftQfNhrm
	 AUDcK5yKV4a0S1pMPUsLuqSNYjB4SZew+CzRyIhs7KIxOBzYAqbFD+rz1ePDTSJcemQ9x
	 N9AHa7KMSVvEqBUVyTJBS4SFFkPULF965kHY2M0MqSjdRSjBScxrbimVzYz8wJkZH1IPj
	 1SpcovMi/kjjvycWU5YArYJnh4sgHxVuGSHdnnZBKPAtdq2+SB2tYO0kpn5EtvygKoxiE
	 eebOmO1yrCqELdUfcgboryRVIlT+bj6fHNOrPbWY6J60xYVZGoWghd/hBCuj9cVG2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3/bRbPMQrz2udl/nByhAmZ+jy0gSXLikeSMofbgFZ8w=;
	b=LtgS60uZIl0/MxaMu0xmOJStO8nM/kKl2ODndW2hnKzdDOfUvKM5cE9FbUBL+XpkJjsy
	 Gz/Ybhyw5lKBAQXfuikkwRPmufYbhTEzxmX9MUhg2pFbUIITZ7etZQ06syMVQZ0H+LBbV
	 PkaTVQlI8YapLZ4e77LtCrBSkfiF4H+BE97nwpF+xFBU899fOhahF3oqtBrSVUAcWNz9w
	 WnRMCxY31GsM7+VLzlmUtnFzRwJZrk8hNhcGZKEbVAAMXvtr+Z4F6lyC1QlwtwmRWnTQq
	 NSxJ71JSvmedKeL7AEKhcv+KOFZEjJEAvjwBuUi91jPyIP2h71ie3aeW6X06Ol2qlPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUAkufqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFB3606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUAkufqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08F11F0089C;
	Thu,  3 Dec 2026 15:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311608;
	bh=3/bRbPMQrz2udl/nByhAmZ+jy0gSXLikeSMofbgFZ8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUAkufqR2kcBihYRmluSELlNk9oWWkbRKKjSqtHrXeKwI0jDQSbTKOYYkQhhdpIAN
	 HkKRdk+F2kEob0oRHgp1vsMsJRry/KzRL35KRXL7v0OTKkipVb42LRNCxvv+hG2f3B
	 hmQ/lnvag1RYQ+eU+Jnhd8X57EwLpsoKG9LldI4bkNZezrETO9Ql5kCZjfw4cpt+ns
	 w7q/gXrmotgID6EBoCFKqsQrMs9Bljdn8PeRMZA7b+dVFZMgYjenePHTbCg2+hKZRx
	 BUnrF++BJlgk40fq0RIyfTLT+mI8O0NlIPS0k20LIBlZfHA+W9Qjgc1S0aOBsB2ouS
	 Nh+/p2Dh0Moqw==
Message-ID: <sashiko-outbox-248105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] mm/damon/core: apply damos core filter in
 __damos_valid_target()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261203150821.730276-3-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
 <20261203150821.730276-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:26:47 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm/damon: core filter runs before access pattern in
  __damos_valid_target()
- [Low] mm/damon: commit message misstates parameter added to
  __damos_valid_target()
- [Low] mm/damon: redundant damon_sz_region() assignment in
  damos_apply_scheme()
--

commit 65ff401f1d42c531dc70b0b39a702a59a8905c6f
Author: SJ Park <sj@kernel.org>

mm/damon/core: apply damos core filter in __damos_valid_target()

This commit moves DAMOS core filter evaluation into __damos_valid_target()
and splits out damos_access_pattern_eligible() for callers that only check
the access pattern.

> Treat DAMOS core filter as the primary method.  Handle core filters and
> damos_access_pattern together in the central region selection function,
> __damos_valid_target().  Update __damos_valid_target() to receive
> damon_ctx, to allow it access to core filters.

[Severity: Low]
__damos_valid_target() already received struct damon_ctx *c; this commit
adds struct damon_target *t so it can be passed to damos_core_filter_out().

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 2766ebec01501..b0e9325e032b6 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c

[ ... ]

> @@ -2550,6 +2554,15 @@ static bool __damos_valid_target(struct damon_regi=
on *r, struct damos *s,
>  		r->age <=3D s->pattern.max_age_region;
>  }
> =20
> +static bool __damos_valid_target(struct damon_region *r, struct damos *s,
> +		struct damon_ctx *c, struct damon_target *t)
> +{
> +	if (damos_core_filter_out(c, t, r, s))
> +		return false;
> +
> +	return damos_access_pattern_eligible(r, s, c);
> +}

[Severity: Medium]
Can running damos_core_filter_out() before damos_access_pattern_eligible()
cause DAMOS_FILTER_TYPE_ADDR splits to break region size checks?

For a partially overlapping DAMOS_FILTER_TYPE_ADDR filter,
damos_filter_match() calls damon_split_region_at() and shrinks r in place.
damos_access_pattern_eligible() then checks min_sz_region and max_sz_region
against the post-split slice instead of the original region.

A region larger than max_sz_region can then be split into a smaller slice
and erroneously receive the scheme action, while an eligible region with a
narrower filter overlap is falsely rejected under min_sz_region.  Regions
failing nr_accesses or age are also split before later schemes evaluate the=
m.

Checking damos_access_pattern_eligible() before damos_core_filter_out()
would preserve the previous semantics.

[ ... ]

> @@ -2896,8 +2909,6 @@ static void damos_apply_scheme(struct damon_ctx *c,=
 struct damon_target *t,
>  	}
> =20
>  	if (c->ops.apply_scheme) {
> -		if (damos_core_filter_out(c, t, r, s))
> -			return;
>  		sz =3D damon_sz_region(r);
>  		if (damos_quota_is_set(quota) &&
>  				quota->charged_sz + sz > quota->esz) {

[Severity: Low]
Is this sz =3D damon_sz_region(r) assignment now redundant?  sz is already
initialized to damon_sz_region(r) at the start of damos_apply_scheme(), and
nothing modifies r in between now that damos_core_filter_out() has been
removed here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203150821.7302=
76-1-sj@kernel.org?part=3D2
