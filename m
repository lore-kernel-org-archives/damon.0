Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370559;
	b=WHpNhMO60QnOjsUjYJiJuQCtoOGyontBmWAgc8mCmnvqgivQ3RM/MLoNeHB9fQ89/iTG
	 pW9pSfo8ENkt9Vp6e0VlUzXgC9ETrQ35rt2Szr3wxHdDSc1XQQmxLyWKXQzOAJZoE6118
	 GCLctpDqM+Iq7rIt67J66XLPL385xehK3WJRZDi5w/tiP7reqFX5Un4gKiGrBcGYCxT7e
	 AwBqXhljKwkLRasy+S5YAT6Q1mCjqyqi+MOGWmKQuncuYJ7TRlg9P8FLSKi/cw7m7AfSn
	 XeBnHJLhBu3Qe8se+N6zbWUpiFvODtBkxWc/OL5rnRqI5K2uVRmTCqBetqizaW+0atw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
	b=BaJVDLYAU2qGlR2Jgy/N2N0+KSWDNwL7VftqEOcGB9Y4wJWQXmHNlOAbJtN25esUTrUL
	 VfZmfWQ9XAf6CiDINDzMD7K1MQVAhRD+FZnzcrtNztFTV21PUv3vv9ElN3N8ZYaTl68B4
	 rss+l7z4F/6Sw8n2JgIQUCOJUis+Jff76htF2RQ8rjbLpuedtPzmoi9ebhTy+C6DLgEgu
	 WrRqRimNVnBZ8mp0uWdMuNnCYDIcsMfa2EBvZqjUCmwkGif7FAzJdf1t7bZ1mEYefd/Jq
	 L5+DJrnFTBgzV0qwRVafuW/QRz/dQW6hfQ4fpv1TpqPYYN9pMwmCzLvJFblErJy2AlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/PUHgYY";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A82606A33B
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 07:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A82606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/PUHgYY
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so395803b3a.1
        for <damon@lists.linux.dev>; Thu, 03 Dec 2026 23:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370558; x=1796975358; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
        b=q/PUHgYYRW65VwZL3RZB3njqIWL9M2ObaHN0C+Xnx6p6sILe9zUdi88QGbq0w4LzQd
         nrbvnaxeFntMbbqCJs3Ouxw9iY6r3iOkCbn4o7Qbt5m/308D69TExIocFzzjJQfxzFk8
         3oQOPRIRobi7nX4H0OACj+FYCK2MbK/I5+AizfFI97rDSu+hXH6mcgvi7DS6YnBKff6W
         TAAs14LSz6y+Lm35nlNinPnvrazlOPyEPaSTF76IN78SoKOS0my3Os8ylA0k5xrunlws
         vw9JA/vt+cZ6Fcig3Fal17+FhD6Qb6lggeJEEEy3w49yI881epw7UX9iIdBrkeplkHoF
         Wktw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370558; x=1796975358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFOvAEmj576mx6cU1oKPApdCrtfNSubsU0sfWNDzpK0=;
        b=rouh0sZLjxT0nSnqTyb2fNcAJcNQPDAx26rW7Loq3xyzb3E3I3Z8vvTcwg2UpK9/e0
         VWvFL3PFf7WWsGl2IC/Yy9WTm3osJyZGJoky+/YrENWys7gkjVLHJgsi+9/6aJuIFM+q
         KXGN8hKsit28j+or2Y9Vpl0GYphjrAx+dFnIK51t7Gp90aznhjUMZGXmJyAUCGzFKlVO
         WIRnDL+fCOsVIkSFd2kKh/y4xCkVFQWsXWKzKbSy51OynUPafa4B2QWA2DQbA0U6sb6X
         WwQ2DcoBB6Cc41Dv0sEhXh3QRVe6jX5GHQfpjXzR+e9Lfcx8IJkKgcoms7QEA1XEaHb3
         ji7A==
