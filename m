Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826408;
	b=PZ5JGKZdrt7c0pTbbZpSjZsXV310GXdyBtOyo7fI+mM37IuaCEmGh0tv91foYgAuunht
	 2D1ziyMYR5A6C0Ef/R/LjLh1w+UiV4Q7pj99Bb5BhGDTi5RkYUiatzZU7/A+10Eaz4BV3
	 hUAKDY1MM0f4Ktf4Dptj5f50j6xyuIaZcwg+nz03dilnJVleHeRF99/sb/F1RQ028tDXP
	 3pRKr/nfHs/kEhNEmCMhvPOQluNfYbM6uTXEzD0EXGNGfuYKi0LLyD+/+DbPY32NPT9CF
	 MVbCxJgzYNzonz1DcrZwBH6GWLIFiPgRuue+GCAC/FIdjrPTsbt12oVe7btc6fquQ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Mt70Aeh1+sePyODNA/lDG6etoMcCpm2bAuN2HCP+9qk=;
	b=rb7uVWJ1EcCoHQYFPw/sCLifs9wU+qrX0LqIz6p7rUzG1zgvWGi8bdbT9NBdjvP+bbAo
	 zuBLrblITcDnlLON7152qwKe9K2eJAcPxo+R+KoJ+FxGZsCXzZc4LzUpe0hNxGyBhnaf9
	 0ltveozTKMzaoCDDX7Z/65h5hLFFHrIcVwiYy93+NekFia7FB1isN7QRFbagZt01733af
	 6eiRoWzHp8ojYdQ8CkZcDQSL3habEkK8tIgpuVw1t9rfFwbxYcc3dvL1kfOnuB0ueW9Ma
	 HMiL797OagVU78o8Z1nA1JxGg1ebX+UlydJpx0hXp5BKYFcMwd1QYg6HWKCxVUOcG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3WS1K9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C44606A31D;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3WS1K9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77EBA1F00A11;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826408;
	bh=Mt70Aeh1+sePyODNA/lDG6etoMcCpm2bAuN2HCP+9qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i3WS1K9sKt3vzlOVlovl+d6FukNzFEaCrTckHylVBxskAdlGQDtn0u5CC5ch1zxdL
	 vRdkCj91LQWD/j5PBT/jRv/EMkk24WXJk33NPjpIRnSbRtXWA8FUCUHh34r/h4CUqU
	 JVXrXpPTrOjHaIU6bvug57bgR30KPv08n79qf6JQtJ2qHC7rIrPuPMPd8UyKSn8ax7
	 pb5kdaSBddLOSvoZ3eVMG+0kQ9bfO/mQn0aSMSB5D9lFggGVZPOehXXYIr4V5kaiot
	 yhqV+Ve1Af38AKTWFsFl4y5qeEVW7nrW9faNvZumcsBzqbc4/JKCgxXDekXp4s8teX
	 hXUqUmplChJxQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Wed,  9 Dec 2026 06:26:38 -0800
Message-ID: <20261209142639.87202-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209142639.87202-1-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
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
Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")
Cc: <stable@vger.kernel.org> # 7.4.x
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/paddr.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 1ef4ed1d86af..b18a2bf897ec 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -19,7 +19,12 @@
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
-- 
2.47.3
