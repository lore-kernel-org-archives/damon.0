Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064095;
	b=sBT8QNE6GAxtaYKvd2OnP4onL8ClMkHQJEL7xFlZDSG4Zhw1/IjrzA4HKeLOwRjcjZtB
	 5S1vtqfrqqahWCP5exJ8TY+/OdgcF8/DglnAR3X9f3hKXjmE3UY/6uSAQ62VNL2NQPavj
	 l7oJ2fr4fvyrhOzCCWN+wi9vjok14Z/ymHeS2sG6IZSz2yVqfm3NUwLFYimHjb5Jo56/r
	 PtJypjIpCp4bM4Plh0sRrOX55XtxiVVGcEGJ5jj6y2mLpnp1RrE5I58YlfmBRJPBtvU2k
	 AW/hVqdCWKeMHUn/60KAHl5IZ+p9MQTCMwXOFnIY0TQiikvXpIuA08KLhtu6mxbJ0Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
	b=QJn/gmDXpzhB6qf/0X7BJAzPR9ofUUGIDLtGLRn9JAzmmfpHGqyEAW1m+vKKh4YzMsFc
	 mtNK8scfABhkkyLWmenpWWQSx3B7P1OM6RxpnIupdLvWOwXBAX1rkNj8ID5ovLW+QvzRK
	 6UokOaUJZcNiZdhhg8bO5yNsh9ywWLM7u/Mw1e1E7KiDWY7dQBgViMazzNzvAZLCYtfTY
	 7GK+fy8wYf54OvWcYyL9190qQ7za66/K7Jdy2Ws9WVXFZiS7yTFmzbfFBNp+RN6QLnLfM
	 k3QV7pQV+DN5fubft7lT2Gur1kY5lRGdyFM04MP+6XfFNXfjIi3UI7tlbP7D8eizONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Ewj3MrbL;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D634A606A32E
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 18:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D634A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Ewj3MrbL
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so770756241.2
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 10:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796064094; x=1796668894; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=Ewj3MrbLeKTr2jUY2viKOl+GmRqXWW2LoB54zydGlMbbRCMbkxRrE6WPZyOiw05WFD
         KAq80TkLd8p+AScnpjS7NwcaCeDCHMysW4KIyjb7Qy42vJDTabhp8epD7mH0CQ99w+Z5
         9VQMghYM/6HghBHnd4yWu5eys64XJ5SKUW0ArMgyKFMsuKDBqKmmzi8shU0n1iaHN+Sx
         /1p4ZcYjPMQl5TEXtbVbq6kLyfCL9uTvOjDGFLeYHyjM5hqgA74l2dH30/CE2Am7nKSo
         YWG3wvgE1RvZFCcVLSYBZw+7Nd2S7EPCpQ5OgcB0RfWjQvnEdViHPNvvd2hqTm4WFTGV
         GUMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064094; x=1796668894;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=Pv/vEJT+H/s4Jc77Xx6aS0snX+7kZPd4OWMKYR17diuco/9JenRQdfAEBctC3uLahc
         wPtRBf3xp3GeHWM3+BNgi69xHtMn/85hvIdIcTNXQUSueEJJk72g5hO76+/qqAdbv4qO
         TsAUt5MkAtV0q0coJPaanc+N7GYfrTOxqsWdFgSjStXvpFOhpc8ADBFsEXgDq8KBpZEB
         EiM0WSQDmORl6QarIZ/LduQpzRcXCVxy5YTyGlQk5qP7YHkOVQbSMalKVu0KqwvMWzMn
         dVxxqxX7uEn52sDoA68hci6wzvy6nkrGwU6jOhfe0E+4HSt34F7qM8Fg8ZAZJDKJCZK3
         JGWw==
X-Forwarded-Encrypted: i=1; AL+hErHzosOIQn1yXcao9gSFrQtWEe0R04KgRAhJvVL4SDTATvZp2s3zFZhEqeOS/iPOjKIazOfotA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+VH9jXJRQ8DMJ/lCCAgofYq3uNCuriDgCjhyP9wjn3Y+B6k3/+
	qMYjj/bJqOW/CMZXi9b1ySK8dkBCC4BO/ZHbr/hpCPDWvudCNtoUBm2H8KuDfhaAGto=
X-Gm-Gg: AZFdTZdehvG3S+/C2kAQ0IvpOIWDb+y7W6SGt+ZmHXnFlH7brOmB7TNlt+legmP/5r5
	qEly1e2IBxseNYfysyz5H0PlqlCAGcr3DuM2gzEBLRKMeP6rYpxBYEb3sp17aRvJvZ/uVSRUC5B
	lIZTeg98y+2DRfaii9IH486wa7YLzwmSdYsoGuFsaNL6d+lah0XsBBXpH1ObYtUjdK6d92qkYHO
	t0bmqFl+e58thczdKNeITYnqy+bzkVK0UDVBvX+OGqj4hlcNqXheDJs8R3BfBuYlTYdn1R4bPyp
	yBxkJ082jwUZN9yXkma43Ur7K/Bp7kj2yMcXM3yCnxkJ/PG4dMUkv2RgtICjuzz35mv8JaO1jfk
	MJWMoews54K+4tOcddviatp6afOBmyyrPiGwvFbbANGTtXAfGVzOeKLyZHg1zZ7qfi/KmI+Ci7B
	j6W6nYsGyoJqdIMJjufUCSOhhK9RY8xlIye4GTqlqXKyEy38qYreweAq1fbcbMIb7X2wCcqJabt
	O6IPa7t05ZRCm7wY22eISDslBda11OR4pYdDBm9fwBN1nfM5UCwP9Mh/a9mt3OyU1Uuls6h7D1d
	OOYBHwnPfRTrGZposLj4ifOGCtMxr1EnpS0eDJ75FTdTPDE4k9MEfN5bhjiXLVwzu1bfKhNrdEX
	MG2GjFBk=
