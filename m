Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389917;
	b=5l3y5/qMMmucqzS+sMpHJw3xUZqYkPsmQNWCiwU5jeA5SCRjOg6kGD9FCjLGorcqtMN1
	 XOqfumd3ODkK7+nkiFoUJT68HtAurFQh+I8tOfSCXXRYHuaRyrjtiuvsGpt9iGfxxjwSL
	 nyYLvYmbqYoeHmlO2W9yTaXeIuJN9SKUOIQ3ikMRuPHLaQE49IBlpSKcWnZURjGv5JvuQ
	 Qmm0SctsNwFHktWCzxekRhNbwGE/CqFz38fDWvc4eayVIInZaiRRu040mytYm2AxHwVtO
	 qF4dGRigJ3cVJdRDyYdM0C1yM/a1lK4e48uUYuqfoSnCSUMof/XdCJ2+luVGRDhFh1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
	b=V6NApVYKcZF3GkS5bVO2qKvJPs/BeaAc7BXVKz1kjBEI9u2TIvf1h8K8W7zmT2nXNovK
	 KYbSwzRByodMuHbawpkKYS3YP0L1Kd71hWJIWiyuOLY4eFqfYjpmDGs9p3ggugMC9L5de
	 +ZWk1jxWBkfpUQeJKChpf0juGCm6gd6V/HRUEuXsmlLt4peYG6wuBl+tHjquVGErYlpEF
	 8gsKTzwL1Sqkpe1NcLPf6w+bS9+KDf7kSqAZzmJI1eiKaiL4nBwxIx5YXE/3Q5iGdtFfC
	 K9k3v83ncn8XBO3Fx3Nb5B9t9xPlRKVsk1C7NWwBBdYrz9dxNjAuOaweDzwqVNskYhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB4KUrxC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890F7606A322
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 13:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB4KUrxC
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so377415266b.1
        for <damon@lists.linux.dev>; Fri, 04 Dec 2026 05:11:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796389916; cv=none;
        d=google.com; s=arc-20260327;
        b=MpPGJ/XqbCksZ2W8rGVAl2GwxgmLJ/Wtz4tSyGx0+WCnk+7ErRHpseyr1Os4tAdYbl
         Ic45XXzDw/aKMf/qUU3+PYMtWn4yCyRxpz0/FxnOmxFnE4iy06CNOuJOm6LR68grvSz5
         6Y+nmo/yqmPIljwz5wElxRupW95A5tvx6mVbLy9a2MILHQfkzP2pahh2ny/Y2TEA4may
         vTBi+frSuEoyXY9CzdZAvEUfBQJOfgvYV/hRyy4EdmfoKlX2zN+bVs9gzNNuThLXduuG
         vwckOVwF0b3M7h3H16hse7nqi2lBPhpCqAn399pLW2wk7CPxZuzJaGosjQEX/chEkzoK
         sX+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        fh=T6xET8RJ1nuVzBONNyZlJX5SUVCnejPrTk8y9n/bVk8=;
        b=BLu94Uk8bvBJ4mVIJeCM9FLenGALNLBYS++P4BcNDD90yJ/L5t6+VngmrOVoO7ZCLq
         iR7B4M76ZpKmFg5e6pOn8+1Q9kB+dVQQSzBHhTmz6TRKjfuFc1a21TxACTuUYi4GimTD
         UqgKMYG4Kf6eMpdgJNO+UDifGucEKu0FxJw/uIPsvWRwfnSyou35b7jz/WV4gntGNpT9
         JaCJMNDFH0xVNsdnxAL+ChfKzyl2lZ8QuKF7jC4c1iCvnvdyN8DHQY6IFVn70dOoWN86
         PwSVu0KN17A5TW6eot0zmvYt322FCcX07Q0zC9sZB5wYp3+SAteMpzdRI2uWu1Z37lN1
         CnGA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389916; x=1796994716; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=lB4KUrxCPRE64Q2Tm+apgXMsRIaoXvexHqgyqpptdvpssMgk0YYH1TRIyaS0Thv7jv
         yHssm4L2QRL84JPKjVFUI1mVXuzbMCiCJvnIa00ggxhzm1wMbg5ssadSEMyCkzXFWkK+
         UWwBZ2fJIsdVCCTDKAxK5VZMGrkL/ROmrFM4oCt1X7sREt2Pol02aBRFlvDBjSrKRZjA
         pWx1Sx4OReRaN+i+7EdVp8/U7GOmUzj7PFsf4avXRcJesIpE/v2EarFIh9Y/y6nNCXJW
         DgG/WxeKxMZxCLnRBqooQNEge8DcdIrvDOWQi/BgwEuMyDyUtlEym4/K0s6NiPxDMcTQ
         dUpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389916; x=1796994716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbYtFBE1sB3knQPI3MA88d7A0hqhWnWID7+ZpwtIuYE=;
        b=D8bShb8790RsuGK/i5AM60Ia2NSAGrrmGda4ciy9LZA/gSRnyZLjaC784HQIgqTgOA
         9jrWiFtp4qBWxbTA6WQ6ZsA0KTeACgD1Ith8/7PW8ZJfk+JLI+vAicqJNRyesMLTIoyT
         +cHxZ3mP64oItJJGSc/m+ynq0N7q2UY0u2N4/eBE6pfyirqC/psD4dVOX6sgVPuo14ua
         skX1bxPhUrP8I1Q/yCE3W2Gv0T0n0KJAjlIX/BETuaEHSnIxGTrKQtUEN2a9K0GgDCN+
         fJE+1NKGAGxOMY5jeTHPWPtcYTXDQseXhVD37Om0fOj8tKiMwkeOATflBOo+1kX4T/gj
         PaWw==
