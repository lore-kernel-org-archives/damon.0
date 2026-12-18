Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570389;
	b=NtbAYOtSPQTcDL1z9yXRLJ8vJmuRP3SAdNP89Y2V2PzzsANdpPCAEPvLmzRcn1raoDMh
	 pPVuGrvz2/+Go+5LXM6vWxx0U3jIVsQ9dNFbol8HET008xLrnYKaxxpp8kdxmL6vTq7Yt
	 S2KTTxTx3dIJYO6PG0EhOwZlxIfm0Va7IHjIB5FGVuzNUFD/JV+pqDLOBL06MQzqDomLA
	 oHBDEQB8LA5SKwdlm47B1sIkHabNaX+jTIKaIgdmFdFpNPSj4JyE3rRfibx2c4CyAcyTZ
	 RiCylmRvIt5JL6knRPcoZuoXEvyt/ZSZa3yv04L7jPxfyJKfCZLJwzMKla/IkZ3WMAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o/EmH6hs0Qay0tIt8Eh98uZlHueY53bux5bG36vPlkA=;
	b=S4/TzYny2T6UUyAChvYSAvwwJ9sx+7ulsEz6Rr8eHUEA/boNJj00UNfnQyvjNPtieay1
	 faaQi4R6D5BwSky46fBu93Hvr9hllwQyZjU40PLxV5V0o46X14Hyt+SOjOXpuzDhA8YOY
	 WWWhIV6n4Ncdk3y7UTBnVwNvLj/SSnzbWL0yGf0ot4Ju2nmxaCdlHs3GhRnj0kaxUDXn0
	 DpOsO1jpZGf8siVeW/lNMwBfV0rxd0eU2YElgyYXyfF2J4eC7OfBftTDXZqGLFGUMZmdD
	 GpGEKJqTHLwbmFcrQmwpYA02vBRoYEbQgEfW4KAmpkbm3P62UwkYChUJLz8PPvZQXQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtmLli9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71A3606A31D
	for <damon@lists.linux.dev>; Fri, 18 Dec 2026 05:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtmLli9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123EB1F000D9;
	Fri, 18 Dec 2026 05:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570389;
	bh=o/EmH6hs0Qay0tIt8Eh98uZlHueY53bux5bG36vPlkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XtmLli9YV+2kaPKHmck1wE/9MxalGL4SpVzcJo3IVApuDF/A6ecWAN9bT80LEug4U
	 +1KnoadMBwGk/1bbMl2YAArulRdlNIg60iUZK9G0hr7MIZkQNieeNmOq9rPh5s55Uk
	 fcGwF4SNO2+vGwVZXVCbrdo3yqtJpr1MT6r4KIum4g1Qhyiaa5bcTIy7lNd4fabJ1k
	 +Zo7eIcpHA2IjS25H/s2qPdvSPMkObZ6idXeZwffr6eGMex29iBJbQezimrZn8jSTY
	 xKTE0udkc+LDmaLUiaE3Ps0BfYfqLhyDvXZ8KGU+/3H61Z9fgJ2e4zRmM1B1Lt11Df
	 2HJZb27cgOKxA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: apply probe_hits_wsum filters to node_eligible_mem_bp
Date: Thu, 17 Dec 2026 21:06:21 -0800
Message-ID: <20261218050622.184076-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205833.42732-1-ravis.opensrc@gmail.com>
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

On Thu, 17 Dec 2026 12:58:33 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> node_eligible_mem_bp currently tracks a scheme's access-pattern-eligible
> memory ratio on a node, excluding core and operations filters.  When
> probe weights are enabled, however, nr_accesses is not updated, so the
> scheme's access pattern alone cannot distinguish hot regions from cold
> ones; its probe_hits_wsum core filters take that role.  Without applying
> those filters, node_eligible_mem_bp counts cold regions alongside hot
> ones and cannot track hot-memory share per node.
> 
> Extend node_eligible_mem_bp to evaluate the scheme's probe_hits_wsum
> core filters alongside damos_access_pattern_eligible() in
> damos_calc_eligible_bytes().  Unrelated core filters (such as addr and
> target) and operations filters remain excluded; when no probe_hits_wsum
> filter matches, the result follows the last participating
> probe_hits_wsum filter's default (or passes if none are configured).

In long term, damos_access_pattern will be deprecated in favor of DAMOS core
filters.  age_ms filter will replace the {min,max}_age_region.  Would it make
sense to apply age_ms core filter, too?

Further, applying all core filters except address based ones might make even
more sense.  The node_eligible_mem_bp is defined as the ratio of the size of
the eligible memory in the given NUMA node to that in the entire monitoring
target memory.  So, applying addr based filters like addr and target core
filters definitenly makes no sense.  For other types of filters, I find no
reason to skip.  It could also make the code simpler and easy to be extended
for future.

What do you think, Ravi?


Thanks,
SJ

[...]
