Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839940;
	b=PR1VoRS7zjIOFAWjT0MpHnyoTHI2QauMrkXbvp1ABopozwsiOzntzFATuFR/30/J1QPE
	 iPZF722xjjeY/8iOFZobQqrjFLhpZqwLESkVN/tCw/Zo++GmEbFkfLdFAZFxQpWtGKXoe
	 nyAv3kyVsFkRxxisM4FgWXESOiWMTqQiED67Q6juXZzJJaQhfkDxmG7hjuIuurv0mK/NG
	 ulYfHK0is6pyQYZ7z43Er1cJ6Xr1C+a+DpziCR4QFmttLdVcz6T3DTObXMe0cQ8x1e1dE
	 tXx0CnAUhsWuXNu+s6Uo8UxkoWWXsELe7ytFx8mRrcW9//dQGM9G+rtjOGPNErysbMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
	b=S1dF5p4XFobd3wgy+2BfSLDOBZm7ZCpj4Ua3GKXas9KC9FlD2iG7VdjXoqLqZGSEadb2
	 3E3p/HMbFG9N09ccGrP6SL1KbAuxWHfxKYYW18xouQ3gRfeCDOzjwn4iK/pNbOEC+l+n/
	 f1xSrjcwB8Pwbkm/SCkI2hz4EddevjydW6TDn9+yVdjMtcHr3WWH0lzOagQLUBhyh7TfL
	 OMKiGF1hw9dyguT8zjsnmS2nAZdyw7nGk+GwTVUMoD4MwyLXhEXOPKIbvpnmysShIewUp
	 7fwZFpBJMAYkELgkjM7OKNXISRiuHOqHejWCJqttLSioSCRu+ewU1M187msvN4lp0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dD1OaRcB;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D149F606A31A
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 18:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D149F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dD1OaRcB
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso8703155ad.1
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 10:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839939; x=1797444739; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=dD1OaRcBUsP8HTUmwEeAT5gI/7egUBx9pzbF1WkNhQYqme7ZJVQn4preKkkJ8zUhII
         xWsr8cpovV/yO8JfwZY4elASZ8HOviXaMTODWNB7yS2+2FLeCYPD6qffJjhanOWgLCw+
         uVTxfy7xse1o//V+eXMRowkswSoSk5Lh66CaVJ02pVsTV3gVamXhLBsQOW7pUdKIQGz/
         m54xRKuotCKS2U5UZB9blE3T2KJw20na8gVrYhAJfd51duEUmBKs/JuPEJDrgv3NFl34
         u4pdqNb8EZwQH9PgtnkJ/WMvOlQbTtWyMPKuUicArDFfaNsX+/VVUnOIUzeuy1o4okcx
         evNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839939; x=1797444739;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=APflnaq4+wVkZGYn+LmEQ6t/VnX4hSs3xzs4oJQdtaobCKiPD7H/YdUvCr67QcLDYr
         ssZxS2V19bGLxU0qzT0CaPY9DL1W8H/r4V8dFp0unCUaXxG+B2+B6r0y2BS4r55IQGJr
         yfKoPXcThAPf9/Ymdod+L5pJ/aig1bLaq1aidFNyI9Z5L59HzXDrNGYMO+L/r98ryWtw
         uuAuXeUMT9pTFSfaiifOYW1LeM70oilPzjito6af8RnE3BvWMFoh6/ZpIDOLDa4Wq13f
         h0nzBy4FYEyRC6vvOweTah/b70yFawdu1KJ91kzf2EGzngPTqCiVFjyicpjlt8um6ZO7
         xw2w==
X-Forwarded-Encrypted: i=1; AL+hErG+T6GJC4JgT/8Kw668t6jfwdbHCopVLIH3gkC5vDng+/OzzxMsMx92IN+u37Ee8eWMmY9H4A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHbQlIoBFxQdnHhCYjNiMgZQOn83lvgjsz3Plf9Qh1ATiMIjG+y
	cjrPGjmgSNbalLa49WZu4tAXbOpDcneF9BQ4SK5jiz6AqN079vCztluJ
