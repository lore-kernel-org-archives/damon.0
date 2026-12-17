Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541131;
	b=nUuZ09h665Yx6gPXMTnabJ965JKOEagvK6Acj9IiQB7+1oyFWw/WCsUoIFB8N/yWocTO
	 Ac/Vyu8DlOTOYalg7bTEONfSwPyXXz4bMTb9aoeQ26xCZWjsKuB6FbiLlgUerS0tqcQd0
	 cgtJ7URP9CccqWEEJFtnkxykyUajRtSLPlxmbIULqJNz0w6FgOR0ADP9NOzLHvXXHIDag
	 8sFzo7yn68c76Bm39C1muq2hnitPo2mgd+zSZIP/ZcVIWNbRFv77VtaYyhTXncptadDIq
	 EmB0NIkCfm3AKqWDSjF7OjK/MvOHRwblwC/9d/plFgIKMLzJ6fFaxOt7TdU/eAd8fqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
	b=vbsMRqyrbCnFd6HgmIFTj8HqMYkjaoP9PTbPUgg4/Iz3OkmfwWq7UowE8OSRQvQncttT
	 97d93kZXIUEp7J3vLmC9sAPb6Z4tMW/WxE/YRnC0ifOzjFyZ/QQW1WbloPza871SjU3eu
	 BYrwhjo574mhqjFRnTOdhS6AB5Iy7buqy6ORt/wPDJEvbZo6m8viwCjcgnUfYwSFJPh0x
	 MjXLqW9nQA46qAg/btxcylqGAruCV99U2bbSYwuhfbuj0FyAVozBnMImrCgkl+rjg1LzF
	 eLeq5AdbbXejYD0NVOdOxlpN7kX71QuVaH4VVTlNTSEb6+DMoKrE7tAe1kJ+zhniZ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yECOEPBi;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91641606A32C
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 20:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91641606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yECOEPBi
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so3859787b3.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 12:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541131; x=1798145931; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
        b=yECOEPBi0oYZZi0MKt4uVG+JSUBqEATb48rNioE7i4ae4dYhbRHoRMBP1itXvL4L8C
         FKqd/6D7bkldFUMmUgM9lnvIUV/1e0jKge61wU2vZBD7tUvaoj4q+ipj8Lt7wfv4mGK0
         kGVygVJZ9xEz9zBnf/g95leSNIpso/atMUZYGM5KEHyTusNyY7D9GeRX3oYHB3PdZ3pA
         foQwFanUmm/CRMSYH8N0SL8zpl0ea2RTnEdLYOmFBlWWECm8a+ZzaUFCMDSV7uhK+iU4
         NRPP/Uu0IKK+jLVhYoOBxCwbvIBCM+RYSOd9mdu+lOQB0q8SO8AntGk+tSDU3vEf4tbh
         u6MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541131; x=1798145931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnOoEFPx/j4FKlKsYe0174KYzACKBexuAD1nr+BzKwo=;
        b=t2vj8rUamUF35PFkvLEoXQQYCfYUdK/R+FGah9NNKPVXAkXUrro9T4WwPF8ANJTTyT
         F8DPmYLK5IUav5vaFzRN1F8FkaX+YSz4WXrxmZZfDo3FROTPA/ZFN6qxxSQWeiozDAin
         64MgQLq1YoE+Aarc3LXX5QsLe5iyNGO+YgAyPTJ1hwfEm4zn7EhNnG7AQORYRDqdkx8T
         VLBeYEW6IEK/Ty2RYUIHmpixH9uxW9j9TBB8LQgIIuOuU6Qf0IJkWBs7rqnUfvIIoEwq
         PcPQikueQ1JTsM+A1FidrmxiipGEtemjZG9cZT5YQbO42hIKn2l6Nq/e1DLdWetABJGG
         zxrQ==
X-Gm-Message-State: AB4q+uEQajG47dm5lxKCYBhWCn1csdnllB3ZqeYWSBDqo6QYnJ9o2xYd
	w+6iNt59I6sTriGfue5pH04c2Z42uMvZpUD9Ml7w3kO2OxT03augNQg=
