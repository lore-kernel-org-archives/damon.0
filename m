Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798054443;
	b=NN7yCZXS1Vzh8G9IFEj0wQBIDGk8YjBMmUjPe3XkqKVIKi/gFYhFNyE80ai3UJe7sBNX
	 uVGwh53DZims5F4EvmV5Ell+M6MOI8s6dHVdZKj5Zij5+VlNWHNQYYFY8qZAN+ncuDwxw
	 C4Ulnr5N6YJZuY8YQ9mK3/GfZlt1QB/uX6OT9iXGmX0Qk6CWxzd0QcduhAh5Cwj2pq+F/
	 gBkFSCy32vxXZwY4SonI/vM1tMc7lXNuyMkDnuvW8NBDSnB9s6Wgz/iDmy0K5rQaVFlPA
	 gXa20/ikz3GXJJ+uQTiHLK/Cs/uRJr28ZZ65WRvtf5+P0kiI48ZiFIxOjvMD4yRbZzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054443;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RwcziJa9/sfqf7nb62Q2px3EM9bPUSl94XpjgWeYwbs=;
	b=gSfdpibOvDDLOXGXPA+i34TdFXCYKS4qlQZfVffSdRv24RHkYVAKd7jQdJz8n9qvakV2
	 UsQSIFn+iiDVCtnw8mmWoi6o+Bn1x8QKIR32uNZQFjYLy3qIhGv/eDLy4Vud5XqttnyHG
	 5p1bzfhuuE7oXPPwWQTaYXsx0K7qf+IsJsxpb9foDOpREHsiR0JIaf76dKwoiXc+dDnXK
	 NzyxtY8dMyIoSrrZXPHwACB9FAQUKy6GV+DUFHcCcmVWnkmtb72hKv0ol4gWJBiwXl3qz
	 szEIQE27q1VKtm/MqPcUB1awlTV0+BPGB0/MtgYJpVEw6qSIVUTaDWrFWi56kVrRq/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC1mymZ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ED4606A31A;
	Wed, 23 Dec 2026 19:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC1mymZ9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798054443;
	b=CbUYv7Zv6UkT5hKzfdaIXfriQJk5/fgktKRkoZEHz0+mNc2dCBUR/nOfXSt1qfJlnKwd
	 7f9EFnvRMZHI44cKqS9DMR/vCgx45b06JA2pi8KqwTis7g4tuwoZWSYD1Nigsy0S7L2hv
	 iK+t4IUUPZteO3kMXn9d7DAmtH2iatHYQDI2Pmf0c0sIlrwuN8+IbgJx5Q8EYZX1GjGTS
	 3vKZ5lhuTHNYkE11r4D9v20xpYveJJGzkicSJ0/qlfrVc8XjasXjNFOH/kQjixC7PNUjp
	 BLVGuQtA2VViE2pESBb+N9gH4gxx/wR6g3V1WQRBJOGDjOBzhdwQOHXUPHpPps4Gk1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798054443;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RwcziJa9/sfqf7nb62Q2px3EM9bPUSl94XpjgWeYwbs=;
	b=Rzrp/PayKlGoTABCp3XAYL6RGAFj1ST9YjbExkIHzhd4vCPlrKg+OKN/eK2omODddKUa
	 Z6wF5Sy2YbVItlgTVrz9vcE9Nz1rICCJf6pE78saFGFwYs/Xnaq3kzTgbEilSVbs1c9bP
	 jVLtScK24hsJ7lyK6QiR4yslASX0ZNIS7QghrdlMTmyhOR4h3ryXtVMj6WXxW1ifxtoOX
	 2R/T0lRrLXhcGyzEvNoREkK+x1xsyTdH3Yx13EQb8CHs6klXrWE5V5LHdyeOHW42DfsvB
	 FuhW/A8Ae3p0/x5+1NxGP+MFk4filGcRWkoYGhK/64lGze+Wkd/vbUnd46D6655ZRoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8ED1E1F000D9;
	Wed, 23 Dec 2026 19:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054443;
	bh=RwcziJa9/sfqf7nb62Q2px3EM9bPUSl94XpjgWeYwbs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QC1mymZ9Bz13ZjR/+6ge4PZtzSIZOs5Dc+efT2kBA44f1TBAkIzcSiUcAIcK+b1fe
	 JNt7/o8XrAt+kiQf59f4VeWt2tyBvObGsGQlcGYVIwZa6Vv8LpncGLjRKUzrYA+/Ka
	 L/7j4ZgU99gryrHd5LHgYSrU3JgrEhyy2kMPABIR245cqgRzfHrKnKrISU+/bLt4tz
	 H0dWTleAFpPj1xO2XbsBD1vLLVGnEP9kL+uLd08AGSkM1BIk/mBDw+dnW0RD/s4bvg
	 SjmBLtaMu8HNIioYqVoeOPrnYR7y6xYJfwxj38CKSYW0LTqDEiWWcKdNxKJYhD/dZj
	 lEsw2tvY6+R3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1BAAB5710B;
	Wed, 23 Dec 2026 19:34:02 +0000 (UTC)
