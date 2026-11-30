Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043195;
	b=vstnOi7tpfgfsWZeVaWLlOccY1b5Io1h+rbeEE4+J44oLTAUKywuHOjXboB8l8yTZSYg
	 iEButaZWrUjVgzVCjJDq0ld26GOIUiPVRUpipRXOjkPapdk/65kqjqNQFAXgxO6HW/5Lb
	 thWVD2QNSLaKdmD5tf6imconaJkTf5fe44iKOrjmJMB/nAzSgbfPxO1/2KLfiQFiJHX99
	 kJFflIWAz7PW/pXMEOvrwOZOYXs3d3LDOczr4iaXZSw7Es1+W7uMUQZDQH3VwM23gCVTw
	 jJCQs3LOK+tMiMApGBS6Jx/2hX5bQ31M3L/GGusXIpR40xdIdpHspY+8QoAkNC9apBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
	b=TbWHlAf9SMnBSX2UQMlqMEEaECo274DGlmR/vlOQVfYbRwOjcppgI+K+Mm61/iQr+lVt
	 tbN0GRH/dXEN3/mDOuph78sAoarm9odTW3ZzXYt0ZaiKD9NHABEMNyO+OSIB9ogEwJ2la
	 8XAlyMelizcI32lVhT7lzCiKRu1xlHrvfXr5ea3urd7xniNmfMAEOA5YRoVGuCjWzYgdi
	 k/1Ng/sIqFgDBhQ3D/rcei156Cg+Cyhf7kdmM8ivWSosDVMfozIE1jA7A+DzGDr0xdKGj
	 KhjP5czcmpabtphe4RHWcX3GzwLVbKfTvHXF4IuOphULMau/P+Y92TzZ/JG8WEOYUNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=caQz+m8z;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D7C606A31C
	for <damon@lists.linux.dev>; Mon, 30 Nov 2026 12:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D7C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=caQz+m8z
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so830980a91.1
        for <damon@lists.linux.dev>; Mon, 30 Nov 2026 04:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043194; x=1796647994; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
        b=caQz+m8zByj6vma1b2QUODchhnF1pydDWOEPFQIhWoSpXH1Wo+DjjaRuRKvqPALvaw
         Ob5eittUYCM0vOtD2IvXlr7/EpXStvyNbMGU17d/NSqb7ufib1pgg30KPjBtZviA9u6n
         1YtNxwWhTNX6h9Z5IE47kUQAen9VYeytQM3PWIqpq4EwFziG23ZAy8xQpQKbar7hv/a1
         xDEJLU5E/ujKg4h3VmsynqinIfejW/SVhQc6aTRV4AiGlLGXTOOo2yRDI0qHeAVe6pP5
         VSWOdONQlU9Oo+ra0+aIcyYzZy0HlphMH9QqDnIkIOu7t3Z/98mqW49yvHOPvzAUF+LP
         RjHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043194; x=1796647994;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rTFqe3OM/HQmLjC5t9DeRVpqh4lqH/nSE+VddPxEjt0=;
        b=zPpG7J6swlCbByVYUliuUg7vjPVC3Zvw0KL+osSkThSGt5tTuyrU3PVrWc7uc5WN4E
         bZHdxVVJMgJVzAXTxtDF9rvdaLsFgQP+FaPyaLmWAbe84h/iZekRxCiNEc+S2XfBVBwD
         Hd6Ec4uT7vc65MFa/1uXdUl+DIsVcmE0erqkMl4jpIKfnShmgDRC8WNAmu8BXl9sW5xw
         WqOMv8SJ4bZRU+rREp1oQ9fvZvAcLMbYprzpqvviPvXxwwudDyJNCgjGkT3m84aFNWUG
         1iq7ukSWC0VvF5FnH7C59uAXYU/D7NAXJt4ttrfOv8H8i0sLLOTzqDfjCvpa1h8rYLRg
         f95Q==
X-Gm-Message-State: APuU4Z+wf5fSTLWJvEGPtes/MTjggBA2+f2VKvZ5tLMqZLGno5SePMzy
	vuuQMtpUCAvrqhVZQD94n/ssqe6nn0667D8Z2xqWIRZYBNzbNeGh8Q+c
