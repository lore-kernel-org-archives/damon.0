Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594868;
	b=2kAr1hJcaM/12qCM1JW8gD6Ic7YyzlE5IaV77HhD6a/yyrOpdQ4ZMf8gRiZIMH29iJgV
	 TVRx9xHJK+migBUFxTXVetEXom112KIdFa2jdIUOZx1P4/QLobkU9SIS0YqwUOML+DDSA
	 yNiaxuoGsUASFr5EqR/wclDgBzWoPrGjxYXrT2F+R0+NTtYDJDUaGdQ9Zcaz6WIhhnvwY
	 m5fh0OuW0j6D36B4XqkP1v4lfSothQV9bfIXZJ5Xwatanp5MNqcWOycEDi6iBxgtFinKj
	 ZqslFCmrox1/4fFCBbqRnDkyMqkf1nCK67wbKCHxYQDWZUDUmI0Yx+JOnSOtQmACLbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CW3ifcN/E1JHijO6eRosnXmPIJ0TocVXqkHL85fawBQ=;
	b=DSE9TuUnnnImAszbT7Oz3C9BnEcNdB4jytMQz2iJGDDW3wRJuRmDCOycZeP9T7+FtIgj
	 k0QZF+jZwBK7g3Mr1P4L8qM5NWwU+flweoIc7eBUTgrWwf2vjeLjR/0WOExX6HhEHjJw9
	 1SLv/cblVAkp93D5J3+WSXtJJoYxlKoib9HpE4aoSVLxZGzqStZt5bP5rub9gHBVkGTgg
	 woQ9MYoH7wms/OpZ/MZtQpzPiHFEqZYqr9QHbkUI/pq7NIYzbxDi+w662NoO7QadXqmX8
	 Ys0N2ffVxFsq0/uDmVekaFI49LVoRMYfihlzgpkNHpMuns/dMG5lC2tFsf+1SzZc3Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIA7DzbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDE0606A31F
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 22:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIA7DzbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990621F0093B;
	Sun,  6 Dec 2026 22:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594867;
	bh=CW3ifcN/E1JHijO6eRosnXmPIJ0TocVXqkHL85fawBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NIA7DzbIqaXDX4LJKal3DCIr//wWsaaaB880GVoTEJdZZJNSEV+DKBxi2LCdazWfR
	 l+2kuTHvHIWXZhpImwHmqxeRsZVw3yq4pVnjLliODgWTiIctoAgwRs9nI5/TImy2Yp
	 mIETbdaerkQJL9NDib97wmo7MRdOS4niCq5jEcC5rv7LTf60yvvS2pIABh1IJz9D+o
	 sZk4lNDpCCIgoYyWUz063zlIdXvE6HRPKsPRBDiTchaLT9WSmqR42SBh/O1e4TZ2sa
	 BINN01O99QNDnio1t+7kEn6HDqAGrV0B+EgD2ZqCTP3sQLloW1iEN42gPv0WakRMWi
	 ktfm6rzfyGpEA==
Message-ID: <sashiko-outbox-252947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH mm-hotfixes-unstable] mm/damon/paddr: return only
 valid address from damon_pa_phys_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Quanmin Yan" <yanquanmin1@huawei.com>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261206214519.85869-1-sj@kernel.org>
References: <20261206214519.85869-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:07:47 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm/damon: PFN_PHYS(max_pfn) - 1 overflows on 32-bit non-PAE
  and max_pfn =3D=3D 0
- [Medium] mm/damon: clamping damon_pa_phys_addr() to max_pfn breaks
  hotplugged memory
- [Low] mm/damon: Fixes and stable trailers dropped below --- and wrong
  Fixes commit
- [Low] mm/damon: commit message overlooks core-to-phys conversion in
  core.c
--

commit 00e8ae678e42dc8556db435ff687f6decf41ba1f
Author: SJ Park <sj@kernel.org>

> mm/damon/paddr: return only valid address from damon_pa_phys_addr()
>
> DAMOS action handling functions for the physical address space, such as
> damon_pa_pageout(), walks folios of the given region.  The walk uses pfn
> of a given physical address to find the folio.  PHYS_PFN() is used for
> the address to pfn conversion.
>
> In some systems, pfns and physical addresses could use different types.
> On 32-bit systems having Physical Address Extensions, a pfn is 32 bits
> (unsigned long) while a physical address is 64 bits (phys_addr_t).
>
> If users set a region of addresses that are extremely high, the address
> to pfn conversion could wrap around the ULONG_MAX.  The wrapped pfn
> could again be used for next address calculation.  Because the loop end
> address is calculated in phys_addr_t without such wrap, the folio walk
> loop could infinitely continue.
>
> The issue will not happen in real use cases.  Real sane users ain't have
> such a setup.  But the consequence is bad: infinite loops.
>
> Fix the issue by limiting the physical address to the highest address
> that is available for the given system.  Calculate the upper limit using
> the max_pfn.  Apply the limit to damon_pa_phys_addr(), which is the
> single function for all core address to physical address conversion.