X-Gm-Gg: AZFdTZftU3qSpYQJKegiI2fLr4XN9oRF72o8qigaUYmSQ3LjEHGNCbedzaeM53MAVs+
	qqifZVuQqLRJkuDcGTmqvOBdGjoYM9ES9YEqmsOS/V7yvg6k94zGYWSqO4Qy2CH9goLZEU5bZjq
	i6CdP5De9U0X9g/4FQf6KIxV/tLYC7hL+WsGM8yxoub0jQONHAOGR/QY/XE7I3AV1EMHJU7FgxM
	wOLQGHuR6EUN2TFcN8YVFiRGoweeNfjbEm+DDs+xXWcZoCkDG0ujOSwQeBSgqC615VJPgXyKqtX
	aJv4JBoskw1QCb7PmaSRFOZQbJBrS2n1OBr60HHIHcCJqTNqfNrVuxNOV+Iqs65jUmTWyyJVphJ
	fV3a/jJ6znEeRNPfL7jrxGs1aHrXNybFidTmQQ6ZkCFMDa95DtVZoxcvQuIBj0z9GfdKLB3KOPc
	TC1JiEASm0GD4f4n4x+VHWitgjMjaGVJSj8uRhnhwnYL/2lji33d4W8mQc2w1CG1vCpipw1dpOL
	XEE1P5+6cd5Q5xt9FMkjimPgdxKvc1todzF/a4Q1ik1BiNOqV78cLlcFj6NjHuLVZPBAq/BlICu
	vwCY0KlpJo4aewoGAuX5bNe/DFPeoyDtqcGWiivd0fjzvfqp6PRI27K+0QGxGQ5Nd1Swt6SXY9c
	4SGlblYmy6tkFE7M4XQ==
X-Received: by 2002:a05:690e:450d:20b0:67c:ffe:aa06 with SMTP id 956f58d0204a3-680bd49d927mr1060302d50.55.1797541130676;
        Thu, 17 Dec 2026 12:58:50 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:50 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 3/4] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Thu, 17 Dec 2026 12:58:44 -0800
Message-ID: <20261217205845.42772-4-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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

Report submission and lookup currently operate directly on the global
damon_report_queue instance.  Unit tests need to exercise queue
ordering, wraparound, and busy accounting without disturbing active
producers on the global queue.

Extract damon_report_queue_submit() and damon_report_queue_exist()
helpers that accept a struct damon_report_queue pointer, and implement
damon_submit_report() and damon_report_exist() as wrappers around the
global queue with no behavior change.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 60 +++++++++++++++++++++++++++++--------------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9e3dfbc54753..6f098a60860c 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2365,23 +2365,14 @@ struct damon_report_queue {
 
 static struct damon_report_queue damon_report_queue;
 
-/**
- * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
- * @report:	The report to enqueue.
- *
- * This function can be called from any context including the NMI context.
- *
- * Return: 0 on success, negative error code otherwise.
- */
-int damon_submit_report(struct damon_report *report)
+static int damon_report_queue_submit(struct damon_report_queue *queue,
+				     struct damon_report *report)
 {
-	struct damon_report_queue *queue;
 	int lock_old_val;
 
 	if (report->addr_range.end <= report->addr_range.start)
 		return -EINVAL;
 
-	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val) {
@@ -2400,6 +2391,19 @@ int damon_submit_report(struct damon_report *report)
 	return 0;
 }
 
+/**
+ * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
+ * @report:	The report to enqueue.
+ *
+ * This function can be called from any context including the NMI context.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int damon_submit_report(struct damon_report *report)
+{
+	return damon_report_queue_submit(&damon_report_queue, report);
+}
+
 /**
  * damon_report_drops_count() - Read the number of busy report submissions.
  *
@@ -2410,25 +2414,16 @@ unsigned long damon_report_drops_count(void)
 	return (unsigned long)atomic_long_read(&damon_report_queue.drops);
 }
 
-/**
- * damon_report_exist() - Find if a report of a given condition exists.
- *
- * @report_type:	Type of the report.
- * @addr_range:		Address range of the report.
- * @jiffies_old:	Oldest jiffies to find the report for.
- *
- * Returns true if the report is found, false otherwise.
- */
-bool damon_report_exist(enum damon_report_type report_type,
-		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+static bool damon_report_queue_exist(struct damon_report_queue *queue,
+				     enum damon_report_type report_type,
+				     struct damon_addr_range *addr_range,
+				     unsigned long jiffies_old)
 {
-	struct damon_report_queue *queue;
 	int lock_old_val;
 	unsigned int idx, nr_read;
 	struct damon_report *report;
 	bool found = false;
 
-	queue = &damon_report_queue;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 
 	if (lock_old_val)
@@ -2456,6 +2451,23 @@ bool damon_report_exist(enum damon_report_type report_type,
 	return found;
 }
 
+/**
+ * damon_report_exist() - Find if a report of a given condition exists.
+ *
+ * @report_type:	Type of the report.
+ * @addr_range:		Address range of the report.
+ * @jiffies_old:	Oldest jiffies to find the report for.
+ *
+ * Returns true if the report is found, false otherwise.
+ */
+bool damon_report_exist(enum damon_report_type report_type,
+			struct damon_addr_range *addr_range,
+			unsigned long jiffies_old)
+{
+	return damon_report_queue_exist(&damon_report_queue, report_type,
+			addr_range, jiffies_old);
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
-- 
2.56.1