From: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Date: Wed, 23 Dec 2026 19:33:57 +0000
Subject: [PATCH] mm/damon/paddr: keep the workingset classification on
 pageout
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-damon-paddr-ws-v1-1-fd46b02824e1@crusoe.ai>
X-B4-Tracking: v=1; b=H4sIACQiLGsC/yXMQQqDQAxA0atI1g1oRKW9SulinGQ0hY4ysbUg3
 r1jXb7F/xuYJBWDW7FBko+aTjGjuhTgRxcHQeVsoJLaiqhGdq8p4uyYE66GjQvB9x2R8BVyNCc
 J+v0P74/T9u6f4pfjAvv+Az0m4hRyAAAA
X-Change-ID: 20261223-damon-paddr-ws-5affcb722ed9
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Aveline Noir <jm5905938@gmail.com>, Kairui Song <kasong@tencent.com>, 
 damon@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Arijit Desai <arijit.desai@crusoe.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798054441; l=2192;
 i=arijit.desai@crusoe.ai; s=20261130; h=from:subject:message-id;
 bh=y/mI84G2u1DxHVhMgqhDeNtO9Lw3eZdlyV5RAc47KR4=;
 b=0rxQIxU3nLzh+45fVR8g64h10W9okgpYSEpx920TJhx2UWI8/4+zeWapNq53ITJckHDEozfNa
 pYHqR/1ImXfDLwDQxob307FNugAWrb86f5JC8jIqT56rlnUmCEoPljZ
X-Developer-Key: i=arijit.desai@crusoe.ai; a=ed25519;
 pk=fhZ7RksdC2CoJKc9JE6T3wo7VKQBq4PybPWqWa0K248=
X-Endpoint-Received: by B4 Relay for arijit.desai@crusoe.ai/20261130 with
 auth_id=1704
X-Original-From: Arijit Desai <arijit.desai@crusoe.ai>
Reply-To: arijit.desai@crusoe.ai
Content-Transfer-Encoding: 7bit

From: Arijit Desai <arijit.desai@crusoe.ai>

Under MGLRU, damon_pa_pageout() clears the workingset classification of
a folio before paging it out, so memory PSI does not count its next
swap-in.  Keep it, as MADV_PAGEOUT does: clear the young bit, then cap
the refs at LRU_REFS_WORKINGSET.  The classic LRU is unchanged.

Tested with a 256 MiB anon slice made workingset, paged out by DAMOS
paddr, then read back.  Before, no swap-in was counted in PSI.  After,
every swap-in was counted, as with MADV_PAGEOUT.

Fixes: 65e4e46b5c31 ("mm/damon: convert to LRU refs based operations for MGLRU")
Link: https://patch.msgid.link/20261209-mglru-fg-v9-12-9a20fce0c70d@tencent.com
Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
---
Changes from RFC:
- Sent on its own, as SJ suggested.
- Open-coded in paddr.c instead of a shared helper, which fixes the
  CONFIG_LRU_GEN=n build.
- Added the Fixes tag.
- RFC: https://patch.msgid.link/20261219-psi6-2p-v1-0-4b87777e7d23@crusoe.ai
---
 mm/damon/paddr.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 76eb45267283..1f89144b54be 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -296,10 +296,23 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		/* The region is cold, better drop the hotness info. */
-		folio_clear_lru_refs(folio);
+		/*
+		 * The region is cold, better drop the hotness info, but keep
+		 * the workingset classification like MADV_PAGEOUT does.
+		 */
+		if (lru_gen_enabled())
+			folio_test_clear_young(folio);
+		else
+			folio_clear_lru_refs(folio);
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
+		if (lru_gen_enabled()) {
+			unsigned int refs = folio_lru_refs(folio);
+
+			__folio_set_lru_refs(folio,
+					     refs >= LRU_REFS_WORKINGSET ?
+					     LRU_REFS_WORKINGSET : 0);
+		}
 		if (folio_test_unevictable(folio))
 			folio_putback_lru(folio);
 		else

---
base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
change-id: 20261223-damon-paddr-ws-5affcb722ed9

Best regards,
--  
Arijit Desai <arijit.desai@crusoe.ai>


