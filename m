Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694294;
	b=uDmuvcx9qlfIq2P/6G/mmapCrRIAErCdV5NZmZSYy7IQkpm9VqXj3wBQXzzrWx5ztWQG
	 0kDPP5R3Dbdp0sahukLRDSKmkiP+oRU321kwmZuNkkEqkZUCFerSENvhMGwTmEMVf06gK
	 eR5radqwVjVzcs+m7RMt3f1EiRRyxAIWy+J4KPkR3qBioGoUC/FQUZxflKfDOGa7+51u4
	 hkTPehVVL8pFRWFZ0gJ7IgWOp05tePlAlGvlT1nOswJZi8AxnbQixQg1sRui9atBwwZRD
	 5b3mtWdwYFhEMJUMm63tPUz31nCACdybFEqj7Ktm/Kx8kfhckLr8QEha02Ti3lPoHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Da4BpbyRCGZd6V/t7NwzELxq6Qu4y0oXujSZ15Njl4=;
	b=P9JpYvWeQgliqzKKfMwgvCBDx6C/+cF9UCOvuQe1NnBMP7RGrqaYZbEfwI8MnD2cWkdw
	 lNSdFg4K6iO+qvHTNxo2YViEdhqaJH/F04lKO0pr7hKTHkzY2kN8AAzEBOcJ/f+4BiRM6
	 rBf6iI/5QK40jEjduUfGLWuNVJRe4jYhY8pUGSONpOG/lSPaxIk+JZzoegeCvRKZt1lI1
	 JBXRMrldutyWm/R6Ks/m6pLFNFS6lokA2eXpniHi0Eks6UJXP3IpdC9aEcBP1Uu3tgFpq
	 eLz/NG2PIRbjjmKStN0m1PmppepKYHHly4itIyyNhZ7l7RnwAOFgSF88Z5ue5xUtM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf984Tve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85460606A31D
	for <damon@lists.linux.dev>; Tue,  8 Dec 2026 01:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mf984Tve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E37F91F0092B;
	Tue,  8 Dec 2026 01:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694294;
	bh=9Da4BpbyRCGZd6V/t7NwzELxq6Qu4y0oXujSZ15Njl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mf984TveNSus4Tfb/IeP3GHScJ2UTRvBcJ+Vd7g4BjC1sYZRsKFBllSRW5vMVVydB
	 vbn4zlzqUuTBv6Ab04BEu/Hl+R7jDg9Bd3VTaWCib8KbzkpR0zZ1DTPcqZEjlUA9u6
	 3OwrL2va9vFfzyEWKlfTq+owS2WIxf4F7SR4v02tXqm5oYyKUOZimB7JO3v5dvTWmg
	 y0sO122hukD6Lfd9rM3jTpLcVZeAaOaMHazEMgHAlsqr/sL2SWn4zkhmnUKJdaKe3P
	 mbnwDjJQsZaw7wVyI6TX22RNL0eMgh8G+TpQukBXy4Z69VB5aMdaFt6jZ3LQbxMkPe
	 Hh7m1J8bKcOtg==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH mm-new v2 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Mon,  7 Dec 2026 17:44:45 -0800
