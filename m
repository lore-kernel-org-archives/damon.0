Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795441;
	b=ZpG7/GMcQnlWuotPex852zu4naArQY+pnrQa0+GeGBWA7VDPZykHSKJtRJcFfYq5UQvn
	 dAxQaWqCaj5gMJPBcD8IJTw6uAwAVZgVP/xaLAbpTWyXoPuZkqgRLeYgvaeBZYBRaTgbn
	 RdRH1kCK+rkfiWDnz2EaJd6qyxaIZnHlbTCH1rLu1+BQOnNB/YJnzE0zwEt9Sp0ClTUmX
	 9efyPb/H3CKrpdPrdoeyX4eyAODoUY8xkQzbi3WTbHNWkMG7MlJrkqI1VLX5cJrflgqtT
	 Li+IHRq+/DIzAZiVZN/b7FxYQwLbU0AlRsyG9UVaj14xqJ05r7Bue1mmJNlW8v1rGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
	b=aRmrw/kj0Ojda8Zh/P/9mELvkugoOJJ6TaY04NrZ4pegH7KdoLcF1DT+7j+b2VgWzn0L
	 LaT1bkyZFOcsx2XG6PgirEHaeotCho4K5K7G3DXTOWAY5/Nkw4zphszcfLGQ6Jl8y2AuC
	 E1Xt+/2Kg9rFwN+6SLT/vYqzdFah8n68Z4R5edfYstckr1tonh3a7Hs74sVoNwwJDrSJa
	 L8I1TbZqxsURs8gzjOfd/QvQjnUXz2FhCXC1OhTPzThkT4O/ndubHbB63Kk/BVk6e0mzU
	 LvGyiwLKH45QykE+NOVtjYEPVpvbYYUr/qC+92yWbLHI1ia536bQHUDR7PA3NpxKW6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elWUY+4q;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13481606A32F
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13481606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elWUY+4q
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681dae74a85so547727d50.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795439; x=1798400239; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
        b=elWUY+4q+LXQqZbnRRHE4NtD9fWZDt5K6E7YktX9txEj0SIWLbiNEncBTfk7vv8chZ
         BXJb17eCwfPTfBKrU95nEDfP/J8j17OuQwC3Df8k+3F/dJIGOatycRzCb2YGtM8E8b2p
         xPusUc0xoNBkMaTb5B4gE/uB4FutYIGQe/uLY2vLLT0ro+Ivb8GKcy4Wtq1FNK03pm3f
         +kzULgWLGE2RfXe8ugBxaO3I26l9++J1yOkJ/rSIBoNdriAY4i6keg7U0sQmxp/3W0q+
         x0m70a3o1SprMzaUAswe2yfVy4lTeyt24nX0ECSuMEELUuapUC2C7LzTj2iFYo8Uajn+
         B9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795439; x=1798400239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
        b=re8z62/EDjIPKmQ370hG4mxS93Vz+TxEGvXxF4riRwfQKTE1GsirwOmM5g0dbTUrBO
         VO5lptQKTHyVXMBN+B+JJiL2ovI1dwFpo+HZP0WeX9M8QZYEV+qG0NsexJ7svqKqqU/o
         mIB9y09I707d1L5P1SVVoObTiFGFVCSx+2Nzqb/SzKOOwlFkTA6o+PF0ie6/GhfsSXMl
         DmxrmO/ILjazJ82KpvAAaypiUxWu1HCt0JimsNXbyZQ6/11v5+LmC2H3qIj8NFuEzkRp
         M7eEjEadHWd3g5q9pFFgRwoZiMCgPK3stYQD+/EKfN18o8ypZU+ub5BkAV+4u85PYgbt
         jFVw==
X-Gm-Message-State: AB4q+uH9dFw6Gsuidw88J6wgBC7XMl5M9zbWAAY0hs2mVG5YHbrTByeM
	JjvKE/AtEKQ2iE9eRNggw+L2VXObJYH3cdNr8LTfo1OhpN+uJUaldZA=