[Severity: Low]
Is damon_pa_phys_addr() really the single core-to-physical conversion
site?  mm/damon/core.c:damos_calc_eligible_bytes() also open-codes
(phys_addr_t)r->ar.start * c->addr_unit and
(phys_addr_t)r->ar.end * c->addr_unit before walking folios with
damon_get_folio(PHYS_PFN(addr)) without clamping.

> With the fix, a slight behavioral difference under certain rare setup is
> introduced.  Let's suppose the user sets monitoring target address
> ranges beyond max_pfn.  Then, DAMON will effectively map every
> beyond-max_pfn memory to the last (max_pfn - 1) page.  The last page
> could be monitor-sampled multiple times in a single sampling interval.
> DAMOS actions could also be applied multiple times to the page in a
> single DAMOS apply interval.
>
> The impact is that DAMON could be suboptimum on the specific and rare
> setup.  But it is much better than the infinite loop.  Sane users ain't
> make such a setup after all.  One possible workaround is using an
> invalid but safe address as the limit, e.g., PHYS_PFN(max_pfn).  But it
> makes damon_pa_phys_addr() return an invalid address sometimes.  It
> could require callers to take care of it.  For code simplicity, allowing
> the suboptimum behavior under certain unrealistic setup is a reasonable
> tradeoff.
>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
The Closes:, Fixes:, and Cc: <stable@vger.kernel.org> trailers were placed
below the --- separator (along with a duplicate Signed-off-by line), so
they were dropped from the commit message and stable automation will miss
this fix.

Also, the misplaced Fixes: tag cites 85246435b249 ("mm/damon/paddr:
support addr_unit for DAMOS_PAGEOUT"), where damon_pa_pageout() still
advanced addr monotonically via folio_size(folio).  The backward jump from
a wrapped PFN via PFN_PHYS(folio_pfn(folio)) + folio_size(folio) was
introduced by:

  Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
  Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions=
 except STAT")

Finally, PHYS_PFN(max_pfn) in the last paragraph looks like a typo for
PFN_PHYS(max_pfn).

> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index 2cfdc356b4157..41bbd47fb415d 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c

[ ... ]

> @@ -19,7 +20,7 @@
>  static phys_addr_t damon_pa_phys_addr(
>  		unsigned long addr, unsigned long addr_unit)
>  {
> -	return (phys_addr_t)addr * addr_unit;
> +	return min((phys_addr_t)addr * addr_unit, PFN_PHYS(max_pfn) - 1);
>  }
> =20
>  static unsigned long damon_pa_core_addr(

[Severity: Medium]
Can PFN_PHYS(max_pfn) - 1 overflow and underflow to 0xffffffff on 32-bit
systems without CONFIG_PHYS_ADDR_T_64BIT?

On x86-32 with CONFIG_HIGHMEM=3Dy and at least 4 GiB of RAM,
highmem_pfn_init() clamps max_pfn to MAX_NONPAE_PFN (1 << 20), so
PFN_PHYS(max_pfn) shifts out of 32-bit phys_addr_t to 0 and subtracting 1
yields 0xffffffff.  The same underflow happens on Hexagon, where max_pfn
is never initialized and stays 0.

When a region end maps to 0xffffffff (for example with addr_unit =3D 65537
and r->ar.end =3D 65535), damon_pa_phys_addr() returns 0xffffffff.  In
damon_pa_pageout() and the other folio-walk loops, advancing addr past
0xfffff000 wraps 32-bit phys_addr_t to 0, which is still below 0xffffffff,
hanging kdamond in an infinite loop and leaking isolated folios and the
temporary young filter.

[Severity: Medium]
Does clamping to max_pfn break monitoring and DAMOS actions on hotplugged
memory?

Generic memory hotplug does not update max_pfn.  On LoongArch,
arch_add_memory() leaves max_pfn at the boot-time end of DRAM, and on
RISC-V, arch_add_memory() assigns max_pfn =3D PFN_UP(start + size) without
max(), which can shrink max_pfn below existing higher RAM when lower
memory is hot-added.

Any online region at or above PFN_PHYS(max_pfn) then has both start and
end clamped to PFN_PHYS(max_pfn) - 1, so the folio-walk loops execute zero
iterations and access sampling repeatedly hits the boundary page instead.
Using highest_memmap_pfn (updated monotonically across all architectures
in memmap_init_range()) would cover hotplugged memory as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206214519.8586=
9-1-sj@kernel.org?part=3D1