Message-ID: <20261208014447.94379-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-254554@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 07 Dec 2026 17:10:42 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] mm/damon/paddr: unused memblock.h include and stray
>   paddr-kunit.h edits
> - [Low] mm/damon/paddr: damon_pa_phys_addr() duplicates
>   damon_phys_addr() in core.c
> - [Low] mm/damon: incomplete Fixes trailer omits commit 1613ac9edf38
> --
> 
> commit 6631e0a70e1804eccdb8b79dcad1822c84cf5559
> Author: SJ Park <sj@kernel.org>
> 
> > mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
> >
> > DAMOS action handling functions for the physical address space, such as
> > damon_pa_pageout(), walks folios of the given region.  The walk start
> > and end addresses are calculated entirely in the phys_addr_t.  To
> > retrieve the folio in the loop, it converts the current walking address
> > to pfn.  To advance to the next folio, the pfn is again converted to the
> > physical address.
> >
> > In some systems, phys_addr_t and pfn may have different types.  For
> > example, in 32bit systems having Physical Address Extension, phys_addr_t
> > is 64 bits while pfns use 32bits (unsigned long).  In such systems,
> > converting a high physical address to pfn may lose some information. The
> > physical address that is converted back from the information-loss pfn
> > could be lower than the original address.
> >
> > As a result, the walk loop can continue infinitely.  The user impact is
> > bad.  From the user's perspective, DAMON stops doing the expected work.
> > The kdamond fully consumes the assigned CPU.  The kdamond does not
> > respond to any user request.  Users cannot stop the infinite loop, until
> > the system is rebooted.  The issue is not likely to happen on real
> > usages. The real users would not set such extremely high address
> > regions, and test their setup before deploying to the production.
> >
> > Fix the issue by setting an upper limit of the physical addresses.  The
> > limit is set to the highest address that pfn-based conversion can be
> > done without the information loss.
> >
> > Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
> > Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> > Cc: <stable@vger.kernel.org> # 7.4.x
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> [Severity: Low]
> Commit ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> only changed damon_pa_stat().  The same PFN-based address advancement in
> damon_pa_pageout(), damon_pa_de_activate(), and damon_pa_migrate() was
> introduced by commit 1613ac9edf38 ("mm/damon/paddr: respect folio end for
> DAMOS actions except STAT").  Should this also include:
> 
>   Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")

I was thinking having earliest one is enough.  But, good point.  I will add the
second Fixes: to the next version.

> 
> > diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> > index 4104b8eb76f63..26d29b6c82071 100644
> > --- a/mm/damon/paddr.c
> > +++ b/mm/damon/paddr.c
> > @@ -5,6 +5,7 @@
> >  
> >  #define pr_fmt(fmt) "damon-pa: " fmt
> >  
> > +#include <linux/memblock.h>
> >  #include <linux/mmu_notifier.h>
> >  #include <linux/page_idle.h>
> >  #include <linux/pagemap.h>
> > @@ -19,7 +20,12 @@
> >  static phys_addr_t damon_pa_phys_addr(
> >  		unsigned long addr, unsigned long addr_unit)
> >  {
> > -	return (phys_addr_t)addr * addr_unit;
> > +	phys_addr_t pa;
> > +
> > +	pa = (phys_addr_t)addr * addr_unit;
> > +	if (sizeof(phys_addr_t) != sizeof(unsigned long))
> > +		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
> > +	return pa;
> >  }
> 
> [Severity: Low]
> This isn't a bug, but damon_pa_phys_addr() now duplicates damon_phys_addr()
> added in mm/damon/core.c by commit "mm/damon/core: use pfns covered physical
> addresses for eligible_mem_bp".
> 
> Both files already include mm/damon/ops-common.h.  Could a single shared
> helper live there instead of keeping two copies, unless they are kept
> separate for independent stable backports?

Yes, this is for stable backports.  I will do the dedup as a followup.

> 
> > diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
> > index 547e1b3c989fb..4ebb896608546 100644
> > --- a/mm/damon/tests/paddr-kunit.h
> > +++ b/mm/damon/tests/paddr-kunit.h
> > @@ -13,7 +13,7 @@
> >  static void damon_test_pa_phys_addr(struct kunit *test)
> >  {
> >  	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x1000, 1), 0x1000);
> > -	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x1000), 0x40000000);
> > +	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x100), 0x4000000);
> >  }
> >  
> >  static void damon_test_pa_core_addr(struct kunit *test)
> > @@ -33,6 +33,7 @@ static void damon_test_pa_addr_over_4g(struct kunit *test)
> >  
> >  	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(addr, addr_unit), pa);
> >  	KUNIT_EXPECT_EQ(test, damon_pa_core_addr(pa, addr_unit), addr);
> > +
> >  #else
> >  	kunit_skip(test, "phys_addr_t is 32-bit");
> >  #endif
> 
> [Severity: Low]
> Are the #include <linux/memblock.h> addition in mm/damon/paddr.c and these
> mm/damon/tests/paddr-kunit.h edits unintended leftovers?
> 
> Neither file references any memblock symbol.  In damon_test_pa_phys_addr(),
> changing 0x40000 * 0x1000 to 0x40000 * 0x100 shrinks the test expectation
> without explanation, and damon_test_pa_addr_over_4g() only adds a stray
> blank line without adding a test case for the new upper-bound clamp.

Good catches.  Indeed unintended leftovers.  I will clean those up in the next
spin.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207153830.92070-1-sj@kernel.org?part=2
> 
> 


Thanks,
SJ
