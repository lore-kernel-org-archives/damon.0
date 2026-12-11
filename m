Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004561;
	b=GM5B9dh12R9u+v9AYphjV1Y+UvxDG6KNLTXkcmr0GQB8+QQ0vTuAmml4gr5MDMzBz303
	 xkueHGngXKbMuzUfuHjlL68rRLV1uWBj14hQMfnSvyCTKdn/fw1NIXevuUda6oadeKKLi
	 HdQNMJPbtbLIV/q54SPVKDhU3AX/lnA7dRQMfvrwxAkch16TExYzFj8xytA9IWnOhjtZ6
	 DCeHHVzkAxVmWUTIn2dPc6Z0sMBcB6zYhuwReVvAt3RtNXDTKkmiN6nbdzETB+q2p8bXf
	 EcLmKhcnJMtxDE357qav/iB39nHWB86qlcc6NbZbUy7pxZuzSl9Bq0De+55SDKNvYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CCK7iNSoQDXEfJu0uU8NZkP7VphEsrZIQhhvhPCPZ4Y=;
	b=PrNOK7fW4tiFjmV1qqjH4W0agIv1E3Hc+tbdIRTPOanzbtEzXohXZyd39Viq6d1fppo9
	 ZKQCccXtFXPohmjuJyIB1IMwF3qD8Ct1zvFIrBICwmlGxK7jesZCfxyL7sbqxJpt8LZeN
	 J2GczGpifN8gEF1By0Tu8emdWfwvp5rn+zQbHcGwAybjNuk5yJgt05hreH3dU9DcNNMWA
	 gORN1c1vuNhgMJCInrCAx4sPBPXk3KtZZ5t2fabm6SZ8d5YJsgY5zyd8SFx5hPgutZLZb
	 uLvpfKOIw7EABDhdvd/LYX0V6KxD0usCnL/t6zlX2tczdb+77hX9wjfP/0XTaBmARqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+tC8mrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E05606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 15:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+tC8mrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4691F01563;
	Fri, 11 Dec 2026 15:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004561;
	bh=CCK7iNSoQDXEfJu0uU8NZkP7VphEsrZIQhhvhPCPZ4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+tC8mrGiZXWs+Ff8gWzWGlaOlkDUxsvYI904GyDm8mNPcTIQPgIuKoXDummnw3PG
	 OsVEbT1FJFgRoS3f/fsRTTO0uFBpTh/9P2ZrVkxrXOqO4Vij7fMwtihRAO9jBwFAE4
	 eD3ZLDDsfeTwJEmabeJ7MJWOooBwQ5LCbJP80FvVeassj3o4CKtRlTIhogAuOAaOJk
	 ahqSvpuMSug8H1pHNXjDyjBXSL1jE7ZAr/RVHkiZ15768wiI7q7tdygtjSH4hu/GZ0
	 7+vuOhNv9X6xA3cUyHAE9jq66aOevys5b3OXargxPR6+7aYlKnkKTRujfDdsVjD1yv
	 J82SFFTOLbq9g==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals score
Date: Fri, 11 Dec 2026 07:55:43 -0800
Message-ID: <20261211155544.94411-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-3-liujinlong176@163.com>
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

On Fri, 11 Dec 2026 11:09:11 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_get_intervals_score() accumulates the access events of the regions
> by multiplying each region size by the number of aggregation samples, in
> unsigned long.  The product exceeds 2^32 once a region is larger than
> about 200 MB, with the default 20 samples per aggregation interval.
> 
> The wrapped counts make the score wrong, so the auto-tuning selects the
> next monitoring interval from values that do not match the access
> pattern.
> 
> Accumulate in u64, and use div_u64() and div64_u64() for the divisions.
> mul_u64_u64_div_u64() is not used because it can raise a #DE on x86_64.
> 
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>
> ---
>  mm/damon/core.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index dad66a02d9cd..101d2ccef462 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2479,20 +2479,21 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
>  {
>  	struct damon_target *t;
>  	struct damon_region *r;
> -	unsigned long sz_region, max_access_events = 0, access_events = 0;
> -	unsigned long target_access_events;
> +	unsigned long sz_region;
> +	u64 max_access_events = 0, access_events = 0;
> +	u64 target_access_events;
>  	unsigned long goal_bp = c->attrs.intervals_goal.access_bp;
>  
>  	damon_for_each_target(t, c) {
>  		damon_for_each_region(r, t) {
>  			sz_region = damon_sz_region(r);
> -			max_access_events += sz_region * c->attrs.aggr_samples;
> -			access_events += sz_region * r->nr_accesses;
> +			max_access_events += (u64)sz_region * c->attrs.aggr_samples;
> +			access_events += (u64)sz_region * r->nr_accesses;
>  		}
>  	}
> -	target_access_events = max_access_events * goal_bp / 10000;
> +	target_access_events = div_u64(max_access_events * goal_bp, 10000);
>  	target_access_events = target_access_events ? : 1;
> -	return mult_frac(access_events, 10000, target_access_events);
> +	return div64_u64(access_events * 10000, target_access_events);

Sashiko and Aveline suggested to restore mult_frac() and further make above
target_access_events be safer.  Could you revision following their comments?


Thanks,
SJ

[...]
