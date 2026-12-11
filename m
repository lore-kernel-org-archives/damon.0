Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005756;
	b=2sWEzcpPr4v8nvreYgTAPCgQZbwWGvvCD8RurRQTXmelDPbw6Ga5rmjsVzQr1wY6in44
	 Y2FGDYwhBzuopVBWPgIJwoZIJkbswRcqYx3RlNB/Xw/u+kWaI/sV4q4BC5PixRID+67IS
	 vbpxRCQF/vrZ8+W1EndOeiVV/oH98mkPXaC6QNSrAu4/KViKscmnWygvfQCDCx5QZNIRu
	 8u2MUeWH8AWp9aNDzi9lInDtZ9qQb8k/Rc3wvV/22fkU7k59u9RbF9Mh7WjU5DEubPWCS
	 9VRGGhkpd8K4fIrfJx1JQj2hyUIup+y5qzNxjLZR/L9f4+CVDDMZhs8T5+GAQKLqMSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SqH7mWubPn0gLCj2cvhZJBkEWEZ8TiSY5I+P3iedMhU=;
	b=ei8iquEfWwrlxBHYuCfPbEXLj4mdwBIXfpermGCJBCVzYNzbX5ZovkO7ljRkgjtAPe5N
	 cJ5URzoAl43W1cDYSt3fe74MXDK1XvRl231aNSWFT9SOUcj+92Oc7qfLwnhaizc+wPeFC
	 K3N05UxsegyuWAtewg4gXSwT12qPW74gHo//4ar3eBx06BbxOGK/qgjiUjSY6j4Twf7e6
	 gJQtX5qzxWK/OS3Q0B1mLUAGAZHnWP9NM1rIBQbj3nNqcgC4bsIEKD4kGib49dKp7duON
	 +3dr9jVrb86kGHgAkYltsBSyk5vAnrgltEssHW2uLC0gQ94eTr6V3Fe6gPf6h+WPALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpDNpJ6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C195606A32F
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 16:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpDNpJ6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42801F01563;
	Fri, 11 Dec 2026 16:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005755;
	bh=SqH7mWubPn0gLCj2cvhZJBkEWEZ8TiSY5I+P3iedMhU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TpDNpJ6BTbb1HNxP2ZMA+sdwF+uHZPARNbeYezVYIHNet6zAeCHcYR+pbH4SSa9kD
	 8zrpaeyhQXjCoGHzelDEBAKivTvE9H+zA4ypQjKL8CDhB4Jr3mTih7sRTLKodvGSQX
	 GJtDs5OXUwM/QN2FiburlqHe7T/+hQM6qN+vL1gwYstBkOqCZKKkkntQ2PNIVww1Rw
	 WAw/EQ7NMbqTaYBKGyqJJubOiY2ctXoydGGxLqHF98StE7x5fXfBUaoFJI5qzDBaaK
	 MjWPpukBj8e3etLv+DtfDSVXXsYv2AlfX3CcJtnKJGxUd+aTYHFatp4+zyfKqnpKQJ
	 rPIIeZYZkMNqQ==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Fri, 11 Dec 2026 08:15:48 -0800
Message-ID: <20261211161549.95682-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211072250.206907-1-bxrrosbusiness@gmail.com>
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

On Fri, 11 Dec 2026 07:22:48 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> On Thu, 10 Dec 2026 17:49:18 -0800 SJ Park <sj@kernel.org> wrote:
> 
> [...]
> > So increasing masim's working set size in proportion to the system memory or
> > STLB could be one of options to make the tes more reliable.
> 
> The STLB is probably the better guide: even on this CPU the reach is
> 2 GiB on P-cores and 4 GiB on E-cores (per CPUID).
> 
> [...]
> > Could you elaborate what exactly you are trying to do about it, and why?
> 
> For vaddr i would clear the accessed bits as
> set_pgidle does, then call flush_tlb_mm() once per target mm per
> sampling interval, outside the page table locks.  Like any prep, it
> would only run when the user asks for it.
> 
> Without a flush, a hot set that fits in the STLB looks idle: THP up
> to ~2 GiB here, and 4 KiB too, since x86 ptep_clear_flush_young()
> does not flush.
> 
> Flushing per region would be costly.  On x86 a 2 MiB flush exceeds
> tlb_single_page_flush_ceiling and flushes the whole mm (my first mail
> wrongly said "the range").  In a worst-case test (6 threads, 1000
> regions, 8 vCPU VM) per-region flushing cost ~10 points of
> throughput, and one flush per mm per sample ~2 (n=2).
> 
> I have a prototype on damon/next.  With it, 16 MiB of THP goes from
> 0/20 to 20/20 and 4 MiB of 4 KiB pages from 0/20 to 19.9/20, with
> about one flush per sampling interval.
> 
> Is this what you had in mind for DAMON_PREP_SET_FLUSH_PGIDLE?  If so,
> I can send it as an RFC.

Sounds good.  But, could you share more high level "why"?  It is a question
similar to what I asked to people previously suggested this kind of change.
What is the real problem that you want to fix?  Just DAMON selftest reliance?
Or, do you have some real issues?


Thanks,
SJ

[...]
