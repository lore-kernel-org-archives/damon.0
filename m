Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806012;
	b=XnOqt0OkeNQAItn2XFzjxwSYPHZCG13bcbY5VtwPorRk9Bl+X1YUvOP/b6iFldevS23T
	 ngWyNFxeL0gteDZaq0tuqQhjJbRM8nnSAhyq9zs6BgFljLSdmsT+x06H1lJ/le7aWD4r6
	 eCJE/wPHlCmp3g07MpC3/ywv9EySngF9WKt3Z3kMSqnFDu+zIOo+6Sdstvu45MO3YJLPm
	 n3zH0D3gwz0yLM/4buFd6PDlYbd5sBiNx4oqFQ3FNK9zv77RiHeivW6xGrKB05AT8HE3F
	 WxvuIbO+5vWsoafy6uVOUV+472sT22OhH5u6pY48AvAbS6mdb08LuozCAu8NzE6nM/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rSaaxYefY9ihsnf5kP4O4QsI3WphrklPv96NXNygMLk=;
	b=z3SfTaYxx/oG1NzNETtSZuvS/R/ao+kXmgzBoJH/JR6CQ54P6kn21e32FgonPS1nVK/Z
	 s/HA1DOTnzkKFzPt+Ugb/yt85xeYHYlpQnot7yrgkOlAliBUaWev9+ht9ctE5/5ZQeKJV
	 OiSDPVLISF9wek3+WL/E4SzwlEZBm6JEum5rXG6cf/nVev77FcOQWuHVbgwn2/+1h59/I
	 0SbhY/iycGpTVUjq77HOdlj1iWyb3LBYA1DC1ozZ1DhyF7Pp1NrQuXrLXrwLvP813Oahv
	 2DcBH2TWHJFac6DBt8J13ny5tZT9X+I7BaetbXo6CqK3lBXPu3SDzYjlUj+TYfGFgNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhtmo+QX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4B4606A332
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 22:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhtmo+QX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A1A1F000D9;
	Sun, 20 Dec 2026 22:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806012;
	bh=rSaaxYefY9ihsnf5kP4O4QsI3WphrklPv96NXNygMLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mhtmo+QXhmT03VnpBcBNta5M5f/oe1E/kFkCKXN/zJ3+IOiLz7OKeHpphDdJHTXG/
	 eXmfbroZzNnopntFzaV7/MiL/zeFJEqJAON/JZtm6x0EwOBgk8X1E0pJ8F93ANo8T/
	 CboQ911guWeKkq9W3xQ2BddiJNNhpICsX2akGSWcO57WKX2Rtys4tpv4Wd/PxVZtKM
	 OIzuWbsxRu5yDLslpRhVunrkKS+TaIs9NPn3vTM+uqtJtvPRMxodljn3jZObb5IykX
	 pZZ3QPhtmKxT/IBdh5ibQgrNIRICMip8gQFzKVgIwA8HNSmkCYHkGNS3n0wraZc1Yu
	 k1pWt9D7hEdWw==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/damon/core: apply non-addr/target core filters to node eligibility
Date: Sun, 20 Dec 2026 14:33:24 -0800
Message-ID: <20261220223325.111961-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193706.65209-1-ravis.opensrc@gmail.com>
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

On Sun, 20 Dec 2026 11:37:06 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> node_eligible_mem_bp is the ratio of scheme-eligible memory on a
> node to scheme-eligible memory on all nodes. Its access pattern
> alone cannot distinguish hot and cold regions when probe weights
> are used.

Some readers may find the reason is unclear.  Could you please clarify?

> An age_ms filter can also describe eligibility when age
> is expressed outside the access pattern.

Maybe you are trying to explain why you suggest applying core filters except
target and addr filters.  The intention is unclear.  I'd suggest explain why
the core filter should be applied except target and addr filters, in more
depth.

> 
> Evaluate core filters alongside the scheme's access pattern,
> skipping addr and target.

