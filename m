Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311193;
	b=FoM15SFyhduyZTzyaC64h6xdxP3/S5e/LP2qZrlOwfDJKapDkGgU/Yz7DT9OiH8KgHnU
	 a4V3aKssQp5u7X4QaSXciQfOmdtPgPgM/WWCQT9rwCBFis/qVfD24OrgJ5/NAxEh2oyqO
	 A4Ak2f+I0+zwOlZ+KYha7CKwAPXGh1LCdxmOAzv9Y87CnUo45GPNRU8uTxuy5DhJBREnn
	 D9hS8er3nZgE5WdC57V4oBtnr0E08LfvxMz5x55dAh7VvfipvWcM7Gat6QTB+bjNhD6fo
	 E86rUqOssMAF8Z8cP2EUTWnU3AaVeCD1mQ+/tnPKy/qUvejtBmvGmHyPF3x9GoZ/tag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aa3IGw18Y9hCzq9PKWLFg96ZuZcYLo+PZneSD3C28OQ=;
	b=DBo24hkGV31+8rHyXKoYQNNygmY3/2PjFwJxV3uRcSUTcTPRI7kWDYJY2q28lEMNIS1j
	 0gg0r+PaEdlLcDGYox06kD91YmZsJx4OCnJlfQXt5zF0pDYZpHqvq14ORlf2VyEtKZigE
	 nsNJJfstkmpGMnqSKHHk0PaM8LViwDGIQrbWSiFKfieqtUjY/QWsScNmW3zLKQpotomW+
	 0dxdfG5fRsHrqOcjdEoQR0VgpMlKOUdg9vHgf+eB2yriEpaYs3bFE6p69ISF5FP9BXRCg
	 /C+HNQoyTO9sk/3jjNVs8cIOekKG0COeIUuTaXZLib+4RJyujQfebidJT3S1MK1Ga5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcJLe2oV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28262606A32D
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcJLe2oV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D40B1F000C1;
	Thu,  3 Dec 2026 15:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311192;
	bh=aa3IGw18Y9hCzq9PKWLFg96ZuZcYLo+PZneSD3C28OQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hcJLe2oVFM4Gtkfy+vQ/tweYbvWI09mInZc1FNXP/cAFIvb0urktCdluCeIBqRPNT
	 2zHXOo3BZ/TRP4R1sDnGrtooSf8yW9eu9c7Tqi+Rb54dq6ZONEM5PXVnwCFdSnUP0C
	 PslN8zohrZ/KyBbL077ZLzn2d74S3xR7R3GS/RzNWZXW0UxghtvAsJG3yfETI6pBCn
	 XHYa6rcyVky/H3WCgb3dNjSQ2ALhc1/U9LzJF6aWHWq5zZnjZB4vOpETaUoCrP9koo
	 xcC1zrBgrM6uPQivKHx6h+xctbXibFUZB6xVx0xcD6XzFltG71ojqlWZK2Stxn/Ige
	 i5zxluNnL7SNA==
Message-ID: <sashiko-outbox-248095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] mm/damon/tests/core-kunit: drop
 apply_scheme()-internal filter tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Brendan Higgins" <brendan.higgins@linux.dev>, "David Gow" <davidgow@davidgow.net>, damon@lists.linux.dev, kunit-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261203150821.730276-2-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
 <20261203150821.730276-2-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:19:51 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: inaccurate changelog and lost damos_core_filter_out()
  test coverage
--

commit 883df66be28904c403ef8497729b0e102d93b4f3
Author: SJ Park <sj@kernel.org>

> mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
>
> Two kunit tests that were introduced by commit 1c3352282063
> ("mm/damon/tests/core-kunit: test the size charged for a filter-trimmed
> region"), damos_test_apply_scheme_filter{ed_sz,_sz_unchanged}(), are
> arguably doing duplicated tests.  Those are testing core filter
> functionality in damos_apply_scheme(), only because the filters are
> applied in damos_apply_scheme().  But the core filter functionality is
> already tested by damos_test_filter_out().  Remove the duplicated tests.
>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
Does removing these two tests drop all KUnit coverage for
damos_core_filter_out() rather than removing duplicates?

damos_test_filter_out() only calls damos_filter_match() on a single
DAMOS_FILTER_TYPE_ADDR filter and never invokes damos_core_filter_out().
Dropping these tests leaves core filter evaluation (allow/reject,
default reject, multi-filter trimming) and size accounting untested.

The changelog also omits that the follow-up commit "mm/damon/core: apply
damos core filter in __damos_valid_target()" moves
damos_core_filter_out() out of damos_apply_scheme(), which is why the
tests cannot stay as written.

Updating the changelog and migrating the tests to cover
damos_core_filter_out() or __damos_valid_target() would keep coverage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203150821.7302=
76-1-sj@kernel.org?part=3D1
