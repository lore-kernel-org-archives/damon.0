Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808966;
	b=Of/7vRTRvHTtK+nBX7sxIsJpEcxBAAwg+HqOLarUodVtoLA0LJrdmGtS2YMvu53RhPpw
	 oofkJPHi47FAUA0L0evBM5iJoip4A3ykQGhIQGQwgAfix138juMZ0bHwT/9ztwH72fYWC
	 +sSpwDkd20eUPlc7lF+mMCmPbMbNX4D3uXddzDT+Gs8XGIyh2x8rOXLmn5wGw7yHGvU+U
	 5RG71cn5ubhAQH/D39ftTjMSvBrReUX9kvcLaVJ0yWNPa0h3z0DXP4Tqe2wyXdsYoEFww
	 4MaYHp1/YfRtM5nyZikRB02hKHsNpT1xDHUX8QFSDeXsy35mlZMQI8ctH9kvq3VFxYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7sZYBIz5zbS5MRhVz4A2ysydb13DvITQSTeqexnGNcc=;
	b=vKu/w1enoWgPvEb0nGu569rvkyUxCWvKGaOnn24E7nlAvbomDSX64VG7bHwYYvwyi/qE
	 3txpzWdovjs4LQltAWdDeSk17CbDxHiCNrtn1SKtlpxFoRLc8K9hc6A/yLiH7KkxiReLX
	 Vdn2qlYa3qpLbxWVoGe6pHKp4fDVmTAbRdK/vHIk44ApA8V/unxjxonW5sZL/4cEUubhs
	 RAXDLH05pDIMhsmImiFTx9M3FIC0Leh+szLpf753/FZ64W0R/gxA32JxgHPPSe6+fgt/s
	 39XGAow2wvhLqpCE1HZE6ysUdCzB5H/2vzkwr/AriUOrUMayayf9DdZ5+hvaih/F3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqUgS7Om;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3317F606A32D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 09:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqUgS7Om
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D761F0092B;
	Wed,  9 Dec 2026 09:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808965;
	bh=7sZYBIz5zbS5MRhVz4A2ysydb13DvITQSTeqexnGNcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eqUgS7Om9yOzEo/sDdHOWRzGwxI+uxc1/Lm7t7UJ+aG9RXq4AjehIWQJPjENB+Jr9
	 sASGalakglbIu9qvwH+WGXeickrguISHGThBD+4bwEzUcLgbyIiHV8NCJKJmRSESa3
	 VBU8RPrbOQfn+Umvd61/qGo/cCKJKyB5PgQk/3qFeec6+RqN7AZrxBHLliI7Y2/rp1
	 MZcVPomHgRNgbkAKSy/JsnFx/75XJ4mrwVMdiPegNOh5f9p8LNuVUMjUKRbOUF/CiT
	 +UztyrRG/3FDuhNWoVQE3v/hjC8wrdNCMpq2ocq/TMLPYOHY13lCLtLR9CdNP2n+lJ
	 zWnpimrtpHVyg==
Message-ID: <sashiko-outbox-258407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] damon/lru_sort: fix div-by-zero from invalid
 active_mem_bp
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261209091543.846766-1-liujinlong176@163.com>
References: <20261209091543.846766-1-liujinlong176@163.com>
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
Date: Wed, 09 Dec 2026 09:36:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: lru_sort re-adds reverted active_mem_bp check on
  false panic claim
--

commit dadb46b27536cb2117bbe7f8b1fc95631e5cdea4
Author: liujinlong <liujinlong@kylinos.cn>

damon/lru_sort: fix div-by-zero from invalid active_mem_bp

This commit rejects active_mem_bp values above 10000 with -EINVAL in
damon_lru_sort_add_quota_goals().

> diff --git a/mm/damon/lru_sort.c b/mm/damon/lru_sort.c
> index 64e086985eb55..044c304422c7b 100644
> --- a/mm/damon/lru_sort.c
> +++ b/mm/damon/lru_sort.c
> @@ -233,6 +233,8 @@ static int damon_lru_sort_add_quota_goals(struct damo=
s *hot_scheme,
> =20
>  	if (!active_mem_bp)
>  		return 0;
> +	if (active_mem_bp > 10000)
> +		return -EINVAL;
>  	goal =3D damos_new_quota_goal(DAMOS_QUOTA_ACTIVE_MEM_BP, false,
>  			active_mem_bp);
>  	if (!goal)

[Severity: Medium]
Can active_mem_bp above 10000 still trigger the divide-by-zero panic
described in the commit message?

damon_lru_sort_apply_parameters() commits param_ctx via damon_commit_ctx(),
where damos_commit_quota_goal() rejects a zero target_value with -EINVAL
since commit 610c4438fb66 ("mm/damon/core: error damos_commit_quota_goal()
for zero target_value").

active_mem_bp =3D=3D 10002 therefore fails before reaching damos_quota_scor=
e(),
and other values above 10000 wrap to a non-zero target_value.

This exact check was intentionally reverted in commit dd07497616f2
("Revert \"mm/damon/lru_sort: error out for >10000 active_mem_bp\"") after
the core check was added, changing non-10002 values above 10000 from
-EINVAL to accepted.

If rejecting wrapped values above 10000 is desired on its own merits, the
commit message should describe that change and justify overturning that
revert; otherwise this patch can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209091543.8467=
66-1-liujinlong176@163.com?part=3D1
