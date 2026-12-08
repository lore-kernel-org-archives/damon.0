Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742968;
	b=Fa5upvAIlKz5Ok719KC07OXhHHVWz8ZdrFg89bN59tk99Gw8n1LF53jqjSS7mQlA0CPR
	 q8vPzbowhNDg00QaXKFbzu0LzXxWbm3ZkURMhWktW4VGZAeVr3BAu+9lWIHihlhsHWLKx
	 yG+ihLLck0LHRgfFMxnopwKshufvJOv48ehxqJ2IVzndcZx1KqGRFSFf9fu0YS3Q+ah+V
	 EV42KwpEgp6UoTtXmxy70KVzGB5qK3tE9263s9y0kfd8aPKk1RTLHAFMVW3vdX/xAPnl5
	 STLz6+sBYW4Yf5oRLqQat64sQst0ivhebGNiPc0ZPR9k9HAWIW7Yi1sZ+z2jF7ckx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CRRF0sBN+VLfMUAj3Om/SYrq1EkEb32gbdtRJDAiSDU=;
	b=H6VyMw7pGfRq7qLPOZbC87RDOBiUAVOOOsjodqII4CJOKEGSkLLi+PrAFpavyszCGzfe
	 sM+YSf7omvN1Nrk4zY2BJ6Lrv+mg14Y/NYydWDARrWMKoAElujAJuslT9U0exFTFGSVuF
	 AdffRUWoJ/xspy9LSaBsVGsPxstgnoNrKCpI6g0zRPAftsxwqHm1t3tOY4m3RDZFtrhmu
	 wU9a1sQmdbeHlfv6vXjuKs+F/JZfd97Lj6OQhvIPJkxDsuoPzMw6Kz4XmQoIt1pt5G0ol
	 fQlxbBq5TKQd3BX+zrHWax4xocv4oe1XduuB72pant8nGasY9H3NT/ujHwlnfda9FMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcpCTbTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C72606A31D;
	Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcpCTbTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0319F1F00A12;
	Tue,  8 Dec 2026 15:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742968;
	bh=CRRF0sBN+VLfMUAj3Om/SYrq1EkEb32gbdtRJDAiSDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gcpCTbThwSFOGqL0AkLULM21H562jYThZ5OqmcKXXLUPyqphu68rdiSBtqutQjRjJ
	 4pzDm84Yef9x1YY1yvMxbpPYRxLpeLZT/0fxK9iBBsFnrpDCOIJitG4AND+78MoXtG
	 y6VlN22LQdA80M4rwCjx0pAaFhd6JIc3Av/3XO/mmkoFHgNLeQlaeBApoBHAtjHltE
	 bWD6nEGMj6TNeJ7ppQpY1qjVIu1L9cxxwvKJqCn7ZauOtSsHwrtPVhG53DTpLceEYT
	 ga8M6HhsTSE5D3DE7dIMuhb7l763txUqOfU3sTgc7p3SURnsbG0XwtMbfw3v9ILL6D
	 9C4+0YAUEryiw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-hotfixes-unstable v3 1/2] mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Tue,  8 Dec 2026 07:15:51 -0800
Message-ID: <20261208151554.96430-2-sj@kernel.org>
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
