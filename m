Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844418;
	b=pTbQUSl1Pu9AgDN979kVjFYk6onRku5z7AWmYeStQ1+exQyczhinJosZapEkclb9Rstq
	 DBf8HqBrVIGQNXqdiyqLnTyj4WwKQQkupK6tMcfYJd3KAYRQPQtQpNubMubRwciGJm/8U
	 BiesU4yXabDy1qpuqpc4lbWF9UHTQAK6arSW9m29VC0A/P5Z8+4YSnMzMWWcmiB8kMcm0
	 vGjdJK7FLssNynVl0O5HJbwGWm4l3ytFdRt8n/N3qorGkLT49JnwfP503UwGVIKPqVTU5
	 sx8kcPpDDDMmL2hVTjH2OBsrVaxTpZobT/0BN0plcQ1D9F6DR30AScv+G9o0ZUIzPyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uo8/yAtiB3GmJWgXxOGSN8m30NiKgFwspq74oMkB6io=;
	b=MOl91CfA6pzdEPxn/VxuRJdraF/O5Bm7Ai1gVBPAJmhHwMCuek11/ddyKX0YZ5aav2wD
	 Q8epABvDRK1dzl4NCCq3HpY7AOthEZI2zZTFgQjeqaBAO7vnEiS0MNRCVb54sZtqPGxpL
	 45DcrxIF8hPkTyYYn8iVgHRjODUanXcPCRcMO/75mRfqQI+YH8sV8AyXgMTWy/yqXxckk
	 fN7LICMAbX6Pev/dFaps+JJy3eO9exKTYj0EzHWs87Bl2qjlJBJA6mxdXoylb8J7ly7Rk
	 mFwIldMa4Joq7dDa50Q93faIw4q2q+pgVix2fZmKDNen+3C/wlNqt6DdlDbr+IBE7bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDgGthv0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57670606A32A
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 19:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57670606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDgGthv0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so962462f8f.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 11:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844417; x=1797449217; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uo8/yAtiB3GmJWgXxOGSN8m30NiKgFwspq74oMkB6io=;
        b=FDgGthv0humh1Ut5ECv9iHtkel8tW4qG1fPFbKSBnAF6NAIrV2SAkNdO9ZEo/o6Rtc
         N2CvSbtl1inC+cIW7A8cShDXTT0bfYgKrcCXwJnkbXB99kaaL+2ro93R8QQoe72BT65i
         Tvn2cgrqFF695SKyRuNIVdMFiCalrO0n/oKJEcbGYsJ+sl4AV7n9EPuQWvUxdOy0A5En
         GQIxR6oSP3RO79+WpCswkPZs6Zgu4//TX/DTgyUPXNDeJIaxepKW6rhQ8BxtFaoG/0vp
         z2wt8tWmN1JAkHginwooahFh+U8C4EYN90QKvH1VZd19y/2dYDOgSz0DfqawZfD5FJtE
         sv1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844417; x=1797449217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uo8/yAtiB3GmJWgXxOGSN8m30NiKgFwspq74oMkB6io=;
        b=OzpDJXJhiJCK84Ogu+c13i5Aw+rTpIZJR+6d4GMILHwZPYHH7bGAiv95fZoRcLnv6I
         +mXSq+0ewcAP99GP34lQmTAU1Im/W8uwFiKwadm/aj5WHqs7wxphOfs4d+6Nfu2OMzlo
         RtcOPPRbhWPw0S+ET/vTIEmnO12CA8/Hp9UdyS8erSiXNv6qFFPvGhkWqPFVVu7FrSBV
         EYDsLUrP36uy6EZpBhVhQxL6TjmBTbDesZ4DGGv6F+gxLb/XGvanoLX1kXMTxckx4zCb
         pkChnmyqsInxkoODZWeABR1tBkc8RAhVSms3davfpwfD26kQR1nK7rh8E9OSxNK5PwRg
         jB2g==
X-Forwarded-Encrypted: i=1; AL+hErGaMrva+9EjRWm9fU/t3wu0S/PQRgX+O1AAsjSz9SrjzWb6Aycg2UX1prj6/88OSkbdomDIkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHF+qGy/40fUGRdwsT8+7/r/plwXJIee9/h5R1NkoI1vtorKxFl
	aukSzHd64/ne6ZsgdI9dyxtekI8bC3YpKMRTJ1wgV8yKVY/U3bWwpD8knrXM5j3Q
