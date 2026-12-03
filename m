Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367823;
	b=KTtPcso3q6G8kqqx9brn24ESnU8vHsy2cWRw1V365wDuIhUz61TYu/p3L7gkhjV23BTI
	 3zZoZ5knPvLTpo4uFZHhz3+TeVC243UjQ4FvxhxUPbi/l4MutNzt44c00SgW5lVes1cUw
	 BkOjSSlI2yaQu2F4LM97jmlvNMdQ0SZji5Ueih5Ot8dY8W8Iv4HPha45WAbpooiUd7S87
	 DsZPl9H2Ivbl1N4VBeSlwOJNdMsACmzuRABhMezh4bqXlHZnrF7r+JkkRkROeKpxm2TfS
	 9yBLvnsUwmrFYCQG/ljN4N9+BVLAiIOMUlhPT6XfP2EShwtq5CbbhINfInsXCfBCnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
	b=5skQzQmjoH/vF6wlZidixqybnCaNPDpuv0AeeZG3U0f4hzPknWNvJQrSg7KBcU6zt5rs
	 Kwck0uF2BzGRLA1ypDa71NNCbQuvn8YgPbfzyhcAUVdF5kebmu94uTaWRX1Fwe2AibbRF
	 KzEPHTWkFBpBNFuZ+xZoh62dkyLrrD56Xhnh31R+CeCKklqseDnPK1A6VfBTAuRThNe9R
	 Pnr4BsPKbn6hFTwSt9wVP0lKAnJr0AcYImbWfs+uLZLlF4/bsOyuU8igWh8LNJsI/2gq0
	 SiWeoqyGHGM3z4Z7EhSDEh+7gd9ACyPAk0oNN0EGSRtGTfjYHAQ+YZw0SB3lEZ/YkuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYm710w4;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EAA606A32C
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 07:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73EAA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYm710w4
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so2319245ad.0
        for <damon@lists.linux.dev>; Thu, 03 Dec 2026 23:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367823; x=1796972623; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
        b=NYm710w4NPX/hw/UFJub15KRORNZUgQKSqN30tQyHMGuOB5mBufzlUODxRl5IEaxOO
         Tsshe5xn9NDPtG2BWJiiDMli8/9D6zd/usIYWtBbc4zX95OIRfMT+QjoQknvDB1XBMIY
         QczawIJ/VKxJjFffoveFugKBZ2vC9pthSo18nNhEWqhzQYKVZGPpj8vconCYLwYDpnq7
         oPqnIZaG4hImMgcpltBoDyIBMK0ZrEQ8v4ZwcpVCac7Z74izwAJnbjk1MNbkhiE6Kbm0
         0p3ow/s5P8TrhGRj+s7g5/qQfHU43zQYM0O4qHyTLfd0eakh7hAG+q9xq9b4luHd1+ia
         gSiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367823; x=1796972623;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
        b=0I5PCIdhP1hI2Ss5hbiHGPhcfAi362j16xJwyV918CC+W7pXVEKL2UhHmmhnUEHZIC
         930tRZSjRNIGtEtcXRBDJogMVVZRWyZr6NFwy7V01JXdDIG/sIGdXGqBMMuZ9TIki5p1
         oDg/JZiKX6nSfPfqqSCftiCK5nUK29jX7ElC7MZs4MBPpNt86+iTCjcYfNdiPqlPs4Tm
         69y4y+jZVJ6z0HG2GhGHY6gBD1TurjOZLSzbzTeApPAQRGSy8G1Lsx/wh7YJ/+EvGcMH
         Ldr9/VXWpWdOVgYGKSxtSWQXNRUSGspqD9owL6Mu3zpRxchQz0drPXWdXwNzvGl+7FZW
         CV7g==
