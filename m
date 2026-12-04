Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378375;
	b=r9LXrmb8Q21qLg7IEvP8+H6tixc2lQnYFONlGyWAKaaXFUYSi7hfXesfSYQqF0aPj20I
	 W7XUi6+aBNvqeIHku/gCy0Xf/tRumhMXf62agjKcTRno+nFhXdSvLoxp5KNv+OS+UNUYy
	 C5Uc4VaRRbQup/LrlvvBlF7Zwacetpe06Foc9+8+4A1PelRm4600oRXOFFyb+2OGOwWBX
	 IAKNVoJqQRZKRh3a1aPfAumqvbHKsg8m28kM/mXYv8/U4DrGY6Ve+yNd/NRKjggRYPLRi
	 QC+rfsZXa1XC07Ldj9SknTHmDD4dfdDUcPDWBNHyg+UO7iV43thNJfZghZ1kK/fk2CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
	b=09rtzmfO6yi19ufRNsHRCJRtv68At1A7GIwLXqd63NsZPCJsmJYXAJnOtDxuAn4MLUg2
	 A0vOybgLkewpAEMqhHpT2ZAmb6uPeaKYIH0ahIhKspJl6v1+22Cpw/Tk6jyLBkrz1i7vt
	 08q+j+1qYr/AgpOwUcTE6FltGVxptdhnH6hAKgsRIOmAE+5VZgwMjqX17yMDh8l8bb/W5
	 l4yoctWXGpVxpj2d6qwFcoVJ38nhwbAmhAz08TcfRW/Wm2qkD1DPtqN0+X9qCmkYPeS+W
	 Y/TEfCmgB0mB7YMY6qGPtGEpVOBGtFHRUmXN6depamFrXcLA4Dr+IyrCFoNwhW28Hnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll1cHNBN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D16606A322
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 09:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D16606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll1cHNBN
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525ca2b7b5so103325566b.2
        for <damon@lists.linux.dev>; Fri, 04 Dec 2026 01:59:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796378374; cv=none;
        d=google.com; s=arc-20260327;
        b=YpiLx1LQOJrTUTL9vfPPuWT3VO3HvveYRv9cbyz2QTtMBHt6Rhq/cCD4n2FO7BLCv1
         pfQw30PbSIw+o2ki07M9apRJ8WbbLZARXX7YjAN7dAoryWWFLV3MomXi3GAxj1oRVbd6
         g+AlX2eGxqZtkleBvbpsJvmQPjDM3Rg1cpKwOung87JPjTaxUzbo96xNm/nBp3WBEhlT
         TUtdSfMXzBUZskKC0nH6hztae8i+3w5yzNAYPb0FBhl/7Sq+rQjnxEbapWF5+LcgV/mO
         mnl7iLMahNopxMBrSkex19EZWpGySVb9dc+DzAQbclRgcsjI9Ji72VXXL2H9MYbq+iY4
         sOWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        fh=YEZ2K0soOqTTx0lmgfLYejgR6nxIl8zuLR+ihhnD1/g=;
        b=QqbhstGLjp7Ghkn9ARrH2pbcPdGR1aza92fQ6EnN9XLqYnVE105G9AqeetAL6S7Ios
         YmCOgi+Z/GRHm6Aw6nVs7rYg1DPgk3dzihZiPGa3O555UBZKQDizqAYA16bbNhLukzMA
         4y2GGtN+Tx4KiEYZPVqwRapdHlObhYhoFsxCrtOgtiYLIA2N72w0nvSl73ZAgEgLlEBj
         B5QIvZ/gFjiWQxVzua0/z2cXSHjExmycnbogMfiqPyuU0yZE18QHZ/LqNqZEhLC+hiBy
         YAH3gEJqro1RsGpFDD5f1HvfBesleaRspNKlg3SC6fBbp4KMmZcO7kQZpkKXOAwrgQJp
         13BA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378374; x=1796983174; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        b=ll1cHNBN3kBSFGeoDYhBCca+XrLvsm77Am3HfJdkTriI7f44hsByodXVtkk3CNh6eL
         XE3w007zejUQ1ZVRUx8F3Ojqk1Qsyky2jNUo8lvisnxF988eAMkvG9Ai0guKSHyBzymJ
         Z/oPPODEyCBalp28QwE9JxNkJQJeNV8U4Y0nNLUJIZc3yRvchvpO7xPdf1AErUTsMuGz
         s0V4oAfUi71t8oxYK2elKIUJfbfBsMpazq55VyWwnEoNmHWvcI+TbZ03HWCP9K6VCVw3
         2drw12NktEI7DU9ELfL7jcgEhYs0eMxaoGw/Y29Fv0XiquDV4m93POLcQ7xHAfM8If46
         dQwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378374; x=1796983174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        b=SSk/FKvq8RSdqMqsn3ew3SfV1bcSqdYsSbBkb+6Z4GgP2xCzZdGjhYOtvXOsyakVBs
         eCc7VatL5oMpIzhJ1W+MtyJU3RFpIqPkepiyJ3TiuygawQGriv2Z6R3VyIwlViX8cIj2
         mgS5e3VpdrKp1dPu7unVLDwvntQVicD/HeOTgPeE/kPRRIDce7idjE3ZkiDNZ8lTxi50
         yCA57e3+dv64V8MSpbDcKwPQiRTiiJ6OKuw090G73jsX5lLdAk9yMBqSnuKI/nQzbv0y
         0TNbWV2t+jmFguMj/z5oxMtMt2WQ8VQV57ReSxQny+QPWofEA9F3bLNsi5h+Jd4qSrJC
         /35Q==
