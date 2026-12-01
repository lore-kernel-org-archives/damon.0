Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096140;
	b=lSNMK3kuK6lniEYpSjji7Gw0Zr3JR+UvNxiYzYY53oxn9Cps0b6e6lv9jxmB/Ja/ZT/3
	 28/vtAmQuQ0E/rxuHn7S9uGgjHMrWqO0Ekh4JrKcIxmNVWfrYOCqcmxRhcEEVzl4ShQCM
	 iaKvj6hx9B3Hd47FlMht4mfEdnldlZ3zbJp9boT56gxTOnnzkfk56iERlJKdtnpGGlETA
	 5RouNLiz3YT4LcXF/95JE3A54K8AWB75HIFxapN/WTz9Fb00lbVcqIGiXb6yneWjLgUBA
	 GP6sVvNcFWpJ2m87wGxyGUON4GsL+Wk0088wJNbuBAgD0UC2yUyK1xpK0LWO59zZA0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TjtCd60MTbVxtIn0jnOBvnD//iQqK2Ccj1oIX6Iyo8E=;
	b=IK8JwYizBvuwY3Qbc5t9C77MCAUe4mYzkmzYnZ7W579aPc15qwUrc1Xk5mNuBzKu+f4n
	 3c4UxxUq6CJN3CS36kZocni6f8T3Hzq/+u3zeQaQUTIrMtjD7QO8358Xtoan/2gQt+lOQ
	 3wivj6iNUusnY+wBz4wpQxjZ7BYxU6Fyk5GdrbjarqY3Ny7EPfErBQ28K4wrcvnFSZ9b1
	 /4HBHHLsBrTWUwYqbKY2qXKDAJlQLZL4mZvalR3CgpAvodha5WsYIu8FtExEF1FzP+t9d
	 4929uZVqz243ef4uUnyge9NlUaltDVg0VPLZp4ueh0l5rrehjmoIH4Z1xZt3Gd41zZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7si5yXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2AD606A31A
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 03:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7si5yXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305611F000C1;
	Tue,  1 Dec 2026 03:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096140;
	bh=TjtCd60MTbVxtIn0jnOBvnD//iQqK2Ccj1oIX6Iyo8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q7si5yXZf0l3Xrw4N65fiyXgDEOX6CvcU/9KH/xrwmG/bM3v0URvKIJY90v+potdK
	 PjnlNRs9/pGG5WlB0a6gP35GwTsKuhP9D6gm+3YOjarQmoK1gntWr8ckBgye4x1Yp4
	 uIj7ASGWx5gG/g9Q5oHAHKdiGtCIwaGtNTA2tP+tw1O6+k4EEvEObCGJo9k6oVC09I
	 Ph8w8r6B3ex45jrFc7eos8lOjsVGit6wdfKgxcuS1affEGExa052DnM7kf08PQgte0
	 kKItSFa5fODiZY4sJcAN5V3NQkHiRKO/lKhGj2rh91atTrkuLv/Y2qhOvlids9pfye
	 1qqbPdqoX8QIQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 2/2] mm/damon/ops-common: use probe hits weighted sum for hotness
Date: Mon, 30 Nov 2026 19:35:32 -0800
Message-ID: <20261201033533.124395-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-242446@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 01 Dec 2026 03:34:02 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm/damon: inverted damon_has_probe_weights() check in
>   damon_freq_subscore()
> --
> 
> commit b35ce43fc4795559b8ec097cb748e7d0f3b23b29
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/ops-common: use probe hits weighted sum for hotness
> 
> This commit introduces damon_freq_subscore() to compute the frequency
> subscore in damon_hot_score() from the probe hits weighted sum when
> DAMON runs in attributes-only monitoring mode.
> 
> > diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> > index 38720794c9fcf..f7fd35867505c 100644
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
> > +	if (!damon_has_probe_weights(c)) {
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
> [Severity: High]
> Is the damon_has_probe_weights(c) check inverted here?  When no probe has
> a non-zero weight, damon_has_probe_weights(c) returns false, so denom
> stays 0 and mult_frac() divides by zero; when probe weights are configured,
> this takes the else branch and uses damon_nr_accesses_mvsum() instead of
> damon_probe_hits_wsum().

Correct.  I will fix this in the next spin.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201032655.123822-1-sj@kernel.org?part=2
> 


Thanks,
SJ