X-Received: by 2002:a05:6102:2ad4:b0:7a7:196a:84ea with SMTP id ada2fe7eead31-7d744311a7fmr20975026137.34.1796064093365;
        Mon, 30 Nov 2026 10:41:33 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b081csm299192426d6.7.2026.11.30.10.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:41:32 -0800 (PST)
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
Subject: Re: [PATCH 00/60] Private NUMA nodes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Yury Norov <yury.norov@gmail.com>, 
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
In-Reply-To: <awcbCkFUNfBp3ANM@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <awMdeK8O-5mffg2m@yury>
 <179537469194.412063.13456998694958645706.b4-reply@b4>
 <awNavE8dAGr-amfQ@yury>
 <179542121527.412063.3452837736734095837.b4-reply@b4>
 <awcbCkFUNfBp3ANM@yury>
Date: Mon, 30 Nov 2026 13:41:30 -0500
Message-Id: <179606409008.412063.14078709203102662193.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-25 12:29 -0500, Yury Norov wrote:
> > 
> > Patch count is not what we want to be optimizing for here.
> > 
> > Your branch carries the same code (+3 lines net actually).
> 
> Line count is neither the metrics.
> 

Right, i'm pointing out it doesn't appreciably reduce complexity.

It's the same code just shuffled around.

> > It also broke get_mempolicy(MPOL_F_MEMS_ALLOWED) - it now returns
> > memoryless nodes even if the system doesn't have a private node.
> >
> > > The more important thing is that N_MEMORY and the proposed N_MEMORY_NOALLOC
> > > is a disjoint, contrary to N_MEMORY and N_MEMORY_COMMON.
> > 
> > The proposal here is not novel - version 5 was also disjoint:
> > https://lore.kernel.org/linux-mm/20260720193431.3841992-5-gourry@gourry.net/
> 
> Alright, this is the important piece of information, and it's not
> highlighted in the cover letter at all.
> 
> For the next iteration, please use the [PATCH v7] tag to highlight that
> there's some history and background for the current design.
>

I recently shifted my workflow to use b4 prep branches and didn't
realize it didn't pick up the versioning, this will get fixed.

> >    N_MEMORY and N_MEMORY_PRIVATE are mutually exclusive states.
> > 
> > I moved away from that because it changes the definition of N_MEMORY.
> > 
> > The subset model is easy to understand
> > 
> > N_MEMORY               - a node has memory
> >  -> N_HIGH_MEMORY      - subset of N_MEMORY
> >  -> N_NORMAL_MEMORY    - subset of N_MEMORY
> >  -> N_MEMORY_COMMON    - subset of N_MEMORY
> >  -> N_MEMORY_PRIVATE   - subset of N_MEMORY
> >                          (COMMON and PRIVATE partition N_MEMORY)
> >  -> N_MEMORY_<FEATURE> - subset of N_MEMORY
> >                          all N_MEMORY_COMMON
> > 			 some N_MEMORY_PRIVATE
> > 
> > It's additive. Users pick the set of nodes they want for their purpose
> > and don't have to cobble sets together or remember special helpers.
> > Users don't even need to know about private nodes most of the time
> > (mempolicy being the one major exception here).
> 
> Do you support private nodes for HIGH_MEMORY? 
>

no in-tree architecture supports NUMA=Y and HIGHMEM=y

> 
> Does it mean that COMMON and PRIVATE is disjoint in this model(s)?

Yes

> If so, the COMMON is excessive.

No.  COMMON is the set of nodes that don't include private.

i.e. the set of nodes services / walkers / etc should use by default
unless that service explicitely has been made to support private memory.

Without common, anywhere you touch N_MEMORY needs to explicitly exclude
N_MEMORY_PRIVATE.  Rather than make everyone know that, you have them
walk N_MEMORY_COMMON instead.

> 
> I didn't understand the N_MEMORY_<FEATURE> passage. Can you please
> elaborate on the 'all this, some that' part?
> 

consider COMPACTION

compaction.c walks N_MEMORY_COMMON by default after the first set of
conversions.  This means private memory is never touched by compaction.

Later we introduce N_MEMORY_COMPACTION and compaction.c walks
N_MEMORY_COMPACTION.

A private-memory node-owner then registers the node with compaction
support and compaction.c is allowed to walk / touch that node's memory
because the feature gets turned on.

COMMON nodes are automatically opted into every feature (because they're
common memory - the kernel manages the memory by default).


> If common and private is a disjoint, you need a single flag to cover
> both states. Or I miss something on it?
> 
> Also, it looks like the 'COMMON' memory is one that available to MM
> allocator and other API. Maybe N_MEMORY_MM then, if you still need the
> name?

N_MEMORY_(MEMORY_MANAGEMENT) lol

N_MEMORY_MANAGED but that's equally confusing. this can be adjusted
whenever in the series, since it's a big find/replace.  I'm not attached
to any specific name.

-- 
~Gregory

