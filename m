Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291704;
	b=WdKJCmlZDTm3isoWLOr02MoBO7VTmLHMgTRkPbdkrX6sGr7zGPvN/HzkjxZNS2kzCaXn
	 7xfraaYNhYxmt++U5ikcpDxPUDSPgwSuLNlJ1cJAwOwF4ahVL5akemPIBmhzkxnWUubwH
	 Z0dU2qZ7w9DFOUfZJyoFEiU5h63ASaeLsGhNzlAgz0KaMf+OBQ/n6SWwMwtKa5WhK6lX0
	 jC/s0fGA94CgzW0RJ4PXOqCbfRqgOKdMDt6AnyFeyxzoDZl7eMotxLXSQ/xkzjXCF6F4y
	 N0sefeu+fAxc+7d9dkvl2Y/WyIOCDriQESCoXbuVDiNC5QLMKIyBJNJkGZ+JNLthY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
	b=vfkj66bSKchP2BlgJ6oUtgT0Sitze74G9sPAwbxQOu2Q/ukPWj1eGnPI1ZWJwPde9uvB
	 QTh1d2XGSXeNvi2fOksUpUU13v9v1i4TJrf3pA1MJlaLcclDmxa0/h2mRe14M1TbGa0nQ
	 6oeOIWLu7WYiAqDL+KmO1u3EANdJVdL9ul1W6yFBoAARrdbYaqTX32A3aV/m2oINUNmtB
	 7DtfSkp1B1JamYkovNj5VkcvS1S1JzQm8B/tB6aGmXfatRnLT+7m/f4wRUam8JEcgpvoj
	 W6fIZvvVEtPgzIzNcelb60lr+u3cZ9FTgT22FYRuVyNTlCZKMqgEJLzEKhLZf1MOVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIeEMXUa;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941C4606A337
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 09:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941C4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIeEMXUa
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a06e79e152so6858615b3a.0
        for <damon@lists.linux.dev>; Thu, 03 Dec 2026 01:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291704; x=1796896504; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=SIeEMXUaBQ2nUj4xIVOqTOIksx6vYnaO2pKV9zSbEB7b1cVWRWFw/TQ3YtuuqbaJzI
         w9efiFj3ObRUwTVBzti29w/GckoQobZCXGquqXwKMKStZ5scR2ZBJucPs8ZsCpy43biz
         KtInLHw10JTDRQGY0M/0SvXvJhN3C+iQAVCYwvsH72r2qjdyAzinlgbVrMv34BHvCF15
         IviZlcjpDyyioiAKA3V3utyThU/fNtZWEhTUsYeQdkh/OUyvAs2rtq1KeqSEsSd53iK3
         Sclk1btolCwgo8YG72ycX2GTzq8G7h9VDLYI6+qsXkvJ2jX/knwaQm1MBcC5qitgPF+3
         VRvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291704; x=1796896504;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=cv/j5pi1Vx/ynFjB5jxmiv75+NQIQoxAtvZxlErDvADDrNVnNFq72Kxj2y1N8kjHZG
         T3NiqGgi+wUpbEMtY4LYeF3cZB909jAB6S4rKc77guv7Z12NzIKGdD4o8YeXl2dj9RCy
         2R9ua2m26PVFsMrxJz+baXc+slU75w5KLT7K0KIme/GWMByYqrBxpzrZQ8gL0JkmUON4
         4SB2PkEJALtVqxgT/6YbV7MBKZTZsHjtBOvlcM0FBuMlWwHsoy4X/oyv+5IhQrT2so/v
         1RxNWJr/o9mby6ikwA7BhwxTRc6trRMAiewAGcuEGQ25kNQXyZTLDZNguNH5wAk33YDG
         PSIQ==
X-Forwarded-Encrypted: i=1; AL+hErHIpWU/gzhLTcm5SsUiN1MukjTr0nHxZyz7cj0XhiFDKBNwlt1CA+woCmYAvKNbyXelwnhsYg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+QXwL1vhU5aLhXsXpi1AhZNKTr++qp6y/54yYn9f9lWMpwCSvc
	aqAsZitYfxSBsWbDhQ4BAeti41nZ5+8gYvpT6VzjyOZ6GHG/sZ3PPF//
X-Gm-Gg: AZFdTZfuDmjKA6cmHvKWSA2pWePy9oVopnA12zcrbgo2tm5pdThlsD7N4KJAeD0PVoV
	tSRoJsDx/O0wJ6cJgk8Yw64qbotb/qQ+6MxDMMm1zpejWGGpP/Vom2vYWZGqoJkH8PfIr7nEU1s
	RojANHriQ4YItAbnqXlcR0MF+Ynb5o1OTI4iRCB2egaEIZCjTB06i0/jDy6kE/x9FC7c5mjaA12
	Vd9uHapDWspeOjOUay8rUblO7Y1mMRvsbmPH5c3h51fe38J1cUI1q2ljFfs58wTM7wULzWwdEdb
	Fzo4NZFD5O55gNQc/Jn7HJneqTrV9MkT7JOun+XC5s39IUVB22Te1tplzGuboRHkbvEhIcKlMfz
	fClqBKX/rLWPv/QqpDNvExwWYEQG8Q7j1FRA6iWe7+c+c48431KbSa98ik1xEFI5mlQuW9VY3Dd
	sZw4VS8KJ8asRap1QnLnBEvbDQRbwcYizn336mQCxs6xEvKVXvKsITdUAPqTwJ2OZ7uMwQCB9cH
	CGqEZfNibE3NtdkvcishKsUSyI526WhvFqQV4fZI6lvM58h0m8cWLZzRzotksNNhU3tJRqDjmKG
	bzXtx49wepHWv/JF0iQm+bEzOE08cNsEH3pZ/DDdj4vAvMTobXo8uNPZl/N1Rg==
X-Received: by 2002:a05:6a20:244b:b0:3ed:bbab:9386 with SMTP id adf61e73a8af0-4014d35ab9cmr43413275637.42.1796291703712;
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14888567a12.20.2026.12.03.01.54.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Kairui Song <kasong@tencent.com>
Cc: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Nico Pache <nico.pache@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Zi Yan <ziy@nvidia.com>,
	Gregory Price <gourry@gourry.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	SJ Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Yu Zhao <yuzhao@google.com>,
	Vernon Yang <vernon2gm@gmail.com>,
	Zicheng Wang <wangzicheng@honor.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Kairui Song <ryncsn@gmail.com>,
	Xiang Liu <liuxiang.277@bytedance.com>,
	Ehab Ababneh <ehab.ababneh@intel.com>,
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Maxim Muzafarov <maxmuzaf@gmail.com>,
	Tianyi Chen <hi@tychen.cc>,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations for MGLRU
Date: Thu,  3 Dec 2026 17:54:22 +0800
Message-ID: <20261203095442.49295-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Kairui,

> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

Makes sense. Clearing only PG_referenced can leave a nonzero refs count
under MGLRU. Using folio_clear_lru_refs() resets the full count and keeps
the PG_young clearing. LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

Thanks,
Lian
