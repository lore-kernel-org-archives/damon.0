Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149736;
	b=bMV6OBfLFH8uFeqFD3nlFdN5c5rs2tfnXtzcilZVL3mnr2Zgh9g04bb6ZQavmTqJCjSr
	 HCPCvWNo1z8sNQ2nxEJaeMdryFSGnTJVWv61vjE7t77wxtmOxvDKsB3RdNcFZiJ1oHcLF
	 ZOTe0pkUZ9ShzigWpdwoDMu3Iaueye+GPogclfz/yqrVXJux7v+imVO7U0U81XNkZXG8g
	 KvUR4A2/nU/14jdGZVsnRj6s3mxstdpgMB5HUE90bdQt9eeVXFg1qtcM81cO4wGxucgv+
	 F8MPSKUy6rysV5K1BIluPRu+iodRk1mBqVAAYzA6mWEGBifbuT0YVwyM0cZTe+WVRBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
	b=IOwe0LCnwbl2aJmH+YbbMPkqJ5PBGIGvGkhjzS7Wvh7CZJxXhbZhYv7SUce6RBRUlTCk
	 MpEXMq6mh2p0naQ6s9pzUchscZd24hT2TD2zFOjGiq+CjiCVkmNqF1OYR23UzvRCMtaOL
	 TmnS+L63IN9wPbRprfw2cSlnmXuEYmWIzz3AtPSVK2Yu+V6Jk+oyxZ7Dp9QKzdKeOjnKk
	 1E72LnHdoETLojNGN+LgiB4Z4g6KX3W/4dXs7CmK1lgsBfuPfEncn0CUTMw4fyrbyWZdV
	 lOShHakqmcLkRKpKvNV7OrOcWjknrvVTBtuxdxWtg4vJDej7XGfXxbKIRENZGPypAXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9hFuGus;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42787606A33B
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 18:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42787606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9hFuGus
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c51373ae637so940198766b.3
        for <damon@lists.linux.dev>; Tue, 01 Dec 2026 10:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796149735; cv=none;
        d=google.com; s=arc-20260327;
        b=IyfW1Y6kt8flDbsT6zPZbhygiFbTmCdwpVa5UP3uzSHF8QLpQQ3lxCGO2k0Zv4xW2y
         jOQGE4CyRk3eFAAicVv47JlKQ6hjL1emVRQDNj3sCFR7/Zz3uLNtpJ6IsEZ+n+Tx2lKw
         2rmxqo/rWhg1lvUkQ2Pihg0UlmrDor5O7vecgSLTZKLgBwG/rEYzzLbs0zcKC9qIxzu3
         P+ipVz3+LcLsrpCanf2oRR52/jWniDz0Td3yIQT3QkrDbjsEIi5D42ynCvvVP+tsnjXL
         MIJSS9zhhPKBD7Pg7I7g9KBnlR8lF6RTrVwSzlB1sur4DFca8K6teRIItfhsz4JO8fl+
         68jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        fh=+rrqc/kBwwVi4lDmItE+dZFZfMs+eeYQ0nGeO414E9I=;
        b=KpCg25My2zFDzNDttVxk/OMuONS8sR0H8lD9fPXxHBLY8sGyGQOKfuikRH4q1AETJb
         907JCgghPh1O0R398WU4H/82LCx6YepDX4ewa0HvQym6oKMDYN8VuPX+2xBSFEWjojdK
         kdvUoHyPF7H9kC2RxMiwcSXG7YWo3Ru5g2Ania2Lc7U4iLPAAqcDXplJOLnoCytr3hoN
         VBNH0o5pu4FZWeNSSKH27U85Xt0kQC+TgQ9imXgHZKCBPUfQw/tNw+KKnqI8CzjmQFrB
         jGcbswTSWUaBp7hwAjEAL5Pr4/BEi7kbrR4GIyMP3PNMYH+EQdB1sKaHOdLdlOOtUgMz
         gc5Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149735; x=1796754535; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=D9hFuGusqrgIIj+AjTJ1kRZBCLoFjuoty6MKFD+YA2njaMBIbvd+sNymzKLIEYd1NH
         JtTk+QrWBJArWz5BV8bxZ76L4hOm0N5cn0UiM2UwAo1WF44x6F5a9Fw7kVKPWXB/TKc/
         Gcl6whSdy9LezlkVCWKjWqHbB3lYBY++IEjAibnwPDGIVhHvqBdf/wWkFgb4a+8ouJQH
         WpV0eRwT4aTa7HsCgWX95hQc8CGTADp3d2e1LIbgK0sLuu5q5V7w8E3TIOWwGHkgZOQ+
         ZlXopr6zzDOuEZ2HaTosgz6TNmeu/SOWiN1jI3FyKlpgAua59Z2KwyOkdomx30zmkIPH
         BW+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149735; x=1796754535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=YeFt/fUUa0KfVJX6iDLUnx69ZvkLxifUx6FiOZ5714Rz93CopsLhTUC8qsf+Br7r0d
         qvLnNu7gg1rsvQYVithZC09FiFCxbADRdiCiU5+wsMhEGOoDw1QeDbaGBDin6UmXkwAo
         i++GV4ntfJaQs0a5fCa03T1+AYttWE1U8xecjxngrU/joc38X/i8zeL93CIkdDVVvmQy
         qtT8OVZTkbtQgs26VtaQPRVxEbUnssPRE1sLu5xPEoeeYzSiog65ef7nEqM3qib23faj
         dIdCmb5yk17IcYj1iYpWP7OgdD+QZNGNGHlX/ZATj8oKusd05mFe9r6yrVQo2+VZVNAL
         aKvg==
