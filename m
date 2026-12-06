Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596984;
	b=ViWtTWH8nS6qc4FmyUp6RfK+VkbeZMJ2SEIOqDqFATto3bTj6FMqv8KmaiWcyczK1klA
	 XqAB6CIVpyKwcVmZXeNF8yKXJZbVQurat2YgAzdX/4YItlJiy5Va9AE3KzPem7UFXJC0V
	 3QG64TIOYsl7ZmRcvxrOLeSbfLCl1+doUiOhNajDlzZVIF9kzqRdrniFSiUvokCgHcU9m
	 Coo5QRBoGu4ldDPGqwmrKO4lgnPMeimqKhBYUfGrVhcIM8VvTz2RaTtdNZiDs8p7n+zmT
	 jILFkIeFmHEO4tqpaR1SAe096jpns9UIGkJ5xHM+wsjvI7Bded1aQgQGou81dbprIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Ooi6mU3EJkF277PYma8/y2qxZ9DEVs6V4/FUqCjsf0=;
	b=sK4XVKNc/6wxoUo+y63upIWb80Ms76VsE2eDrwOArfR/9o6C/Va/P4OhENsGDd+D3jFA
	 g0Lr3m6YKsjWjh3cBCGBfM4XKvYxoERt7FD2XZmh0KhJ7uaHPB/QbJvyePC19i3k8MvwQ
	 JvXKXrpp0sDun7Zft68F8grB1WLu4xNbB/Vy70uruScAv7CuL4a526wSZFTXvt8UiFlrW
	 ogw+IN92jXQAOQ3NpguR4Ke/JJCSbaaVIFnw52zKqfUgw1N46RYXrZR7FUVLRnUh9lO2G
	 5SH/16uPFdosZDSAmQYlOBez1FQlkL+wgqH4/HI7L0p6Q4aX/k2Gnt6ujTv/2aXyWOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2XbJZmJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931D6606A31F
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 22:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2XbJZmJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25B21F0093B;
	Sun,  6 Dec 2026 22:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596984;
	bh=+Ooi6mU3EJkF277PYma8/y2qxZ9DEVs6V4/FUqCjsf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b2XbJZmJgblf/wABgMIoeu25G8D63D3MO99dCW5OBefJ0vPMv0R7adOGnl5QS2v5D
	 km7awV4PfnlVU0qfZUz5kKTnMnZTv88MHqQKCzYIYGcVHSKc8olMhgp2cQDQ1IHeXx
	 Y6K7Y05NU0Nk2gpH/ts61HoVXTgPpCqpOQcV7FGOJhJKdkoXtpanif0GPoqASj8wys
	 wrGFw4GJgJjaK/vTzYiNxGiKjH0xdE8gE8GCmK0tAKPV3KzJ1c8+jhrVBqq4T6cTQE
	 W9yR/vsPK4KCj8qSqXytA1hMxX+9FuIvHu/8/2MAdFxMxLuCX5+AaizNJ7u1wTXUba
	 YvOkKvy+xh66Q==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Quanmin Yan" <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH mm-hotfixes-unstable] mm/damon/paddr: return only valid address from damon_pa_phys_addr()
Date: Sun,  6 Dec 2026 14:42:55 -0800
Message-ID: <20261206224257.113697-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-252947@kernel.org>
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

On Sun, 06 Dec 2026 22:07:47 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] mm/damon: PFN_PHYS(max_pfn) - 1 overflows on 32-bit non-PAE
>   and max_pfn == 0
> - [Medium] mm/damon: clamping damon_pa_phys_addr() to max_pfn breaks
>   hotplugged memory
> - [Low] mm/damon: Fixes and stable trailers dropped below --- and wrong
>   Fixes commit
> - [Low] mm/damon: commit message overlooks core-to-phys conversion in
>   core.c
> --
> 
> commit 00e8ae678e42dc8556db435ff687f6decf41ba1f
> Author: SJ Park <sj@kernel.org>
> 
> > mm/damon/paddr: return only valid address from damon_pa_phys_addr()
> >
> > DAMOS action handling functions for the physical address space, such as
> > damon_pa_pageout(), walks folios of the given region.  The walk uses pfn
> > of a given physical address to find the folio.  PHYS_PFN() is used for
> > the address to pfn conversion.
> >
> > In some systems, pfns and physical addresses could use different types.
> > On 32-bit systems having Physical Address Extensions, a pfn is 32 bits
> > (unsigned long) while a physical address is 64 bits (phys_addr_t).
> >
> > If users set a region of addresses that are extremely high, the address
> > to pfn conversion could wrap around the ULONG_MAX.  The wrapped pfn
> > could again be used for next address calculation.  Because the loop end
> > address is calculated in phys_addr_t without such wrap, the folio walk
> > loop could infinitely continue.
> >
> > The issue will not happen in real use cases.  Real sane users ain't have
> > such a setup.  But the consequence is bad: infinite loops.
> >
> > Fix the issue by limiting the physical address to the highest address
> > that is available for the given system.  Calculate the upper limit using
> > the max_pfn.  Apply the limit to damon_pa_phys_addr(), which is the
> > single function for all core address to physical address conversion.
> 
> [Severity: Low]
> Is damon_pa_phys_addr() really the single core-to-physical conversion
> site?  mm/damon/core.c:damos_calc_eligible_bytes() also open-codes
> (phys_addr_t)r->ar.start * c->addr_unit and
> (phys_addr_t)r->ar.end * c->addr_unit before walking folios with
> damon_get_folio(PHYS_PFN(addr)) without clamping.