X-Forwarded-Encrypted: i=1; AL+hErFZaLQxT9v1gO33PHcW1M8mHPn86GrrQ3f9iK6ApyfN6e+iKKCKH+L25kMH3R+pryfURC0cRw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/ElM0pcVKukaWBVplzJgFgwcrP75OnlO8498UclFKK380vOHYi
	+abnILZ4LIjBOK5uKisa5ZxDaN/zr6irD60IhF/9o+0Ot3RAQvnfDoYP
X-Gm-Gg: AZFdTZf961j4PijM9w4Zrcfor6skSLpj5iaXPFFRNTho7+EexfbDoEIAGFa0hTS++7H
	ThoDkAA8Lus3o0U2TnVYNwxd7PmZcck3bHoL021tuuceT/937jk+V2T0KhGlLxW+ETwcyy5Dc7H
	CRttJOTbHTQDNRI9UzXXSW3VBu8Vejl+rdsVXuZI00jHyaxRvAbh0eFJ4cFnPxEaRMz4DMxwjXf
	Ap4dJu03q3RNskKIKdpCruhmqG5QQbrKRSslRn4MSXw1xJwfVEI/frnZARwuHiHd5z0S/zsC/kF
	SUr1SJPo0j1R40Ld7hin/mUHG5T6f5WnUE5fNdTTLseh0c8DNaApl+vjss9ljMsjlBsrpSlfbNw
	/T0jmVQrSWVCKuUkYOla8GkX9RnHSMurwwzGFF6ir5OUV7JW5O/NhsEBg8U7sYgzJkTNGz6x13N
	CbhuBgS584NP0oHQ7AGjalUnhKHr5xg0pihfZc6hKXM6p3/K1A2e+2xUMRoTRFwGGdRdT9jVZnv
	VRu6PgeGPRlnJamopePT9USrV8y8MPZFxXhTPRbBOk1/Fcquhumw7HvMAEcKHuB+k3bcEqXI0xn
	I70193vyzvrlWOiXZq10NbJou64D6pF4HMaV+gFB7DksCMjp8o1Pgr7qJGmEMFrmfUfnyaLiSR3
	Q7gHkpn1IWkqgxrrA+Gsl0RG7HRrSIuvfVG1eVjEEjjF3kV2C0DZkv+eSuc5Hog==
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr10792615ad.62.1796367822738;
        Thu, 03 Dec 2026 23:03:42 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm6175925ad.64.2026.12.03.23.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:03:42 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 04:47:59 +1100
Subject: [PATCH] mm/damon/core: preserve deadlines when tuned intervals are
 unchanged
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
Message-Id: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02NQQ6CMBBFr0Jm7cTSGGu8inFR2imMwcG0hZAQ7
 m6LG5dv8ub9DRJFpgT3ZoNICyeepEB7asANVnpC9oVBK31ttbqgt+9J8BOpPC6EeRaWHj1ZP7J
 QQqPI34J2xlCAUilm4PVYeDx/nObuRS7XbDU6mwi7aMUN9XQMnFly6dvxr1w92PcvFlSwkLMAA
 AA=
X-Change-ID: 20261204-damon-preserve-tuning-deadlines-70ed8f2c77ef
To: SJ Park <sj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 damon@lists.linux.dev, linux-mm@kvack.org
X-Mailer: b4 0.16.0

kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
rounding leaves the sampling and aggregation intervals unchanged. This
restarts the ops update and DAMOS apply deadlines. Repeated same-value
tuning can keep deferring longer update and apply intervals.

Return early when both intervals are unchanged.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 mm/damon/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 946b28440dff..b3283292c289 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2429,6 +2429,9 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	new_attrs.aggr_interval = new_attrs.sample_interval *
 		c->attrs.aggr_samples;
 	trace_damon_monitor_intervals_tune(new_attrs.sample_interval);
+	if (new_attrs.sample_interval == c->attrs.sample_interval &&
+			new_attrs.aggr_interval == c->attrs.aggr_interval)
+		return;
 	damon_set_attrs(c, &new_attrs);
 }
 

---
base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
change-id: 20261204-damon-preserve-tuning-deadlines-70ed8f2c77ef