X-Gm-Gg: AZFdTZcQ97PTqkGlXJnv4gxvzruBWZ/mWmhDFCB8TKrDILbIHmKvuAaFEgkG2ggqH/d
	plv+Tdsw0U9+255pFkQR+3LgdoqRuDCAS433t10mL6MzFnKYYxDtHAANjHUO/XkqbVc3q9/IB68
	Y0GNQZvTOcPvwJ4SPkHXPOgLoC9PvMvTAXvqms4iUsmKyUst+qw5BbK2hRuS0LqO2jhO2NgQV3Z
	3y9KLWg/PaPGiNe8ZY94ZHoeF7PhjxC7V6nTscxIBdKIys4j2hHPLxnukgNBOycc3Gn2+3Fk34O
	4aH2OgxOIqm00VJmAExrElhypR2cV0uGo2LRvAS685xbnAM/601j5hZslcM044H0/MRtI8fEu7t
	NweAbV0EsLTJJP5rsu/Cl/1pvm5qQGG+1xTSDlRrEu+c2wW/o5VWySWNwILSQnQAHpVsFMmk3st
	RKnGHAJY+ha/B2DskHX3tJMhRKdIbXCYu4KYrYSIY+DqbKVkUpadNMDGksmDicAiYCPNv0NX4kK
	M8GDscKl0xXPNLNJHv1oyO8gaplYuQ9O+B5UGUspgQSdCIpuDF8Q4cPCqvKVNBDKjDk2SSIi6iL
	4OBNrEg7R0rTxSlYhsGDPAi5lnWHttH0wHwc7DyPtBKQSbrCiBTO8Npk
X-Received: by 2002:a05:6000:288f:b0:4a5:ebcc:2260 with SMTP id ffacd0b85a97d-4e0496ecf48mr7163944f8f.29.1796844416730;
        Wed, 09 Dec 2026 11:26:56 -0800 (PST)
Received: from barros-lenovo-ideapadloq ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm8392313f8f.2.2026.12.09.11.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:56 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Wed,  9 Dec 2026 19:25:45 +0000
Message-ID: <20261209192616.314864-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi SJ,

On the hugetlb series you asked what the real impact of the TLB issue
is [1], and the 'aging_flush' half was deferred until there is more
data [2].  You also mentioned that similar reports mostly came from
small test workloads on large systems.  What I measured on an ordinary
laptop is such a case too, but with THP "small" means up to ~1 GiB
here.

TL;DR: the THP 'always' case of damon-tests' masim-record.sh (disabled
in 93dd611) gets 0 MB where ~10 MB is expected, because the hot
translations stay in the CPU TLB and the accessed bit is not set
again.  A one-line change that flushes the CPU TLB for THP brings it
back to ~12.7 MB, inside the test's range.  On this machine up to
~1 GiB of hot THP memory looks idle to DAMON this way (with 4 KiB
pages, somewhere between 4 and 16 MiB).  aging_flush only flushes
secondary MMU TLBs [3], so as far as I can read the code it would not
change this.

Setup: i7-14700HX (8 P-cores + 12 E-cores, no SMT), 31 GiB, distro
kernel 7.3.6-11-omarchy (Arch based), unless noted.  The P-core STLB
(CPUID leaf 0x18) has 1024 entries for 4K/2M pages plus 1024 for
4K/1G, so it can cover up to 8 MiB of 4 KiB pages or 2 GiB of 2 MiB
pages.  VM runs: virtme-ng, 4 vCPUs, 4 GiB, damon/for-next
1ae6517ac9f7.


damon-tests masim-record.sh
===========================

Run as in the test, stairs_30secs pattern only (expected WSS ~10 MB),
damo 3.4.8, perf 7.3.7.  Median WSS in MB:

                                     THP madvise     THP always
    range accepted by the test       9 - 11          7 - 13
    bare metal, distro kernel        9.99 / 10.06    0.00 / 0.01
    VM, damon/for-next               10.02 / 10.06   0.01 / 0.01
    VM, damon/for-next + change      10.15 / 10.06   12.80 / 12.69

