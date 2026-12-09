Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858599;
	b=t4sBjizEiBGL8Eg1ctfveOCd6m3C6nI39OFqe93IAzSY1xY4dU8pvxLbZqOp2b5G8j3e
	 BntuT2u9au+4GEibwVihCslWjRFuWiDFwLp4obYOBnhwh0/HruegMvFAQ+/OI/tXwPxz1
	 Ziwnw9LWtliyOeEujveYI0SF2+245ZaXw8OiwPfQQhvAxaY5Wy/rx8dAxlL/3pgoRRAwi
	 Yomvc7/HNun4RSWOxXg7QQ7R0pW5TrI70av/XP6WC1bSTcPWwkCbZMf7IrjuiNIYrS4vr
	 58Lyj6nbqXFga/jsmMC9Esc49Iu4h5xxUQP1rfeSyw0vgzO3YoI4EGMivsa9H/WfRWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
	b=CHsSwheOBJQzSbotKSsnyCfszs7GtM+Fgwtxs7cVHP9d53oMA34alCGr9uV9wtRQtj4f
	 3VJESy62DvkXGZt8eEqZLmTw6Qex0h5YJAf+m3NAiXVXKRShTsC8zmZsAAmsDrS3ynIOB
	 vCOo9unyCGjR+X8SBR6FlwMVH3ysMXqXmRbEUqoAWekqtifdatjmYXpmsNoWkzAf8UBAf
	 g6EGYivLG3ilwhA+U0C8tFMetAsxvPy9+huSIaFJI/ot7DIu6xt7RGpN9KNs1czvL1Raa
	 HK9ZcXdOLvngZfOUnAozvB00WrKL+tpewsdXEEUvbdteSiCsNJBMixgIH0lATHdmIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuX8vpBF;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723F0606A323
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 23:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723F0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuX8vpBF
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a51292ce3so372396d50.0
        for <damon@lists.linux.dev>; Wed, 09 Dec 2026 15:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858597; x=1797463397; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
        b=cuX8vpBFsJMjS2d4d2Fsv5tNe5e2pW5JGi1TT4JmDT4uGxqsTvfDTMUR29gbDT2Vd8
         PwHCaLQFXNLk2+E5TaRtnx4bbtEXL64pBd2fGFELGaiu7W5OA72/ZBId6tq29ENi5xfT
         z3K9VuAGQnJooPaaWPGI9EWSK87jInJjJMeMFkR9emKh4s9r38S8Tpv4WejIQFmfAzTU
         BCeVRV+sR25dVMxD2ArXkTccNAaf7Yk5G+HWDl54dRlo7h87rq3WRq/EM86w0zh4zx9u
         YVU278NxMO1rSQOt0+HNfwmXWDlFu/FUucBGuP8doETTTRsKVxrZxjnnTWUBDKuoMv8R
         gVrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858597; x=1797463397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
        b=pBl5083NzuMutzGut+1q2g72lNIPebfzWd3GptC50lW6SXb+T4QJ/uBaHsvYGiwmdG
         F6pJGAje99TMFF6J/xbOgJAi2RtS6fAUsxDkzUM0jN+zJO5AynqKga6kolUqabJob5gS
         /euHIS84m2dywjB1NNaHh9BGfJeXHfp671AkjB5yf0CvxwKb6heMqHfhNPMLBDznRKil
         m6PNgBygvQxYYQS0/C0Q5GUXiDIJMmOJTlN6z7XKJ7KZIQjZ3BTaFVw4IyvRXWc6C742
         GBkJhS1OJemluuJiUBvzhYLDG+iS3XHv664b5KtSGghgRyicNLiDq/ww62pzsXdzKlSh
         AnyA==
X-Forwarded-Encrypted: i=1; AL+hErEv4IPO8WcmlSo6cKtrCyV2xWO2sZ+IKY1Otudo8lRRMUBHibeywaZ5IaqtRRNZqUW0/WXb2A==@lists.linux.dev
X-Gm-Message-State: APuU4Z+sRbJLRz7v5aDAOmeo/7NksLVUShOHjCO4LIO0eenU62NfPQWd
	+FVa1Rty5WHJg+S0LSqmsl6rXLicSD2mqtqG4ihHJU4vkVT2C+YvNt2AuRefRwBnw/aI
X-Gm-Gg: AZFdTZcYj5zJyWyqOj2740Jjfg+IJ+yTkB0wsfak8TNFv0tLeU2+Q43Zc9I1Y4p10R1
	HOrfyDzt0gxDGTs+l0O/V5zMqumnCsFcX/bQLXbRV8TZ4LTuxusdOPogYUo3Egl6bYC01B4N57X
	MlNc1XiCBeZ6s/bT0/eNZ6A936oReBA36YXV2RKmuU6nUQqOJ+1v3D6bFG8M3iC6oyXsV7SZlFn
	wrs4aTXX3gHriWH3rR1civPR+3BkpA/BMXW7+BV6QVgaTzMEyStog6on9Egvl+SzYrYWUhwLDl7
	ZJukq/+bhKTYKemsTj+gf2WP1PbJVBFbqwHulsF55Fj1KAFnZEsfHrqRXAAaTke9HZrrKWPqcwN
	j2w7zyNhGk0OStyCvAs23RlroWkqwva0jTBArSaNmgsooRo2Rl5YSrqJdU30orQDT9fIKjsgpKO
	sKviDZDNpLrWu0aRk3pYXoIrlVza2GCAMBNlf1+cCIDvw5JljvE8GL5/3bT+SBO3aQ1VwzEbKf1
	6dGV7jitUQvfwE3quV27/DdmczOH4+EsbTLLFIXwKXUNv4B0VflT6wnJGg0s45TJf6J9DDyqsoi
	YDMToVt7MpMV3gO8p71KtGIuBAI1NkxZdfOIUtzgCkaihWhhDhylLaj98HMtnfIfymbgqw==
X-Received: by 2002:a05:690e:bc1:b0:67d:ea17:7b19 with SMTP id 956f58d0204a3-6802dad8269mr1862522d50.33.1796858597416;
        Wed, 09 Dec 2026 15:23:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb14e8csm2034134d50.23.2026.12.09.15.23.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 15:23:16 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Wed,  9 Dec 2026 15:23:15 -0800
Message-ID: <20261209232315.96620-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi SJ,

The fix for node_eligible_mem_bp reads correctly, and the sibling
damon_pa_phys_addr() fix is the same shape.

Reviewed-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

Thanks,
Ravi
