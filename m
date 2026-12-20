Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796661;
	b=3WgsCY/Ft10V8gbCdv3DUyFHDbyLpmkGthaOYPpuxMWs5RlMdCrML+0Xc7pA84D9EKx5
	 CShPADcjsayj/MG1FPE35l4PVCLam6TRcgFaoSTsH5KHxyVV7P2apT3N/aUZcEHrX2W93
	 YBMYo5S7kkMU+q/e1Tc+0xMHvB7iP6agkzqqsoXAaL1w4TP4hJSOtDuzs8NjabQf2zcEW
	 aDCN46p5U5g2XzpjB67ubztQ/G8yriNbE3iM5Jvja3aR9ZeYFOJ+Qlh+oCOb6MtfNeh/H
	 2k55Ll+PwaiMoRuW1vRLYATiqi4c/s7lTMdLy2kLq9XBfWmb00tHWl8sDkTbaZy8vjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZfzBJejpSAeNfA+kCeI2qajvGUbzNPmjGKyCehaI11g=;
	b=ks2ZERhJz1ENcVKollMzjeWV8hJHJO90/Odlz0AVAOwqsrE8QXb3JeR/woiM5OMVjx/X
	 hM1e2R3w76+ce4vMqKiVlu+JD9HaYGzTuzVVZnj+YDJAyOJ6OYGtIU1pEgb9PQ3bpZ9GO
	 NcTg3c6hDxh/55Z9bI6Bj2Ct1jca/49U+XzqhXSP3auXz27dp8NpKLK6bZIEbDIdeR7n8
	 kd3rCa/5c9yVNZnlX3iae5pw6EtMFUayS8zwNciwCHMn9ceOinYZvO1702A97owL4uNlf
	 05k4jPANPkShK+LH3JtjVWGg1cSGYBvSS8EuwkMv2SgJ/VIJNNvBNuTfe7VgpS70hkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiW56Hym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE3B606A31A
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiW56Hym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF071F000D9;
	Sun, 20 Dec 2026 19:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796661;
	bh=ZfzBJejpSAeNfA+kCeI2qajvGUbzNPmjGKyCehaI11g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RiW56Hym18ZbALaFdR7fZYvGjwEKaqry6KNNf/xaOzpcSRvgYUXQreCrkXAAmulgt
	 QZfaOyhUBjWr28mUYcX7u5uKmaoWph9Z6MH5mEo0cfOUU06/7DHl0nniohDexWrhx4
	 jtIBw6Cj8VJxVGDsoheYhaSZyHUcJXS5yxZh3zCjXgjrUcnKrThfFWNYBZwtZxS3cp
	 8G9VNPKMfy/xWv/58FoJx0XsAt3reQJqoFEcaXEROPpqyTVIxJsLWUk4TYvCKIhFBC
	 /9WykJgu2+bo5zza6vPMbJttosjDdsJL72EFnkScWv/eRsnlQeObinth5sM1LU6Z1r
	 1vL+4i2QNd1UQ==
Message-ID: <sashiko-outbox-280654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/damon/core: apply non-addr/target core filters to
 node eligibility
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261220193706.65209-1-ravis.opensrc@gmail.com>
References: <20261217205833.42732-1-ravis.opensrc@gmail.com>
 <20261220193706.65209-1-ravis.opensrc@gmail.com>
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
Date: Sun, 20 Dec 2026 19:57:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm/damon: CONFIG_NUMA=3Dy in .kunitconfig breaks UML and x86_64
  KUnit runs
- [Medium] mm/damon: missing linux/memblock.h include for max_pfn in
  core-kunit.h
- [Medium] mm/damon: unbounded PFN scan without cond_resched() in KUnit
  test
- [Low] mm/damon: PG_lru TOCTOU race in
  damos_test_eligible_core_filters()
- [Low] mm/damon: ratio helper KUnit tests gated behind CONFIG_NUMA and
  PADDR
--

commit 875c327b09f0bafabee53cf59ecc8965fe9fbcdf
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon/core: apply non-addr/target core filters to node eligibility

This commit updates node_eligible_mem_bp to evaluate non-addr/target core
filters alongside the scheme's access pattern, routes the basis-point ratio
and quota-score calculations through overflow-safe helpers, and adds KUnit
tests for the new behavior.

> diff --git a/mm/damon/tests/.kunitconfig b/mm/damon/tests/.kunitconfig
> index 9279f0c82be7e..fa0cc33f0d8c8 100644
> --- a/mm/damon/tests/.kunitconfig
> +++ b/mm/damon/tests/.kunitconfig
> @@ -20,3 +20,6 @@ CONFIG_DAMON_SYSFS_KUNIT_TEST=3Dy
> =20
>  # enable DAMON_DEBUG_SANITY to catch any bug
>  CONFIG_DAMON_DEBUG_SANITY=3Dy
> +
> +# for node eligibility core filter tests
> +CONFIG_NUMA=3Dy

