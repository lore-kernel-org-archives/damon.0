Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868299;
	b=LyuQ/Frn6CxMhQ3HHCaA3lafKqqsblC39C6ENls8WRrtBt45x4dV8Q3wZK6hWdvfDMa8
	 AzgzVpwGGM3kYbzhXJQw2tA8VjTo8bWHFcYl84gK0PJK2hzPUxRI2V1ipPYXI3oaeR9s/
	 o0WJ9hoOu9RuBJ33uf87Gb/tpk5PXZnj+EKYcuXENiMxVikpn8WSiv8zdpRchm435JqR0
	 9u3GBw4zqbjJI9VrIxE/nP/X9bJl0ZpzJESBavRGeJkn/0kB8hxWtuObG8kejyFoLc992
	 7dhTIiBUkXi2z+nAWkwgN/Bq9Vfxha4vWd0oqkxvbbF/lS2sXD1PVa6VZDseWyBfv3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lygkBXkFANyoIyQfQTWWHVodt8nssMgjtR9EdU7lSj8=;
	b=NDr5zqnefCXPu+1s9JdQqIwzsB0HkHNXpz77l0i4S8X/npVrKX+Zd4OoB9AJ2CEc+oIq
	 dlRCgIaVB4OO5WBizoG1Cxz58siMj5HRFgLq16HYCfxUXw6UksFqffzIhhFpqApbnHJYN
	 c1kWK/FPF/tolSoOt1qUUYzSf78kR88BRCtADm7HD9caE3tXSZAfRR/nevsCqbBmNFmf7
	 Fs4+KUNKVgxyiEtEE0/14ddzYFqX7KQpkityPXgqKSCABm/wD5jLCEhAR4/lS4N57oAM1
	 8vztZkEx0vxie+Fic7yaG7Wb1PCtcm12B7kkHP32IQFe8GphyF5eAgjjT/4fWYQdIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEO1HTtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7356B606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEO1HTtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C601F0092B;
	Thu, 10 Dec 2026 02:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868299;
	bh=lygkBXkFANyoIyQfQTWWHVodt8nssMgjtR9EdU7lSj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QEO1HTtdR8pzAEYwkdXtwGkJCKDHzYGLVXez1qm7H7jpK2gQZu0c315iTRduuGqBc
	 ZfbP3D/na6Z4zOfydTeyHXYvm6Ea0cLfBqj8O7W/bQcsbqQC5ZXpRxMnfRkgdC0d6+
	 ksYlACegoZG5rdKqyF91Shkmm7Ax6wFxSGYjtFWemqqDU4xfWMf+RoagZG/TcXgbjm
	 Mmt7PR8FpcXl8+MYia8g2pfKNoXwvnUOez+Go3H9B7pTJnL8jwwzRzOHMfoAc1vHCG
	 +FDdkL+jrraS+rrU8r27ArtJZjYKy+W45ueWAF2rqlUa4OpgUuiKroDsx977xadgJZ
	 8IS2GkV+WICow==
Message-ID: <sashiko-outbox-259978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] damon/core: fix 32-bit overflow in age and
 intervals score
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261210015604.1486685-2-liujinlong176@163.com>
References: <20261210015604.1486685-1-liujinlong176@163.com>
 <20261210015604.1486685-2-liujinlong176@163.com>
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
Date: Thu, 10 Dec 2026 02:04:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/damon: 64-bit division in damon_get_intervals_score() breaks
  32-bit link
--

commit 6b27de2148ceae8890c15d8aa56e4f50eb1d523d
Author: liujinlong <liujinlong@kylinos.cn>

damon/core: fix 32-bit overflow in age and intervals score

This commit widens the intermediate calculations in
damon_age_for_new_attrs() and damon_get_intervals_score() to u64 to
avoid 32-bit unsigned long overflows.

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index a1ac9cd65c330..f02b988b0845e 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c

[ ... ]

> @@ -2379,15 +2380,16 @@ static unsigned long damon_get_intervals_score(st=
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
>  	target_access_events =3D max_access_events * goal_bp / 10000;

[Severity: High]
Does widening these variables to u64 break linking on 32-bit kernels?

The division by 10000 above now operates on a u64 dividend, and just
below this hunk mult_frac(access_events, 10000, target_access_events)
expands to raw 64-bit / and % operators in include/linux/math.h.

On 32-bit builds with CONFIG_DAMON=3Dy, this emits undefined references to
__udivdi3, __umoddi3, or __aeabi_uldivmod and fails the link.  Both
divisions need math64.h helpers such as div_u64() and
mul_u64_u64_div_u64().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210015604.1486=
685-1-liujinlong176@163.com?part=3D1
