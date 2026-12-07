Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657924;
	b=jeebCmZVbGJSmIawcyn1M+T1AeDgpgtyo2BoczY5cXXwX1w2jb7lLVVAGl6ka2dTk/RJ
	 MJ8yyU+Nfxoa1A5Lm2YWOtycq+SNxcLWJh9ZOJ2qaoJuQqa4F3dauQXQCWcmogp8bo+b2
	 0TVRcOVV7QArXNIdJYrCOXAkUo1a6qW+dUpw9sVRE0Zk0WdG1iCtYMEnElY52yxtjFnPO
	 cQsRvlrNSF1X2T8/Nx6/3FvYgHSzHI7aKMe+SnqeX3x6hVsV/abHwGCxwJgbo08B+ne5Y
	 DhqqRFgoucx/t9KAJQcwb4/XLJPGPM2L3thfwmp6pANiTBDJ5y0iMX1kUduy4/6f5EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2uhJOFtz6eQRobMg9ZvsSCZWWy3kKVGOEMQ0tds38Mc=;
	b=toFMb+0MTdxmEaO8IKxVL3+RDu5LCX9jgjU+Br593s2bdNhF/uz8fDhOUgziK0GQjGZw
	 4mz2cVEN4BsOhNimnsgbH1NtNbBZc/+UbcqXbdK5f4wzoq114QLNK2w3jhD8i2DLFWVL8
	 XldngfkbbBF5wdtOmblVei+KcXfw6UWweDkrMRBOTzAMEZgCJjUR/4jQFQM6dL4rtjCci
	 q2t/DKQaK6NF+UITGnDjiSn1HIwVQ5TeUgGCCVDbMAYsM7o8mj5oKhSOyTmEl4qG3/NK6
	 xc+nMEjkKndL6UOUny4xgA/9tlgKR8HNbBRiqjRU4nSnSa94NyLo0p6xBkoWh8W4DGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ5yzZmq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF34606A333;
	Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ5yzZmq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5050A1F00A11;
	Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657924;
	bh=2uhJOFtz6eQRobMg9ZvsSCZWWy3kKVGOEMQ0tds38Mc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nZ5yzZmqBsYpw13XwvGQ7wkxSV+As6G5pmKPntE/si9Eq0Cd4KD/ZbGi7b5AhKxrf
	 jb6dmsk+vido4oKp6DV3o3+rZVVSd4e0jC4TyAdCd3x7ENnCSPHFYfQkVMjzgGeOM/
	 QS0YDaXhkhIqKuO2N3fLq4/010NoHoiEjwwif+dDTjPAG3F/OWmO7bnD/YIglx21GP
	 uTOsRNjzNdumw3ZGXIMeb70E5OSIZbrlyn40Q/RKluFNPIHV0ZPTdLidblgPyNkPsF
	 OltL8vGGEKCJQErzezxN9pe7UbuYvAEk7V4S0aQ6iEAG25sdmFAq00zWrJ8Bn+MZMv
	 dWb4JLvu9mtYg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-new v2 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Mon,  7 Dec 2026 07:38:28 -0800
Message-ID: <20261207153830.92070-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207153830.92070-1-sj@kernel.org>
References: <20261207153830.92070-1-sj@kernel.org>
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
damon_pa_pageout(), walks folios of the given region.  The walk start
and end addresses are calculated entirely in the phys_addr_t.  To
retrieve the folio in the loop, it converts the current walking address
to pfn.  To advance to the next folio, the pfn is again converted to the
physical address.

In some systems, phys_addr_t and pfn may have different types.  For
example, in 32bit systems having Physical Address Extension, phys_addr_t
is 64 bits while pfns use 32bits (unsigned long).  In such systems,
converting a high physical address to pfn may lose some information. The
physical address that is converted back from the information-loss pfn
could be lower than the original address.

As a result, the walk loop can continue infinitely.  The user impact is
bad.  From the user's perspective, DAMON stops doing the expected work.
The kdamond fully consumes the assigned CPU.  The kdamond does not
respond to any user request.  Users cannot stop the infinite loop, until
the system is rebooted.  The issue is not likely to happen on real
usages. The real users would not set such extremely high address
regions, and test their setup before deploying to the production.

Fix the issue by setting an upper limit of the physical addresses.  The
limit is set to the highest address that pfn-based conversion can be
done without the information loss.

Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
Cc: <stable@vger.kernel.org> # 7.4.x
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/paddr.c             | 8 +++++++-
 mm/damon/tests/paddr-kunit.h | 3 ++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 4104b8eb76f6..26d29b6c8207 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -5,6 +5,7 @@
 
 #define pr_fmt(fmt) "damon-pa: " fmt
 
+#include <linux/memblock.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -19,7 +20,12 @@
 static phys_addr_t damon_pa_phys_addr(
 		unsigned long addr, unsigned long addr_unit)
 {
-	return (phys_addr_t)addr * addr_unit;
+	phys_addr_t pa;
+
+	pa = (phys_addr_t)addr * addr_unit;
+	if (sizeof(phys_addr_t) != sizeof(unsigned long))
+		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
+	return pa;
 }
 
 static unsigned long damon_pa_core_addr(
diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
index 547e1b3c989f..4ebb89660854 100644
--- a/mm/damon/tests/paddr-kunit.h
+++ b/mm/damon/tests/paddr-kunit.h
@@ -13,7 +13,7 @@
 static void damon_test_pa_phys_addr(struct kunit *test)
 {
 	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x1000, 1), 0x1000);
-	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x1000), 0x40000000);
+	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x100), 0x4000000);
 }
 
 static void damon_test_pa_core_addr(struct kunit *test)
@@ -33,6 +33,7 @@ static void damon_test_pa_addr_over_4g(struct kunit *test)
 
 	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(addr, addr_unit), pa);
 	KUNIT_EXPECT_EQ(test, damon_pa_core_addr(pa, addr_unit), addr);
+
 #else
 	kunit_skip(test, "phys_addr_t is 32-bit");
 #endif
-- 
2.47.3