This looks good.

> Use the first matching filter's
> decision; if none matches, use the opposite of the last
> participating filter's allow value. A region passes when there
> are no participating filters. Only LRU memory is counted in
> both the numerator and the denominator.

The above sounds like too much implementatioin details that not introduced by
this patch.  It is just the existing behavior of core filters, right?  I'd
suggest to drop.

> 
> Skipping addr and target keeps the denominator independent of
> location.

Please put this earlier.

> Operations-layer filters are excluded from
> eligibility.

Please explain why.

> At the action stage they apply only when no core
> filter has explicitly allowed the region.

I'm not sure what is the intent of this sentence.

> 
> Route the shared basis-point ratio and quota-score
> calculations through overflow-safe helpers in the same
> patch.

Please don't.  Please keep a patch to make only a single change.

> 
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
> Changes from v1:
> - Apply all core filters except addr and target.
> - This follows SJ Park's suggestion.
> - probe_hits_wsum and age_ms now both participate.
> - Update documentation and KUnit tests.

From the next time, please post a new version as a new thread, instead of a
reply to the previous version thread.

>  Documentation/mm/damon/design.rst |  16 +-
>  include/linux/damon.h             |  18 ++-
>  mm/damon/core.c                   |  88 +++++++++--
>  mm/damon/tests/.kunitconfig       |   3 +
>  mm/damon/tests/core-kunit.h       | 240 ++++++++++++++++++++++++++++++
>  5 files changed, 345 insertions(+), 20 deletions(-)

Please split out kunit part change to another patch.

> 
> diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
> index ba46e3a4dda7..09b1f149b8e1 100644
> --- a/Documentation/mm/damon/design.rst
> +++ b/Documentation/mm/damon/design.rst
> @@ -862,8 +862,20 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
>    (1/10,000).
>  - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
>    bp (1/10,000).
> -- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
> -  of a node in bp (1/10,000).
> +- ``node_eligible_mem_bp``: Ratio of scheme-eligible memory on the specified
> +  node to scheme-eligible memory on all nodes, in bp (1/10,000).
> +  Only LRU memory is counted, in both the numerator and the
> +  denominator. Hugetlb and other non-LRU memory is excluded
> +  from both. Eligibility follows the access pattern and core
> +  filters other than ``addr`` and ``target``. Operations-layer
> +  filters are excluded.
> +  The first matching participating filter decides. If none matches,
> +  the default is the opposite of the last participating filter's
> +  ``allow`` value; ``addr``, ``target`` and operations-layer filters
> +  do not set the default. A region passes if no filter participates.
> +  This differs from the action stage, where core and
> +  operations-layer filters can set the default, and keeps the
> +  ratio independent of location.

I feel like these are too much detail.  How about simply s/ target access
patern-eligible/-eligible/ on the original sentence?

>  - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
>    (1/10,000).
>  
> diff --git a/include/linux/damon.h b/include/linux/damon.h
> index 5303a4543edf..cb87cc85dc83 100644
> --- a/include/linux/damon.h
> +++ b/include/linux/damon.h
> @@ -184,9 +184,21 @@ enum damos_action {
>   * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
>   * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
>   * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
> - * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
> - *					ratio of a node in basis points
> - *					(0-10000).
> + * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern and
> + *					core-filter-eligible memory
> + *					ratio of a node in basis
> + *					points (0-10000), excluding
> + *					addr, target and ops filters.
> + *					If no participating filter
> + *					matches, the opposite of the
> + *					last participating filter's
> + *					allow value is the default;
> + *					excluded filters do not set it.
> + *					Only LRU memory is counted
> + *					in both the numerator and
> + *					the denominator; hugetlb and
> + *					other non-LRU memory is
> + *					excluded from both.

Again, too much details?

I think below parts are better to be reviewed after my above high level
comments are addressed.  So I'm stopping reviewing from here.


Thanks,
SJ

[...]