X-Gm-Gg: AZFdTZfYbfafFaHaG8J6W68qbZGNdcNLGfzvtG3hFxP7XrH/CNM+AkmU+L/G6cJ86c3
	AvkWkPyutHdTdYztjFT86GswWNftkIYFrLWfVtMqJ1xa4SYdH5hrEPntk9Qk++T9VPEeu/OnQzg
	vw2bukhUqIcbYROwzImuUydTHzeA1v+I+Ylj5SUBnI4Z0+A2J7Yy/nZ4CcZxPoqZzXho1nwzwW8
	6905v1nml2mJ2Y+FNjr+/aPYXI3SP9yJvnYLpi1Nre8XZm8z3cuxFQfTr//Rb3KwjDuSJk62Fdw
	K8aLm+csVFsvSpS2rcX4GcfputQKWkHeQiqUqNAZJ/03ie/mKtsOsJWBie1Biuv9Rxoze4mcwcR
	5XCdfZJMVO/Ua6V7+25fzldLpITFLPZ5CFmYbv0tIUG6yoU5RLyb6vaWC0uwzh90HVaBkUXX3a3
	V240q9C68kXSg83R+xeTOGTgdtVTZxchgTyIF1q3+3DC2aIUEfDA8KwgTGOqDj1ru1XFboJYy4Q
	thbz8cWktwD9mKmkIaieRn75nbjjiR+BNsBznfvqlIvlKI8C64W9b2pP6zPCEDKAboRYyZRdeYb
	A2C2nYZjsdOd3X2MN8hvxvwYWuNRdJXGpAMV8tK37NJ5TmtcvC8La32p/zuJF6NICryv53kGtP7
	y6jieuSMWt4XfNIFX0g0QX3hd7fCalpq1pkKdP3mGC/8wNAJ4RMcdgUWs59aSKvg=
X-Received: by 2002:a17:903:15c7:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f42c34a4ccmr38929285ad.5.1796839938939;
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58fdsm22260785ad.27.2026.12.09.10.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 05:05:44 +1100
Subject: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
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
Message-Id: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6DIBCF4Vcxs+6kXlJa+ypNF4ADTiNoQEkT4
 7sX6vI/Ofl2iBSYIjyrHQIljjz7HM2lAj1Kbwl5yA1t3YqmbWp0DgfpZo9Sr5wIDU8rBXR2Chv
 2qhN1d+u1uD8gE0sgw98//3qfHTf1Ib0WszyUjIQqSK/HMjl3PSVjMfVwHD9ZmztqoQAAAA==
X-Change-ID: 20261210-mm-damon-active-filter-mglru-9b360359c678
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>, sashiko-reviews@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Kairui Song <kasong@tencent.com>, sashiko-bot@kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, Yu Zhao <yuzhao@google.com>, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org
X-Mailer: b4 0.16.0

Both the active probe filter and the DAMOS active filter test PG_active.
MGLRU clears that bit when it adds a folio to a generation, so both
filters miss folios that MGLRU counts as active.

Use the same reference count test as MGLRU's active page accounting for
folios on a generation list and use PG_active for folios on the classic
LRU. Test list membership, generation and references in one flags
snapshot so a runtime LRU switch cannot mix the two representations.
Skip isolated folios, which can retain PG_active for putback.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Reported for the active probe series:
Link: https://lore.kernel.org/r/179649087812.104716.470941636811035781.b4-reply@b4

Depends on MGLRU-FG v9 in mm-unstable.
---
 mm/damon/ops-common.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..da63f23ad1e1 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -5,6 +5,7 @@
 
 #include <linux/hugetlb.h>
 #include <linux/migrate.h>
+#include <linux/mm_inline.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
 	return accessed;
 }
 
+static bool damon_folio_active(const struct folio *folio)
+{
+	unsigned long flags = READ_ONCE(*const_folio_flags(folio, 0));
+
+	/* An isolated folio can retain PG_active for putback. */
+	if (!(flags & BIT(PG_lru)))
+		return false;
+#ifdef CONFIG_LRU_GEN
+	if (lru_get_gen_flags(flags) >= 0)
+		return lru_refs_is_active(lru_get_refs_flags(flags));
+#endif
+	return flags & BIT(PG_active);
+}
+
 bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 {
 	bool matched = false;
@@ -384,7 +399,7 @@ bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 		matched = folio_test_anon(folio);
 		break;
 	case DAMOS_FILTER_TYPE_ACTIVE:
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	case DAMOS_FILTER_TYPE_MEMCG:
 		rcu_read_lock();
@@ -596,7 +611,7 @@ bool damon_ops_filter_match(struct damon_filter *filter, struct folio *folio)
 			matched = false;
 			break;
 		}
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	default:
 		break;

---
base-commit: adde64498788d76116b75a020aa7c0f8a58327f6
change-id: 20261210-mm-damon-active-filter-mglru-9b360359c678

-- 
Aveline Noir <jm5905938@gmail.com>

