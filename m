Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325098;
	b=kPEAXivwVLd3rmqN7Nzu5TFjAQoMp6ccE3RipyMNN62eE24w+quJ9XY9+Sj6LLitgRbX
	 gPwzbGEXcm9lJUh58raFTw6bHIORQXmQrR43NGRZ0egh4FsvpyPNjabDDjYjxwXiW5FRP
	 DID7A21/Yh2b1dyu5LotpVfxbkZi2R/fV5zIoMsnW17M3fJEPpLOaubSGBXdbzCeSoeMN
	 RaLcyyU4ccQxQCNw7NOtisKlW1FupnC7tEcZ80LG8iGGG8kHvwAUzZIaXG1ryRMmsNUa9
	 ICeVO4BxAbuaVGPXnjFPmnGqAYZ9YxRBFiWUQRd3iD97FI/ndscJ4b2DqZIilycfDiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325098;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TDTEoeVTpM/1RVeq4h2ePdlCUCBZjUwTZSPBiNYdtSI=;
	b=2qyfuw4PfShYiNRq/34PUdn4OJgvYWqYPYDIHywMB0+TAedMMcVGu8/V0rFh19oRY1wV
	 pEn5og/xrUDvRColTQUoyIOBJQyJkqTiYB+GCZPlgH6JMYexWazr/ksxcjyQTjsDm9f/u
	 1zXO8a3kL96q37MmY8e53ML+WkFJLSEvrAcu+yOoSf3NOwMxEUCpTsRe/UBestJuFajK9
	 NcKLXRhyDGIQDO24qvOtCzW5NeWsxwHZp/fqWyC905N12bzcmPd43QXRbEU3/ZhalTkJh
	 ucqDvwGeMmFlCnULBBN7IvkzuNmSGXPzWA8icKW9bmePfyL2uUW0gZPUsT277CwtcSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVZW7bb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCF960A260C
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 19:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVZW7bb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E011F000C2;
	Thu,  3 Dec 2026 19:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325098;
	bh=TDTEoeVTpM/1RVeq4h2ePdlCUCBZjUwTZSPBiNYdtSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BVZW7bb3illpuwdryMnF7DjPg0qDCJ7QGqQoYNSuwZ/q5shRkN2U2FTdEdXsaiiF7
	 GYM/VHtMchAQxKvJQzA18pkQktowBPkngGGeQxLhWdYcwKyeeVTIM4jkFKUzLP3OJf
	 rqiZ4+ZSqvxex90Ea6DZM0dMgigcU27KcT7g/JNIu2mkbcr+B0A9cn0g9ZcbeNOndE
	 ehdQgGLM9o4pdqGj7S7s6PbHUYqniIorORto4F/KGH1SvVWgeST9moEZcXgQ9tWC7Q
	 kabNkPM/0v8xO3n5gBO5oZ7HXQTkSSM9GA77HCNlXwR6trLjo8IvkQtL9eNKdBv90z
	 v96f4Es66yywg==
Message-ID: <sashiko-outbox-248471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/19] mm/mglru: make generation page counters atomic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kairui Song" <kasong@tencent.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Chris
 Li" <chrisl@kernel.org>, "Baoquan He" <baoquan.he@linux.dev>, "Nico Pache" <nico.pache@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Barry Song" <baohua@kernel.org>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, "Zi Yan" <ziy@nvidia.com>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "SJ Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Yu
 Zhao" <yuzhao@google.com>, "Vernon Yang" <vernon2gm@gmail.com>, "Zicheng
 Wang" <wangzicheng@honor.com>, "Tal Zussman" <tz2294@columbia.edu>, "Kairui
 Song" <ryncsn@gmail.com>, "Xiang Liu" <liuxiang.277@bytedance.com>, "Ehab
 Ababneh" <ehab.ababneh@intel.com>, "Zhao Zhengzhuo" <zhaozhengzhuo@uniontech.com>, "Lian
 Wang" <lianux.mm@gmail.com>, "Joanne Koong" <joannelkoong@gmail.com>, "Kunwu
 Chan" <kunwu.chan@gmail.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Maxim
 Muzafarov" <maxmuzaf@gmail.com>, "Tianyi Chen" <hi@tychen.cc>, "Aveline
 Noir" <jm5905938@gmail.com>, damon@lists.linux.dev, "Ridong Chen" <ridong.chen@linux.dev>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:11:35 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mglru: commit message omits prep context and upcoming
  lockless caller
--

commit a2034c75d6befdcd48b6458cbf4699dbb663c968
Author: Kairui Song <kasong@tencent.com>

> mm/mglru: make generation page counters atomic
>
> No feature change, convert them to atomic so we can update them without
> holding the LRU lock. A temporary underflow is fine: readers clamp a
> negative value to zero, and the counters only need to be eventually
> consistent.
>
> Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Reviewed-by: SJ Park <sj@kernel.org>
> Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
> Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> Tested-by: Tianyi Chen <hi@tychen.cc>
> Signed-off-by: Kairui Song <kasong@tencent.com>

[Severity: Low]
As reported by Baoquan He on RFC [1], should this commit message state that
this is a preparation patch and name the upcoming lockless caller
(folio_inc_lru_refs())?

Without that context, reading this commit in isolation does not explain why
lrugen->nr_pages needs to become atomic_long_t or what "the lockless
updaters" mentioned in the new __lru_gen_reparent_memcg() comment refer to.

[1] https://lore.kernel.org/r/aoPGI__XtDJ08I96@MiWiFi-R3L-srv

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-mglru-fg-v=
8-0-64f81c876c15@tencent.com?part=3D5
