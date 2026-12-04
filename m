Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371574;
	b=WkMDjMWmb0HlH8vmWmC1XQLq8mCYhnny83vtBWKs/XJiTDk56flLVOLpsxOIyDaUsGd3
	 vy60SSCPBoPsl8/BbvGply3VfkWRo/aUMyvOgWx7Wd4egK1LimaBDOKn1ljAuuHnZYoKz
	 mlf8To3Bjj8/DO0RhtSwR2MD4IHGPdBvlHpnjKyCLcergyuMxEm1qhDTp44waYXJLfxey
	 ksh6+6ya3D47vuDitUYjfT4o7UOh4owQXrkrXNN6VLmJfjQ6iMt0TIgNUtLif8nlkqD3P
	 srimm//gk2IiiE2CQa4Q1Qzfoxd21ElmC7HBz9mJIQiDHqILZjQLDPzCNpBx1DJby2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=m6k4cLSTs4DfWnq3rBC/cpoSaFXHO8optgL0VeJ6l00=;
	b=oTgsK9VsOnhp1B9qI1R0Nu2zST1lHeYb8tRNVQKUjsNsld24K9jebFWZmkjtYtIS148o
	 cxE7HPtpUdCfIr8Pbln/HTc3zNg443By0rWzJS1LWGoCM6cipK8Ixvsxmx428lflaNnVS
	 PYAncCJRxKITofnZ6gXjfx4s3yykSnnb3zMlQz0oMXl8fSK3GmN/OLJ6umq3htQaShGgA
	 LQJAXiQYbTm7ewG8nnDBKjMJoyw21a9AaWe9JAYvQYh8G0AU7hbDltXWuBDX+q9tzp/lu
	 /+f5rCGQB2lWkUCtbtRRLc06FBkQ/vidb4G0bGzsdo/+Layk87GXYg2u8dUk2FQtj3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGS6Jfcx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AA9606A322
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 08:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGS6Jfcx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67DF71F000CE;
	Fri,  4 Dec 2026 08:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371573;
	bh=m6k4cLSTs4DfWnq3rBC/cpoSaFXHO8optgL0VeJ6l00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AGS6Jfcxhq7VFzzmZp50sKJxFpR9/7Q5b6n5tpswUA6M0eUL+FZu4efybHrss7qcr
	 iJvmhVBnWS54Oa9KsqKhsAzbnDcA8f9J2Fg+b1ZSkCS/BMn4v2aI990CJcKn034ncY
	 2e3pGKfIvZrD57+ZWqURhr+5SKWytGWFsvsFeairTZoQbXWT6o3bQVn+QuEJC2UNdn
	 uAlumqRvty4ES6mrnGRL4Wj0C5KexXKRj1S8QyJiI0jx7Zff+XVzz7oFJbmLMkuV0o
	 IfceCyIFi5ZnRRdlGl8ETRiN9kKmWI6VE81ZDf3JWYKw+WLmFWkc59gNLJ4WTFmr04
	 VgK3HH4AYb+kg==
Message-ID: <sashiko-outbox-249367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/damon/sysfs.sh: fix typos in test messages
Reply-To: sashiko-reviews@lists.linux.dev
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>, "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com>
References: <CADE88ABCCD135D3+20261204080240.374858-1-zhaozhengzhuo@uniontech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:06:13 +0000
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
- [Low] selftests/damon: Fixes trailer subject missing trailing slash
--

commit ef3314382acad2c1418085f0e9edd8f47833b3f1
Author: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

> selftests/damon/sysfs.sh: fix typos in test messages
>
> Fix typos in the DAMON sysfs selftest failure messages:
>
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
>
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
>
> No functional change.
>
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

[Severity: Low]
The Fixes tag subject is missing the trailing slash from commit
e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for
admin/reports/"), which causes checkpatch.pl to report a subject
mismatch.  Should this be:

  Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports/")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CADE88ABCCD135D3+20=
261204080240.374858-1-zhaozhengzhuo@uniontech.com?part=3D1
