Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923044;
	b=wVXvsaE8zC6iZmkqrOlFJwX1ecnNr/lTUNqVjkt/AWI9ZV5PgqM33OrN2qMC2Iu+rRbl
	 WP1Y7y+NLm92gkVJT/18mQB7NNeCDjGW7DbXlNgC3CQavqxPJMuk2uqh1c1lZV12gBFxb
	 nYg8i9yQJ5vvh6TUJzhuFexpe4IZCq976NuQhGvktzTy7EqZZjgGZRO7CdnueaFCcTSlX
	 Eva6GCZBoLfbClSmLp/rbKLjLyf+PQpIaDvIrf4FAurDlrnaWRzN16wznil31g7LyIx8r
	 wDPTQsI3JTN7HVjweKUzkS1qtGOnSfdrAlh4SnE2N3hI/isTCqYDwYX7ia/4r9VOZkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
	b=qfWJvtRVmX7iALbKTaW1H7x/xCZLjNzpKvCuETUZDziq4fy7/d7xQPnjCw9tXxB+tvoH
	 atLEolSWBAM3R5mM3oWFhWxIW5sRbP4/9tPsvCLnTn+AGVlEuBc0z3AXJI7bAkQtwrUF/
	 YLlmDpKZOvccgsF/QHSavd0quhEjDLNUcRGMHyVweaIOQKct1PTizRa9wXcL3866M5zBx
	 TNMYPPXXmZ/yKH7A90LtAziJ0mmyDBpDntJqcuHtcBa9v1tVAWtt7nL/i86d9yhJot5Wf
	 oXm+hvmkZ852zvRvoBtfvHIt1xYxNV1BtQkUP9NU7pkohu79zzMTv5ofpmppz/gNGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pot8gTGR;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9178606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 17:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9178606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pot8gTGR
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso9585195ad.1
        for <damon@lists.linux.dev>; Thu, 10 Dec 2026 09:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923043; x=1797527843; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
        b=Pot8gTGRiGA36socZSZSbPH/cYuKw8JXdCoK5I66WdPLYtWmP/ZmA4P8aowrvRpJIb
         KqfMRYPPl9/6tM2JToYK28ifDIfsam0m3VKLCe9ET3Gs+YyLX/w1amz/1LbLwN3omG6F
         1H5e3w09dgkMw6s0P7kMm5AIYtdyPDi+pL8wGnN3hgA0tvBQCgHNnfEmfR6B2Pee4mHl
         1zMj+k4Cq+yvKN68ZHX+L2Gwz/iB3CPupOFbj/tYXbAebz/2iWh8a2y/fexvyoNOTJGw
         esJ04OpU4/QhAGKyz1u9drMXSMhkfqFepNjJbDk9oKF4hTsA7yuHycimuSCR2cfo7yA7
         TsSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923043; x=1797527843;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iJt9qeEX+9+fSKaG2alg1+f66iJuSu6Wxoq0cSLtDRQ=;
        b=yyr7TEOp0ip7E9nGK3R/AITSVgw/dRVPrROZM73qgWb3ZamvROtvfqoHruEnu6+FiG
         97oE0N7OmMiFK7f1YQJNnL7daNwr9FI7uB2KtgeqgBiydUtvvsuCnHna2jA44i2Aozil
         Th8ekcYH0gvMrMKCgRpua7gCKVN28n5EfvlOpBJIiFlEa0WzaQTIUdXrDyBcpnrwLDRn
         INd0sSBU6Ak+3kzZxgiw4TXf/aPS+eO9r+K4B/08QtQD+untiwiMbla5QVz55b7XxCku
         4BgF8KDupCIGut+aPgGEg36KPZDOFF6ewFwCyQL0NLRxSZPLFlimOHX+2hD4eVRnKnkj
         e+Yw==
X-Forwarded-Encrypted: i=1; AL+hErH+0gsJ/cOdz2w4dG+lqG9hEf2QTLbtorZrWlpCsnkQXKLQvqIVdZaqfTsxU2kW8ZWVsZxh2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uERkM+zWhW+eWzJIADclVxXSqD83CSm1SDaGkQ9UyWneulDEfH4
	8dZg2D0xZJPmMwjRTTzaEJvMDhwqqGSy1WK60aaebbS1XPDt+5l1YBae