[Severity: Medium]
Does adding CONFIG_NUMA=3Dy here break standard kunit.py runs for the DAMON
test suite?

kunit.py defaults to --arch=3Dum, which has no NUMA Kconfig symbol, so
validate_config() aborts when CONFIG_NUMA=3Dy is dropped from .config.  Even
with --arch=3Dx86_64, CONFIG_NUMA depends on CONFIG_SMP, which is not enabl=
ed
here or in the x86_64 qemu config.

> diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> index fdc2ac51ccbb4..054b6dcc2338b 100644
> --- a/mm/damon/tests/core-kunit.h
> +++ b/mm/damon/tests/core-kunit.h
> @@ -2000,6 +2000,243 @@ static void damos_test_filter_out(struct kunit *t=
est)
>  	damos_free_filter(f);
>  }
> =20
> +#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
> +static void damos_test_eligible_core_filters(struct kunit *test)
> +{
> +#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
> +	/* Ratio arithmetic must be exact, including on 32-bit. */
> +	KUNIT_EXPECT_EQ(test, damos_ratio_bp(500000, 1000000),
> +			5000UL);

[Severity: Low]
Should the damos_ratio_bp() and damos_ratio_bp_uncapped() assertions live
in an unconditional test case rather than behind CONFIG_NUMA and
CONFIG_DAMON_PADDR?

Both helpers are compiled unconditionally, and UML as well as 32-bit
PAE/LPAE builds cannot enable CONFIG_NUMA, so the 32-bit exactness checks
never run there.  The inner #if defined(CONFIG_NUMA) &&
defined(CONFIG_DAMON_PADDR) is also redundant with the outer guard.

[ ... ]

> +	/* End to end: 10000 bp when filters pass, else 0. */
> +	{
> +		/* Eligible bytes count only LRU folios. */
> +		struct folio *folio =3D NULL;
> +		unsigned long pfn;
> +
> +		for (pfn =3D 0; pfn < max_pfn && !folio; pfn++)
> +			folio =3D damon_get_folio(pfn);

[Severity: Medium]
Does referencing max_pfn here break builds on NUMA architectures such as
arm64 and riscv?

Neither mm/damon/core.c nor mm/damon/tests/core-kunit.h includes
linux/memblock.h, where max_pfn is declared.  x86_64 and powerpc mask this
via arch headers, but arm64, riscv, s390, and other NUMA architectures fail
to compile with an undeclared max_pfn when CONFIG_DAMON_KUNIT_TEST is
enabled.

[Severity: Medium]
Can this unbounded linear scan from 0 to max_pfn without cond_resched()
trigger softlockups or RCU stalls during boot?

CONFIG_DAMON_KUNIT_TEST is built-in and runs in kernel_init_freeable()
after lockup_detector_init() and before userspace starts, when LRU folios
are often absent.  On large-RAM or high-physical-base NUMA systems with
PREEMPT_NONE or PREEMPT_VOLUNTARY, scanning the full PFN range with
damon_get_folio() and no cond_resched() or scan cap can stall boot or trip
the watchdog.

> +		if (!folio)
> +			kunit_info(test, "e2e ratio check skipped: no LRU folio\n");
> +		else {
> +			phys_addr_t phys =3D PFN_PHYS(folio_pfn(folio));
> +			int nid =3D folio_nid(folio);
> +
> +			scheme.pattern.max_sz_region =3D ULONG_MAX;
> +			scheme.pattern.max_nr_accesses =3D UINT_MAX;
> +			scheme.pattern.max_age_region =3D UINT_MAX;
> +			ctx->ops.id =3D DAMON_OPS_PADDR;
> +			r->ar.start =3D phys;
> +			r->ar.end =3D phys + PAGE_SIZE;
> +			KUNIT_EXPECT_EQ(test, 10000ul,
> +				damos_get_node_eligible_mem_bp(ctx,
> +					&scheme, nid));

[Severity: Low]
Can this KUNIT_EXPECT_EQ() fail spuriously if another CPU isolates the
sampled folio from the LRU before damos_get_node_eligible_mem_bp() runs?

Holding a folio reference from damon_get_folio() does not pin PG_lru:

CPU0                                CPU1
damos_test_eligible_core_filters()
  folio =3D damon_get_folio(pfn)
                                    folio_isolate_lru(folio)
                                      folio_test_clear_lru(folio)
  damos_get_node_eligible_mem_bp()
    ...
      damon_get_folio(PHYS_PFN(addr))
        !damon_folio_acceptable()   <-- returns NULL, ratio becomes 0

Because the test region covers only that single folio, a concurrent
reclaim, compaction, or migration clearing PG_lru makes
damos_get_node_eligible_mem_bp() return 0 instead of 10000.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220193706.6520=
9-1-ravis.opensrc@gmail.com?part=3D1
