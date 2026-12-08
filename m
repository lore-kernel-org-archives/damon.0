Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758031;
	b=xFo9H1WVRPtF4cglLdZNENtt0XlWwuv7s46KeZRiUNy09PyjJGzsVFKazJx0QGfuYT0g
	 gn+HrZdlNiGqSxCNucLa1Ufie7t6haEMZVjSdBL9185eKbpjbUdkxQpyfVtAgvuglT+5e
	 0BZvQC6qWjOwB1QkaKJvNqno1cya1JoJnTFhUuvFvxRQEktNGn7rkgAUxoGdbfi+8X3lq
	 5aQn6jO2Y8fV7ykXZa+sDJVDwXQpUUxJddFBClm1KKzVX/zTXVgLYd8Iqpz5nTJB/gmal
	 7qXge66xjp9mNjTfZpakg7Q8RD001BeQ++hIfhgJLd0Zi5TxajVO9zj50EVxIQKwIJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
	b=qwB9NiRQViuxpoHnKpA7bw/hjCC1mfuEGNtY8wXvGRa40Cv4EWYiHcqeluT3IObDcQpe
	 g2Q1dNOGHQQneqJfTG7ixEy38IBX8lXfx834373WkTeqtmBEDuZQ84Q6+hMK1fEbnwd/B
	 /xaMiHArnBKmssHSeUUSOy/WbHWCgeI2jUmtm6fIOn3S5ZAreePgZiHXn5mdkNtdoocVr
	 /2VRFo1GtlH+0UEzJVixcDfrP/JXhuvPuLSjiGaedYWlxYfou3kut/KF28O1fAVpOcMor
	 C/mfX8Mz6kMOaA5LrLwtjQZYko19ZCMsZRk1K8+WHkuSKHZKE8nLWcOMbnhjspo7kEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NnwnEBSA;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63462606A32D
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 19:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63462606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NnwnEBSA
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949680e6d83so20430085a.3
        for <damon@lists.linux.dev>; Tue, 08 Dec 2026 11:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796758029; x=1797362829; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=NnwnEBSAVewGkEuyjP+UP+TX+CS4jrdYaiUM7xVVk/g28YMAMymSkwkZpTX1VrBypY
         VJGIv74jRKcbL3cI0iajn1TR1as8UyM6Bs+nVjVTELDRuyVnTyoM+PCxb9PHMpJl8pTJ
         SsvZW1JZm7CCo+SQLkEL6Q/usAG6uR/J1eX5p7Pf9nZw5s1spHvVgSgNJEUnQe/UrLmt
         vQYiZQ1Sm7TAlOKdoGBdSlwTNuILbNarqwLxyt3qtpV/jJ0tlVi8wyYlYkNRhvucT1x1
         nYD0T9wNwqhlRQUTRslOTtt9NG6N2nOf2p2rpuHXvq3r50ySIwx4uypmIQ/gfwEtaXV9
         OZmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758029; x=1797362829;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=f/o60ac0nTuZYe1RXtWxQpzl1uCJoJSORYm4K214zIu7UidITRGXw4dkrncG5IGo+e
         DorQYfl7V7GwhFwKWmrDixx8P+Nb+JFgWJpHtMwPEOnf2qbHnRaS437eCsfcGvg8lhiF
         lAcN3bbur1tYgUzrLwcuBw3p9045xTaPD0CFlNA1SoG2KlAMzd+k++RA+pwHgpjqPG1H
         sH45zrhpgvXd4P4lvK7Kyw0JR2BYQUcP7QW3NOk0ZUah0QVIOiDyp01LXLlGnNJV52OE
         AoREYrmKQ3daoV1Vu4sb9gqVa9G1iXIyUD9sc17XDCXSaZzt+14AqMJnLxdgWf7w3DfU
         0hAg==
X-Forwarded-Encrypted: i=1; AL+hErGi92lemhIy6VttH6HSFy5Y4L+mIEes9jT62m1suNBh8Pa+UyY4fuNA2WeP5Nqx8iuf+ALYOg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9cuj0VV62pIZv4lLSJjfc0f5dg4yInC7Vmx5QpRaBrjG2FyI7g
	zkHdw1N1MPB8mglJoE6OzWCGSrWazP2qpnXHFSlbndOWg4SBbat9kd6PcKc7qyRmVOM=
