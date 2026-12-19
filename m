Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699157;
	b=JEqv+BpETKkHm7DfgP+HFy6r3xRWIHL7Y8APhyC557XKmFIv377N/ELYp6MopbhkAJHY
	 z7wdQ35rPGEwqqUxGpnQNT22MBGzs3s7wWii+30ojseEBWOGzvDIEOy6fV48qWm8xDdDW
	 laU164DW+QPGW3+jGo/Yv5xX2ZTtRjBVdMovrc3qQMXSO8kdWA7mAe8xgq/6ZrLPZLbKL
	 0Il7XfZYOFqJ8IPcckzOfzubkAyqty1RjvTte4zV3ChWSd/JStBrEJvspV4cH8aivlQmn
	 dBVf80tytuMzEh7Tu9Wp9sClzYozHUuTwJ3vKDJPb7E2ml7VWfn2YtQCMWzZh05QmwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6Of32U8M+EI7MxXg+Y26TOlsKCYZPmrAPgtlZ5ITcPw=;
	b=AL+vEphkbpO9dKrgDZxbvvprgW2lss2Lau6Uz23EjRI7H91colY+JnnD8dIt6tC14R3X
	 TuI6eNtXyF5ZNSRpyAD62HM0JudDY36qhnRfiRZUWJFMQ9+AksBujK1x7562rXufAfkGl
	 rK1DLLph8jFil0NFJ5u5IUGFNGmYTE0Pqt4kszm48VyWyqNSINgWuyo9REdc5pA/3gfWF
	 1cCrO+pthAWRibkO1RH25/g3bJfRn2K15I/q6B7J81sp4/5udOSVZ34fzWK1cElvpb//M
	 oylw6h6tJsM1shomdzduer/HCd5kT4bj6LxkJsSKQwB1oL+Laa78noNJ20MXYfMSmPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUDhL1S2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EBF606A32F;
	Sat, 19 Dec 2026 16:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUDhL1S2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF841F000D9;
	Sat, 19 Dec 2026 16:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699156;
	bh=6Of32U8M+EI7MxXg+Y26TOlsKCYZPmrAPgtlZ5ITcPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CUDhL1S2TKlvc1/TiJJwBcxVj7G+rpE4VQHzegGHTK9f6CcLkM5qZzV0tQEQPbZJR
	 6uQ1Eh1P7FlpewV0TtVxkHGeAdF0iSrH4XeU31ZvK9LOkfKblm67QcQC3tAJDKtEQD
	 6xyG07ij2B3ANBBdJemWxQNNfAppIFwhSar98OXwTaZ0K/JbExshLTIrt3B/Lc3xty
	 QDIqX4S6zghO7fmSEmU7ZUOPLMh36OOmsFxwcIMvWz2NDlh7xfULSAr+6DccGOhjNO
	 lnRKcRwF4Mcf1DSYES9gorJ+sfn6vlkgDCnBSaiPTQ/uSOGHiGj8YHp7cZBmv6Wm9L
	 MA8z4MxjPWwQw==
From: SJ Park <sj@kernel.org>
To: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Aveline Noir <jm5905938@gmail.com>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yu Zhao <yuzhao@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Barry Song <baohua@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Arijit Desai <arijit.desai@crusoe.ai>
Subject: Re: [PATCH RFC 1/2] mm/damon/paddr: keep the workingset classification on pageout
Date: Sat, 19 Dec 2026 08:52:28 -0800
Message-ID: <20261219165229.104046-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219-psi6-2p-v1-1-4b87777e7d23@crusoe.ai>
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
Content-Transfer-Encoding: 8bit

Hello Arijit,

On Sat, 19 Dec 2026 04:21:40 +0000 Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org> wrote:

> From: Arijit Desai <arijit.desai@crusoe.ai>
> 
> damon_pa_pageout() clears all LRU refs before isolating a folio.
> Under MGLRU this also drops the workingset classification, which
> MADV_PAGEOUT keeps on purpose so that the folio's next swap-in is
> counted in memory PSI.

Nice fincing, thank you for sharing this.

> 
> Move the madvise refs cap into a shared helper,
> folio_pageout_cap_refs(), and use it on both paths.  The classic LRU
> is unchanged.

Seems the code is quite simple.  I feel like it might not deserve a helper for
only two use cases.  How about open-coding it instead?  It could reduce the
size of the change, and also isolate the change into DAMON.

Also, it seems the patch 2 of this series is not really dependent to this
patch.  Could you please separate this patch from the series?  It would also be
helpful for cleaner patches routing.


Thanks,
SJ

[...]
