Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741789;
	b=dT3DlZEckmH7Vg0EMIVbGEeln5GVgFK30+7VMnRun4Yd6PxEseUzuTCqMY5cEvTBktbC
	 c0ytV5TzO2zjZIwfgG8TtMTBI4glgTkN8Wg1jcWguP8YHxym25wxBXs0o1fQ4vJr5BLCW
	 1Hj51/H2KRrBYVLHYJcndRr69SUhEXak4ZTfq/qVXJhXqILU1405nzTxYyEf4ZAaA3s3n
	 TyeN0AheiBq3OK5vJYpNBtGvL8C0qSpW4DlbmIuZpjMGgPIrLbluzvW/tilYKpXJ9Baio
	 4zpnPjBBu6lakCfN2DtsiKquh1jh+6J4LeBEh2FaSpNqRerO3BkTIE5z4xJqdtyTbhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tCBmxoQr1mep4i87hTRC3bOMmOjOvkJ0WrItBt4mGl4=;
	b=JeBx3VZoJPqaoJZmYBpxv2LYHF0fkljEatSsDVp2BJ1cz/or/d/tbsmDLTSKTpXDYWKq
	 XJsJofoi4voxNONioWxcoGSI2OwGv0GLmygRvDoUdw16WvoYzaPKbh3CgfbCaGfztlL6+
	 2CEwsLkySxrM51vrZTCuK1HFyklZUmEdDQ8Sj35u9bYIkR5Z+we52SjO6T+nmTiftVnZN
	 PyrfLiTA9B0690TZd6tVH1uQtV3+SlHCgWJ26/W1SaJGvsQJY4W2xdZpu/1GRVfo+IOhh
	 nb9+0+TUG6C05c2ZliaHz1yW6SGTPkFxjda2WyS7ULw/HzsIVHStBOAQpFiHtLIVPyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jo04Fjon;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED94606A32D;
	Tue,  8 Dec 2026 14:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jo04Fjon
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFDDB1F0092B;
	Tue,  8 Dec 2026 14:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741789;
	bh=tCBmxoQr1mep4i87hTRC3bOMmOjOvkJ0WrItBt4mGl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jo04FjonkAgcc/4v/cq9l3yc7z44jycq1IXb74hIw9VZbWwwjw+PdGYjwtsLyksdt
	 dw0M6IAeLwp/u+2rV6NczF7W1dFUR7bTztThvZyroal/lyc8ruQX7NHZB0JGJrDus8
	 4DG2zhYxehcLZaLB69hqM+D2qwYkeGCld0SSAjTpe+Uw7k1tQ550eNf7JLTkE821c6
	 6sBf4COCxEvtqX54GJPm2mD33oxtwI0SQlsnbPBk3ehKvw9UvugEFReALBW3FA3jpH
	 VFZVXOa+yle2BmpDyTA1+ikKIjXWeJTqDy80pRlJyzuLU2MYd6F75bpppI/MwC4yDa
	 o0sBkEHMmkUhw==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Tue,  8 Dec 2026 06:56:21 -0800
Message-ID: <20261208145621.94875-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2428efea-59d9-4801-abee-a1d3cda6a354@kylinos.cn>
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

On Tue, 8 Dec 2026 15:09:46 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi sashiko,
> 
> Thanks for the review.  My thoughts on the three points below.
> 
> On Tue, Dec 8 2026 at 2:41:38 AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [Medium] selftests/damon: pass_wss_estimation() masks crashes and
> >   prior fails as skip
> > - [Low] selftests/damon: pass_wss_estimation() swallows kdamonds.stop()
> >   failure
> > - [Low] selftests/damon: 40-snapshot skip check breaks stable backport
> >   to b5906f5f7359
> [...]
> > 
> > [Severity: Low]
> > Will backporting this to stable trees without 57525e596bdb
> > ("selftests/damon/wss_estimation: ensure number of collected wss") cause
> > passing test runs to skip unconditionally?
> 
> Thanks for pointing it out.  The 40-snapshot invariant and the repeat
> mode came with 57525e596bdb, so I'll retarget Fixes: to it in v3.

But the Out of index access crash can happen before 57525e596bdb, right?  I
think the original Fixes: is correct.  If needed, we could help backporting.

> 
> [...]
> 
> > [Severity: Medium]
> > Should an early exit from repeat-mode access_memory fail the test rather
> > than skip it?
> 
> I would like to keep the skip here, unless SJ prefers otherwise.  As he
> pointed out on v1 [1], an early exit of the target does not mean DAMON
> is broken, and he suggested skipping when fewer than 40 snapshots were
> collected.  It is true that access_memory in repeat mode never exits on
> its own, so an early exit is most likely an environment issue such as an
> OOM kill rather than a DAMON failure, and reporting it as a test failure
> would be misleading.

I agree.

> 
> > In repeat mode, access_memory loops forever and never exits normally, so
> > collecting fewer than 40 snapshots only happens on abnormal termination
> > (such as an out-of-memory kill or a crash) rather than a missing
> > prerequisite.  Exiting with ksft_skip here also masks earlier failures
> > in main(): if estimation fails for 10 through 80 MiB and access_memory
> > dies at 160 MiB, the whole test is reported as skipped instead of
> > failed.
> 
> The masking of earlier failures in main() is a fair point.  I see it as
> a design question rather than a bug, though: main() only fails when
> every working set size fails, so a skip after earlier sizes have failed
> does hide that.  I kept the skip as SJ suggested on v1, but I would
> rather leave this to him.  I can make pass_wss_estimation() return a
> third state so that main() can still fail in that case, if he thinks it
> is worth it.

We are testing DAMON, not access_memory.  I think skip is correct.

> 
> > [Severity: Low]
> > Does the early-exit path swallow a kdamonds.stop() failure by still
> > exiting with ksft_skip?
> > 
> > Stopping an already-stopped kdamond succeeds in
> > damon_sysfs_turn_damon_off(), so a non-None error from kdamonds.stop()
> > indicates a real failure.  Moving the len(wss_collected) < 40 check
> > below proc.terminate() and the existing kdamonds.stop() check avoids
> > both hiding stop errors and duplicating the cleanup code.
> 
> Agreed.  I'll move the len(wss_collected) < 40 check below
> proc.terminate() and the existing kdamonds.stop() check, so a stop error
> is still reported as a failure and the cleanup is not duplicated.

Sounds good.  Looking forward to the next revision.

> 
> [1] https://lore.kernel.org/all/20261206185248.86941-1-sj@kernel.org/
> 
> Thanks,
> Enze
> 


Thanks,
SJ