X-Forwarded-Encrypted: i=1; AL+hErEKqNMPTQ8r8kXaGErVilqRrrq37s6WVLGO80kBNY3c/L1YloNIN0ll2tcTEBqWQZf+P7p8Hw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+di2rh41J4ZJ/Ew10ylbY4nJo+XQEo2H0x2VJCxMSOODB3OgKz
	Aex03WEiQessK5WRsC9fiSPwJDNUuCaqENVJHJk4zHohGuuiGOPGOHQUAYq6PIlMMd5op5Fb5FW
	pW0uu/+woI4LQ7nk+0AkWshEhMrFOMVw=
X-Gm-Gg: AZFdTZch3uT7m11MuxRFJkk/rnq6mlxR714EEQVtI72tvEEdpo/wp8jl4Km2JktZ2O9
	yebLyu1kcY8iTUFXM9ZQlXeSKREo+hREqi7rJ7/i3hWsMoKhiXq32lYcGIXWhZe38tniB2ZZJ/8
	Q75XxkgHykOc/pAu5AU8vvkxspHsNCLzMGu0FDyGnyABNBEpr56K7rbkgkXlU+Q3Sz1rNqrvbYM
	Gtgq3GQuPDL6CO4O0FYNRSRf7xYZVGoP277PlO/zrJAd7YTDaMP/bv4Io8rxk42//ppmRSNAaz7
	Fbkh7CyCn9oRTt22bWGWLQOCOiFf1SvXg99Z51VAzWu8ZxEFZfdq1ihPoEw4PBdMClKajkMSgRF
	oWFOlDBKz8cUgjYoLRHox1kuy8o/X4r8bQ3keR600y8/9O5/Q19/ew9i087aGvNOvqT3LHKo=
X-Received: by 2002:a17:907:73c2:b0:c42:2d07:4c38 with SMTP id
 a640c23a62f3a-c52621f7031mr108073666b.26.1796378373564; Fri, 04 Dec 2026
 01:59:33 -0800 (PST)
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
 <20261204-mglru-fg-v8-6-64f81c876c15@tencent.com> <sashiko-outbox-248490@kernel.org>
In-Reply-To: <sashiko-outbox-248490@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 17:58:53 +0800
X-Gm-Features: Aa3M54pNkOqtUDal27se75CaoPHIKdWQeYSc_4YlkEmmWXEJG_OcgAaSU4Jfct8
Message-ID: <CAMgjq7AGyVcxwsurhLRfLr5XS2vO5TA_h33R+1Mk2xTNy-Y+Lg@mail.gmail.com>
Subject: Re: [PATCH v8 06/19] mm/mglru: skip the flags cmpxchg when nothing changes
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:21=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit log wrongly claims eviction callers hold LRU
>   lock
> --
>
> commit a5317d3a157c2dedaaf6eca7c4f4d2e09112b99c
> Author: Ridong Chen <ridong.chen@linux.dev>
>
> mm/mglru: skip the flags cmpxchg when nothing changes
>
> This commit skips the try_cmpxchg() on folio->flags in folio_update_gen()
> and folio_set_lru_refs() when the new flags value is identical to the old
> one.
>
> > No caller relies on the full barrier that the locked instruction
> > implied on the skipped path: the eviction and isolation callers run
> > under the LRU lock, and the others (page table walks,
> > folio_mark_accessed(), lru_gen_clear_refs()) only care about the
> > resulting flags value, which is already in place.
>
> [Severity: Low]
> Is the commit message accurate in claiming that the eviction callers run
> under the LRU lock?
>
> evict_folios() drops lruvec->lru_lock before shrink_folio_list() and call=
s
> folio_set_lru_refs() on isolated folios before move_folios_to_lru()
> re-acquires it.  lru_gen_set_refs() and folio_migrate_lru_refs() also cal=
l
> folio_set_lru_refs() without holding lruvec->lru_lock.
>
> The change itself is still safe since these callers work on isolated
> folios and do not rely on a full barrier here, so the commit log could
> describe that instead.

Right, just another commit message nit, I can improve it a bit.
