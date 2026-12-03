Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312716;
	b=SJ/1QwDb8gZj2LVgAXlwqJ7wrF/NX6n56EA8Hgc2h4pnyZIeaVpV/WaUU9mFtwabJNuk
	 PSOz/Xu4HT7N7qvZ6cwjpmSkBYi/0EB6ebFfsTyep6yI6LonNpU1+1t3PiVpiX2RVPhbf
	 NLnfbyEk3fBi4nYMdgDiC6vK0RVF6lIdeVc8BVKX7/N3sxAAyIO4/7lr0WO4jexajIrSa
	 5vEj4rXV+Tp4g3ZulmQVEet4mbuRLYjFkNTh52WwDTx9aaiblwUVKkQaeyCQIaPXC+aIE
	 nsp1b/eN/HSV8hRlqCzImV5oPFAlxyuzlNVQqJkWMTgVWXcuQxchtASA1hbrW163hKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Kbs//+v8qWHweUz+40gi/HNUH+PfXK3PJNze1ejc3Yw=;
	b=LIgLdle28mfCEBdxzNLkED9TQSNz8cKhGSEY4yAyXAH5nrTdUF2z9UThsk+Ww2rdjieD
	 DXAJ/yCyqNYBLCm+E5iYAfPtQDo9MChemnmXhSbrnrfccQqXuge2DHYqBBDqB3Ml2mowc
	 ZfFxVcjdIipQLFlew93SHUbzTV2EGyrbdp2M14VBHYNgj+a4uOJhpwggRMjVZQGWj/VMW
	 wsSFhWdC9sJmDlmrTKvehvQ3NZmf6mCo4K+SAwByZuOZ/LB75UjpfaVcWHQpZ1CP+T4Ei
	 tt2H6vupKE1VG6HHoaAlNfGAzN3APQmKDqsAngPUzyxIWe4bxJ81kUFg9pKMVeNWYsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RybzO/4h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F8B606A685
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RybzO/4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338661F000C1;
	Thu,  3 Dec 2026 15:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312716;
	bh=Kbs//+v8qWHweUz+40gi/HNUH+PfXK3PJNze1ejc3Yw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RybzO/4h9hQikXKWXTve6r3VITFLPp8DMK5N0FhwvjzyzB/Sz0001cYehcLj7VDRB
	 r6R28k15ycF3+ua3hoaZ0jtGSnj22qBcoSoSP9n1QbX4oi1Q6GNkUqIJhMkGdPzJsx
	 4UYA7TGBoX1U3+jza0FWDqF542vG+iQD0jwkMhJ3hevYDiqAC3yaNeZDz037bEXnFd
	 dkvKTxA0v8Z0zddHv5+sOY4t0ne0ffez+hA0dXkReC6XDpLEuGv3HFfnlqgvWII7FE
	 f716hq02kLsphQwdBPGzBBENiVa7BMHp8goQfVQ4tkhfy5jKS9npDXxqrlo9cFo+gt
	 /6qumh3T47mFg==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/2] mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
Date: Thu,  3 Dec 2026 07:45:08 -0800
Message-ID: <20261203154509.733967-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248130@kernel.org>
References: 
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 03 Dec 2026 15:37:44 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/damon: 32-bit overflow in mult_frac() inside
>   damon_freq_subscore()
> --
> 
> commit 3b171ba030ec37fe884a6ae50ff0018c6075df31
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()
> 
> This commit adds damon_freq_subscore() so damon_hot_score() uses the
> weighted sum of probe hits instead of nr_accesses when probe weights are
> configured.
> 
> > diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> > index 38720794c9fcf..adbdba6dc6da0 100644
> > --- a/mm/damon/ops-common.c
> > +++ b/mm/damon/ops-common.c
> > @@ -165,6 +165,25 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struct *mm,
> >  #define DAMON_MAX_SUBSCORE	(100)
> >  #define DAMON_MAX_AGE_IN_LOG	(32)
> >  
> > +static int damon_freq_subscore(struct damon_ctx *c,
> > +		struct damon_region *r)
> > +{
> > +	unsigned int num, denom, samples_per_aggr;
> > +	struct damon_probe *p;
> > +
> > +	samples_per_aggr = damon_nr_samples_per_aggr(&c->attrs);
> > +	if (damon_has_probe_weights(c)) {
> > +		num = damon_probe_hits_wsum(r, false, true, c);
> > +		denom = 0;
> > +		damon_for_each_probe(p, c)
> > +			denom += samples_per_aggr * p->weight;
> > +	} else {
> > +		num = damon_nr_accesses_mvsum(r, c);
> > +		denom = samples_per_aggr;
> > +	}
> > +	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);
> > +}
> 
> [Severity: Medium]
> As reported by Aveline Noir on RFC v3 [1], can mult_frac() overflow 32-bit
> arithmetic here?

As we discussed on the thread, it is difficult to think this as a real issue.

No blocker in my opinion.


Thanks,
SJ

[...]
