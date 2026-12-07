Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663443;
	b=ECyOaTJRx2PGA+YyrRx+qbfK+5629w+o/7ukRnoUqZmXjwputhcqFM3asYyiIZ9uYqT9
	 XT0IOA68valdivdPzq2eLcz5zf+lVO09UngoAhpQ8E0UO/ebLndHRPpsbbbcg7DBG8FVK
	 GEVsrc7fvpYwOUN8n+9NGU/DiINwABXz/9+8gB28teZdxVN1PHOM/upn5AG5ye+PniLLZ
	 5lLWk++Alo48rsaUlsa3xBFiB1TJiFfUpsG89Sy7rIXoK9/xRInPSbj+71Wv26AOm4vcU
	 l+6L/mJy6DXGdff3l4cWZlUSAQpSTfHSxVRP10Z0hXlilHqMGexxFKQTkJZmNeZCwFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YVvE6DcSoyWjNn8ykkDBtXQeMT8452+b+1walkwfCVw=;
	b=fKM9OwM5frBd6iqpvV0UP5/vj6TD/WGkZOd3NgKVKnuZw4rDZaWHXtadhEArr/xJNx7v
	 WJMkX4zXQZKiD2DERqf5hIIIbkFvzkvaQvMcEqsvZ+Rg8zu5oHrJsfNPpq2qHF9h7H83b
	 5UCpc4coV1LaLs+9E8toLAiKa3jCKDpXeQGG3JhA4Q2AFczXV11Op4VKDOhBT2InEawZ/
	 Cl7GgLNYipWjmM+6Njs80jtddlwr4bEtbP2gdM4IfVt3YiU2dR7vPa+MG31JTCLkGU48u
	 D2KQXJfJANWy3CzwCdwgVz687dnpvX9qhwI0jQp/Mg/w3G3mOJtEdYrsrk+0D//JaKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLQ3FUth;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A50606A31F
	for <damon@lists.linux.dev>; Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLQ3FUth
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9814D1F00936;
	Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663442;
	bh=YVvE6DcSoyWjNn8ykkDBtXQeMT8452+b+1walkwfCVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VLQ3FUthvEiWTf5q5p97Y62904E9pVoubqK7I0B5yqcpcUlWzU6bb4ZGhsQatxaVq
	 +BlO9KeNSALEbpHcHrk2cKsFDd1ZK3fANq5uq6mTOIOVWfH4sM8pC4uXbThWq1FI+4
	 WwGx6W7xXlk62Wn3BpP4WzzlAhO4olraBKa8/OMYiGbwShAiJgN5ooWMaEdEJKvkBQ
	 SMRlbcpKftVCP4YpiJXgLvuggRv208dmUPrHdL/sUBbT1fyLzlkGi9Ik/HujGfWokY
	 xcKI7OxIZ/k2eM8Umwvja91KCfhrMop2XBN8HRv8/j7JSkSxY78kT37RF5o6AEFj6r
	 UoUVee5JcZPtw==
Message-ID: <sashiko-outbox-254554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH mm-new v2 2/2] mm/damon/paddr: return pfns covered
 address from damon_pa_phys_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261207153830.92070-3-sj@kernel.org>
References: <20261207153830.92070-1-sj@kernel.org>
 <20261207153830.92070-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:10:42 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] mm/damon/paddr: unused memblock.h include and stray
  paddr-kunit.h edits
- [Low] mm/damon/paddr: damon_pa_phys_addr() duplicates
  damon_phys_addr() in core.c
- [Low] mm/damon: incomplete Fixes trailer omits commit 1613ac9edf38
--

commit 6631e0a70e1804eccdb8b79dcad1822c84cf5559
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
> Cc: <stable@vger.kernel.org> # 7.4.x
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
Commit ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
only changed damon_pa_stat().  The same PFN-based address advancement in
damon_pa_pageout(), damon_pa_de_activate(), and damon_pa_migrate() was
introduced by commit 1613ac9edf38 ("mm/damon/paddr: respect folio end for
DAMOS actions except STAT").  Should this also include:

  Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions=
 except STAT")

> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index 4104b8eb76f63..26d29b6c82071 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -5,6 +5,7 @@
> =20
>  #define pr_fmt(fmt) "damon-pa: " fmt
> =20
> +#include <linux/memblock.h>
>  #include <linux/mmu_notifier.h>
>  #include <linux/page_idle.h>
>  #include <linux/pagemap.h>
> @@ -19,7 +20,12 @@
>  static phys_addr_t damon_pa_phys_addr(
>  		unsigned long addr, unsigned long addr_unit)
>  {
> -	return (phys_addr_t)addr * addr_unit;
> +	phys_addr_t pa;
> +
> +	pa =3D (phys_addr_t)addr * addr_unit;
> +	if (sizeof(phys_addr_t) !=3D sizeof(unsigned long))
> +		pa =3D min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
> +	return pa;
>  }

[Severity: Low]
This isn't a bug, but damon_pa_phys_addr() now duplicates damon_phys_addr()
added in mm/damon/core.c by commit "mm/damon/core: use pfns covered physical
addresses for eligible_mem_bp".

Both files already include mm/damon/ops-common.h.  Could a single shared
helper live there instead of keeping two copies, unless they are kept
separate for independent stable backports?

> diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
> index 547e1b3c989fb..4ebb896608546 100644
> --- a/mm/damon/tests/paddr-kunit.h
> +++ b/mm/damon/tests/paddr-kunit.h
> @@ -13,7 +13,7 @@
>  static void damon_test_pa_phys_addr(struct kunit *test)
>  {
>  	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x1000, 1), 0x1000);
> -	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x1000), 0x40000000);
> +	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x100), 0x4000000);
>  }
> =20
>  static void damon_test_pa_core_addr(struct kunit *test)
> @@ -33,6 +33,7 @@ static void damon_test_pa_addr_over_4g(struct kunit *te=
st)
> =20
>  	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(addr, addr_unit), pa);
>  	KUNIT_EXPECT_EQ(test, damon_pa_core_addr(pa, addr_unit), addr);
> +
>  #else
>  	kunit_skip(test, "phys_addr_t is 32-bit");
>  #endif

[Severity: Low]
Are the #include <linux/memblock.h> addition in mm/damon/paddr.c and these
mm/damon/tests/paddr-kunit.h edits unintended leftovers?

Neither file references any memblock symbol.  In damon_test_pa_phys_addr(),
changing 0x40000 * 0x1000 to 0x40000 * 0x100 shrinks the test expectation
without explanation, and damon_test_pa_addr_over_4g() only adds a stray
blank line without adding a test case for the new upper-bound clamp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153830.9207=
0-1-sj@kernel.org?part=3D2
