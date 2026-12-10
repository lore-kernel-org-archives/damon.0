Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870068;
	b=3uDfGAVft+Mq2BgYaqtpOyN2un3TWw63z/J7Xlu6vNMqddPUPKwo7cihqB2vRzvGEF1y
	 0Hd+M+ZtMROPDduxXRAaP4WbXqayNGXo4VQWD172euA3CHR+y1NgWp+ZYuqctDjumpVNR
	 ObzeSNAxrmFOzvk/cn47hnIKgQLjjUEZlV2iaESgQrLw9qFlRt8fWtX2hOlnpFpmv9jE+
	 e2v28GN9Ew/3tLp2fCU9Epj2f+PDcxx5MJNC09fNI7sRyuy8XwkvLgWvi/ElaaLhG2A6i
	 XzP2rxgfHrU2YGehDxUIqoOjJxuhNQz/VpjNjpFiDKwa3Ud1Xm3xqiz87X+X9+mlymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ogzGPug80b5+4S0NWRdsBdcWpbXDUrl+kyxItudjCYE=;
	b=rg6X9cjdk9q3Pv6X5F9zrqab6WNnNMpuGvBR/HefXCh3zpvImIPr4mAgZNo2whHaT8gy
	 r6Yy4qGtNdhCCFMqPY+yoaeT3p2kKkYcBCbdHK+Fl2ZJCItC6l3ctQqluR4fPP0oGMX88
	 XjGFcFV+Twe7WVv59qDGivcIQEN3g/v8Gx+nBJGKkvnYhInQHgAXZHfIKNd1pGVv6rkcL
	 LOBu7b1++Bw9q9dloR4hw1g+s81riYOEbuoIsWzEmsdh8szn7IqoIr5YKQeDwtCM6dEum
	 JFyVYt4x08V2m3MHFx76drqMTHfTi2igDs05jihc7vCVsJ9GS9RAk//19UfK0yZ3UWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3KtjUz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01555606A31A;
	Thu, 10 Dec 2026 02:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3KtjUz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540411F00936;
	Thu, 10 Dec 2026 02:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870067;
	bh=ogzGPug80b5+4S0NWRdsBdcWpbXDUrl+kyxItudjCYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k3KtjUz5rfuWvCJJ5u4yUfzFHK34y7DUufTGucISj6Prl2ll7ocos5y5cARheAFMn
	 wvg+9wjvXEwwWi4zKmprGKtKIuNpmN5l33wyu+zCX7P+BbaxmbDsRkFsXonbc2PphX
	 B7xQxzWz16N26w3SCS9mmvqf0cG+ZIsreVc8IxpR+aKg9XyhFZ9VyJLVH8Ws/pxXn/
	 HIK0fPjpzmatD1dsg5jdzoUSDaE7fr0mAE0GnO5ykX7ocgFl+ejd+EHq3RtwiXOtKW
	 T86auo2VegodAgAz35vUAl/IXL9jW3/T7Un3iMbs+ju4TgqpImaX5IfGuCaCvgSgUT
	 I29YNmnGm9SgQ==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Enze Li <lienze@kylinos.cn>,
	sashiko-reviews@lists.linux.dev,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Kairui Song <kasong@tencent.com>,
	sashiko-bot@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU accounting
Date: Wed,  9 Dec 2026 18:34:09 -0800
Message-ID: <20261210023410.94530-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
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

Hello Aveline,

On Thu, 10 Dec 2026 05:05:44 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Both the active probe filter and the DAMOS active filter test PG_active.
> MGLRU clears that bit when it adds a folio to a generation, so both
> filters miss folios that MGLRU counts as active.
> 
> Use the same reference count test as MGLRU's active page accounting for
> folios on a generation list and use PG_active for folios on the classic
> LRU. Test list membership, generation and references in one flags
> snapshot so a runtime LRU switch cannot mix the two representations.
> Skip isolated folios, which can retain PG_active for putback.

Thank you for this patch.  I agree making DAMON aware of and better act for
MGLRU is a nice idea.

> 
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Reported for the active probe series:
> Link: https://lore.kernel.org/r/179649087812.104716.470941636811035781.b4-reply@b4
> 
> Depends on MGLRU-FG v9 in mm-unstable.
> ---
>  mm/damon/ops-common.c | 19 +++++++++++++++++--
>  1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index adbdba6dc6da..da63f23ad1e1 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -5,6 +5,7 @@
>  
>  #include <linux/hugetlb.h>
>  #include <linux/migrate.h>
> +#include <linux/mm_inline.h>
>  #include <linux/mmu_notifier.h>
>  #include <linux/page_idle.h>
>  #include <linux/pagemap.h>
> @@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
>  	return accessed;
>  }
>  
> +static bool damon_folio_active(const struct folio *folio)
> +{
> +	unsigned long flags = READ_ONCE(*const_folio_flags(folio, 0));
> +
> +	/* An isolated folio can retain PG_active for putback. */
> +	if (!(flags & BIT(PG_lru)))
> +		return false;
> +#ifdef CONFIG_LRU_GEN
> +	if (lru_get_gen_flags(flags) >= 0)
> +		return lru_refs_is_active(lru_get_refs_flags(flags));
> +#endif

I feel like this is bit too much open-code of MGLRU internal.  I'm not sure if
this is the best and recommended way, because I'm not familiar to MGLRU.  I'd
like to hear what MGLRU maintainers think.

> +	return flags & BIT(PG_active);

Any reason to not using the simple and useful folio_test_active() helper for
non-MGLRU case?  If there is no reason, can we check if MGLRU is not being
used first, and just return folio_test_anon() output in the case?


Thanks,
SJ

[...]
