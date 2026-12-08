Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742476;
	b=x49KNnO634I1eAqYvi4VzT/2s1L11MsrUDO0JPPPX/GZo4B5WNXcwBG3KshtDoanQTrX
	 445whDDVzCCLmBKqLZVN94jKp7wHqrghpc5wSIdFdCdOA46ujLUDcbqRhfBtzrdxEB9b9
	 dEEzVau04pEWvEZJGjWE2T7JKC7KEZHJyRE2uUxqkaXdZKcSMnnH1+pKAUGQHfFEs8wgo
	 yLS7jfuOMsrn8xLtz8jwtFjwojPZwf/17BuOe/VPnLFBoNUMw9l7nZp0QGXsf8+rUjrfp
	 kdOMnJAyDvtOenRtZZFoNkqc+aj4qU9U0J+hyiiiKVN5QcdG3Jt6UCClionw6PpECcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/N2awOQRlhULcp7kUCtromAAmqFqdEv2xmESlnEClEs=;
	b=f5H7YxRNUvnDFOohu/vtB1sF4Gub3mKwKDk4Ge3ging1jhxl68RaDUmuwBmd4kvXDNJW
	 CI48D2G9aP5QstuLCUe4PKLIeyUqpbh6piTtUw7GhXmLWKxb2EwXsGULHZCYBYUjE5WRY
	 /YlxmFvpBtUBCjx12IZ/l8ll7fva5kb3IUilewvqkX6KN48oZdkQtiAW9Gc1yF8qSqiMs
	 6+LAQHMmRdsFs+LdMqsAmOwslo2tLagII7gPJ6hlGF0/XNoPqVqfejzZsEYPwE1OXtt3m
	 79fP0WXyT9gAJ7pocMiq0JcOfaZQz+WooSNitdKzwA/aUDHJbVhLRpONbVDh+ypNLvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdwHXt72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F0A606A31D;
	Tue,  8 Dec 2026 15:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdwHXt72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F4E1F00936;
	Tue,  8 Dec 2026 15:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742475;
	bh=/N2awOQRlhULcp7kUCtromAAmqFqdEv2xmESlnEClEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hdwHXt72clZSRc8IRX9LNVRXLsfLIx0ApdYJKfA63GMW99iRWyCC9J+C7Qz0SHJgO
	 96kyrzovEgnCGp0B4XFHz4eptGbd6Z9DyyUQY9UmaX7iegPz1Yl089GTBUFGt94r3a
	 GUgN2FrIni9RmKRm+Kr/iqaP02ENdLP/asYZvbWL5ZstfH+waERVrPe21JGD0mSAbj
	 FExs5g1RSMAwZOiDkXZKS6EF2C44kdApx3546bhQ4nQnpw1DOuKbDJbYDZ1EqUKh2U
	 8IZJJFE17aDe/IQgOB/bB9WKcVg4t/X3TOlMMw0/IWRXc+mWijiRG0YsL7rvjXmNtE
	 APEBsaeUyfNYQ==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Tue,  8 Dec 2026 07:07:48 -0800
Message-ID: <20261208150748.95088-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2f96f0ea-07db-4019-9107-cb278e2a4c5f@kylinos.cn>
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

On Tue, 8 Dec 2026 19:06:52 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi sashiko,
> 
> On Tue, Dec 8 2026 at 2:39:33 AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Low] selftests/damon: missing kdamonds.stop() on skip exit path in
> >   main()
> > - [Low] selftests/damon: early exit during sleep bypasses stats None
> >   skip in main()
> [...]
> > 
> > [Severity: Low]
> > Should this skip path call kdamonds.stop() before exiting?
> > 
> > Until proc.poll() reaps access_memory, damon_va_target_valid() still sees
> > the zombie via get_pid_task(), so kdamond can still be sleeping in
> > kdamond_usleep() when main() exits.  If the next test writes nr_kdamonds
> > before teardown finishes, damon_sysfs_kdamonds_add_dirs() returns -EBUSY.
> > 
> > Calling kdamonds.stop() synchronously waits for kdamond via
> > __damon_stop() -> kthread_stop_put() and is a safe no-op if kdamond has
> > already exited.
> > 
> >>      nr_tried_stats = [s.stats.nr_tried for s in schemes]
> >>      if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
> >>          print('scheme(s) are not tried')
> 
> It seems to me that it is not needed.  The loop only exits once
> proc.poll() has reaped access_memory, so kdamond stops on its own -- SJ
> said as much on v1 [1], since this is vaddr mode.  This test never calls
> kdamonds.stop() on any of its exit paths, so the skip path isn't doing
> anything new here.

I now think we should call kdamonds.stop() to avoid next test getting -EBUSY,
as Sashiko mentioned.  But that's not necessarily a part of this patch.  Let's
keep this patch as-is.  I will separately add kdamonds.stop().

> 
> > 
> > [Severity: Low]
> > Can an early access_memory exit during time.sleep(0.1) still bypass the
> > s.stats is None check and fail with exit(1)?
> > 
> > If access_memory is alive at the first proc.poll() and exits during the
> > 100 ms sleep, it stays an unreaped zombie until the next iteration.
> > kdamond remains running and update_schemes_stats() populates s.stats with
> > nr_tried set to 0, since age=[2, 2**64 - 1] needs at least 200 ms.
> > 
> > On the next iteration proc.poll() exits the loop, s.stats is not None, and
> > the nr_tried == 0 check fails the test instead of skipping.  Polling proc
> > after time.sleep(0.1) before update_schemes_stats(), or checking
> > proc.returncode != 0, would catch early exits during the sleep as well.
> > 
> 
> You're right, that window exists.  If access_memory dies during the
> first sleep, the zombie keeps the target valid, so
> update_schemes_stats() still succeeds and fills s.stats with nr_tried ==
> 0 -- and the test fails instead of skipping.  That said, this patch is
> only meant to fix the crash, and the nr_tried == 0 check was already
> there and is a real failure signal. Checking proc.returncode would cover
> this window, but that would tie the skip to access_memory again, which
> SJ asked to avoid on v1.  SJ, WDYT?

Let's keep this as-is.  We don't need to make this too complicated for such a
corner case.

> 
> [1] https://lore.kernel.org/all/20261206190025.87138-1-sj@kernel.org/
> 
> Thanks,
> Enze
> 


Thanks,
SJ