X-Gm-Gg: AZFdTZdY78QnM1Eds0pqc3n7AzL6YcUFG8zmtpAtxRXaPZt6feUqtRJpy5cwlNjQffh
	J0EEh8EBBLM9tuIALM2/V6IFTnXvh5eirx0OgP2uLJnHGHedF0DkYYrgumJxV0KXrEmYBCA7THv
	It78S2j2VYM6osA3tMttf9x+Y1o7i5jpoBcSDKniQLlog4fe9hcyAryvhm33WME6P2D26jE2bkG
	/bLV83VrmIVxnPyOi5VWnNnNZwOlDfl7CF9hceKYqIBx8ZLjWQYfsYsPgzLOgIkxRPDpIkanZhQ
	CRc9NNBLi1NhCU7dFS0x8aWKiHFxtRVH+HLPTMkfpnBsFnpZnWvt6Zg7LuiBlUp9XTbh0NSyUk6
	YMLi+A9mvB47OCSgod6sYGixMp82nhcn/ERoRu+YPhr92EWGolUQpiJ/JetUENLgufw+Nz94QP9
	qet8YASv/C7BgpnoB7XwBWc+REo9OIDf3KdxCMjKa+yYh4pKgvByP1crQiWgkkKOmMogD6laSPt
	1k+Wqcmm/K02A3K8RkYhaIIWqjf2hF8GMESj7POO8ah2SvdkoRYh1pJQ3uODcagwGl0k9o+VcQy
	Lz2a32iBKDhLLZJoDJ6fzCPY45Lr3T5mz2hHqJc9OYGUc1gEnh+Ihfi9BuKVAZBcC67hZL879b4
	DeLhcymgmyJCKi+MQ059KCXiFXpewdXj0BuBxe/SSZETfz8qBFD0KW/FpkgqF6DoYeYtu+Fqx
X-Received: by 2002:a17:902:c950:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f47bb161a8mr432145ad.61.1796923043104;
        Thu, 10 Dec 2026 09:17:23 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm43461625ad.60.2026.12.10.09.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:17:22 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 04:10:25 +1100
Subject: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NSw7CMAxEr1J5jUUT8b8KYuGkbhvUBGQ3CKnq3
 UmA5RvPPC+gLIEVLs0Cwq+g4ZEKmE0DfqQ0MIauMNjWHow1LcaIcZgko5+YpFwnRmt2vTsZOu+
 PHZTlU7gP76/1evuxZndnP1dVbThSRieU/FijGLc56Uyuyv6fYF0/9fqESZ4AAAA=
X-Change-ID: 20261210-mm-mglru-clear-idle-214fb81a957d
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 David Hildenbrand <david@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Kairui Song <kasong@tencent.com>, Wei Xu <weixugc@google.com>, 
 damon@lists.linux.dev, Suleiman Souhlal <suleiman@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@suse.com>, 
 Yu Zhao <yuzhao@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
 linux-mm@kvack.org, "Liam R. Howlett" <liam@infradead.org>, 
 SJ Park <sj@kernel.org>, Brian Geffon <bgeffon@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, linux-kernel@vger.kernel.org, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Steven Barrett <steven@liquorix.net>, Vlastimil Babka <vbabka@kernel.org>, 
 Barry Song <baohua@kernel.org>
X-Mailer: b4 0.16.0

With MGLRU, folio_mark_accessed() returns right after updating the LRU
refs and never clears the idle flag. A buffered read of an unmapped
file folio leaves no young PTE either, so page idle tracking and DAMON
paddr monitoring miss the access.

Fall through to the existing idle clear for MGLRU as well.

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Depends on MGLRU-FG v9 in mm-unstable.
---
 mm/folio.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/mm/folio.c b/mm/folio.c
index 367627e85b31..3b6ca2b20d1c 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -396,10 +396,7 @@ void folio_mark_accessed(struct folio *folio)
 	if (lru_gen_enabled()) {
 		if (!folio_test_unevictable(folio))
 			folio_inc_lru_refs(folio, 0);
-		return;
-	}
-
-	if (!folio_test_referenced(folio)) {
+	} else if (!folio_test_referenced(folio)) {
 		folio_inc_lru_refs_fast(folio);
 	} else if (folio_test_unevictable(folio)) {
 		/*

---
base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
change-id: 20261210-mm-mglru-clear-idle-214fb81a957d

-- 
Aveline Noir <jm5905938@gmail.com>

