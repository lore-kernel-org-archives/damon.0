Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662257;
	b=WhQvs9myZBGpFlizU29qbu2xZE26O7IkJtLzaNvK0kF6pIc97S9C0I0MwEh5JvcS8eGh
	 /GjHuGzCNkgbV7EerO6/8faQ1ZGdffcj7IZU7cWRmS3H1Q5SGsMUcWWcntOHGaLevOOLs
	 Bvjz+rCeR3ygyZ47nqrn32u04UKknL59w7syBnu6l7s1Xg3eUzxbn0JxXe0t519KPFBhz
	 g6pFHoFAiGfGyRKhANWQW2zXrJ6QzEzIv3Ws+e7GatyflZTkFrWq+hGf+fkZ9FtJ+OH2e
	 wUdBn5rQL0L/TnP4W9ebF4QNsGv9CHWUbZLzzfJ7gjeqk6MbMh0We5oHASZx+vUhWsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bFEYcK53f6TYWBdyjTDtG0zF1WyOPK2yOWES4DjNAuc=;
	b=P8XR4WIBG/hM0vRh/gl0Okcjq3aYj1CvyB1BnobRs95JFkHcdRkd9HBAFZnWKCs8iZmZ
	 CbNC5MUqfWKBNt5N+Syzf64ZrwMB1nflpet5dIEUyY9bhZ80O6+BkvTRBUlkMOKXPG8Zj
	 ZDuvjT4/ln4U4AwWI6nVkzyLyIkFB8tzGGhnu5rBPm7fdjUUBaoujWy5C3vzhe6uavy3g
	 3UTD5D2vnGJ40kVI68sv27K0joNKHyrMHHEteKWBjIs5BElS/GVfEXGBhVEfvuWWaHss7
	 4f3ZBr0UBQ+VUpM9eou+k41ngQFgINIKwfqEcNGobbawg6D9upIuSCg/TDIdY5T6ZwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nid/OJFk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5153F606A31D
	for <damon@lists.linux.dev>; Mon,  7 Dec 2026 16:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nid/OJFk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23A51F0093B;
	Mon,  7 Dec 2026 16:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662256;
	bh=bFEYcK53f6TYWBdyjTDtG0zF1WyOPK2yOWES4DjNAuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nid/OJFklNz5dVuHHPomepaCCiL24kaDbQteZW56yUpZ4be6lmTPrOSm0igAVd6P9
	 vaNZdUjEBIVOq1sixuZ63QjmRiLPrq5XDdADeax92qM8mrKiDI3V3dTDypAwaEwIqd
	 8o6FGad/SsvFy2/F2HVtr5fo7WqYrv0Bro7mnQtlWCoQO+n23Z4VKFu24KOW33Mz/l
	 jv92/WnIscFkoWcvQrAHHEoDUWJoW6ETJC5m7m3+JF8Fa4H7n+/aDM+9cR9zN1/1sG
	 1jRMyxkG3ZC874FSlApNpJt2owP+1L77QWCmbvptEIfsMbS6KtyBOnljcIwYKOvH4u
	 LQkZWo/LZQYpA==
Message-ID: <sashiko-outbox-254517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH mm-new v2 1/2] mm/damon/core: use pfns covered
 physical addresses for eligible_mem_bp
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261207153830.92070-2-sj@kernel.org>
References: <20261207153830.92070-1-sj@kernel.org>
 <20261207153830.92070-2-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:50:56 +0000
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
- [Low] mm/damon: commit message misnames
  DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
--

commit 45340bbd7001d5e0eb11da5242161ae5fa7fb988
Author: SJ Park <sj@kernel.org>

mm/damon/core: use pfns covered physical addresses for eligible_mem_bp

This commit caps the physical addresses converted in
damos_calc_eligible_bytes() to the maximum range representable by an
unsigned long PFN, avoiding an infinite loop when phys_addr_t is wider
than unsigned long.

> For DAMOS_ELIGIBLE_MEM_BP DAMOS quota goal type,
> damos_calc_eligible_bytes() walks folios of each region.

[Severity: Low]
Should this be DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP instead of
DAMOS_ELIGIBLE_MEM_BP?  The enum value in include/linux/damon.h is
DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153830.9207=
0-1-sj@kernel.org?part=3D1