X-Forwarded-Encrypted: i=1; AL+hErGDT/dYTxdJuZif8xRR2Z8MauwDsDu0MDKL68BCQUNtXYj3qNaSyB4LxZoB3Jt6p0n4Xt4yAg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+ysjojPaeNeLn4BY678R9ix8M0/N+aEGAg9t2LqOou7eWMxaPj
	6sLe9nIvMP35GPuG9aTweRJrBG4H9m5am5o9g7e3chLkfkyhSTfFfanF
X-Gm-Gg: AZFdTZexkXGTGKkIGCOtYznAGzAZtcVZfrFbMn0Ft7MLTML3WifW8KP/DaNeB7zCCmO
	SUJketp3TKDTTey0K3xclsSbLcp8epEL1Cl0H+RWd4WiaL/SVrtgfLvlCCeCeTwd1mklLA/pRVH
	TbIAAt1CEgGe2SVzNdDGFaVbf/iDCQYwzh/Bp3VMbIW7qRrEpigZW6SH4nE4ouGh1654anHR4u/
	hVnXfSdd7UPgrBFE8oSpca9loRmpmDIDklP8kLLR/FHc+PJ1Rrr6v0rV0bVq+Z6rPjnf5VmnCib
	FUniAHc27uTPbNtmyKWVO6QLL7py7aRf5XKbSP22rxyPrfI9UgJ3iNS0erebbDs6N/qnZnC/2Nj
	BP/FgegdwOfGCq8S3ygEYBYMcO3Nlxi4em90XVn54GNa5lRblpYeox8KfkOVn16ntNG+c1iKy6r
	O+igHCMkAn43KqDYWhXf50kyb+/P/fe4HqO/CU3zSrB7g1oQuG4cL+BZIYcosz2gPn6E38nm4XF
	n3HlcikuWSuY9agHyaUZgyQ+ufbA0f5ILHShhgQlF5MUDe5RCF0U3Fl2jxP1GOXByFr2HtM6iTT
	qOP00MMjJGsHbOlnp9anmwzSuzZ4gmq60a7ZW2dYI1QvjoqAWwyLrIfhyFe29R7sYyySNshuel8
	=
X-Received: by 2002:a05:6a00:4c10:b0:8c8:a4ac:f57c with SMTP id d2e1a72fcca58-8de2a98ef7emr1339763b3a.7.1796370557817;
        Thu, 03 Dec 2026 23:49:17 -0800 (PST)
Received: from KASONG-MC4 ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm960593b3a.47.2026.12.03.23.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:49:17 -0800 (PST)
Date: Fri, 4 Dec 2026 15:49:05 +0800
From: Kairui Song <ryncsn@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Subject: Re: [PATCH v8 05/19] mm/mglru: make generation page counters atomic
Message-ID: <axJdeK035BMK2hE_@KASONG-MC4>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-5-64f81c876c15@tencent.com>
 <sashiko-outbox-248471@kernel.org>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-248471@kernel.org>

On Thu, Dec 03, 2026 at 07:11:35PM +0800, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit message omits prep context and upcoming
>   lockless caller
> --
> 
> commit a2034c75d6befdcd48b6458cbf4699dbb663c968
> Author: Kairui Song <kasong@tencent.com>
> 
> > mm/mglru: make generation page counters atomic
> >
> > No feature change, convert them to atomic so we can update them without
> > holding the LRU lock. A temporary underflow is fine: readers clamp a
> > negative value to zero, and the counters only need to be eventually
> > consistent.
> >
> > Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> > Reviewed-by: Barry Song <baohua@kernel.org>
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> > Reviewed-by: SJ Park <sj@kernel.org>
> > Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
> > Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
> > Tested-by: Tianyi Chen <hi@tychen.cc>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> 
> [Severity: Low]
> As reported by Baoquan He on RFC [1], should this commit message state that
> this is a preparation patch and name the upcoming lockless caller
> (folio_inc_lru_refs())?

OK, I can update the commit message by a bit.

And BTW isn't it a bit too noisy for sashiko to keep reporting on really
trivial issues like this?