X-Forwarded-Encrypted: i=1; AL+hErF1gBhFRcPvaDrW7FCHdvJoDdCfJGLqDQXgoIeLRtaVEbxcsY3NJKZ8r8D+5LRwThgQr8rFuw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8wsrt4w/8qF5NrPFNk6eln9S0mt+UNzVGsj2wtv5bjJiQd6Wzm
	ZfjAKMj9b8iPyMXPlSPMycKJPVAYOsczJWihrXfz5TZqlUCK3g0cnEtn6kNkNn1PHUHIFCafk2V
	/wQDzVYl6WegFK/QF4WxgM6cAVGDFeuU=
X-Gm-Gg: AZFdTZeBAdO3L8PuItD6iQmZTG1vxZJeJ+2JQEkd/KmCEM/pvNnC2xJY/NIR+Il5D7y
	ix+Zh2KKUiOBQOKC/8ypO6Ta3Mk/Sr94s56zUAGVCPphjkv+gv91RFggnBCC6Iic5xYi5N48GGx
	o4acFsTgRhsth2Ek77pq56nCEq9CaX3rzPfnjDO8vcUQrU2ZuKYUEWdlqmpvkFfQzhLqbTfubJr
	Gr99rHT8QnXvxxYVoZtbGwfotKSC/0pxvjLfg1ipcx/dM/wl8JaQqNCROUFsh1E6CdMQa6A3ZUB
	Q4kr10L8jcmgCCQDJKkJ1j/zhiEISaGBVzU8iyu0xsnVJbva/WOdOrArMWQdZksU/2zX7TGH04Q
	S6v5IMmIxkZiuMklQnFpu5b/JEWHUFZ3nBqfRUB57eXrp1szXJlcQ5N5vZOiv1sp5Ix9h+Lc=
X-Received: by 2002:a17:906:4fd3:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c52624a4bf3mr135822166b.18.1796389915760; Fri, 04 Dec 2026
 05:11:55 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com> <axKudfuJamQd_i0G@gremlin>
In-Reply-To: <axKudfuJamQd_i0G@gremlin>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 21:11:19 +0800
X-Gm-Features: Aa3M54pR5pfgRMySiedf1Px3VZKM0TAYxcYquQCrfsEIjrxldzlHG5L2JDRXuLE
Message-ID: <CAMgjq7AZDLegZRjEXNkBEw9=33Tp_qbHbTPdN9GYDRdRXvDaQg@mail.gmail.com>
Subject: Re: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, 
	David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:19=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Fri, Dec 04, 2026 at 01:02:45AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > For the active/inactive LRU, madvise clears PG_referenced so that one m=
ore
> > access is not enough to reactivate a folio, and keeps PG_workingset on =
a
> > folio demoted out of the active list so its refault is still accounted =
as
> > a workingset refault (PSI).
> >
> > MGLRU keeps that history in the folio's refs count instead, which now
> > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > those bits directly corrupts the count. The two hints want different
> > things:
> >
> > - MADV_COLD resets the count in folio_deactivate(), which also requests
> >   deactivation.
> > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> >   reclaim_pages(). The hint marks the folio as cold, so the
> >   eviction shadow records the capped count and does not inflate the
> >   eviction/refault counters of the hot tiers that drive aging, while
> >   folios at or above the workingset threshold keep their PSI
> >   classification.
> >
> > PG_young is cleared for both LRUs as before, so the referenced walk doe=
s
> > not count stale history as a recent access.
> >
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
>
> It'd be nice for us to figure out a way eventually to make this modular r=
e:
> reclaim backends.

Don't worry, anything that looks not so nice here won't stay for too long :=
-D

> The implementation looks sensible and you're breaking things out sensibly=
 also
> so not objecting to it though :)
>
> Also hopefully Gregory's rework of the cold/pageout bits can make this ev=
en
> nicer (I realise I owe review on that, swamped etc. :)

Totally understandable :), BTW, any spoiler available for that rework?
I have quite a few ambitious plans for maybe related parts, mostly
included in the cover letter and previous discussions, hopefully,
there won't be too many conflicts.
