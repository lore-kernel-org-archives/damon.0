Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999631;
	b=XPgoXcQym76y+YL3tfPHde/CFzvWXMmVECGmJZfHDz2u//zhat72e1xP+ixB/C7ybPsp
	 4C3tZ6zrIEbIAWkLp/FiwQfoybKJ00FG1lkbsXCcD9aU75sWcUjHXArngKskfA/00FwjE
	 UI38MzqqDEa35tNgg+f34b/cT5ZPI0t/kx18MK68rq+hFh0A1r5hawdpTSkecD0Cy1iwY
	 yi9onDQfLQtFIf3MX+H1G/EcNw5o361xR3aHX/A8oFyTNJnhVFSLHjAwSNsXacBzpYLEK
	 8nswWdDVmjXjA+ODf7xg2TxOBSau8eahZ5YIBc4FGRaE6uA9r39eLSTqU2jNfXmKMIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AggtNCrwYPk7MwpOHndEvBZDNgHnkvejwMoHE0d54rA=;
	b=ZdwXfOo+3DJ6AzvSvJqV/tpyjVP5ys1p09ajjAGAsLjQsbp8ZRKDQDhz4wC0D6jOCOvC
	 GVVULCSUTUdtbAgiMjrInFxL6HW1QWnHkqwjyOf7XfJGUHrmE4U2p+9rxEgyeoeCqPJUi
	 qVzIfjrbgGs6Ne/Zku8GNqSEfM4JFj2ouhcThsOjltJq4fiFQUqauNkhNY5pXH2xM603Q
	 MTf2HTTvuWYtau4bkZaSZxV19V7aAtaIk0yCTemfOiTtRR61+7m1PatMtvI+dO3S+Ektj
	 xMkmLLwWsPW5nB99CMAsT3pyuUeLaM3OmxZQxMTOEOTFthaX0Q5S5D9dwpJOczaYeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqyAi7In;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B52606A31C
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 00:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqyAi7In
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CD41F00896;
	Mon, 30 Nov 2026 00:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795999630;
	bh=AggtNCrwYPk7MwpOHndEvBZDNgHnkvejwMoHE0d54rA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OqyAi7In9FcxtloNvMa/ttySu5jGNyiyiM0cvsgUXJ64Sh4c/plAsnVThmW/MW2yE
	 wGVtuIY2WuTKO6FYsb0ktEhNk9USpcDi5K2X1WF3l9XSaB3ecKBkEKLgi6uqzmQhOT
	 s7uQSKa2SAxWF2LzJJCxPIcTJA3JjG1mW8048lNmyXoiKe0fXXrwlhkXsQ1VO54rW0
	 5nyLTehcmLWnR7q39hVZrh0LLdtrjEDv3oQU86eneHDeyUsgfyT33ATl75sR4nMWw7
	 Xqol5e0/GIA+3THxGuo1FZFGs+Q7fKfZwsZTQXFAut/9KVZKAu2v9lloydS1qk66OZ
	 O65feWWoCh6oQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH 2/2] mm/damon/ops-common: use probe hits weighted sum for hotness
Date: Sun, 29 Nov 2026 16:47:02 -0800
Message-ID: <20261130004703.83847-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-240158@kernel.org>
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

On Mon, 30 Nov 2026 00:27:31 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/damon: unnormalized probe weight sum in damon_hot_score()
> --
> 
> commit a023b890f9f2134b02ad0d5476f73b5146e1e76b
> Author: SJ Park <sj@kernel.org>
> 
> mm/damon/ops-common: use probe hits weighted sum for hotness
> 
> This commit uses the moving weighted sum of probe hits instead of the
> access frequency counter in damon_hot_score() when DAMON runs with probe
> weights configured.
> 
> > diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> > index 2216a0023154f..9197ead1c96b0 100644
> > --- a/mm/damon/ops-common.c
> > +++ b/mm/damon/ops-common.c
> > @@ -168,6 +168,7 @@ void damon_hugetlb_mkold(pte_t *pte, struct mm_struct *mm,
> >  int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
> >  			struct damos *s)
> >  {
> > +	unsigned int nr_events;
> >  	int freq_subscore;
> >  	u64 age_in_sec;
> >  	int age_in_log, age_subscore;
> > @@ -175,8 +176,12 @@ int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
> >  	unsigned int age_weight = s->quota.weight_age;
> >  	int hotness;
> >  
> > -	freq_subscore = mult_frac(damon_nr_accesses_mvsum(r, c),
> > -			DAMON_MAX_SUBSCORE,
> > +	if (damon_has_probe_weights(c))
> > +		nr_events = damon_probe_hits_wsum(r, false, true, c);
> > +	else
> > +		nr_events = damon_nr_accesses_mvsum(r, c);
> > +
> > +	freq_subscore = mult_frac(nr_events, DAMON_MAX_SUBSCORE,
> >  			damon_nr_samples_per_aggr(&c->attrs));
> 
> [Severity: Medium]
> Does freq_subscore also need to be divided by the sum of probe->weight
> when damon_has_probe_weights(c) is true?
> 
> damon_probe_hits_wsum() multiplies each probe's hit count by
> probe->weight, so its maximum value per aggregation interval is
> damon_nr_samples_per_aggr(&c->attrs) * sum(probe->weight) rather than
> damon_nr_samples_per_aggr(&c->attrs).  Dividing only by
> damon_nr_samples_per_aggr(&c->attrs) scales freq_subscore up to
> DAMON_MAX_SUBSCORE * sum(probe->weight), which overpowers age_subscore
> (in [0, DAMON_MAX_SUBSCORE]) and saturates hotness at DAMOS_MAX_SCORE
> even at low hit rates whenever the total probe weight exceeds 1.  For
> large probe weights allowed by damon_valid_probe_params(), the subsequent
> 32-bit signed arithmetic on freq_subscore and hotness can also overflow
> and clamp hotness to 0.

Makes sense, good catch.  I will change so in the next spin.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130001530.173703-1-sj@kernel.org?part=2
> 


Thanks,
SJ
