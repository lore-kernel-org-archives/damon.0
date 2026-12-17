Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541208;
	b=CohgubwYFqKeCGRMO1XjiYZF5ETaiViJWGQCwMHT9MaDL+V4Llylb6GOF6F3HJAVZ8+C
	 XWsbxcx4cXkOogHa7tBJGreYZoRD+QRRyNyV0ouu4oU5S/GPw77VAcQTAjFP6aZ1jMkv0
	 uz0TJgcPCHmf52+qzB/EPoja+doVkyK70EPI+UWrL3dWXj1h7/EebxjNgLMKlInHlHKTi
	 +DGq8iZ+4eGCU9LM9rVp9Hl+PLERE+8aiOgUoRkA1zByi4yQC40DqBCe6NwjvZnTFnZhF
	 PJq+yNZVu3sEmDh1eBGCa8LiN4bkFwYDpWj9yJ4JLOAVzcBikHMrxEcEOWkfLwlGD7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
	b=2oXDVWn8sSmV8E/+uNmRr86yoRVRKiEhgN6oG++2af0S2/5N5oOF2Wl0TDfka4P75iAQ
	 FKQFKvfCyicZjQIehQ3S05IiIc7eUaeHQeAgntw8XN22bol9y9UoB2la0+W7OwnUoyoYg
	 Q1ObcqI8Fm8hCVVSrEhgVgA5VxrnM6aTJUuO4N6UMBM/YYwFeFdmnPx5kSiBLjSOP32RQ
	 6lw0o97fcRj18Xk1Rci/5QiBlOcqKftY/KTduClxeN/75enkK884eli1TE9DwFPkAwMRn
	 HuDTmcW8LE3y5U2TpbU3xjApXZGbwSEOoZkGfj3GKAAh0rScriHupxtsUgoVwYA6AVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwRbxbNj;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865A6606A681
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865A6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwRbxbNj
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7eaa6aad2so2258567b3.0
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 13:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541207; x=1798146007; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
        b=SwRbxbNjN2+s91XIFx2sn/DaOB62q028rMmdOuPXQTbHYcAPWZPkcAPBU8gPvR/lik
         SfDxJwObmL1U8x3dNDsK7Gqi5iRm9f5CPtdhQIyRRqLlMIyfhuXB8WKj4SXP7YuWisCZ
         HzbPlwGeOUiwubSxuEO2M1Q9DaOOkstQapGyKniA09fkz0tA/YqKk3fw85OP+pFWt2FM
         8QUa0NK0FcAFUnHUXya66b4VV8E8poel8bfNp7iUuFeaeiBgZUv/R/vAJcdSJ9v8NiBG
         Phu5ErSycrUpYoiCj0iKn3zAxg7tzAIKxgTlJt0fjjSIrYw0igCrCWQ6/oInlPeQ1+yC
         78IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541207; x=1798146007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
        b=13GYvOxfhIXfjlZ/ucW/fXwk55Hx4t1myxR1ReXrO7aQ7q9gzF7VcexvMxUtFLillO
         wtxU3w0pM3aiM29ylfS/LIMBJnJ0Pjckt1jOxcPHY+oug17VSzoa5xM1raj/w3dA4YMC
         UiQqafZjGM9xSaTAR++n/9PoRP50DP6ctS7D+apgyP5zsKq0/WU+5iloR6Jno6sbEIzb
         zvisf6rFSKvxH0eITKBeXEv/DTmYWKmKUtduCu3SmIsCG72ORVqQjGbh2/4TAtbPkNGP
         Z1D4NysDmn2e1UTUbIUHFTE8BEx37LKj6n2G3j8BsR/uVxplVYuG5PIm1c7O0nYhx3Y/
         PTrg==
X-Gm-Message-State: AB4q+uH/0qc+QE9Yu1bapHVwxGvaJDDNZD0Z4wz1WGNIbpK29oro3b22
	QMW/HaP5DhwNM8gD5uOd/gn9/nDnYmipYgVjjA9rreZAELCMAza2s3Y=
X-Gm-Gg: AZFdTZfPfduXF1x2z6Fzg/WuzfkWMj1S9VAYTxLlFFdyugt+AZ+mugw3csrowBvSfw+
	VFgjViKXC+Mv9QvXIXBCUhwcyoDBQETa+K6FKNtwJ+mNeSlTsjPLrwl5OEI2DKiwC/fWPlF5fVS
	F2oCJXNvk3ZONDvFXvWfqyLD/3YeLikOcva+OHFO6kY4XTyJWbTRQVvC24LBXy/vYrPu51fmqkk
	dmKhYdKljJGFCroNwxHSidCeJPfiI07Gw51ZJGF7Q4U3f7x3VbiX1caEXUs1+oQo3bW/8WReqET
	U3ngtCR/P/MUJ8KNDiO7QJURsMOk4kAL1tTbm8WZoEJpbYIgoO6IFu5aYMo9jaTRWyRqlxfRmwD
	wiP+vNoJBezT7XNypU2FhJKXKG6crUvOCLZIcOPkku3vEhL8USY0JcBYUgsH43AOuNPzi8IVjya
	r2eyJXDrd9AQUSfA0Bs7xYlgKGtLJfjFobGJbREocNRmOStr1l7XyTrdp3+T8qhFH8d5BeRw+hz
	r62xBlgTi1xO0oGZymtuOktobhXquTAy8UBtHnVNiem9fWZ/l83RpwJhpLzN76f96uTfH3HpTfk
	crwQ8hUkEOE2mGK7spTrnrTeiYrOObV1a8Lv+RFOK2bbjqkh1Buw+Ye/XmfsQmWva7xUnxG9m6K
	h3DZ2Gzfq+yiGtlIX9g==
