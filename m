Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052771;
	b=bU0aKO+GwXkfdmHYDbBcrvFyjWxZ0LknWaJhyV5zPSU9BQ7l09NE15YqktcRRbg/ua6O
	 AAwXIrjvgUgfrO9ylUmcYs2vskGOT9P0x2b/fTBnU+vDjj4hAl0YO3fjEgUn/ZFrFHWwS
	 C7Cmp2eVaCAZevGq4sw+hGe1wkjkAME+bRabGccu09XfGpIVbMN1Ngx/2CZH75Lhvqz4A
	 FDfqbpmhATZdEWtyOsSh2TOg7H3en8aki/i/dyk4v+kZnkTKXEks+rN2UfPx2nSEp9mmI
	 SGnJkryPTMYHqsNAJRZ74pNI4Kty/EqMIPWcJkKEvpmFpciflJmpSCO+Fwj3nmmVf1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Lt+LgT283Xz+6cP+Vx/30utpPjlEYcNqoGnUcEvY5Z8=;
	b=mVFvdiPKGENE8nhpgZXBHEvXpZIvwSydwh54CpRvTzLl1xSphbjeMMOgB7Jd5PCjCdw3
	 ezWCRvIY3F8xF9ntopAvBxxfYKxDnpL6fDPfVGJ+M1qnlnTD5B+63FsZuulX6/TWdAlOq
	 iCUx/7Ud18pXZ+clo4RTS1c+RS5qO2ktlB18ZDUj/MX5uOXe+7ZqnmGngzt6jQ+l+f1n9
	 +h1XMAMyo2LkJKqNvjdiUJMzKEJI7ZDZGHPr9b8yiY+1+msF3oEygSc40crm8NMQkmCr2
	 f1RAkY5zrWaGcMK+h2p1vbHNZcvwpZAYBNl3k4WfonRwJ5nEBHndIRVnUD1c1fABpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqFNtxO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35460606A33A
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 15:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqFNtxO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7D71F00897;
	Mon, 30 Nov 2026 15:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052770;
	bh=Lt+LgT283Xz+6cP+Vx/30utpPjlEYcNqoGnUcEvY5Z8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aqFNtxO62Go1ndsFctUR3aGMlxqXg5vHQ8bfR7nWpt05usU7pF9xFwUwtw5ZGvnAl
	 Ct8hd1VbwKLHKu6h6x9qhYvA4WqVAcjb/H575fDcjdEpmIbIWRfew4SdtBFw8YCckq
	 0JxU+n+GZMHGxgN/yicWnhWwbbtEe7/MgvqbUYPtRIm3sG9DDDtAHRvrOh4IxvW8/X
	 8ylF6Cv7ArM6U6HTmk0D/OzBCVWUvgXDSxgBRi7nxczrrVDlK/caStJCHj+xNimjbd
	 cxS5otXxBjuwp3+3A/pBeTrJEbAJGPqfD/f9Vo3Z2EJ+8RUY8MYtZl9h4dEpTl4kAK
	 UuE/5xqtpLwXA==
Message-ID: <sashiko-outbox-241501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] Revert "mm/damon/tests/core-kunit: test the
 size charged for a filter-trimmed region"
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Brendan Higgins" <brendan.higgins@linux.dev>, "David
 Gow" <davidgow@davidgow.net>, damon@lists.linux.dev, kunit-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261130152242.90137-2-sj@kernel.org>
References: <20261130152242.90137-1-sj@kernel.org>
 <20261130152242.90137-2-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:32:49 +0000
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
- [Low] mm/damon: revert removes quota KUnit test
  damos_test_apply_scheme_quota_sz()
--

commit 4862262ff70f1be1e1a5ee23327f2295ebc0c57d
Author: SJ Park <sj@kernel.org>

Revert "mm/damon/tests/core-kunit: test the size charged for a filter-trimm=
ed region"

This commit reverts 1c3352282063 ("mm/damon/tests/core-kunit: test the size
charged for a filter-trimmed region"), removing its KUnit test cases from
mm/damon/tests/core-kunit.h.

> diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> index 73c3bd6a96125..5244ac0ffc285 100644
> --- a/mm/damon/tests/core-kunit.h
> +++ b/mm/damon/tests/core-kunit.h

[ ... ]

> @@ -2780,9 +2467,6 @@ static struct kunit_case damon_test_cases[] =3D {
>  	KUNIT_CASE(damos_test_age_ms_filter_is_core),
>  	KUNIT_CASE(damos_test_age_ms_filter_interval_changes),
>  	KUNIT_CASE(damos_test_filter_out),
> -	KUNIT_CASE(damos_test_apply_scheme_filtered_sz),
> -	KUNIT_CASE(damos_test_apply_scheme_filter_sz_unchanged),
> -	KUNIT_CASE(damos_test_apply_scheme_quota_sz),

[Severity: Low]
Does reverting 1c3352282063 ("mm/damon/tests/core-kunit: test the size
charged for a filter-trimmed region") in full also drop
damos_test_apply_scheme_quota_sz(), which does not test core filters?

The commit message says 1c3352282063 ("mm/damon/tests/core-kunit: test
the size charged for a filter-trimmed region") added two tests that
duplicate damos_test_filter_out(), but it added three.  The third test,
damos_test_apply_scheme_quota_sz(), uses no filters and instead tests
damos_apply_scheme() when c->ops.apply_scheme is NULL, when quota.esz
splits a region, and when the remaining quota is smaller than a region,
none of which damos_test_filter_out() covers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130152242.9013=
7-1-sj@kernel.org?part=3D1
