Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263289;
	b=da0ZvqebZY7drvbHspPfOOM914x3E46Y25asTJDpm/ItQE64O0jnehkAraUuUdJKGk6g
	 ZOTGDK3zccpx0lKEey9lhdEvF61z0hp2NUkzxGMnQv5q+2+viWCw5XTL0LoUcA171vFV5
	 Y976Kn5f5Hcv6JzEGlOtD1aLoaZwF3W1sDroJfnlOKEEmybFHj4FvWuZYMX2tml11VeSL
	 9Dd6TNI9AbTDNJgd1VALxgHTL5JHgGDTuYZhjmBfkK1Iu7XuvdcsuzTFiZacIjmikIoe5
	 D3MgzXLWErOhSvzK/e19+Ff7u4eFN6VohA6Z49c4CWHef9yYO+Ev0+K3NEKgyWqbN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BCNsfe8yXTNNMVgOx4BDTO9YqqVqrEwslfruaX1sd/I=;
	b=vWT92VGXNBRKqTELjhCFrqbk5k9/MXqEGVMRBzfG5QandzZug25N3jrFGGst3oUdZUWK
	 S0qSdSHBksm/PNMVsZOGzlyb9XZ2iLl26G4OSFT+MzTL6zSMNoFdCRXyX7EUmTT0crBFk
	 amnuhU1KzlOdeY2kcxIxuNoEtnRF2EzJYynWOZXTSjDF7y0uig7lfCJlr0ndqz7YvY3ej
	 TXySlLHsJLog/1gJYevE/L/uEu8SblC8CbKD8mMF6tKm6h1+uLIiMr342PgWCzhqJnhw+
	 VWEm7Z7zUsoivDy3iCGtMrfeNJ+NvDf1Q73yCALsFXZ8p9McVTpURdaG6WHEw5ysxmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9H1XwUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE7F606A31D
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 15:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9H1XwUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D871F01564;
	Mon, 14 Dec 2026 15:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263289;
	bh=BCNsfe8yXTNNMVgOx4BDTO9YqqVqrEwslfruaX1sd/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X9H1XwUS43YhxNHyoUwmvZovWXzr+/d6yGumnq3znN0LKy00bYS7zizWj2enpvz4y
	 7UnA02OGZvKwJFA82qgx7PXCxjpDvvsHb6zdf2c3a4ptMdHH/HOiyBmUQLCj4UMM6V
	 aXkf21a3Ai3i1ckK4HTu9sWDvdeKMtAu0t3RvH3jRzdDYVC9Uks17RwVNNF3kJOOn0
	 ulXXnS9MGAs9G9HS0H/cH2G/rS3R4uUf2cBhaiPsnUJ2D98Zf1rA8fYhFlvAi0uXcb
	 uhlDHqUrjD/4Ay7EfHeOcSe6mxUbk43A49p9OzfLYJKwGhqiFjB+PU5EdBnVqUYeOT
	 lIruFSUAaIvBw==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Mon, 14 Dec 2026 07:48:01 -0800
Message-ID: <20261214154801.98979-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214081643.3788770-1-liujinlong176@163.com>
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

Hello liujinlong,

On Mon, 14 Dec 2026 16:16:38 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> Several monitoring calculations in mm/damon/core.c multiply values in
> unsigned long, which is 32 bits on 32-bit architectures.  The products
> overflow with the default parameters, producing incorrect results for
> region age tracking, interval auto-tuning, and the weighted averages
> computed when merging regions.
> 
> The five fixes are independent, but address the same class of 32-bit
> overflow.  The divisions use div64_u64() and div64_u64_rem(), which
> 32-bit builds can link, and the intervals score is calculated in the way
> mult_frac() does, so that no intermediate product needs to exceed 64
> bits on both 32-bit and 64-bit builds.
> 
> liujinlong (5):
>   mm/damon/core: fix 32-bit overflow in age conversion
>   mm/damon/core: fix 32-bit overflow in intervals score
>   mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
>   mm/damon/core: fix 32-bit overflow in age weighted average
>   mm/damon/core: fix 32-bit overflow in probe_hits weighted average
> 
>  mm/damon/core.c | 35 +++++++++++++++++++++++------------
>  1 file changed, 23 insertions(+), 12 deletions(-)
> 
> ---
> 
> Changes in v4:
> - Fix the two 64-bit overflows in the intervals score that Sashiko and
>   Aveline Noir reported.  The target access events and the score are
>   calculated in the way mult_frac() does, by splitting the division into
>   the quotient and the remainder, so that neither
>   max_access_events * goal_bp nor access_events * 10000 is calculated.
> - Add the changelogs of all previous revisions.
> 
> Changes in v3:
> - Rebase onto the latest mm-new, as Enze Li and SeongJae Park asked.  The
>   region merge patch now follows the damon_for_each_probe() loop.
> - Split the series into one patch per overflow.
> - Use div64_u64() instead of mul_u64_u64_div_u64(), which can raise a
>   #DE on x86_64, as Sashiko reported.

Thank you for this series.  However, you didn't reply to my comments on v3.
You ignored my reposting sequence suggestion that I replied to v2.  If you do
so again from the next time, I will IGNORE the patch series.

Patches look good to me.  For the series,

Reviewed-by: SJ Park <sj@kernel.org>

I will add this patch to damon.git for-next tree [1] after 7.5-rc1 release.  I
might make a few minor commit messges if it looks needed.  So, no action from
your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]
