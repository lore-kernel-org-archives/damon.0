Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297467;
	b=Y6cOJVuMd9CixlRbV9mdG8mE1kcr48wiH8vopKLYee2ErDLmSjF+5E6o90wjSs0XPxb5
	 SDMEr9l/7QyOwFxEuiQERhuuolDNa4eNUSEjOKU5kCbd542vzKJ6DXF7sNJvbpBGntvJN
	 8RBXeSj/QIlRIn9HIlE+kit6+1dmqrU3FakA/aAPCXjgES66FXDjVESyWqfMu4v8z6DQc
	 t2DrYrqbHB2kvjW1j0oVlejAFX9A0rmGCJiEehQVYH5seHNFd2caTg9leVvjqj3EV7VtV
	 6zJQIBfFPhxA7Ybyv3VSsyOX9aSAx1BO/Ep+Ni9nTV/wvdJ5t6FAl0nfgWMmqn/Yb3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
	b=Vh0IE7AP1nQoWXTrnjwEV1d/Rb8x/p0NoQqLI4S0LC+8LMyJ1fFfT07syST0YnDfYqkZ
	 3HTAKqjMj3MDdPAQv2b2Kqn1ODG2HmCPuDmFBjgWhVuK+KTgst5bzNuMkvp027qCefBEr
	 FnCWXAtLNgyNTcvc5csYbwhABmIBi9mGSRmw62uBkofa8/nDq7R1u3ljHkwG8vogHCKK+
	 8ZI7rWNGDuDtEJduD8tOUcG0bGYiBUnaKmf94L/2afSnLkJYUx2uJD29VbqHR6WE13G+u
	 I2Ly+o/spfqpMn0lRa26VjIXHm1aZVArSbOhRXY6U19vrnbfvshK694BeUsQqNR9FoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JS2XPnM/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1C9606A322
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 11:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS2XPnM/
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso1965310eaf.1
        for <damon@lists.linux.dev>; Thu, 03 Dec 2026 03:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297466; cv=none;
        d=google.com; s=arc-20260327;
        b=g877yRmXpwpfQ/tmFG3htTWCxtef+QVzahZfTjoaFIEtT/nmmoASWy+0YU9BNoqOLX
         JJJU9FKV5KsJctfaVwE0v/VBPo7uDYphlUyW5nj6bTENcQROPkBjfcaFqW1hV4pnw9iA
         k74tWVPJwn9kzXrh4BXNPpOk3BCd5hNrR0sf+YjYgNvI+iNPlcnpVCj8Er0JUxIzDrk2
         bxZv/9ItfMQ5Upsbi25Tq8dmVbtIsWTwzc3ZisJ97pnMGaSQ5kZosogBUz+BA8jhTJhY
         p/dSArRz7O0VHJz/kQnDUAKbpmBIJHAWApJZIc+7nlSLXJf2HqpjNoQb14ZsTFiEvipO
         xj5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        fh=+N5Mffedn/l/3gwv/ONzgvyFgHuCDtmCfX5tKOWMhlY=;
        b=QLauiLjqFNzvJi+YMEe8zo/TrJyleKbm5bwYqw64xvua1iql3dpJLAwWbpKRTYDWFM
         GWpioHWMumJ18ndFb5DdAZuN8iDouCwnGKbkTm2Jab5jzdyhqPQM9xMrXU108rr9y1yA
         8ju+qpWacOgfoVneia7RExuiL42RsyuTlIqD/ywxLT4n1XrAbvAV0Dm1NbddKWDmv6+C
         Gb62yRWHYSeYdpzUibnXN3oyAkv4oX1z05q6dCrXRylixyuMpsOpvoNvmai82AeM3vgA
         V8H36rOqQWT4a6BuwuXQqFkvzoxWVBf4Ec0eKaSb90qy4iFk5fBIcK/cD0bKhhtz+lJG
         HXSw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297466; x=1796902266; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=JS2XPnM/TzDrqRRlr20EU3A+JlJ8zyCOg77cIhHOztMSLIY36WtCeniULSnlLu3iSi
         Vx7c5t+vN5t0OxmMEmDR38XziKrfVID1KLKHJ+4E9tJ0iQQqRy+K7r1MBPtcqYYJ/9BQ
         bx1IOg8Xn3YSRIBMMedmjl2KbbgxXnaqEaX30F0C1sxotkmP8YlVFaOPF+fhachutmFF
         bqwnU8XBvbuJm7OptwFZeYLo+kPHEvLgM3jbTvMISAZwMuiOswYQCmYWVOawZdSe583G
         6O8opkufnb866hSjaC1A1/iMcQV8I0qkaRG1PkDVrRDqyiYOmwAigRFuSI8QVmGJ8dai
         JYPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297466; x=1796902266;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=BrCLliyN8kawLH7iElCT31HO0cVqJh3kNeiJe2ZrKxuMlEtrLN6S0y5XJau9SwpYrC
         hfX1wRCJDcMOePfC1U7rYpXOe/YOthxILX7TQbuKEp+UcO2RV1proZzGhBsT/FZhhiEM
         zhL+ocK9ONtg2AQl73BZPzkbGxYTnXS6XPJI1AplaNl+NJ6/h+MBYAzfuAObD5hRCLbn
         634xRo+8oPqAvDJD3pbnAIZmYKpg7oKuaPMK02ML9W2kwz+/4F4l6jreCEdt68KRT0WR
         qDiLWRV1GGHcppawQpZLJY5t3IRqWoe/W+U26i6wZcOf36q0S1P9Dxpd3NWOH7mFMhua
         8/dw==