X-Forwarded-Encrypted: i=1; AL+hErEuk1yBMN6EAzcLu+cRtY+T4PO3UFBIli0y+UNj9Lr6PD3W9RwaD1WvAH1AYD9tzGtXgGHr7g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+2/zSFh01J3/L5Xc2dWncD+BAkiJlwUQaQ8pgmYNsl2adM5JV2
	HtJpR+zVRv6Eav3TQXWp3DrT81ZTXEw9cUuas+DkZI+GOxGXltWDdQnezbQyxvVeuY2N9x0g7mV
	Kz0Vi8osZdG5aUXk5SWI4cTR462jUMU4=
X-Gm-Gg: AZFdTZfT9lDw8/WxYs0caYRLPcGnBonfeh/Q7e0vg8V0sbpQ/5BvzTwU9ukRK9PYynH
	3/wDYKGAA6tFM+jks4ZnTqhUAck3UO0WeMictHzwc8zo3LqgU5prSPgKLhPa64IuwlUxcKuiYRM
	EvSLFbwKGKFoVWXIaT6z+MSRa644glyN0vhFuTsJV2Atx6N870IWosE4B/q98kCgG3v8YXHd7yx
	AkNBeSpD3SlKZzh5la5LhvLZq5KBieGsoxwKL/OF4QJ597A/mN/o6lHW/tU4v9nnkkCwMfNDREH
	2Tn9zW7fr3EICF8WgS9bEDjf2LlJW5mCzgfq6EGsXLxzkNjXEiianSxbevO95oWOVvsix3k84U0
	B2HCnEIzKyeewpcSL+rTPQUeM6wk5b6aF2JG6YYzGqm4qiiAv/mo91xy0qHIAPrV525sL4G4=
X-Received: by 2002:a17:906:1c11:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c513ab38967mr2208813666b.49.1796149734380; Tue, 01 Dec 2026
 10:28:54 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-14-8ffea39934a6@tencent.com> <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
In-Reply-To: <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 2 Dec 2026 02:28:17 +0800
X-Gm-Features: Aa3M54pTpAoHfuW6dSgL8Rb2cuZFIL4fUwOgcuHVyD-gV1RVIVWRU_bFaAmHdFM
Message-ID: <CAMgjq7AX66wi8YPqrkqaPQ30YwBoULT6RUEBVY5B+vRLHafSEA@mail.gmail.com>
Subject: Re: [PATCH v6 14/18] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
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
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:10=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 11/23/26 19:53, Kairui Song via B4 Relay wrote:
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
> > ---
> >  mm/madvise.c | 54 ++++++++++++++++++++++++++++++++++++++++------------=
--
> >  1 file changed, 40 insertions(+), 14 deletions(-)
> >
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index a36cfe98dd81..7e562e78d52a 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -360,6 +360,42 @@ static inline int madvise_folio_pte_batch(unsigned=
 long addr, unsigned long end,
> >                                    FPB_MERGE_YOUNG_DIRTY);
> >  }
> >
> > +static void madvise_cold_prep_folio(struct folio *folio)
> > +{
> > +     /*
> > +      * VM couldn't reclaim the folio unless we clear PG_young.
> > +      * As a side effect, idle-page tracking loses recent referenced h=
istory.
> > +      */
> > +     folio_test_clear_young(folio);
> > +
> > +     /*
> > +      * For the active/inactive LRU, a folio demoted out of the active
> > +      * list should have PG_workingset so its refault is still account=
ed
> > +      * as a workingset refault, and the referenced bit always needs t=
o
> > +      * be cleared even for inactive folios. For MGLRU, MADV_COLD clea=
rs
> > +      * refs in folio_deactivate(); MADV_PAGEOUT handles refs after is=
olation.
> > +      */
> > +     if (!lru_gen_enabled()) {
> > +             folio_clear_lru_refs(folio);
> > +             if (folio_test_active(folio))
> > +                     folio_set_workingset(folio);
> > +     }
> > +}
>
> These are all not things that madvise.c should have to worry about. Can w=
e have
> some call into folio/reclaim code that will take care of this?

I tried many times on this and found it's increadibly hard to do so
without changing the behavior of CLRU globally, as the whole if
(folio_test_active(folio)) then folio_set_workingset(folio) here is
actually a "workaround" for CLRU, and we have two LRU...

I managed to reduce the code left in madvise here a little bit,
though. I think we can clean this part further, later. It will be part
of the work to better seperate CLRU with MGLRU, or making MGLRU the
default one.
