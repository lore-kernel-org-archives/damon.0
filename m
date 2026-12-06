Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593537;
	b=fdeVVphOygUQGpHMVK99viAZZF4jtSIVQIk4IneLFHHC8Y6I3Kax8LjFhByNlctcLAvP
	 18/sd9MMxz+SvzHAfScV82gEvclBzagCr8LuxlDcwE9AijjW9TMvPcOMYin5nd5GccSne
	 Dofql9SGAmQdiYoGbLGtkBvvPOk38td1YXJhg86ekjB1KXhmX7ivhKHEdN5kWxmHh8KbO
	 n14rZ/xvZoVqH/V9AUHlgKEMFBIQ1UA2j9mhPzMe93NET9jgm0plVTjpWOrp+T3A/Xea8
	 Q4UQycIjJ0Wl/mJBHriD8j/rwyywJYtG+mAEIfkRNZZQxpgTT94kwOoL9iwHgvQVF5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4uHVFYwEl557RvNrQW/AfYNlMWzeqtd8ffH60dkz9gM=;
	b=yrzpnoevXoX8v+Z2ZC78Fu/zW/IaJhyROvSl90AaghDzHjTbdIRGH2QFtuXi8h/CCRG6
	 GhWAnevSw7exKVpJhY2tAAhe2+lKChhIiPJz2cQOuyrG1dk/07VQnuwzpX+pu0a6VdSg6
	 h5uDwrCGavGECFO8Nwqdz/bBfkSWYQ+fgqgNMtnqeA4k1N+URRdWLy0j2E5ZQ67oZcE/J
	 +U5fFg3aCPsThiC4+anYagUPY1pDkrq2llGZ5D5xQJdOf/uNURo86fU8Hf6vqNd5P3SpP
	 nxeIQL6zsaX4TQdQ3RdW/WtAsIAeGBxussbud+5M/UYMisBB4yNjpxACekvXtaj4UWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltVzOf1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F24606A31F;
	Sun,  6 Dec 2026 21:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltVzOf1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DDC1F0093B;
	Sun,  6 Dec 2026 21:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593537;
	bh=4uHVFYwEl557RvNrQW/AfYNlMWzeqtd8ffH60dkz9gM=;
	h=From:To:Cc:Subject:Date;
	b=ltVzOf1CEOqJyD6+hjHxspTqUmbsTdiCKbXt2zvEMnwGC9xyD3FRI8JlRyX9k3/fp
	 nMjzcyOr4yQ6YSGDGtES9+xLh7J1zXtq4Y+KTzwMdBwNDZzGxngDcgtvR8vO6VIXSu
	 ByDD5a8pjF5W0wXede9QkIf/cKppvq5MXcxl9N9dm9MvUauoHCivIAN1qtb+j/7Umi
	 02FZZ83oO4t7lZ6MFVfxy9CHqPsMG75AFKOHDCJ9agUQwQkrKq0NnkiBsiaUfiIG/z
	 dsD+uctBCZuE/7kRjgxL40Voql8HuSpW7pepQWHOci5hrTj3CGwJRX78GLbNPj0GjE
	 fo3mjPJSiODOA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [RFC PATCH mm-hotfixes-unstable] mm/damon/paddr: return only valid address from damon_pa_phys_addr()
Date: Sun,  6 Dec 2026 13:45:18 -0800
Message-ID: <20261206214519.85869-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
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

DAMOS action handling functions for the physical address space, such as
damon_pa_pageout(), walks folios of the given region.  The walk uses pfn
of a given physical address to find the folio.  PHYS_PFN() is used for
the address to pfn conversion.

In some systems, pfns and physical addresses could use different types.
On 32-bit systems having Physical Address Extensions, a pfn is 32 bits
(unsigned long) while a physical address is 64 bits (phys_addr_t).

If users set a region of addresses that are extremely high, the address
to pfn conversion could wrap around the ULONG_MAX.  The wrapped pfn
could again be used for next address calculation.  Because the loop end
address is calculated in phys_addr_t without such wrap, the folio walk
loop could infinitely continue.

The issue will not happen in real use cases.  Real sane users ain't have
such a setup.  But the consequence is bad: infinite loops.

Fix the issue by limiting the physical address to the highest address
that is available for the given system.  Calculate the upper limit using
the max_pfn.  Apply the limit to damon_pa_phys_addr(), which is the
single function for all core address to physical address conversion.

With the fix, a slight behavioral difference under certain rare setup is
introduced.  Let's suppose the user sets monitoring target address
ranges beyond max_pfn.  Then, DAMON will effectively map every
beyond-max_pfn memory to the last (max_pfn - 1) page.  The last page
could be monitor-sampled multiple times in a single sampling interval.
DAMOS actions could also be applied multiple times to the page in a
single DAMOS apply interval.

The impact is that DAMON could be suboptimum on the specific and rare
setup.  But it is much better than the infinite loop.  Sane users ain't
make such a setup after all.  One possible workaround is using an
invalid but safe address as the limit, e.g., PHYS_PFN(max_pfn).  But it
makes damon_pa_phys_addr() return an invalid address sometimes.  It
could require callers to take care of it.  For code simplicity, allowing
the suboptimum behavior under certain unrealistic setup is a reasonable
tradeoff.

Signed-off-by: SJ Park <sj@kernel.org>
---
damon_pa_phys_addr() was introduced by commit d8096848e73e
("mm/damon/paddr: support addr_unit for access monitoring").  But the
infinite loop issue has started from the adoption of it, starting from
that for DAMOS_PAGEOUT.  Hence setting the DAMOS_PAGEOUT adoption as the
Fixes:.

Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
Cc: <stable@vger.kernel.org> # 6.18.x
Signed-off-by: SJ Park <sj@kernel.org>

mm/damon/paddr: infinite folio walk fixup

 mm/damon/paddr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 2cfdc356b415..41bbd47fb415 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -5,6 +5,7 @@
 
 #define pr_fmt(fmt) "damon-pa: " fmt
 
+#include <linux/memblock.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -19,7 +20,7 @@
 static phys_addr_t damon_pa_phys_addr(
 		unsigned long addr, unsigned long addr_unit)
 {
-	return (phys_addr_t)addr * addr_unit;
+	return min((phys_addr_t)addr * addr_unit, PFN_PHYS(max_pfn) - 1);
 }
 
 static unsigned long damon_pa_core_addr(

base-commit: 1bf8555f485409fa2e71c110155a355c07664f94
-- 
2.47.3