X-Gm-Gg: AZFdTZdAduqak3sQgb8kwSk511n+SEEaGVJSs3rJOe56KJwaKgUsR7UPpVNPbOG7piP
	ZFbMLV4v1jM84Bwh2LJvCgV8ndekUzQ97PcFmP/79N4q31w/HTpvKglTWoG2JPkTWbZYW79cGIH
	I4s1t4rwMWwC2xvi8SjQBD5XPFLmLxHe5SMN8XkXgI7ZxXWvE8qn554hurKDjDL5On+XzR7VLJJ
	7Fkl3Cloni9m2COZpMo70VwJ8PTkxC3j8XPgtMpIM8QBKgl+ayEabRFZhoyc86R2YVaKb/yGlA+
	xwNI1irmTeajrrSIrZd4WvCpFZgoW0/WowvvZeJRvR9/Q5xtpjlSw5bdLMm7UrC3WXctFcqAtaE
	Dy51Opl3r+1CdcGAzrIXhUBXVZy5qxzgx9Pf9Bhcxg7Fmrs/60Dpn5Vip9C+s6HK1BCXt9GYLkc
	FvePE7u/4V2YCwj1tP+x7HANrM0gdftohmEeB5pkGuDBIZQW/a6B4JQ21vS0m1Eoxf/cTxi9088
	QeDyq1yTpxppX9zWZU/AsFdDquMr/5W1p5cTTr2x+wPQPFwoQM8rH2w7dKcG+kOSeV8Ur5kAh75
	48aSBy/jBBDdHBiD0eTVPuCfAf5WtiqJgkOMUGv0qQjFw5eXRnRCJbS9gyJaADCOBKIGPmQyUTP
	82VdIbh8=
X-Received: by 2002:a05:620a:2954:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-94ac2f44cb0mr94230185a.46.1796758029197;
        Tue, 08 Dec 2026 11:27:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f82c7sm236885a.11.2026.12.08.11.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:27:08 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 18/60] mm/khugepaged: base the recommended
 min_free_kbytes on common memory
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: gourry@gourry.net, Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
 Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <awMbTMt2M876rTy9@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <20261120-private_nodes_v6-v1-18-74f5f9a115c2@gourry.net>
 <awMbTMt2M876rTy9@yury>
Date: Tue, 08 Dec 2026 14:27:03 -0500
Message-Id: <179675802355.2841792.17344328811543103384.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-22 11:41 -0500, Yury Norov wrote:
> On Fri, Nov 20, 2026 at 01:09:09PM -0500, Gregory Price via B4 Relay wrote:
> > From: "Gregory Price (Meta)" <gourry@gourry.net>
> > 
> > set_recommended_min_free_kbytes() reserves two pageblocks per populated
> > zone to help THP allocations avoid fragmentation. The reserve serves
> > ordinary allocations, which use only common memory, so count only the
> > zones on N_MEMORY_COMMON nodes.
> > 
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> > ---
> >  mm/khugepaged.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> > index 2dc4245814df..a930d99f89da 100644
> > --- a/mm/khugepaged.c
> > +++ b/mm/khugepaged.c
> > @@ -3151,6 +3151,9 @@ void set_recommended_min_free_kbytes(void)
> >  	}
> >  
> >  	for_each_populated_zone(zone) {
> > +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> > +			continue;
> 
> This is the 2nd time you add this check. Maybe fold it into the
> for_each()? Assuming, you keep N_MEMORY meaning unchanged, that would
> look like:
> 
>  #define for_each_populated_zone_state(zone, state)            \
>          for (zone = (first_online_pgdat())->node_zones;       \
>               zone;                                            \
>               zone = next_zone(zone))                          \
>                  if (!populated_zone(zone) ||                  \
>                      !node_state(zone_to_nid(zone), state))    \
>                          ; /* do nothing */                    \
>                  else 
>  
>  #define for_each_populated_n_memory_zone(zone)                \
>             for_each_populated_zone_state(zone, N_MEMORY)
> 
> 

After taking another look, we only seem to use this check 2 or 3 times,
it may not be worth the additional generalization.

I think i'm going to leave it for now, and if we decide the pattern is
likely to repeat, we can add this cleanup on top - for now it's not
much of a reduction.  Once things settle the patterns should be much
clearer.

-- 
~Gregory

