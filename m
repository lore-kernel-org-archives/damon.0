Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347945;
	b=EpVshMcehOoA21czD9B+nfszGCLivoeyppCUU2WtTcyFRqpNPaQOoXyV8JuaWMDzpOrW
	 WmzWIOyujrxpCGzruQ9nRlQewaEGVDvqScRhTEx9yUgKoO181tkFIRYnAcllWQ1ngMYDp
	 dT25feAXV9+0t0KCrv6yqbtPdTV1GP88/0634X4Twz1AK5Ka86pJdQg3qx9MSjm6P6ARu
	 8OQl5Sw+wU+zLzQ+My1NLarDUM1yLmKnRNrAi7cERPDELkV6LtAYIqGKo1FWajTWzWvzJ
	 hSpu9YfL0iCbgNYkwHWnTYGJ6KotFRQJQd+E+BgMfHEGkTbeZCuH8XZOCLjFiXT4+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fqqTwTqE+FQbtzh7QIGIyj/I7df8Pv7vtPqBAmCC1CA=;
	b=O1h5yIdvc393Lmn/zA/tRWNbbiFH37RkHsmXJS7s5sui7CWkG6dtBNR0d6NKpzeoZtKo
	 uTuhjcaad/2jfA7pv8j4qMCfYbUM6bdwkpSZALWImJ7W9RimpJAFPgitiREiSj+SVZpoB
	 SD/ZSZIE34xjBQ5C14BQ+Rj5rMAQjIyFvneKvKAL/xLHSdk8QSAN2y358sJ4sNXvnNfBU
	 YJdY+emGt9r/gy1f+6DSyc1WrQTNcIhp4lYrz+69ff/yWEj666FaBZQEfvvjOFQOQfHbZ
	 fj4z6i8YYbwUuvvLPC4cOs6TrrEoLvSH2Kkk82DUhvu9V+mq/8i3EiqKZ4w9DIxjFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag6KLjnq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AA9606A332;
	Tue, 15 Dec 2026 15:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag6KLjnq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93D421F01569;
	Tue, 15 Dec 2026 15:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347945;
	bh=fqqTwTqE+FQbtzh7QIGIyj/I7df8Pv7vtPqBAmCC1CA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ag6KLjnqGrYHZTU0tQn/s1B9wrkNkmtyqC1V6BS3UFjH6kTvSOhZu6ObGo5kXvBE4
	 /xew71cjPm/rQ1BODT964eQSIuXpDWn8CiER7wOUSY6Xv2TCpEdYRIuaDbxZnMtCVc
	 BqWoJIgNye2dSjYvMgD+CSp8jV50c2swAiTqi1R02RdG8ATaJuttOpbbiQ8nmLeseT
	 Spy56kCVCzsXhtji5YYrPeVAKs74fYLCmhNkEhSLodQM3tS8G4uxyQXoG56jCvNWix
	 23TsJah01uVT4vXH0vEYCa2+3XU8qwYfRB0DzhDurSpWCPtN1cYB0a7jZWmB853NMi
	 8RtDw0vGYwv1A==
From: SJ Park <sj@kernel.org>
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	david@kernel.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	tatashin@kernel.org,
	pratyush@kernel.org,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	osalvador@suse.de,
	gourry@gourry.net,
	ziy@nvidia.com,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	hannes@cmpxchg.org,
	surenb@google.com,
	brendan.jackman@linux.dev,
	harry@kernel.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-cxl@vger.kernel.org,
	sudaraja@quicinc.com,
	sukadev@quicinc.com,
	pdaly@quicinc.com,
	obabatun@quicinc.com,
	djakov@kernel.org
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within a node
Date: Tue, 15 Dec 2026 07:18:50 -0800
Message-ID: <20261215151851.84985-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: 
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Georgi,

On Tue, 15 Dec 2026 03:37:55 -0800 Georgi Djakov <georgi.djakov@oss.qualcomm.com> wrote:

> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
> specific zone of a node, so that occupancy can be rebalanced between
> sibling zones of the same node under a user-defined policy.
> 
> 
> Motivation
> 
> On single-memory-node systems that use ZONE_MOVABLE for power management
> (e.g. phones and other embedded devices that offline and online memory
> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
> node badly balanced. Offlining migrates the movable pages down into
> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
> movable zone comes back almost empty while ZONE_NORMAL stays full of the
> displaced anonymous pages. Allocation requests that must come from
> ZONE_NORMAL then run into reclaim even though there is plenty of free
> memory one zone over.

Thank you for sharing this interesting motivation.

> 
> Nothing corrects this automatically - the page allocator fills zones in a
> fixed order and kcompactd only compacts within a zone, never across zones.
> 
> This RFC adds a generic "migrate into zone X" capability driven by DAMON
> policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
> capability as the existing node-to-node mechanism cannot express an
> intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
> of the same node).

I will let MIGRATION developers to comment about the migration side change.

DAMON side change looks good and reasonable to me.

[...]
> TODO:

It would be nice and helpful if you could share measurements of the benefits
that you can get from this change.

> - Document target_zone (ABI + admin-guide), add sysfs selftest

Thank you for calling these out.  I wouldn't mark these as strict blockers.  It
is fine to document ad add tests later, in my opinion.  Especially selftest
could be added later.

> - The vaddr path not wired yet — only paddr migrate supports target_zone;
>   vaddr weighted multi-dest path stays node-only

It is ok to have some DAMON features that not supported on specific operation
set.  We don't ask all operation sets to support all the features.

Hence, if you have no plan to use this feature with vaddr, I wouldn't mind
keeping it unsupported on vaddr.


Thanks,
SJ

[...]
