Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913949;
	b=q5pqKlZSJZIUECnzvVNEOMlJaeXE4RN02RoM2X+x+lOoPyDd9S8/2SmRQU9yaHI3KdTr
	 aZZlMiCMLc7u4xY0+U4jv/Isi+TQ4aJcCmpaS/C7jIHnMfycDqSZEvbeVQNXH9gMZFel0
	 CgqMIxJGoWUAepoAwqdv4xzdRAYc8fOi6V3IXlJ4A7yxTHMdfGfAWAHprKbF7Id2l0PpS
	 wRS88WN3H8MXTKBBS6rV0BjmyyOjJfDM9oxxkhd/2AX2ckppDa+EECLnAibX/u+b3mojA
	 dtt9PmRfsGFC0maQ5latwHhfFsCIt7iPKNDJ5rJlIS4CZs3dEyerV3U22P/mDH+L+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=09Q4Fb8drzQsqxVhQbj+Cm+RpA2Bwp8HpQ6yADWduus=;
	b=Sq36N/zPd+c9jt0Sb8BzU225PgbYFoZtwZxb1pDQgk7fyV/7/xPqA+XpgAO54ZfcJ0Oz
	 pEtZ0/KGourdVdERiWeIRzTQAJxdNi72kJ1NsdaPcGgkp/RgEG9d0vBIA88Edd53s0P5N
	 mlIJZVKOyAWQPovFEm+6cIu5tjMYmaUpbM8ZxR/+5mIXbALsmHx4Ty875kfNzKDrac7Dl
	 EQbflVnVf8yRmp/lMikiWp04x8vKs8diDT/q8wYYt2RUf1OdmnvN3vuQLePud6wx3Im4X
	 0kE1I6ZNYaY2QbcJxRpzate0+VPdHCeK0AloTiBbAcrqVTkmfxq7lT1CkvghqfdtCAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkVkNoS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D118606A329
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 14:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkVkNoS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3011F00A07;
	Thu, 10 Dec 2026 14:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913949;
	bh=09Q4Fb8drzQsqxVhQbj+Cm+RpA2Bwp8HpQ6yADWduus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkVkNoS6ICtwKNTwVesffWEviACGI2piAFfyqdAQuCaeVJny+JK5DeMudmqOajVaW
	 rocxPk8o74t9/GGD1nycKHv1CR7yOUxBUc9hBmE9XgiplDwbcfNB4nzABHXhVLwGyR
	 WcHWtJJdPac7ZMGtS9OlYO//Cij7ceqVT0524bhRlieKWN1hW0e/rf8yI7SkhfJVdz
	 JgmAl1SYIr48sDrfmlx0BgzxsA2pZFtFJ7C+invlI6CFHwMAN03qQ66t6rpqdiUlXG
	 FjvVzD+a4irIpFYks9qI8mKMBA0qkEovUaK++MdEcmlix+RDoZRBgbpiCzIjzAJB6j
	 x7IOTzRfkdymA==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v2 1/2] damon/core: fix 32-bit overflow in age and intervals score
Date: Thu, 10 Dec 2026 06:45:40 -0800
Message-ID: <20261210144541.28436-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210024934.1501204-2-liujinlong176@163.com>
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

On Thu, 10 Dec 2026 10:49:33 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> On 32-bit, damon_age_for_new_attrs() multiplies age by aggr_interval
> in unsigned long, which overflows after about 72 minutes of monitoring
> with default intervals, producing incorrect age values when monitoring
> attributes change.  damon_get_intervals_score() multiplies sz_region
> by aggr_samples in the same way, overflowing with regions larger than
> about 200 MB under default intervals, producing incorrect scores for
> interval auto-tuning.
> 
> Use div64_u64 for the age conversion and u64 intermediates with
> div_u64 and mul_u64_u64_div_u64 for the intervals score calculation
> to avoid both the overflow and 32-bit linking errors from raw 64-bit
> division.
> 
> Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
> Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")

Seems this patch is fixing two bugs.  Could you please split this patch for
each bug?

> Signed-off-by: liujinlong <liujinlong@kylinos.cn>
> ---
>  mm/damon/core.c | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)
> 
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index a1ac9cd65c33..046f9acb1362 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -991,7 +991,8 @@ static bool damon_attrs_equals(const struct damon_attrs *attrs1,
>  static unsigned int damon_age_for_new_attrs(unsigned int age,
>  		struct damon_attrs *old_attrs, struct damon_attrs *new_attrs)
>  {
> -	return age * old_attrs->aggr_interval / new_attrs->aggr_interval;
> +	return div64_u64((u64)age * old_attrs->aggr_interval,
> +			new_attrs->aggr_interval);
>  }
>  
>  /* convert sample ratio in bp (per 10,000) to count */
> @@ -2379,20 +2380,21 @@ static unsigned long damon_get_intervals_score(struct damon_ctx *c)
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
> +	return mul_u64_u64_div_u64(access_events, 10000, target_access_events);

Sashiko raised a concern here.  Could you please address it?


Thanks,
SJ

[...]
