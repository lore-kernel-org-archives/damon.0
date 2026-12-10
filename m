Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872034;
	b=fh0XyoX0CTqxYKBCOj9Zm/C+5EPoPRLfJ2V5xZxqJolykaZ/wsrHjgncXELa0JeW5dlw
	 2J0tzRam0P6hcrsFSAu0UJBSt/W0nmbDcDFNGxvtsX0GBFZTeCsQf+Rc+cVWyV2XVIyDZ
	 9Wu/lVO1B15Hsd6j22g+hX6eZ5c9/LFZlutVMu6foEtZOYlKlHN7UwBZRwq9JeurpxAO+
	 I4gqlv+SZznJfJaevdw1HCmFmrO40cjlhvA9/ltT/3xjvCutqj5LBCH0OnlYoqp8G0Ic9
	 9Ndm1zqpeUhpP8lT4o3SkiPWicj4lSPv5j8D4USW/kYEFS+SdLG/ECxGj3CF8UXkpPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872034;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uxuE+1hKIEUzpTg+33+IemfNcCOPNBnf+rj18tZSXcM=;
	b=5XH5svW6lgFr7Oka5yVqw2UYXdYXk8S+5MJFyLcY9rri89R3i5LBRIUc5FvdF7ATpG6a
	 vKoeEca+SIr+rJCm27S9BjFJgi9HlFyaAbfhTWErrpTabuOZAZ8woWyvyhN5TJ11gD31s
	 lCUcQdAPx3umpLXDaBtAwsOlvEfFUUS16LyL2GrettEdKi/kyxMzBvD9TSrKNHkpXQtHe
	 QgjImnMUYYXxaBKQBuysFmfBDtE9wGeXcm2Byv9Ij0x4qvOrrTGHoEiKXiU7T68t1apth
	 UYFHALQAPUZFSwnduSS7oXutaXFoWzl8zgVFDOWUeoMrKINDI865VnwIZK33OlO5qlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3vUxfKy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6B7606A31D
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 03:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3vUxfKy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0519F1F0092B;
	Thu, 10 Dec 2026 03:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872034;
	bh=uxuE+1hKIEUzpTg+33+IemfNcCOPNBnf+rj18tZSXcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L3vUxfKyV4W10siOehIdSvaAmhFlrCkN9pVsUqF0QKhyJRKGxAeAvtD+bXQvbPhwU
	 l45fERigKce+jLfJQB6XWj3OIuNhcn+a9n54xDBCTO95rLJZqeAILcFWCJ4upSbpj0
	 Tmq6kn1/ny2zxW/Vig5Od9MTj9g9v1svR8rtCz7rp+Whetbqe6VJaiCqRSLXNZzfAl
	 eMP/3X24vi3gIAunGnVP6qpm35lCMAYYqRt/d2E3z6V1pKzkEo7sBWTluTDAOTgWAK
	 mfnlz2DRt6c3EyuHjUSJWaj3QVzW9tWFCebu8JxZkJ0WGha0MosV2sB5fiPgHwnAYM
	 cnJAdordI+Xyg==
Message-ID: <sashiko-outbox-260024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] damon/core: fix 32-bit overflow in age and
 intervals score
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261210024934.1501204-2-liujinlong176@163.com>
References: <20261210024934.1501204-1-liujinlong176@163.com>
 <20261210024934.1501204-2-liujinlong176@163.com>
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
Date: Thu, 10 Dec 2026 03:07:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/damon: x86_64 #DE Oops in damon_get_intervals_score()
--

commit e524a047af777348dfe2975684c8e9ed2a61ed2d
Author: liujinlong <liujinlong@kylinos.cn>

damon/core: fix 32-bit overflow in age and intervals score

This commit uses 64-bit arithmetic with div64_u64(), div_u64(), and
mul_u64_u64_div_u64() in damon_age_for_new_attrs() and
damon_get_intervals_score() to avoid 32-bit unsigned long overflow.

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index a1ac9cd65c330..046f9acb13625 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c

[ ... ]

> @@ -2379,20 +2380,21 @@ static unsigned long damon_get_intervals_score(st=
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
> +	return mul_u64_u64_div_u64(access_events, 10000, target_access_events);

[Severity: High]
Can this mul_u64_u64_div_u64() call trigger a divide error Oops on x86_64?

Unlike mult_frac(), the x86_64 implementation of mul_u64_u64_div_u64() runs
an unguarded divq instruction that traps in kdamond whenever the 64-bit
quotient overflows.

intervals_goal.access_bp defaults to 0 and is accepted by
damon_valid_intervals_goal(), which clamps target_access_events to 1.  With
a 128 TiB monitored address space and nr_accesses >=3D 14,
access_events * 10000 exceeds 2^64 and divq traps.

On 32-bit architectures, returning the u64 result directly as unsigned long
also truncates scores above 32 bits.

Since damon_feed_loop_next_input() saturates any score at or above 20000,
clamping the ratio before calling mul_u64_u64_div_u64() would avoid both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210024934.1501=
204-1-liujinlong176@163.com?part=3D1
