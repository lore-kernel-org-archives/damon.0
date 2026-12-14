Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262996;
	b=W23sFgdn7LNmYX5/sbyN82obp0BQCvK01LkGikSRFd+QPNuIZMMunhh44C1F/ATzUCT2
	 XqFh7aHKCGv3/SDevu9BCCjzshdMtGc/Cqrn+PwM6SvJNmLazjKURY/aK+qrkaVf6k6CE
	 v2YMMDA1/gKZVsvpyEmRFJhMXnCdJ7C2Kc/nlmrHEff8zaBHapVzb8CjIfYzHLOfSBaj6
	 mm2mWxn2kkQoiZUBME4Xt4KHwyH7gFrGESsDjdTBnL55I2Xa04AyQFvkeC5RjKbxZ9owp
	 bdcqkFX6n7t/iNR+bUrrqsW2Vn7dgiT6q4gwatJJ15om5yuG9CivJR9C/C4OTOjng+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AfP2P3ke0XBBy+GiNoW3zmv8bH84PslA+3ZfMjS6lBk=;
	b=hJNf2PVzZSYoeJ3PvpTzQ/6jpqe458JKa6jlf9ghyAG11PXpOaYnhObtdqa9+FojRU2i
	 LzZz/Vlg/jW44T93u0sSxiNkuol9yVcer+vy8uwsG5577jiuOY3iuPD7n0KdbnE/eHg+J
	 GS+hm3paak0DVGiChqoLvAU6/EmJmBkGSqH+eaWI93gpMeNPxGS8kgAjKseI3rHtUKXtf
	 p3eY1F3QMc/Pxdj7cPuz7+NVHczhIH/a0sXFrTl5VrYx4l3zkK76tYru7nH3GHWiw+Xwi
	 sdVleEyTvj/B5j7yktKE2n9xiCw/aiBveDVplCKyXPZKUrW2L9mxUbgUcFm0wzytYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElXPr4tl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1288606A31D
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 15:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElXPr4tl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E841F00936;
	Mon, 14 Dec 2026 15:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262996;
	bh=AfP2P3ke0XBBy+GiNoW3zmv8bH84PslA+3ZfMjS6lBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ElXPr4tlAMYK5kZZXLfexxvYdoxCrsHexlIhcrdqHVUYSbDcbqNmmPfBXoACyvdBx
	 +V/QzRhVGBuEkXqdBPQ52kqws4YpPKi0ABHplVsw0/k2OpHSk+niHHUvI9UfV9Zp5o
	 UL9MIWJ73u1J7CuctTTxjuE9UH0orfi17txSzb/h1MS7qkfT62f5+kXPRjffPL/LTl
	 XUDCF6DZG9+/uLmRVnh4W6KOQbKZ0PgNhEKur4+iwoaYFY71Eln5ObzxDj4frycBVm
	 6/DTy7o7l3yi9z/ue3XOVyal0xOsxe0icXC0ipTPCMVEdCTw6ACgjC+IwZhNBCCYaV
	 lDvsQ9VOFZNMA==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	liujinlong176@163.com,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	"Enze Li" <enze.li@linux.dev>,
	"Aveline Noir" <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals score
Date: Mon, 14 Dec 2026 07:43:07 -0800
Message-ID: <20261214154309.98391-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268106@kernel.org>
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

On Mon, 14 Dec 2026 08:30:20 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/damon: score overflow and 32-bit truncation in
>   damon_get_intervals_score()
> --
> 
> commit 7132fc4a565b450e68efb81283fc00139a132444
> Author: liujinlong <liujinlong@kylinos.cn>
> 
> mm/damon/core: fix 32-bit overflow in intervals score
> 
> This commit changes damon_get_intervals_score() to accumulate region
> access events in u64 and compute target_access_events and the returned
> score using div64_u64_rem() and div64_u64().
> 
> > diff --git a/mm/damon/core.c b/mm/damon/core.c
> > index dc0d62ee7c05d..b476b56bd49de 100644
> > --- a/mm/damon/core.c
> > +++ b/mm/damon/core.c
> > @@ -2815,20 +2815,29 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
> >  {
> >  	struct damon_target *t;
> >  	struct damon_region *r;
> > -	unsigned long sz_region, max_access_events = 0, access_events = 0;
> > -	unsigned long target_access_events;
> > +	unsigned long sz_region;
> > +	u64 max_access_events = 0, access_events = 0;
> > +	u64 target_access_events, score, quotient, remainder;
> >  	unsigned long goal_bp = c->attrs.intervals_goal.access_bp;
> 
> [ ... ]
> 
> >  	target_access_events = target_access_events ? : 1;
> > -	return mult_frac(access_events, 10000, target_access_events);
> > +	score = div64_u64_rem(access_events, target_access_events,
> > +			      &remainder);
> > +	quotient = div64_u64_rem(remainder * 100, target_access_events,
> > +				 &remainder);
> > +	return score * 10000 + quotient * 100 +
> > +		div64_u64(remainder * 100, target_access_events);
> >  }
> 
> [Severity: Medium]
> Can the return expression overflow u64 in score * 10000 or truncate when
> narrowed to 32-bit unsigned long?
> 
> When intervals_goal.access_bp is 0 (the sysfs default, accepted by
> damon_valid_intervals_goal()), target_access_events is clamped to 1 and
> score equals access_events.  On 32-bit systems, a 256 MiB region accessed
> once makes score * 10000 wrap to 0 when narrowed to unsigned long.
> 
> damon_get_intervals_adaptation_bp() passes this score to
> damon_feed_loop_next_input(), which saturates at score >= 20000 to halve
> sample_interval.  When truncation wraps the score below 20000, the loop
> increases sample_interval instead of decreasing it.
> 
> On 64-bit systems, score * 10000 also overflows u64 when
> target_access_events is 1 and access_events exceeds U64_MAX / 10000.
> 
> Returning 20000 early once score >= 2 avoids both the 32-bit truncation
> and the 64-bit overflow.

Maybe this can be done as a followup.  Not necessarily a blocker for this patch
though, in my opinion.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261214081643.3788770-1-liujinlong176@163.com?part=2
> 


Thanks,
SJ