Good catch.  I will fix it in the next spin.

> 
> > With the fix, a slight behavioral difference under certain rare setup is
> > introduced.  Let's suppose the user sets monitoring target address
> > ranges beyond max_pfn.  Then, DAMON will effectively map every
> > beyond-max_pfn memory to the last (max_pfn - 1) page.  The last page
> > could be monitor-sampled multiple times in a single sampling interval.
> > DAMOS actions could also be applied multiple times to the page in a
> > single DAMOS apply interval.
> >
> > The impact is that DAMON could be suboptimum on the specific and rare
> > setup.  But it is much better than the infinite loop.  Sane users ain't
> > make such a setup after all.  One possible workaround is using an
> > invalid but safe address as the limit, e.g., PHYS_PFN(max_pfn).  But it
> > makes damon_pa_phys_addr() return an invalid address sometimes.  It
> > could require callers to take care of it.  For code simplicity, allowing
> > the suboptimum behavior under certain unrealistic setup is a reasonable
> > tradeoff.
> >
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> [Severity: Low]
> The Closes:, Fixes:, and Cc: <stable@vger.kernel.org> trailers were placed
> below the --- separator (along with a duplicate Signed-off-by line), so
> they were dropped from the commit message and stable automation will miss
> this fix.
> 
> Also, the misplaced Fixes: tag cites 85246435b249 ("mm/damon/paddr:
> support addr_unit for DAMOS_PAGEOUT"), where damon_pa_pageout() still
> advanced addr monotonically via folio_size(folio).  The backward jump from
> a wrapped PFN via PFN_PHYS(folio_pfn(folio)) + folio_size(folio) was
> introduced by:
> 
>   Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
>   Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")
> 
> Finally, PHYS_PFN(max_pfn) in the last paragraph looks like a typo for
> PFN_PHYS(max_pfn).

Good catches, I will fix.

> 
> > diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> > index 2cfdc356b4157..41bbd47fb415d 100644
> > --- a/mm/damon/paddr.c
> > +++ b/mm/damon/paddr.c
> 
> [ ... ]
> 
> > @@ -19,7 +20,7 @@
> >  static phys_addr_t damon_pa_phys_addr(
> >  		unsigned long addr, unsigned long addr_unit)
> >  {
> > -	return (phys_addr_t)addr * addr_unit;
> > +	return min((phys_addr_t)addr * addr_unit, PFN_PHYS(max_pfn) - 1);
> >  }
> >  
> >  static unsigned long damon_pa_core_addr(
> 
> [Severity: Medium]
> Can PFN_PHYS(max_pfn) - 1 overflow and underflow to 0xffffffff on 32-bit
> systems without CONFIG_PHYS_ADDR_T_64BIT?
> 
> On x86-32 with CONFIG_HIGHMEM=y and at least 4 GiB of RAM,
> highmem_pfn_init() clamps max_pfn to MAX_NONPAE_PFN (1 << 20), so
> PFN_PHYS(max_pfn) shifts out of 32-bit phys_addr_t to 0 and subtracting 1
> yields 0xffffffff.  The same underflow happens on Hexagon, where max_pfn
> is never initialized and stays 0.
> 
> When a region end maps to 0xffffffff (for example with addr_unit = 65537
> and r->ar.end = 65535), damon_pa_phys_addr() returns 0xffffffff.  In
> damon_pa_pageout() and the other folio-walk loops, advancing addr past
> 0xfffff000 wraps 32-bit phys_addr_t to 0, which is still below 0xffffffff,
> hanging kdamond in an infinite loop and leaking isolated folios and the
> temporary young filter.
> 
> [Severity: Medium]
> Does clamping to max_pfn break monitoring and DAMOS actions on hotplugged
> memory?
> 
> Generic memory hotplug does not update max_pfn.  On LoongArch,
> arch_add_memory() leaves max_pfn at the boot-time end of DRAM, and on
> RISC-V, arch_add_memory() assigns max_pfn = PFN_UP(start + size) without
> max(), which can shrink max_pfn below existing higher RAM when lower
> memory is hot-added.
> 
> Any online region at or above PFN_PHYS(max_pfn) then has both start and
> end clamped to PFN_PHYS(max_pfn) - 1, so the folio-walk loops execute zero
> iterations and access sampling repeatedly hits the boundary page instead.
> Using highest_memmap_pfn (updated monotonically across all architectures
> in memmap_init_range()) would cover hotplugged memory as well.

Thank you for the above two findings.  I will fix both.  I think the current
fix is too complicated because it tries to handle all setup at once.  Also it
is unnecessarily ambitous to limit the return value to real memory address.
Returning theoretical address should also be fine.  Maybe the next spin will
look like below:

'''
static phys_addr_t damon_pa_phys_addr(
                unsigned long addr, unsigned long addr_unit)
{
        phys_addr_t pa;

        pa = (phys_addr_t)addr * addr_unit;
        if (sizeof(phys_addr_t) != sizeof(unsigned long))
                pa = min(pa, PFN_PHYS(ULONG_MAX) -1 + PAGE_SIZE);
        return pa;
}
'''

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261206214519.85869-1-sj@kernel.org?part=1
> 


Thanks,
SJ