The change (to confirm the cause, not a proposal):

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..41e912b68478 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -114,7 +114,7 @@ void damon_pmdp_mkold(pmd_t *pmd, struct vm_area_struct *vma, unsigned long addr
 		return;
 
 	if (likely(pmd_present(pmdval)))
-		young |= pmdp_test_and_clear_young(vma, addr, pmd);
+		young |= pmdp_clear_flush_young(vma, addr, pmd);
 	young |= mmu_notifier_clear_young(vma->vm_mm, addr, addr + HPAGE_PMD_SIZE);
 	if (young)
 		folio_set_young(folio);

On x86, pmdp_clear_flush_young() flushes the range when the entry was
young.


How much hot memory can hide in the TLB
=======================================

On bare metal, a test program keeps writing one byte in every 4 KiB
page of N MiB in a loop, pinned to a P-core (one pass over 1 GiB takes
~4 ms).  DAMON vaddr monitors it via sysfs with sample 100 ms, aggr
2 s and min 1000 regions, so the right answer is 20/20 everywhere.
Size-weighted average nr_accesses:

    size      4 KiB pages    THP
    1 MiB     0/20
    4 MiB     0/20
    16 MiB    18/20
    64 MiB    19/20
    1 GiB     19/20          0/20
    2 GiB                    18/20
    4 GiB                    17/20
    8 GiB                    18/20

Both blind ranges are below the STLB reach given above (8 MiB and
2 GiB).  The 18/20 from 2 GiB on shows the THP path itself works.

I did not run the flush check on this program, but I counted its
completed page walks (perf stat -p, user only, 10 s, without DAMON;
sum of dtlb_load_misses.walk_completed and
dtlb_store_misses.walk_completed):

    size      pages    page walks in 10 s
    4 MiB     4 KiB    1,752
    16 MiB    4 KiB    ~1.2 billion
    1 GiB     THP      657 / 2,137 / 575 / 653         (4 runs)
    2 GiB     THP      2.00M / 2.02M / 0.80M / 1.98M   (same 4 runs)

That is one to four walks per page per 10 s in the blind cases, and at
least ~8 per page per 100 ms (DAMON's sampling interval) in the others.


Cost to the workload
====================

VM, stairs pattern, THP always.  masim's own accesses/msec, two
alternating runs each, DAMON via sysfs with default intervals (5 ms
sample, 100 ms aggr):

    kernel            DAMON     accesses/msec
    without change    off       138872 / 133147
    without change    on        140251 / 139911
    with change       off       140566 / 140760
    with change       on        138909 / 139884

DAMON with the flush vs DAMON without it is about -0.5%, while the
runs without DAMON alone varied by up to ~6%.  So it is below the noise
here, but this is the easy case: masim is single threaded, only ~10 MB
is hot, and it is a VM.

Reclaim already does this flush for THP (folio_referenced_one() uses
pmdp_clear_flush_young_notify()), though much less often.


Not tested
==========

- the other patterns of masim-record.sh with THP 'always'
  (zigzag_30secs, and the hugetlb '2mb' one)
- 4 KiB pages and hugetlb: neither ptep_clear_flush_young() (on x86)
  nor damon_hugetlb_mkold() flushes
- paddr and the DAMOS young filter, which also use damon_pmdp_mkold()
- other architectures and real workloads


Questions
=========

SJ, is this what 93dd611 means by "On some systems, enabling THP makes
the error rate of masim test too big"?  I get 0 MB both on bare metal
and in the VM, so a wider range would not help.  If the tlb_flush
preparation action you suggested in [1] happens, maybe the THP case
could come back as a test for it.

Krishna, are you still working on aging_flush?  Do you think the CPU
TLB case belongs there, or is it a separate thing?  I am happy to rerun
these tests on anything you post.

I can share the test scripts.

[1] https://lore.kernel.org/20260830180411.103772-1-sj@kernel.org
[2] https://lore.kernel.org/20260908135156.97481-1-sj@kernel.org
[3] https://lore.kernel.org/20260830051407.50008-5-kiyer@crusoe.ai

Thanks,
Guilherme
