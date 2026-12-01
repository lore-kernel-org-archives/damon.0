Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090024;
	b=MCKwoMkVTnEC6s+enPrqO/iua6nu6CnVrcSzRIoPq1tygUzB/OImFQ+1mlujczYKuCv9
	 sq6QMAybZUqIyAkPhPVdtwq3kG1mI/YENbyLAZusUJMV/BlaQRu6Rex88NFpyQTaKQc1/
	 X2DBlOZypca/hk4fu1Y7L6xNKn65GMpDNbPVXiY461Dkn2P1ihB0gWhqLChuWUm6LerD0
	 udyH6KhFb3R2FQUGgDXF3+x2M/Z9M3i4bBGaR13/nKdKD4c+oVm3W6xQkexTgAstFDdDg
	 LEaQT9MdQr/BnpAsTbBPU/B0aKzp085M2me0efp+WYajW61wX9iQwsL8xhbP9ucfGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=;
	b=pVEbhcJfEvTrvU5fWfjg9DmGwpBFgos5IxN80TUH1ZVToXsFR0XmPpjCnrglL809y89w
	 3U17ycAlyrzq7Llcf4wjRwZ1zkBna1aS40aLw0JRmVCk9WwDnxAxSAVdclpUgPL2kUM/o
	 cYIYRrQgKJBhgMeuVERUc7QnsbN/LGoQRpX6pr+L1DfiNVDjbrcwKVsLE1aAEpnWHbSMf
	 kX/Xuiyo4bPokCTeisJjqEcTurHP2WElE5b7pcwcC5ZVT7oL9nLLTqQTJHwbFUTAstmAG
	 aLeahWDKpIEQZ/QCQLFlzVuxJSIVzq6yavcd+bdAy8cyh4xK5lVqjk+oyicy53jb7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFfw12sU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243DE606A32C
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 01:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243DE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFfw12sU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso104720105e9.0
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 17:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090022; x=1796694822; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=;
        b=DFfw12sUuRL/EqfuXkjnIdEe5IFtq2OwrAosR4k4Rx0vtvJMqeIAi1BC7e4apfoOUV
         rdF8ijwE5s8H1T+hY6OesZFcv140aF1LbjyGbI5cBRe7u+VeFwftZIC6zWcvtexy0ntY
         Q0tOu8IB7SeNhAF0ts8divIkSB2KoqYxo9rvatuynyvTLlPQXSFgmHt9YGoltGnQ9Ze9
         oUAPqloofa16Zm0stkjV0orzqGsjLTfT38narQYppQrGOW1X/I2uDXhgjsFNis0Rx990
         1Dc5tCrYUmT/r0A0vnsir9E5pzCloT+qpKhG/ntmxuEAqq6TfdGCmyWGlXFR6NZLNIog
         +zhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090022; x=1796694822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=;
        b=GcruEayswNpQWGFaVMAEGE2PWMxJ/ihapiSxTiPjYlDBXrxcRbYp25UZvqBpDxXZaA
         Q7qewhwi8nt8DAuYZW0mb0qhuUXN2+oLtYP/RPZxZon9M/goi9iqvK+HgdXZVZGId1pt
         DLnaJJzztYTDhDgWcekhnTvqNn23dWPjiYtxbkxBy0bTvmSOZnO/W3mo61PGFU8fd9nf
         t3ZVcaGkwVHQCOHlMqQNDeJRB4SMd68IvvP5ZwV2iCo1nVc4sKGlCoQ8XqtzKWMx+0S7
         vVFNydSQLOgb45KFDTDZ84mlMEthgaPB0aS+7vU+Mgd/lEj2v/bQ/YvgrGbMkUHgEonW
         7G0A==
X-Forwarded-Encrypted: i=1; AL+hErG8xQI04zAz3Bd3/imEoiy2Py6nPN/034zzZMeANqMH50YQnjhLTuR3miZXoVTuOR41fw6eMw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8R6I1zH6JjWBx3VF5SwXZOW6lyBQWqMaszfS1Z/oUkBk74FLVL
	iMi2jLb5VKnPjfZuF6LN3l8TgjB07x21kojmb5xk6P15RmXNi3hd//eE
X-Gm-Gg: AZFdTZeQd/cAQ0L1IY55Fr0d4SKbKdssiCUb92kh4SkInJS5RvY6KRr0G3VpCrPKKRL
	w0MOJsLKyKfFQqubQHskk+QQ/PZb1+d36l43KitPCcfBPHk+TmkbdXeeSIKR4UtPv5IpcxdRiqb
	6oZiOI0abBf8xGWOfBbI56IpnPykHLsmr6563Fk4N/SyYmfaMeMngJbmFrWcMJ+P3Wee9jCf3Ac
	mgFYism5WuQv1uebFF0vMMWGnzQopvVFP5/fjfzUirXYLDFrm5JeSccKnxI4nJwceUKQUsvEzCr
	SjJtF1YrTmPbPWFHMvuv/Svtak0yufV2UK15pzCHLIgfmS25figKeyGoB+IDrNyB2Mltbg7IkRv
	0mTRsweWMu+wQvBNyUxV6HnVxDaL+vSA8d/wLoa69ftCqqmwVNP0qh/7Q13OENwyZQaL9R7QEnM
	FbCEsN6PNgELLm23kkRKKMJO9ZSISpx8xdzfHT59BDKdnHEnw0iAT1KswWGmdR6aSVm3FzBZBf3
	lqTKCroEEpaAw8bIpMKLNbsA/oguD6u8BKDETJAux5/o3rDlv2u+3WIyJA+6BQ3CKUX9zNWFgn/
	Lz/JfEBuvvyu1KM1Qrnhoi/sZtaN44KmgZ5fIg==
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bb8881099cmr673119605e9.12.1796090022530;
        Mon, 30 Nov 2026 17:53:42 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:42 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub access pattern at boot
Date: Tue,  1 Dec 2026 01:52:06 +0000
Message-ID: <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

damon_lru_sort_stub_pattern sets min_sz_region to PAGE_SIZE in a static
initialiser. PAGE_SIZE is not a constant expression with arm64
boot-time page size selection.

Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
plain initialiser for a fixed page size and otherwise fills it in once
the page size is known at boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit fed214a06106c320f2e46950b5b6672966952196)
---
 mm/damon/lru_sort.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/lru_sort.c b/mm/damon/lru_sort.c
index 64e086985eb5..37215e9b956c 100644
--- a/mm/damon/lru_sort.c
+++ b/mm/damon/lru_sort.c
@@ -170,7 +170,7 @@ DEFINE_DAMON_MODULES_DAMOS_STATS_PARAMS(damon_lru_sort_cold_stat,
 		lru_sort_tried_cold_regions, lru_sorted_cold_regions,
 		cold_quota_exceeds);
 
-static struct damos_access_pattern damon_lru_sort_stub_pattern = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct damos_access_pattern, damon_lru_sort_stub_pattern, {
 	/* Find regions having PAGE_SIZE or larger size */
 	.min_sz_region = PAGE_SIZE,
 	.max_sz_region = ULONG_MAX,
@@ -180,7 +180,7 @@ static struct damos_access_pattern damon_lru_sort_stub_pattern = {
 	/* no matter its age */
 	.min_age_region = 0,
 	.max_age_region = UINT_MAX,
-};
+});
 
 static struct damon_ctx *ctx;
 static struct damon_target *target;
