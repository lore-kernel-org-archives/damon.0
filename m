Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742968;
	b=acVHmHzukamJHBQKN2zkP4Omlq30nppsCmIFU/E9Xf84vVQANyAO9v2EROigs6EUNsM/
	 kriTgbh1P88h5vWNc+Zr2hG8RObVC+sX6s6D0hHFb/ZVHqaLWF7NfP+O2hhlw7tu0s8oS
	 /8yCvaLrXwyB/q+KQBjCER4E9nTM1BMvnHscSKaMMVi5llzJVAcDurISzHz58TLwdaZOF
	 0vLQyAIvOTF//XxANpZfirFVLBCAQwKLosGNl1R1W8t/1c0RKGwKEJMwHxMvsWFCcTrJA
	 YhVkfYQKLf7LbGCSH8788lMdhw7MciyLa6R6LHRTcAojWyuAKa2i/Ylx+mSZDUSGH/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Mt70Aeh1+sePyODNA/lDG6etoMcCpm2bAuN2HCP+9qk=;
	b=vUvNVY/xTw6VROVgKhxSyNssIZjHJcVUZnX9HHvvWIIFH/FO4nRIN1Bst+ZwZBcKHLHm
	 ja76x5LIkaKZj3/nDOz13gcflXtCSApGa7yK34felGCz7YWLE/V2J2TMBNiRrGNZYsRwI
	 6mDmRSi2BzCRVZ/MDeM1dDuAfhDEZrNO7mfItpr7Fbf6hphAnZJeTB0H16i6HDcMbj/Oy
	 5re/QZj19j+z7eBU6q4JG5EfjcnFX6DKh1xRFH1GghLZGZbyxN4gSFsSLQ8YuPpIvh2pP
	 HSZRvIP6VWoq9ItF9mKeEliA+9MtSV2GILf+pJx6cEvpZx70y6BxzJNJslMJtJhgNuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVcd054r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA25606A336;
	Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVcd054r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5621A1F00A13;
	Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742968;
	bh=Mt70Aeh1+sePyODNA/lDG6etoMcCpm2bAuN2HCP+9qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aVcd054rtJq+ZNjM07BWmGcv2PGo/DceWm2o8yPiE00v9m7Rb1KKVBbUWaE87rYUK
	 LVPr2x1gKHr9Ds7437jnw5DQYLuFbMCkZVPMLGFdZBSGrFXPRZmuLFaXMNf7r1KA14
	 zu6QqRvzQWGqyGZSrjWa0GosR8M8IiHUeSSrsT8r5I4zzTQCDt39IMYrHWmQIyIZo4
	 HMgiY4xRIYEllnYM89HgT0cHVRQDe9vvexWLsx8yLnfL00JWDkMHNFq0VmvORs+sg3
	 hpUDoq45pILgwc2kZO+JCJHG2/z1MS/mgQsg9ROMUphgwt9AYJ2JI9bgDobxoaF49M
	 qpDC2TOSkTIww==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-hotfixes-unstable v3 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Tue,  8 Dec 2026 07:15:52 -0800
Message-ID: <20261208151554.96430-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208151554.96430-1-sj@kernel.org>
References: <20261208151554.96430-1-sj@kernel.org>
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