X-Forwarded-Encrypted: i=1; AL+hErFow/s5ZaW0MpUWIn1zJqB7lTYpfmuVbgVclRoVws1d3nVsZzONAu0FyPyXVuAIDbFG2Fm/8g==@lists.linux.dev
X-Gm-Message-State: APuU4Z83VJmBH6L1rDWnl+Br/aj4IRWk+pUgFampq62Emhk6MyLqlwq7
	i1CCRMDKWFMRK80Rbnv43ywLxluEXRofcrMEi2GrsnoTUDoJ3x3AVZsPLH1LtOPSNKeh9t4zN37
	Iw5AvEYHH3S43doWdiVvfjJ8c1USi2zo=
X-Gm-Gg: AZFdTZe9ylH4Hr9cav0C/ITtw27zlPWHQ3DyNbeSFHG3iC5sJFDGV0X11huPshMkTQ0
	9Nqv5tz9jn1tQ2L29YOoWBe8vt6hOiCEbiHuvVomQfstdea/jvMR8S4b83Yry36hhlIjUnViVE4
	m8AwohtVzwAVujHMm/Nu0081JCh9hHjX/703OsFNRNurL1/a53zlXKQFXWwiT0ErHG9NxP/dvtk
	9roNxvRo52nFPPzv8f2BFHGHsgLnBoQxQvY4RSAdqWu2ouo4msrXsVh/S+4twgX/JXAIdTHAp9t
	ZIyL2sWuy2DRJIzR1l+Ttbb28UTu6LSy9S5QvnQQlRNGhr5URVr4uSC0FXw4KTlwc1sc83gVRwZ
	yguXw+M4JFJOROOA6dZZUPx3uHsswzaBCRkwRmfAYO6X8utAPev7/YR2Hyrgi+w9APIAmfCQQ3A
	r4RWaMv+WEBGPypWVD9xZftcwVR28=
X-Received: by 2002:a05:6820:828:b0:716:e9e0:5440 with SMTP id
 006d021491bc7-71b865f73c2mr24203802eaf.63.1796297465656; Thu, 03 Dec 2026
 03:31:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 03:31:04 -0800
From: jm5905938@gmail.com
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 03:31:04 -0800
X-Gm-Features: Aa3M54pmsA4LxVhVA-ZlL74xBnpbgN8PEO_c6OvE5QKcngsvX2FgoTBgxvTN1_M
Message-ID: <CANOyQmH6LX+JXdv5urXpNMF1pa-RRiMYqGedUvE_AWeo31Zvgg@mail.gmail.com>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
To: kasong@tencent.com
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
	muchun.song@linux.dev, qi.zheng@linux.dev, ying.huang@linux.alibaba.com, 
	chrisl@kernel.org, baoquan.he@linux.dev, nico.pache@linux.dev, 
	usama.arif@linux.dev, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	baohua@kernel.org, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, vbabka@kernel.org, surenb@google.com, nphamcs@gmail.com, 
	youngjun.park@lge.com, ziy@nvidia.com, gourry@gourry.net, willy@infradead.org, 
	baolin.wang@linux.alibaba.com, ryan.roberts@arm.com, dev.jain@arm.com, 
	lance.yang@linux.dev, hughd@google.com, sj@kernel.org, rientjes@google.com, 
	yuzhao@google.com, vernon2gm@gmail.com, wangzicheng@honor.com, 
	tz2294@columbia.edu, ryncsn@gmail.com, liuxiang.277@bytedance.com, 
	ehab.ababneh@intel.com, zhaozhengzhuo@uniontech.com, lianux.mm@gmail.com, 
	joannelkoong@gmail.com, kunwu.chan@gmail.com, hui.zhu@linux.dev, 
	maxmuzaf@gmail.com, hi@tychen.cc, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	ridong.chen@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Kairui,

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song wrote:
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song via B4 Relay
<devnull+kasong.tencent.com@kernel.org> wrote:
> From: Kairui Song <kasong@tencent.com>
>
> damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
> corrupts the folio's refs count. That flag is now
> bit 0 of the count (LRU_REFS_FLAGS).
>
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.
>
> Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
> mm/damon/paddr.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index b9d83e64a588..4104b8eb76f6 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
> else
> *sz_filter_passed += folio_size(folio) / addr_unit;
>
> - folio_clear_referenced(folio);
> - folio_test_clear_young(folio);
> + /* The region is cold, better drop the hotness info. */
> + folio_clear_lru_refs(folio);
> if (!folio_isolate_lru(folio))
> goto put_folio;
> if (folio_test_unevictable(folio))
>
> --
> 2.56.1
