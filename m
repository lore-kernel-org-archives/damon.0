Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934803;
	b=Yn/hm+iAiTO8MnU/lf+lQ/7xk3amhL6AB7k+FjFr50zWiQWEiBoOrnaSqwzLdnuZqZFc
	 025nDpnXPIkDMtyuyZFHhLWPJgFC5xJ9koE9TE4UVqE1OssqnSP5azeKo5xO+LsoJUFt+
	 60W4/Z52fAwWIMD/jyXS2n1wZDeXrUgIS0KQsh/x0gwOOLHTx2pSh7Yn+xBVDG0dfPJVb
	 8HtlE1kqqPkzAKVeAAelPQsFNbibRE1/OIE/2bAWppOLfPiUOz9Bf1F3AwTpTxkJ4Nr4j
	 sOpyU7IWunZpjoB7G8x3P2wiJA2UIFu8pWtz2GLgP+SXx6udvhWGt1eQPywFvICynBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
	b=yj1fdixzi8HPyi1LPyECh4Wun9lRRBrrODtOZx9HkGix007NqPz8mS/VTpDnst/sNy31
	 lsfUU7PI+3CBUDY6ntP8XqkdRpDuD1jXd/prGg7BG8w1nfi6QnQxxaDV4VGeB0t2a1C2f
	 P6WYqmvitRrbiXrgvoJu4YX0Yr6t23VcaZFfzqdKwQyyE2NVKSUkgFcqO7rRTO5gWFfUf
	 NwYWBEIb6KHBtiUklkQFtNINPirn6GB1KyZXzwrc1P08eYUwQpYcU65ACq8hNo/cal5Zo
	 pkDpb5lVbZFb1+0gcenVPWw8uMmJoBXdrzub0EfRCV2IYGPj6Y1wy9ohMcD+A63HfNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ote8YEd+;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7964606A330
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 20:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7964606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ote8YEd+
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so857685ad.1
        for <damon@lists.linux.dev>; Thu, 10 Dec 2026 12:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934802; x=1797539602; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
        b=ote8YEd+YE6qezOyMi4R49mC0Jfw4PxR/XJ1cju0/Qf2RT0TA4eJzAGQ7wy7otCNhY
         lsOQbA72Iz0qPTvSg4lAqRfI06astUG3cUol0Ac5K3lGSJ70rBym0fpkGA990XNgDLQP
         i9CSv0T3Qie62uHoomkZC/31T089Lmbl7UXICJTpNrWjRgItDys18JeXtgPkaIUWqE6o
         4OZudHbUHq7+wsSviOfMAYu0WkTf4fK2s77JLaGqH8iGjaYDuW4s2NJ0JU2yxQ2c3Q8k
         SNkUFrz2FYwzA7LWB/wvyDTxEs2os5D+ymhExqKZj6bm9AvZVDqb1i92ord6k3dK4nIn
         TjZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934802; x=1797539602;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
        b=PP3TePq43hhUb3Odad3l7e4cg7FsY41JqUdZdSbZ6hm6jY2ZiQ4lCESyL1ZguQY/ol
         ZWRXbRUomJZPdPs3l8EQ3ra+cuR64bA9o3E0hotqJquaJIPhvunF7L6Cghe+7wtYI+0e
         yW3ZdUwVgvbKlbxp7YAIg2v/XYsdcG4IcQQiOiAV2DGrM0QL+GiVECzlSsuc8xogEBJx
         Mu7TvEA0XCMiEXMcS2+FmjhX4AvY+KAaw/za3TuzeR5ia7LTJbksrT5a2jRLFutAdunp
         5lcIShPhb5ZD3RzyFDx1vr6EkLaHws93JuvwBtgLcRRM3AIus7D68/NxAnggBC8XOaay
         IZ0g==
X-Forwarded-Encrypted: i=1; AL+hErF1SmBn0V8em6pOkX6GA348mmKH/P/1mKTa02pwlLJFV4k8dYTN2jIaysnBVzj84kslVKrpIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGXcaOEgCyRkPCtCyBIebsI5nkx+Mj+o1rZsULHPsuAEn59sZOO
	K7C0cfSKWavT3IT2u29MYj7K9Fqs6fRMaLZklB9kT92ORjptFWvYzeJF
X-Gm-Gg: AZFdTZfp4OcKE3xRQnO0ESzKOu7AL4s+pt7p1vI6ulXcfKCbyf7maX2iChMk7xl3Tls
	qLt0J0B6tOnN9Pj6/mQvNSTnA28iHxRCFiKvpeaYz/CrSRYZSMrTrL2jfvTw0bPg0KKByy9SwPQ
	Jm/5mfySjJPddOncb7iviBihaMbqkUUPwIJHLLnFxE817HJvlNaqydRvzkwzua1Yiiq2KXQ7d5B
	1ranCVd42r2Awvk9W7l+Th9KxdJr14gMQSKdzK17GA1FtPytjhDwAyEwU79fiEExLC+/P7Uk9dE
	p4MGAH+EFS4dCwg5wiGhR0fzbQsDMhGF9QDS6R7Ckckm/mdxWwAlA0wfUJss6ZGnaM1t8KDvJDl
	ZlIArM3PoJsf7s1LtFOKrZTrHtJoU3awrMTcI//YfpLEfjLm5x+0DHaTZREH9sX2+f1guc2fGUd
	YVqjaG7VnIJ6BLIyzzRTexcWAqjiE9Om1KQJWKRL23lvY80VW5iyeNQv4Gkts9glGNgsoG1tgxU
	VhFvoc/mKSYYognmr21tf+vgN+T6ksUs5eQ9pJcOhhgGKIwcfKapM+X2xvWMGboRqzZ5hRrYd9p
	G7bYCNi0mwLluVrUHvkBreeg4wCWFEApFaHRcxEy/HWvYKVCszEKeozmpcUDmzC9TsPitAsNI/9
	7E2MreRWqBRyStYKJDQ0UjbkeEAzF8P8KfoeaLvyqO+m1tdsdfvA6GMmUq5nAbgGt
X-Received: by 2002:a17:90b:390e:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b8ba6daadbmr212437a91.21.1796934802141;
        Thu, 10 Dec 2026 12:33:22 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f293ad99sm115453b3a.53.2026.12.10.12.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:33:21 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 07:30:18 +1100
Message-Id: <179693461861.2.10788659130882113571.b4-reply@b4>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
 <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
 <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Kairui,

On Fri, 11 Dec 2026 02:27:03 +0800 Kairui Song wrote:

> Hi, Aveline, I think we might still have missed the page table walking
> part?

Ah, I missed that. Thanks Kairui :)

> I'm thinking that with FG, will we be able to simply get rid of the
> idle bit, set idle will be just a folio_inc_lru_refs with a special
> flag as parameter (lazy promote that folio directly), just an idea,
> will that work?

One case I’m unsure about is an unmapped file folio that’s already in
the youngest gen with refs at LRU_REFS_MAX. If I mark it idle and then
do a buffered read, gen and refs both stay the same. I think I’d still
need the idle bit, or something equivalent, to tell that it was read.

Thanks,
Aveline Noir