X-Gm-Gg: AZFdTZcfmncKF1W6gwdHr1XlkuHcpu02S2i2mgUO6zzPXY02YeA4wkZd3T27ohNIOGn
	Fc0IDgxxN0rtyagiIW+5ZMAgooLky8Enb+hXGuka3JLTTe1w0Ono3Gd+VaY4HtTyzFI5PW8DlyT
	ebcLzxmToSoouUEi+PleWO26IF/BrQB73Quh+z0r5IbweAiMKstvroPx3Eu6KzRdm55ZBcyt8r+
	yq4kCcss6ZS/k2Iq6t1MjnYsqg4i416HwKIatDXWJSgayUo8scN/bkpJuz4UEaBgMoi+AwhchP8
	lxYkqNSiDZjnp6tAANFE9sE7yqsayg687PR6c0Mh3TBWEAb9cnsN5/aKRrMvhxyzkKWZ+nFjBQH
	Kc5NazPpzhXs5GUkQIY8Vmkl63xBo1qExRQe9I+Ww6zSoetRL0PzMHjI2vBPG4rdH/E5Tza7qL3
	kthnQg9gxTgnXRGpDBGLK10iX7srsjnQaCAiw02Gb2SghnDsEJ/HMDbBbdf5BgwskuoUVbaogHz
	48VhjcF9a30idscxzlarvb5WcnYw3zg3XaviFOrmPl4OFdUvMVQqRCBJYryZqojJ94ubxSAsabH
	jko4qXgVE3prETdV5xgeV3GfS2KvJUEDwNs6aYKlwOccWtrHNTsM+wfC3lWKpS6wARx87F9N9gT
	u3X7KTgJiAxiTFPSnutRbs5GCPWy/ma4iXhaUB9U=
X-Received: by 2002:a05:690e:1202:b0:680:abe4:d19f with SMTP id 956f58d0204a3-681d9ef150fmr1992105d50.58.1797795439184;
        Sun, 20 Dec 2026 11:37:19 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:18 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 1/2] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Sun, 20 Dec 2026 11:37:12 -0800
Message-ID: <20261220193713.65239-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261220193713.65239-1-ravis.opensrc@gmail.com>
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

Report submission and lookup operate directly on the global
damon_report_queue instance.  Unit tests need to exercise queue
ordering and wraparound without disturbing active producers.

Extract damon_submit_report_to() and damon_report_exist_in()
helpers that accept a struct damon_report_queue pointer.  Keep
the public functions as wrappers around the global queue without
changing submission or lookup behavior.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 48 +++++++++++++++++++++++++++++-------------------
 1 file changed, 29 insertions(+), 19 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index f0506aa22b28..bc0ed0b9939f 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2697,22 +2697,13 @@ struct damon_report_queue {
 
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
+static int damon_submit_report_to(struct damon_report_queue *queue,
+		struct damon_report *report)
 {
-	struct damon_report_queue *queue;
 	struct damon_report *dst_report;
 	int lock_old_val;
 	unsigned int tail;
 
-	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val)
@@ -2731,23 +2722,26 @@ int damon_submit_report(struct damon_report *report)
 }
 
 /**
- * damon_report_exist() - Find if a report of a given condition exists.
+ * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
+ * @report:	The report to enqueue.
  *
- * @report_type:	Type of the report.
- * @addr_range:		Address range of the report.
- * @jiffies_old:	Oldest jiffies to find the report for.
+ * This function can be called from any context including the NMI context.
  *
- * Returns true if the report is found, false otherwise.
+ * Return: 0 on success, negative error code otherwise.
  */
-bool damon_report_exist(enum damon_report_type report_type,
+int damon_submit_report(struct damon_report *report)
+{
+	return damon_submit_report_to(&damon_report_queue, report);
+}
+
+static bool damon_report_exist_in(struct damon_report_queue *queue,
+		enum damon_report_type report_type,
 		struct damon_addr_range *addr_range, unsigned long jiffies_old)
 {
-	struct damon_report_queue *queue;
 	unsigned int idx, nr_read, seq;
 	struct damon_report *report;
 	bool found = false;
 
-	queue = &damon_report_queue;
 	idx = atomic_read(&queue->tail) % queue->size;
 	for (nr_read = 0; nr_read < queue->size; nr_read++) {
 		if (idx)
@@ -2776,6 +2770,22 @@ bool damon_report_exist(enum damon_report_type report_type,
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
+		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+{
+	return damon_report_exist_in(&damon_report_queue, report_type,
+			addr_range, jiffies_old);
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
