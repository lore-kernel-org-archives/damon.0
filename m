Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845055;
	b=ZZdlPkOSOm+2yHmwexfYDd61FdbHaCD8bhtiYgRXRi8/zCktvDpy5FDfNu4nC3QP1dNN
	 7mpT6cmp3deP+A4R8FJZRq0zshDRmSpbHO/zKnxHiyZId0rivrP4EA7aiw2s0f3m9UCHh
	 0/f26ppBCOtQND6bheB+N18rCMrGQNupd6uaIdBUvcpPZ07QPk3M0Tv62v6FugDpmNyDw
	 mQQrF0NEzk52pDOKjasyZtlCJ0cBgJJy25kC1uwgaNQJ08X5K88qQg00aLA1AOsRPmcO+
	 WZv8Zlx+Bn6QQSTdNOHsMuv7XH91MqMWthAgYoQ0ZjQer4IkOg6ZwZG06p2q1QbW6fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dlvxzGuH/y10gZo9FnMFzpt6z2HFuoQrYkhDh1/Ejzs=;
	b=Yp3XY+uH8ouvsUmTsutr6vnHoREyuP5DMNeZYNRWDoTGfCzBNcVbAak8vxOMQMnamwK0
	 xNRY0+RFb2V+4dMxDuBAfkm/DxD15j54cC1ZxqfNJvHmKv6d6ZW8FX0BpZD8Xjm+OXSXt
	 Baq4bqYusEOa4p0mn0F+SYG3lpWFolDVi71o0m8pEYQF78zPU9JU6dp0ZCpXxUaPi18m4
	 +yWkgpV3CIv/MTCGlBI/joS8YRywwX6PhRssYuPBDJqoh8n3DjHoa+JCa0tvEfUMDUjRH
	 PhsKxzDdaxqyiFq7O/JNjTWk5GTyTL2o0NpK7ro+Sdasw4P1jeMnQg6c/NlYJlPG5kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k1vU/V4+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6744606A31A
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 19:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1vU/V4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87BDC1F0092B;
	Wed,  9 Dec 2026 19:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845054;
	bh=dlvxzGuH/y10gZo9FnMFzpt6z2HFuoQrYkhDh1/Ejzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k1vU/V4+9Doytchg+qSVU/6qZHLW9ewkkgGcUUgHAaYya5I5JNcPX3L2xBYeZF3ir
	 eGTq5b3jtzHaECkC0rGCxP2eFtlmQNHds8e14orMYd4rTgAZ94dCLPrXKxnJgntJHX
	 cx+vwzb57dTZbq8G6mK7bxTKBkbqhdAOPX67ZtCyEkTQtmGy7APqnwkSOH1WIKLeZd
	 8rJHeg7fXn/R757PD7er/y/LIkklVKvWcThKlvgArnHADKN6M7zCmXdIIaia/CD3PN
	 HmXd/gU9fuLwspO0vc5bNR0r/6nBqYxZed7b9+46w5NkeASQNLUbBStJ3EqTzFd5yO
	 nzv+QH3EpPMNg==
Message-ID: <sashiko-outbox-259512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always'
 case)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme Pinto Barros" <bxrrosbusiness@gmail.com>, "SJ Park" <sj@kernel.org>
Cc: "Krishna Iyer" <kiyer@crusoe.ai>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261209192616.314864-1-bxrrosbusiness@gmail.com>
References: <20261209192616.314864-1-bxrrosbusiness@gmail.com>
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
Date: Wed, 09 Dec 2026 19:37:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/damon: unbatched full-mm TLB shootdowns in
  damon_pmdp_mkold()
- [High] mm/damon: missing Signed-off-by trailer in non-proposal commit
--

commit dfe562a6da9283361dba8da538754cf84dad5156
Author: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

> mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
>
> Hi SJ,
>
> On the hugetlb series you asked what the real impact of the TLB issue
> is [1], and the 'aging_flush' half was deferred until there is more
> data [2].  You also mentioned that similar reports mostly came from
> small test workloads on large systems.  What I measured on an ordinary
> laptop is such a case too, but with THP "small" means up to ~1 GiB
> here.
>
> TL;DR: the THP 'always' case of damon-tests' masim-record.sh (disabled
> in 93dd611) gets 0 MB where ~10 MB is expected, because the hot
> translations stay in the CPU TLB and the accessed bit is not set
> again.  A one-line change that flushes the CPU TLB for THP brings it
> back to ~12.7 MB, inside the test's range.  On this machine up to
> ~1 GiB of hot THP memory looks idle to DAMON this way (with 4 KiB
> pages, somewhere between 4 and 16 MiB).  aging_flush only flushes
> secondary MMU TLBs [3], so as far as I can read the code it would not
> change this.
>
> Setup: i7-14700HX (8 P-cores + 12 E-cores, no SMT), 31 GiB, distro
> kernel 7.3.6-11-omarchy (Arch based), unless noted.  The P-core STLB
> (CPUID leaf 0x18) has 1024 entries for 4K/2M pages plus 1024 for
> 4K/1G, so it can cover up to 8 MiB of 4 KiB pages or 2 GiB of 2 MiB
> pages.  VM runs: virtme-ng, 4 vCPUs, 4 GiB, damon/for-next
> 1ae6517ac9f7.
>
> damon-tests masim-record.sh
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
>
> Run as in the test, stairs_30secs pattern only (expected WSS ~10 MB),
> damo 3.4.8, perf 7.3.7.  Median WSS in MB:
>
>                                      THP madvise     THP always
>     range accepted by the test       9 - 11          7 - 13
>     bare metal, distro kernel        9.99 / 10.06    0.00 / 0.01
>     VM, damon/for-next               10.02 / 10.06   0.01 / 0.01
>     VM, damon/for-next + change      10.15 / 10.06   12.80 / 12.69
>
> The change (to confirm the cause, not a proposal):

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
kernel patches under the Developer's Certificate of Origin.  The commit
message is also formatted as a mailing-list report rather than a patch
description and notes that the diff is not a mergeable proposal.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index adbdba6dc6da0..41e912b68478f 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -114,7 +114,7 @@ void damon_pmdp_mkold(pmd_t *pmd, struct vm_area_stru=
ct *vma, unsigned long addr
>  		return;
> =20
>  	if (likely(pmd_present(pmdval)))
> -		young |=3D pmdp_test_and_clear_young(vma, addr, pmd);
> +		young |=3D pmdp_clear_flush_young(vma, addr, pmd);
>  	young |=3D mmu_notifier_clear_young(vma->vm_mm, addr, addr + HPAGE_PMD_=
SIZE);
>  	if (young)
>  		folio_set_young(folio);

[Severity: High]
Can calling pmdp_clear_flush_young() here cause unbatched full-mm TLB
shootdowns while holding the PMD page-table spinlock?

On x86, pmdp_clear_flush_young() calls flush_tlb_range() over
HPAGE_PMD_SIZE.  Because THP VMAs do not set VM_HUGETLB,
flush_tlb_range() passes PAGE_SHIFT as the stride and freed_tables =3D true
to flush_tlb_mm_range().

In init_flush_tlb_info(), 512 pages exceeds tlb_single_page_flush_ceiling
(33), so every young THP flush escalates to TLB_FLUSH_ALL.  With
freed_tables =3D true, __flush_tlb_multi() sends synchronous IPIs to all
CPUs in mm_cpumask(mm), including CPUs in lazy-TLB mode.

flush_tlb_mm_range() also invokes
mmu_notifier_arch_invalidate_secondary_tlbs(), invalidating IOMMU/SVA
secondary TLBs on each young THP sample even though damon_pmdp_mkold()
otherwise uses non-flushing mmu_notifier_clear_young().

Callers such as damon_mkold_pmd_entry() (every 5 ms by default) and
damon_pa_pageout() run damon_pmdp_mkold() under the PMD page-table lock.
On multi-threaded THP workloads, this causes IPI and TLB refill storms
while holding the spinlock across remote IPI round-trips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192616.3148=
64-1-bxrrosbusiness@gmail.com?part=3D1
