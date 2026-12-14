Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237022;
	b=DPvOWMHBH/PiNkZdLzB1dQJGhBpIZrBWjmpYIkHjtsetVcWU2a+ZQ9UQjJQC/A4PjNFH
	 D3qABHEnmCRk4qQjgNDyQ3RVGCDKcIa7jMCrVi05jYdZXjxfTgTyAnqLIHI8NSGmP6Fvb
	 R2QVDywdh00nJaLs9sfXV6WFy9Nh1JQnEtzkg+5qk04hQ4SYivEGRaNJQc9/dfaE3kae5
	 xGKaBRWWL/ojqS2hvb98Pf3iof0eUsE3xgOxzbhiK3ORucfNgccFFR5d2E9p/6pi7vD1w
	 15z7gVPTup0yLGy812gqnnIow0T3SrE/HNnIOdJ+XUKCI0TozXWUG47YPZfaYk+4rVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vnfIRmMCms1kgkIXoud0oobpIUvlNZ/PDGYeTWiDA0o=;
	b=M6KugopwC0RuXY5ELJM5OQ+LKHREN5MOu/EAoxyDzQ4m72hAuo+l7t1a/KYrCfeWVodF
	 e0EpBqvNJS30rW60W1j9k+zgneZz5yAVUnlNuUa6UQfhnzaCK+DNJA3DQs5SKLUqUsBqs
	 qgrkJlPYXc2Pne2Lbpq4H0XtpcJ68IrMpr0mT8giz1MV9G/w0xjR24pGfyrjnO2/6NJon
	 dOW3xoRr5QlNM81eKqy/PipNp0pgsggcIK0IrBSCOfnLAH9lNovNCg9ylMw6FM2qQDU1l
	 jFtGgZzrHBFOSptNHAs4ftpEiUH5aeq8XlGwERVEZv+a20cNSV8aKWlsyu+K+Ld7eTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8ih0Ne8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DDE606A32F
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8ih0Ne8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456AA1F00936;
	Mon, 14 Dec 2026 08:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237021;
	bh=vnfIRmMCms1kgkIXoud0oobpIUvlNZ/PDGYeTWiDA0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E8ih0Ne8LeoUljTQ8sKpiRqWWTVGw+2g5SZsRIPCSL+2baABKxaXRvBiQ88Ceyhr2
	 WEgJ1WrLoAaQOH958Jsog1kUIJBo3zpPWkWnym6H99SNPl5JxeNPwi2+KBcVuX4gau
	 Ci4txHmFCtZF2jPuLdCJtz4btnedYmw4oL+qphRbpxOSSp/KvqtS2ihdQAqxSJu7uz
	 C7hv8+I2mzM1mN9Joaog1F26M2JaaLZAO76637XBlLYC11Nj9DkhADv4HPol2B4wSv
	 HjiMbuUcVzJ8NiomxZAWAOitXAvtkNKwYuQ+SSiyTgNqKK9snG3ylei1rW272G+O/K
	 nt106mtevopwQ==
Message-ID: <sashiko-outbox-268106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, "SeongJae Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org, "Enze
 Li" <enze.li@linux.dev>, "Aveline Noir" <jm5905938@gmail.com>, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261214081643.3788770-3-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-3-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:30:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: score overflow and 32-bit truncation in
  damon_get_intervals_score()
--

commit 7132fc4a565b450e68efb81283fc00139a132444
Author: liujinlong <liujinlong@kylinos.cn>

mm/damon/core: fix 32-bit overflow in intervals score

This commit changes damon_get_intervals_score() to accumulate region
access events in u64 and compute target_access_events and the returned
score using div64_u64_rem() and div64_u64().

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index dc0d62ee7c05d..b476b56bd49de 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2815,20 +2815,29 @@ static unsigned long damon_get_intervals_score(st=
ruct damon_ctx *c)
>  {
>  	struct damon_target *t;
>  	struct damon_region *r;
> -	unsigned long sz_region, max_access_events =3D 0, access_events =3D 0;
> -	unsigned long target_access_events;
> +	unsigned long sz_region;
> +	u64 max_access_events =3D 0, access_events =3D 0;
> +	u64 target_access_events, score, quotient, remainder;
>  	unsigned long goal_bp =3D c->attrs.intervals_goal.access_bp;

[ ... ]

>  	target_access_events =3D target_access_events ? : 1;
> -	return mult_frac(access_events, 10000, target_access_events);
> +	score =3D div64_u64_rem(access_events, target_access_events,
> +			      &remainder);
> +	quotient =3D div64_u64_rem(remainder * 100, target_access_events,
> +				 &remainder);
> +	return score * 10000 + quotient * 100 +
> +		div64_u64(remainder * 100, target_access_events);
>  }

[Severity: Medium]
Can the return expression overflow u64 in score * 10000 or truncate when
narrowed to 32-bit unsigned long?

When intervals_goal.access_bp is 0 (the sysfs default, accepted by
damon_valid_intervals_goal()), target_access_events is clamped to 1 and
score equals access_events.  On 32-bit systems, a 256 MiB region accessed
once makes score * 10000 wrap to 0 when narrowed to unsigned long.

damon_get_intervals_adaptation_bp() passes this score to
damon_feed_loop_next_input(), which saturates at score >=3D 20000 to halve
sample_interval.  When truncation wraps the score below 20000, the loop
increases sample_interval instead of decreasing it.

On 64-bit systems, score * 10000 also overflows u64 when
target_access_events is 1 and access_events exceeds U64_MAX / 10000.

Returning 20000 early once score >=3D 2 avoids both the 32-bit truncation
and the 64-bit overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081643.3788=
770-1-liujinlong176@163.com?part=3D2
