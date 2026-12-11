Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959940;
	b=zTPft4u+qVhXQqkql3KRWGewpCxvh3z18Z6w+/PKTzHiaxj1eQZkJDdG37/xPeNkGWiU
	 nQUHVHiSdXZ3wFp/yKyYawdAh7it70Pq5N6/V3cYHjKiYXuaVzsqYy2oakawgsYY7nxVr
	 DLJjseP9SebTI2JsGX9aOE5tgh4AiWKkhm0cD5TubLc/uJegb1rjWKECLHUKSpd1nIUtM
	 QXbQrj+dIbVGp+Cv/hrfltKL150iQu4QCTGO5DCUprALOWM3JN/o//9HyzIQoUuYp+L/1
	 lQi6ulF+10ddyvOO6D8iKKYbQh+Wq9aXsP8M/BclrJmOWo6OoF/fyWttPgvlriMHWDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6lvR/qSMIsP5yfzfWpv0Gms8XcN3MF6lFPwjjXu4SmY=;
	b=FgjAmJRKaoB79mZh4YEhKKsjlfsxK5v0HlC3VRhYeLGwJFYbeb4h5PfOOQa7Qaw158Fp
	 1O17a+LKKukWobdeE/OBbN4FCNSzMn5M0Zg9lI9q92E8rn4ySuNbDR9ND4hjJAAbPntEf
	 BRtXCZ8cOL+6AYbyRQ329LG6kdFjnSPffOFa+7xKb8aILtFZrr4X7RYT9qXV/5dq9SwdH
	 +tY5Y48LPVA/Gd/EfqPJD/Oik9zuq0LaKdafJ8TtKKgk/DuW17RWSJCcNv/1iw8kqS1tJ
	 hgRHgB1YXaYaTE9CPjn7JMeZEWUNlil2yD7UgouyeuY7+/JeumSIGoWP3TPr3dp7aYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEBpYCrd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EB2606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEBpYCrd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF1611F0093B;
	Fri, 11 Dec 2026 03:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959940;
	bh=6lvR/qSMIsP5yfzfWpv0Gms8XcN3MF6lFPwjjXu4SmY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dEBpYCrdE8+JzxcdJQWa6gKnuZUH2JZD4KC3p1sTf4edFPd5GwiAho8vtOd46gNGE
	 Mm4TF5X6GBtZfYfcFLoXTZLhJdpN8QOpoibVtMHS/nUDPBTh7NyaJY1AdQlJpfQ1Zd
	 0Izp7ztsWS1iF6lD73VDvAaiizm8W+AZB42kFdIGBNAU5HmMd54onu3BfVD2rGc0uP
	 W5vxgvlxlgF/jtNUQMvSWsV7aOooNz+n6NUSK6zgQmZZTfVSLUPZaiUHU9Jk4Mdx7Y
	 49odggcSqxP3A5uSyUppE7pEMsqUFVkdtkANh0srLeeqDGETR5PlqE5cZNtidedXjk
	 wINu/D7ZXgg+A==
Message-ID: <sashiko-outbox-262520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, "SeongJae Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org, "Enze
 Li" <enze.li@linux.dev>, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261211030914.2026084-3-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-3-liujinlong176@163.com>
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
Date: Fri, 11 Dec 2026 03:32:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: 64-bit overflow regression in
  damon_get_intervals_score()
--

commit b2f0d6d09c9dfafabb0122caf19930c35d1f82f2
Author: liujinlong <liujinlong@kylinos.cn>

mm/damon/core: fix 32-bit overflow in intervals score

This commit changes damon_get_intervals_score() to accumulate region access
events in u64 and replaces mult_frac() with div_u64() and div64_u64() to
avoid 32-bit overflow.

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 301ab15268016..2006d872fe6a6 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2804,20 +2804,21 @@ static unsigned long damon_get_intervals_score(st=
ruct damon_ctx *c)
>  {
>  	struct damon_target *t;
>  	struct damon_region *r;
> -	unsigned long sz_region, max_access_events =3D 0, access_events =3D 0;
> -	unsigned long target_access_events;
> +	unsigned long sz_region;
> +	u64 max_access_events =3D 0, access_events =3D 0;
> +	u64 target_access_events;
>  	unsigned long goal_bp =3D c->attrs.intervals_goal.access_bp;
> =20
>  	damon_for_each_target(t, c) {
>  		damon_for_each_region(r, t) {
>  			sz_region =3D damon_sz_region(r);
> -			max_access_events +=3D sz_region * c->attrs.aggr_samples;
> -			access_events +=3D sz_region * r->nr_accesses;
> +			max_access_events +=3D (u64)sz_region * c->attrs.aggr_samples;
> +			access_events +=3D (u64)sz_region * r->nr_accesses;
>  		}
>  	}
> -	target_access_events =3D max_access_events * goal_bp / 10000;
> +	target_access_events =3D div_u64(max_access_events * goal_bp, 10000);
>  	target_access_events =3D target_access_events ? : 1;
> -	return mult_frac(access_events, 10000, target_access_events);
> +	return div64_u64(access_events * 10000, target_access_events);

[Severity: Medium]
Can access_events * 10000 overflow u64 on 64-bit systems, regressing the
overflow protection from 5d6a520aff23 ("mm/damon/core: use mult_frac()")?

When monitoring 4 TiB with aggr_samples =3D 1000 and goal_bp =3D 400 (as in
damon_stat), max_access_events * goal_bp fits in u64, while access_events
exceeds U64_MAX / 10000 once about 43% of memory is accessed.

Wrapping access_events * 10000 returns a score below 10000 instead of a
high one, so damon_get_intervals_adaptation_bp() increases the monitoring
intervals during heavy activity instead of shortening them.

Splitting quotient and remainder with div64_u64_rem(), as
damon_estimated_bw() already does in this file, avoids both the 64-bit
overflow and the x86_64 #DE trap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030914.2026=
084-1-liujinlong176@163.com?part=3D2
