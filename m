Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826408;
	b=P/GDoy9Sg2Z3y2SJJqHmz1hhLmNYblDezsGGDiFkLCumFOdLHGyy0x5B6lEc84UolilN
	 dmDgqAyLSdysQ4tSxq7fviGekRP9gI562+gClRd/oTwO5iBjbDGHNhxjDzaOzYcdAtlSa
	 egH1pKdkguqYelQ7CxF9oXMsBHig1+OfMvayyFG2gR6re5IY9ofO52oOmwAIXWt95axn/
	 YWQPeieni+CwpXu9xh40JatvBC3G9DQ0R2wz8Go6PMFqBs70XsBimRuWmpSSpMS9ejqeC
	 Daybq9e0CKEo5rV2fBWNq2rqVlxWqCivJz1GaR4SwGZVkC1Ajx6R/+kdPwMuOIZidkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CRRF0sBN+VLfMUAj3Om/SYrq1EkEb32gbdtRJDAiSDU=;
	b=sToWo7HlEHjiZJgqCgWAimBlB6Mj2xhER44XvB9pWqmpsGUFC8z5NMy7ynBn+TXwYCTA
	 XPPTaNpoaNGcn4Ma9mzvi30r4JYK0iMpv4AcwFCWOfPAzKqcmU7Ln8Dg95Y7kbXwdJfnQ
	 7nU3aWctdXT28M1k5Pasf7UtwbyIteXnTHkfQ4EIXPigTQREOEOI8BHXWj1XCp2i5UpqS
	 0CF/A1b+zF4hXhNQ8BRg0uheojoqCbLWHPN2Wsro/RKcgi4jpMHrdt19QzSRG7iReL4Ol
	 +y7amPG8JHmusyUbGYpfN1OEx6AF4oz6nuSIT/InEGt9Y9Psrm/xoZw0StoMvvXj7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdpEIs6X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9085A606A338;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdpEIs6X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222A01F00A07;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826408;
	bh=CRRF0sBN+VLfMUAj3Om/SYrq1EkEb32gbdtRJDAiSDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fdpEIs6XsYItoKaIDp9VCqyEkiLsXWlsVLiYS9a6W6VnC3+GKS/QQDDF0tdObbdQT
	 NvT5JM6osyZX7j0iIWNBpZ1DMrncVBg1pEeiCxIGmZJ2MUudwWhqIYz5JqJuA2kASN
	 o1EgBFmoloC5K/EOeZacaDAbOksLDT2JynHmDIOCM5QKB7pUC7ByItwiSWDsg52mxe
	 xCqLftiVtXivC9+PXqWHM9b7pB6qs8VaOr3xKe8djk0MDdsY8n1SGMvESFWtPyNuxG
	 LPxiifGNC530kyRG8uvGmxBsWtatsmBB4FflvVxZCxmCQikFB8CVt0L2NWyrdJDQG4
	 eK2yxLoKMXRug==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH mm-hotfixes-unstable 1/2] mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Wed,  9 Dec 2026 06:26:37 -0800
Message-ID: <20261209142639.87202-2-sj@kernel.org>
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

For DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP, damos_calc_eligible_bytes() walks
folios of each region.  The walk start and end addresses are calculated
entirely in the phys_addr_t.  To retrieve the folio in the loop, it
converts the current walking address to pfn.  To advance to the next
folio, the pfn is again converted to the physical address.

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
Fixes: 9138e27a3bc3 ("mm/damon: add node_eligible_mem_bp goal metric")
Cc: <stable@vger.kernel.org> # 7.2.x
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a1ac9cd65c33..c512e2affb95 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3085,6 +3085,17 @@ static unsigned long damos_get_node_memcg_used_bp(
 }
 
 #ifdef CONFIG_DAMON_PADDR
+
+static phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
+{
+	phys_addr_t pa;
+
+	pa = (phys_addr_t)addr * addr_unit;
+	if (sizeof(phys_addr_t) != sizeof(unsigned long))
+		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
+	return pa;
+}
+
 /*
  * damos_calc_eligible_bytes() - Calculate raw eligible bytes per node.
  * @c:		The DAMON context.
@@ -3116,8 +3127,8 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 				continue;
 
 			/* Convert from core address units to physical bytes */
-			addr = (phys_addr_t)r->ar.start * c->addr_unit;
-			end_addr = (phys_addr_t)r->ar.end * c->addr_unit;
+			addr = damon_phys_addr(r->ar.start, c->addr_unit);
+			end_addr = damon_phys_addr(r->ar.end, c->addr_unit);
 			while (addr < end_addr) {
 				struct folio *folio;
 				phys_addr_t folio_start, folio_end;
-- 
2.47.3