X-Received: by 2002:a05:690c:c148:b0:8b2:e4cf:c399 with SMTP id 00721157ae682-8b7d89ceb0bmr9669717b3.18.1797541207639;
        Thu, 17 Dec 2026 13:00:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:07 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v5 1/6] mm/damon/core: publish report queue slot before advancing tail
Date: Thu, 17 Dec 2026 12:59:57 -0800
Message-ID: <20261217210002.42911-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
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

damon_submit_report() stamps report->jiffies before acquiring
queue->lock and increments queue->tail before writing the slot, while
damon_report_exist() walks backwards without a lock and reads the slot
fields after read_seqcount_retry().  Once the ring wraps, a concurrent
reader can start on the oldest slot being overwritten and stop early on
the stale timestamp, or observe torn fields if the slot is recycled.

Stamp report->jiffies inside the queue->lock critical section, write the
slot inside raw_write_seqcount_begin/end(), and advance queue->tail
with atomic_set_release() after the write completes.  In
damon_report_exist(), read queue->tail with atomic_read_acquire() and
snapshot the slot fields into locals before read_seqcount_retry().

Also return early when queue->size is zero so callers cannot divide by
zero before queue initialization.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 45 +++++++++++++++++++++++++++++++++------------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index f0506aa22b28..911d7737c7b5 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2710,21 +2710,34 @@ int damon_submit_report(struct damon_report *report)
 	struct damon_report_queue *queue;
 	struct damon_report *dst_report;
 	int lock_old_val;
-	unsigned int tail;
+	unsigned int slot, next_tail;
 
 	queue = &damon_report_queue;
-	report->jiffies = jiffies;
+	if (!queue->size)
+		return -EINVAL;
+
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val)
 		return -EBUSY;
 
-	tail = atomic_fetch_inc(&queue->tail) % queue->size;
-	dst_report = &queue->reports[tail];
+	/*
+	 * Stamp jiffies inside the serialized section so timestamps follow
+	 * publication order, and publish tail only after the slot is complete.
+	 */
+	report->jiffies = jiffies;
+	slot = (unsigned int)atomic_read(&queue->tail);
+	if (slot >= queue->size)
+		slot = 0;
+	next_tail = slot + 1;
+	if (next_tail >= queue->size)
+		next_tail = 0;
+	dst_report = &queue->reports[slot];
 	raw_write_seqcount_begin(&dst_report->seq);
 	dst_report->type = report->type;
 	dst_report->addr_range = report->addr_range;
 	dst_report->jiffies = report->jiffies;
 	raw_write_seqcount_end(&dst_report->seq);
+	atomic_set_release(&queue->tail, (int)next_tail);
 	/* cmpxchg is known to be faster than xchg */
 	atomic_cmpxchg(&queue->lock, 1, 0);
 	return 0;
@@ -2744,12 +2757,18 @@ bool damon_report_exist(enum damon_report_type report_type,
 {
 	struct damon_report_queue *queue;
 	unsigned int idx, nr_read, seq;
-	struct damon_report *report;
 	bool found = false;
 
 	queue = &damon_report_queue;
-	idx = atomic_read(&queue->tail) % queue->size;
+	if (!queue->size)
+		return false;
+
+	idx = (unsigned int)atomic_read_acquire(&queue->tail) % queue->size;
 	for (nr_read = 0; nr_read < queue->size; nr_read++) {
+		enum damon_report_type r_type;
+		struct damon_addr_range r_range;
+		unsigned long r_jiffies;
+
 		if (idx)
 			idx--;
 		else
@@ -2757,18 +2776,20 @@ bool damon_report_exist(enum damon_report_type report_type,
 
 		if (!raw_seqcount_try_begin(&queue->reports[idx].seq, seq))
 			continue;
-		report = &queue->reports[idx];
+		r_type = queue->reports[idx].type;
+		r_range = queue->reports[idx].addr_range;
+		r_jiffies = queue->reports[idx].jiffies;
 		if (read_seqcount_retry(&queue->reports[idx].seq, seq))
 			continue;
 
-		if (report->type == DAMON_REPORT_TYPE_NONE)
+		if (r_type == DAMON_REPORT_TYPE_NONE)
 			continue;
-		if (time_before(report->jiffies, jiffies_old))
+		if (time_before(r_jiffies, jiffies_old))
 			break;
-		if (report->type != report_type)
+		if (r_type != report_type)
 			continue;
-		if (addr_range->end <= report->addr_range.start ||
-				report->addr_range.end <= addr_range->start)
+		if (addr_range->end <= r_range.start ||
+				r_range.end <= addr_range->start)
 			continue;
 		found = true;
 		break;
-- 
2.54.0 (Apple Git-157)

