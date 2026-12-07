Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657924;
	b=ON9a1MlmuZ/SMlp6wSMRkrHcg98u++RuXbCusigdhU5ucqrr6VxGM++yKAZy+s5b7F0t
	 lTuE7Ms9mPgzwKetHlIOi0tYgT8k+TPtZXWi0vF7mfh2uN4+D78f8SC80xc/2C9lN2WUP
	 vzH2VQN0mZVg+9XXvJPHtsHVWdhmS596JACxsGFfYURTUwA+VuZwd2/ExhvkwJ6Tx2hYC
	 sBcop2nFhOxfoh+fFSeQhXFW47u19hYvCz8/KDFptwv9yWsc0OpXC6PnWFwsLxPlURVVg
	 cBo1OhRhf9PRp5TwlBTRCmtqSHVuHegBXIf+z6Tk5shflpJyA5UgdL3TIWY9A/vfVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y8bdGcj2g9AXDprmZD8ist/bbjiHQCwJHGUZ2DZLJHQ=;
	b=k2x55dtjHwgUtZzmY7QX3owNaTwTXeshEPSN1Zp0lB6i6pVo3/y95DYfsNYVM6mvoqbs
	 QuHo1zdsLBfinHQNPSEoGngE6K7n57EZsDI142/XNdcjn68dyp/q8AvHBV/IzW9rmuHvJ
	 FdraegFzgb8jE2Pn7KsiTNngJ5gV4PQwyTIEqlbSImgzmKQBNFlC5crQltWcHkc6rWNPQ
	 McmlrHUycdTXmgquodoYPcc7SbL6vQhDiRrdrwcpCxcK9EDl1673o57IUaSoO8xV6J29V
	 LL+UsiCNDXAVhT64VQkDXXgy6Hkqz1/rl8zlJ1GwBym1VGU/pIFXCqXKSFWQfs4uQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljdtEKga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D865606A333;
	Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljdtEKga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F280A1F00A07;
	Mon,  7 Dec 2026 15:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657924;
	bh=y8bdGcj2g9AXDprmZD8ist/bbjiHQCwJHGUZ2DZLJHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ljdtEKgatU4Pp8ApKYPzm2TrWHQUwcUdubDRYH+Piow2uElU9OePk33eVEuiG7EI+
	 ktSkxa3UzW6az/CgKEaPKdRZrdj6cUQQ0KGiqjAPJzT06sQgaKLpkC+93J7ublTHMu
	 GVqNf3HyZbrsemRlgHAo7OTPiSzXybbJ4E/POfFmFP0TIfFbA2d10pY3bMn/JrFIF9
	 w5GjWNomCoWInWagAw//ZRA4n+4wawPtqguqwntnCU7ueihPbJWJYEKaqXBQMba7DH
	 TlUGzzYyLhTSkcHjxKqUK3KzUYa8C27YhBmyVMAm3Rh9cPete8aR8dpDtttoyAfoZT
	 Woa+Pa7hyRoyg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-new v2 1/2] mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Mon,  7 Dec 2026 07:38:27 -0800
Message-ID: <20261207153830.92070-2-sj@kernel.org>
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

For DAMOS_ELIGIBLE_MEM_BP DAMOS quota goal type,
damos_calc_eligible_bytes() walks folios of each region.  The walk start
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
Fixes: 9138e27a3bc3 ("mm/damon: add node_eligible_mem_bp goal metric")
Cc: <stable@vger.kernel.org> # 7.2.x
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 6dfa31cd2207..9995df4d9a61 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3200,6 +3200,17 @@ static unsigned long damos_get_node_memcg_used_bp(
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
@@ -3231,8 +3242,8 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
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