X-Gm-Gg: AZFdTZdzyZ7BAT/50WTek0awqcI8uQjEbJHxg9f7r2CSkjfBP+UyhkDvwBRVAupHtP6
	iXDTbXVvS5DJELWDpfUr/2KRQ9EbOCS6fcbhDmJ0urc0PVOgKQm3PqXhBPBDnQ+/YaZYgcg7TB4
	EeEnMJ8RZ2Ch8LYkLhzYBxd/wzByXNl6qMGEbWKpD8RpyBYCrKFaDTARsN5KZJ4GlHxcJgcYDcx
	WOQkOpit690FuOXEIFGJWHlZrXz7raejiNSICW+TGjo1rxAt90UuanZOtL++k6xPA7z3LX7Sz+3
	inQ3mamgXVNGhKRszYG7s2bhBPh09wn71SyabjHWDNZRPru0WlMJTPzubNR84x+Mag+uZ8p2OgP
	NGyITmId7/vOhhwxsvatToAkvrDG4j6yVYaBBDB3jtpls6Xf8vtZQHB2IfKmLmfvtGXylZBYxF8
	apxKPEwVWYE77GMlYnZRgp/Jv4DNYnAcAziGkrGShl1woHJeUtzdTpAgpJ+xhjy1KksjvhyB5nP
	qCj1+lpZmkaTIZRxyABwet0+zOfduAnTd19/q30RmM2TUq3kyIqHp7yiwM9ffUY041XpLaSIxKd
	/+NxSGB1LwQQ3LoPl5eYxbiky3a4HDXyE3bBzn3Cf1lF8afKTAHruIwlnxHybB5EtVoVFr5LMAZ
	qc3syvVGQfLqPlxmOSPO3NBr7BiJCAkBOXVrDLmhLSLvRjdGwl7V9NUweu4EzrxtJCSYfi8TCBB
	oPLwiXPoQV
X-Received: by 2002:a17:90a:d2cf:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b41c7c22b4mr30168811a91.3.1796043193507;
        Mon, 30 Nov 2026 04:53:13 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7d36bcsm23525863a91.3.2026.11.30.04.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:53:13 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 30 Nov 2026 23:25:42 +1100
Subject: [PATCH RFC] mm/damon/core: preserve region age differences during
 merging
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
Message-Id: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WDTiqhbwQO4FReTdNJGMJFJL
 YXSuzupy/957y2QWQJnuFQLCE8hhxR1mF0FbqDYM4ZONzR1czSmrbGjd4r4EVZxYhTu1UBS0Nk
 zGToY608tqK+MD/PWfsD9doXn/8xf+2I3lmrBLGVGKxTdUK6tv/dJMPI8wrr+AMjq5LGjAAAA
X-Change-ID: 20261130-damon-preserve-region-age-cb9a1a41bf83
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

DAMOS can split a region to fit the remaining quota and reset the age of
the part it acts on. If the two parts still have similar access
frequencies, a merge can bring the size-weighted age below the scheme's
minimum age and delay work on the untouched part.

On the first merge pass, keep adjacent regions separate if either has no
accesses and their ages differ by more than both ten aggregation
intervals and the younger region's age. Leave the retry passes free to
merge them when the region count exceeds the configured limit.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Hi all,

I'm not sure how this change would behave in production. I ran an
eight-range SQLite workload for 900 seconds per run with PADDR, a
120-second minimum age, and THP=never. Started with the default limit of
1000 regions. In three exploratory pairs with tracing enabled, the patch
saved 164 to 203 MiB, but SELECT throughput fell by 3.60% to 4.04%.
Including reclaim and tracing, kdamond used 32.88 to 42.54 ms more CPU
per monitoring second. Swap-ins increased by roughly 65,000 to 96,000
pages.

So I then tried lower limits. In this case, 300 regions looks like a
reasonable trade-off. In six fresh pairs with tracing disabled, the
median memory saving was 84.45 MiB (76.89 to 97.12 MiB). Median SELECT
throughput loss was 0.72% (0.28% to 1.03%). The median increase in
kdamond CPU time, including reclaim, was 10.64 ms per monitoring second
(8.18 to 11.94 ms/s). Swap-ins increased by a median of about 35,800
pages.

Those measurements used the same merge rule on a v7.4-rc2-based kernel.
All 56 DAMON KUnit tests passed with this patch on damon/for-next in
x86-64 QEMU. I may also experiment with different age difference
thresholds later.

I'd be interested to hear from you guys :)

GPT-6 Astra helped through these tests.
---
 mm/damon/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index b791a2621bd6..70545b3e16ff 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3745,6 +3745,11 @@ static void damon_merge_regions_of(struct damon_target *t, unsigned int thres,
 			goto set_prev_continue;
 		if (damon_sz_region(prev) + damon_sz_region(r) > sz_limit)
 			goto set_prev_continue;
+		/* Preserve age differences for DAMOS on the first pass. */
+		if (count_age && (!r->nr_accesses || !prev->nr_accesses) &&
+		    abs_diff(prev->age, r->age) >
+		    max(10U, min(prev->age, r->age)))
+			goto set_prev_continue;
 		damon_merge_two_regions(ctx, t, prev, r);
 		continue;
 set_prev_continue:

---
base-commit: cb30f5a374c534a3d12879d85f73599489172eb6
change-id: 20261130-damon-preserve-region-age-cb9a1a41bf83

