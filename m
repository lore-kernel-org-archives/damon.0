Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863061;
	b=yH9JWaPLCyCqNvJoqyPp4ircfKFL3YhZAeMb66kEmgk7jbavSpBv7VwMC9CflCYw7JEl
	 emSCxxcCHSDnVJ0fv3UKAu9nHB4eEnkDjJTLUZssWnqZPJ4ptNOJaAr3PjvLL0HHG7c3n
	 S9jQ6rJ7x2ahtEE+SeeAM/nn334zpps8bH9TK5lhYyi0TXyWMhQaQBH+1EXyYZ44cXDCh
	 Uj+/t1ofcdms9UNOQwKZL4VE4jHD9P6IhmE7CqBM18ZNmf56zenFBlV2YpHIwvx/eHSH1
	 ink8lUESoSByAxOPGmw+TonwAxyuri1+GkzmGuDgkICOjy/iiA8/Md3JwxeHC53DNyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OVeBN55WjtlogyRT1LdnnO5w/k13GTbNqLc+Fsb9f4c=;
	b=RlAE2l1LkkBJFi78FLJbZ66JA0UZUXQE/YMLLvrj8iwJ973xzPiUN9mxcv63OJpQBf0J
	 ogj+nLgEYTJHv3Lcp7l94DAvP0w2a/93XTt0VmyhfnpepodyH/rvzolIL+Fc7FC8EB+Sl
	 oXKihb0bK87v6jC3tF7QjRPTfs3zp9hlzZXgHy75+iz1wBAtZ9BJYgu5B/1DGK6l10oMr
	 G5inXrDQhpMoFfgwhf1dW+9Ax7oodrUN1tTwRGJ7XS6ohB2fUqgE9086N4ZVv6NcCBoR+
	 gwDkpzXPUTLfoi1GCI1O8dhvpklSqI5YKhVOtI5KRiHovqMVcAjZ9HO2IIpKaTwFoyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wgc5ABFI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3116606A33D;
	Mon, 21 Dec 2026 14:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wgc5ABFI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A90B1F000DC;
	Mon, 21 Dec 2026 14:24:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863060;
	bh=OVeBN55WjtlogyRT1LdnnO5w/k13GTbNqLc+Fsb9f4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wgc5ABFIWC4RUZglthbQO1NHFhalastoeDXZVIAx7kyFUuIY4xDMkvrJn6/+CSbq3
	 d9cDdSos+YQdxs7bPlcBTAKcz5km8RBGkdXyJH1GrO77hWA5tx4Y55DCkIGlUmvust
	 5uXT3CGdFCbeXKLdIb2x5y7bO5UAi68cIO6rCbeSSg22BhrBbU5qidISdyZuEyrdoj
	 zh/2K+Y8Vpwis+iZMNKWvg+aFTeuGLSJxh0bY78PJRt2x6Rb/c/sA7DqnEFn7m0C9v
	 02qYoh/iNrXJtvRQdBtQgimNCq99n9ErIA9CyN4xt6UTynDg/ieO6oYLo5vO2pizoY
	 gbqtIfPuSarmg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn dump fails
Date: Mon, 21 Dec 2026 06:24:07 -0800
Message-ID: <20261221142408.99053-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e4f0099d-24d7-4162-8e1a-20f465d7c301@kylinos.cn>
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

On Mon, 21 Dec 2026 17:06:57 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi sashiko,
> 
> On Mon, Dec 21 2026 at 8:44:45 AM +0000, sashiko-bot@kernel.org wrote:
> [...]
> > [Severity: Low]
> > This fixes a selftest bug where missing drgn caused test failures instead
> > of skips.  Should this include:
> > 
> >   Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sysfs test")
> >   Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON status")
> 
> Oops... They were left out of v2 by mistake.  I'll add them in v3.

I will add those.  No need to post v3.

> 
> [...]
> > [Severity: Medium]
> > Does unconditionally exiting with _damon_sysfs.ksft_skip mask post-commit
> > regressions and json.load() errors as skips?
> > 
> > In sysfs_no_op_commit_break.py, reaching the after-commit
> > dump_damon_status_dict() call means the first dump succeeded, so drgn is
> > working.  If commit() causes kdamond to exit or corrupts DAMON state,
> > returning ksft_skip hides the regression as a skip.
> > 
> > The same applies in sysfs.py, where main() calls assert_ctxs_committed()
> > multiple times after the first dump succeeds.  In both tests,
> > dump_damon_status_dict() also conflates json.load() failures after drgn
> > exits 0 with drgn unavailability.
> > 
> > Only the initial drgn execution failure should skip; subsequent
> > post-commit dumps and json.load() failures should still exit with 1.
> 
> The unconditional skip is intentional, matching what SJ suggested in v1:
> skip on any drgn execution failure.

Yes, I agree.


Thanks,
SJ

[...]
