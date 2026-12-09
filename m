Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827224;
	b=T0gv0nZdEP66vYfgvucxpPvoHsTW37g3dvKK/vj8nkeZLXIafKQnIDSWbAPy6CiNt2Ra
	 LYHxtOj7HJu9Ju8iZwHnjp0c3A805+8E7XnyStkqVFh2gM67inkBxR6GM6900xsaY5Bkz
	 a5iU/RTCcl5hxpI1xn4QdPvNiQJLoWZIRnUTyTl7evKg2QmCv0/ebLCJFXNdp8RYgjkdO
	 fZQb+b2Qrh0o2+AcCHL5DnKoXHENdFs2hItgNDEj3zxMNZE1iibk6ImkSs7rkEqWdoU5P
	 8O3jST6gs949Yv/SnQzhC1CaaiCXp4E/GGqUjZEsvHTbetIyT6PSRqBWuYGxDkZQU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eC9+exNWvIQs4apFO3YnDordvVCwOd0apRilGO6HFfQ=;
	b=X5SK0IRrEK+Mu3J5VPTgPTBv9hFBKQSJxnH6gDJuAAeB1sWsyazcz5J0thsFtV74coPY
	 5CdM45Dv45/1tK/B1XcL8Rtgh7QWfgfLJcVQm3IX3vwOkyVxcQ6HwS/36dL9m66JRQ/6u
	 t9tNhCIAbua2fZCTSZGJpGI4HXNrIZTWX3CBYDBYVn/gqP8JhLjhra9RnGzA9uBoDop3R
	 0fgutigzlttGkgzR4CScZtMiWaAD8EomQ3wN8socsNa6uua5EqhsoOMSisO9fJ5yewTbq
	 DMG7k8JV59Wg+O48JTqGoNEIzYFmeLdUlHMZs4swS0MUC8iVYM4NIVwroKXyU2fpKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+z2uxMg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4641C60A262F
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 14:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+z2uxMg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55161F00ACE;
	Wed,  9 Dec 2026 14:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827223;
	bh=eC9+exNWvIQs4apFO3YnDordvVCwOd0apRilGO6HFfQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X+z2uxMgwCgq2JPrzyZwW6WNmB0F3cY15fTmi4WFP2YjXYjqTZFWSZ0OF1jupS1Sq
	 2tKKdeM3FChN9CQdsYvN7of2Kzhl/yFM0TGTorf6IWMF/4VwYijQlp3cctrqX0EvR/
	 IF+o1IY0oFrhS0c2lWjA3Skz5x0ZSlJbfV66bbzPgAR+Z6W/6jYVx0CWvjNWttO/pf
	 JBEVTTqs4XJbm/Vvddx5sBG053jcWuVFrTT8pVtUN6bkU7C3HjxGSaVOOaY+3T4CP5
	 8o9034lt+FC3ChP07ziXysHMOTTtkf8a5zekzMpM92L3C/0As8LoijmlWoEa5HhcrX
	 YxxP6wie0oxqA==
Message-ID: <sashiko-outbox-258947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns
 covered address from damon_pa_phys_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:40:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: Cc: stable # 7.4.x tag omits affected 6.18.x through
  7.3.x trees
--

commit 26b67469af11897a28702fe3171898c339b4eb01
Author: SJ Park <sj@kernel.org>

> mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
>
> DAMOS action handling functions for the physical address space, such as
> damon_pa_pageout(), walks folios of the given region.  The walk start
> and end addresses are calculated entirely in the phys_addr_t.  To
> retrieve the folio in the loop, it converts the current walking address
> to pfn.  To advance to the next folio, the pfn is again converted to the
> physical address.
>
> In some systems, phys_addr_t and pfn may have different types.  For
> example, in 32bit systems having Physical Address Extension, phys_addr_t
> is 64 bits while pfns use 32bits (unsigned long).  In such systems,
> converting a high physical address to pfn may lose some information. The
> physical address that is converted back from the information-loss pfn
> could be lower than the original address.
>
> As a result, the walk loop can continue infinitely.  The user impact is
> bad.  From the user's perspective, DAMON stops doing the expected work.
> The kdamond fully consumes the assigned CPU.  The kdamond does not
> respond to any user request.  Users cannot stop the infinite loop, until
> the system is rebooted.  The issue is not likely to happen on real
> usages. The real users would not set such extremely high address
> regions, and test their setup before deploying to the production.
>
> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.
>
> Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4=
f5b
> Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions=
 except STAT")
> Cc: <stable@vger.kernel.org> # 7.4.x
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
Should the stable tag specify # 6.18.x instead of # 7.4.x?

The cited fixes ac733f921d4f ("mm/damon/paddr: respect folio end for
DAMOS_STAT") and 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS
actions except STAT") are tagged for stable backporting to 6.14.x and
6.15.x.

damon_pa_phys_addr() and 64-bit phys_addr_t walks entered v6.18 in commit
d8096848e73e ("mm/damon/paddr: support addr_unit for access monitoring").
Tagging # 7.4.x restricts automatic backports to 7.4.x and later, leaving
6.18.x through 7.3.x stable trees exposed to the kdamond infinite loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142639.8720=
2-1-sj@kernel.org?part=3D2
