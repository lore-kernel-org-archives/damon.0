Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541122;
	b=dVqmhjhDuicz4vNcPGHSNpMREBOPlkG0N7aCkcKFYAtn6rsNuWEY1jaeMjmBbNWwuVLs
	 G7gX7hCWstEcLAvk/2v/LBwfu05fRcJzcpagEmt9rVcoMdwp12H9gcdVWA/353dBHU8j4
	 jZnKWjj+AmEFAvZi9JbnMalPW9B0NbjxhJlZbf1O9MWYmzkHTWzswBM7fQE9OqEcKHr7m
	 EOQXQdjrBmnhxlvhQOazXqzsM9sjSO2fMrDTedjkpv5HqSMjdWMgoxi+avytqnV4J/61d
	 9DbDs1kqLig8fR7usjziSRXy5iiul+1OCmfAMuYdsJ+3+2V0TdIw6LUT/AaBZrAilew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NhQAg2KFCDbAfoglzOrzTIOZRHKk7iIC2hQR9TDyImU=;
	b=aps2uyVFE0jftvnmeAqvTrZUWvEtfNupcdlvwYPINFZ0DdGoXzycCMwFLmi/cmJpFaA6
	 BRo23/YRD/YwqxQafSmpSnce9Rz9iAeVrPkcvvcWF1b+S/jUHCvWHiiYZDjrK5CEeazXT
	 BwdMtocsdb0XtZQJMqgbO3f+Qd4Rq0VBAUpGl+OmheCcS4fdOHQ9DlicmC/GJluu5+4aB
	 9MiFloNokIBwZgtvXtbE+mPB4vxHWFMCQb3So7X2fCB+GM1ZcA+mmEnZ/qfNcEkL9ID9+
	 5YGDM7Ka0gbc3uWbZxB/lAQ3TG8GdjUABcVQ9ehOxvCy9jiDYz4jq5MXbRN4EzxsH8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIo21PRy;
	arc=none smtp.remote-ip=74.125.224.128
Received: from mail-yx2-f0.google.com (mail-yx2-f0.google.com [74.125.224.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D0B606A329
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 20:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D0B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIo21PRy
Received: by mail-yx2-f0.google.com with SMTP id 00721157ae682-8b4cc095c0bso1738977b3.1
        for <damon@lists.linux.dev>; Thu, 17 Dec 2026 12:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541121; x=1798145921; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NhQAg2KFCDbAfoglzOrzTIOZRHKk7iIC2hQR9TDyImU=;
        b=UIo21PRy1smeuw35d6DtBTIRK3c3Jz+kluyvilnYGuwZBvpz+oKMpin0xCC1r1Xzoa
         PNZziIx8COu7icq9hOjhVPNXmBmMP1dCV4DaldnYUyXtQRDsWxG/b/C+Xt8Br8f4x2tr
         EVrxCz6Oo8i/ma80sGq/WEijLp/fsomrCgNyPqS+K9T2AbBZxL9JB6ame/Rn0qbY/f2E
         ygeCwSCbe+Jj3Y4IhkhAz+c+qfQGddiKiylnVDShE245/cWeC9iGa9HM8+8L95mYdM2z
         haCjEYx0Y86A2QX32nUFh7zu2s8WmeSre2d+liC1413Xg/yEtMtv3A89WVhqR0j5iz0x
         bP5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541121; x=1798145921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NhQAg2KFCDbAfoglzOrzTIOZRHKk7iIC2hQR9TDyImU=;
        b=NmphTAtBaWw8Lqn+6lvReZu6yEwq7HMXHGe8pX3LkEdtjbdT3vDunjKv+VmtcHxAcc
         +ndFICnqhEP/6JXlL/UVT1d257F/R9/P0PUnvlG2Fw/x7CWt2waVW8GGSiiCSfW08gMm
         ZIV+AOyzZ0bdx/GXn50uq2o4fpfDVrJ48ydopNs042fuOnc5pw7G8TK9ohRiaP+Y9GEu
         WFFOK4gMvSx8q1okWMSCwLv4v60uLmmQG8d1y1VwlDG71M8l/z6RW05UdemHn7awBjB1
         FzktWd57zM+prOhM1UtKNoigexUFaEP1vZzPIwGgPlrfDhnAEnH1+2298ZBd4cA0n8Uz
         gSNg==
X-Gm-Message-State: AB4q+uEaxK9LXhjWS77koM3DNLZbJ1jnAgewWqhXZBqcPMRwlfDtU0yI
	eUrSplVvBFjj8B8gU3GNnbJ6JSXhWxeEnuVD/KeqLXYPIEhE5YjNWVs=
X-Gm-Gg: AZFdTZex/Q4P0eu2RHiB55qnUReBXHC/0/qtmxa8qGMCylSDwjbJM9Da6p7nAoMpjlA
	HbxJdHamhYW2VLdKe1GdVuCfx1n3rH54h22uxxLBr7o2zoCPdoTPWvPiYgxd9lEZapj0QIzW0n6
	dWYq5wSPGIb08JHq8049X/KII1FjzKwjx3CN4nyJRSqFg1z3z9swiytXMkhFGxM9pzjuE+PKv1R
	6AZBP7dVT4JRBCDFQuIKpAgN8MmNlvZ1nGXMHgGH9XZqpCguNXFioMxOuO2xHf4E+o01ts1LoYC
	BIvarI8yyJJuZxLK+9RG8eX8F0KvFjk248sXwOWaOKjGLB5XXxfTb7z8zKY9jM3OowCqiuNLc0h
	+ceHJYpRtJSeA+jbdYJploukfyzgvMhc9YxOjBrQqB20kZ1FtaKbTBmlKno5Pmfx+Em3TjaDLoc
	oP9eS1aq7IPngmZx3iiDN8KwWHxxId685y/sHmzX4+OpoHhuK7uKyxwmXL/aBlUW5bYNN04P596
	ujj1wE9KXAQb1J1a/1Mdgg5MajCOja03Z/Jst26plGcmSbbWniVU37u1hzm9bSLrfzk1zRtQu8R
	0Q5dLFQF8xi7cw72VC542UP24rKgBnXwiudsYeZ07gH/oqiYsMu1eO5bAsapF532LSm3J5stcsW
	kfiKIId8gDtOtmIgE1WliaCBF8eFvjSIEH+fuXdU=
X-Received: by 2002:a05:690c:5303:b0:8b4:f2bc:7c39 with SMTP id 00721157ae682-8b7d89a8245mr7910737b3.15.1797541121539;
        Thu, 17 Dec 2026 12:58:41 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a843394asm44601627b3.13.2026.12.17.12.58.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:40 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Thu, 17 Dec 2026 12:58:38 -0800
Message-ID: <20261217205838.42752-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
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

With the temporal goal tuner, the effective size quota only tells
whether a quota goal is met.  It does not tell how close the goal's
current value is to its target value.  User-space tools that adjust
goals at runtime need that to know whether a change has settled, and the
current value of a DAMON-measured metric such as node_eligible_mem_bp is
not exposed by any other interface.

Add a tracepoint emitted for each quota-goal evaluation, carrying
context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), the goal's
metric, target_value and current_value, the node id for node metrics,
and the memcg id for memcg metrics.  The current value is the one used
for the score, after complement handling.  The node id is NUMA_NO_NODE
and the memcg id is zero for metrics that do not use them.  context_idx
is zero, as for the other DAMOS tracepoints.

Suggested-by: SeongJae Park <sj@kernel.org>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
Changes from v1:
v1: https://lore.kernel.org/damon/20261003202727.3673-1-ravis.opensrc@gmail.com/
- Generalized from damos_node_eligible_mem_bp to damos_quota_goal
  covering all quota goal metrics (SeongJae Park).
- Ordered 8-byte fields (target_value, current_value, memcg_id) ahead
  of 4-byte fields in TP_STRUCT__entry to avoid internal padding holes
  and guarded emission with trace_damos_quota_goal_enabled() first
  (Steven Rostedt).
- Updated the tracepoint comment to "Per quota-goal evaluation." and
  kept context_idx consistent with other DAMOS tracepoints (Kunwu Chan).
- Added goal_idx (matching sysfs goals/<G>) so multiple goals in the
  same scheme with identical metric, target, and IDs can be
  distinguished in trace output.

 include/trace/events/damon.h | 37 ++++++++++++++++++++++++++++++++++++
 include/trace/events/damon.h | 37 ++++++++++++++++++++++++++++++++++++
 mm/damon/core.c              | 36 +++++++++++++++++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
index 8851727ae162..19c4b1529ae1 100644
--- a/include/trace/events/damon.h
+++ b/include/trace/events/damon.h
@@ -74,6 +74,43 @@ TRACE_EVENT(damos_esz,
 			__entry->esz)
 );
 
+/* Per quota-goal evaluation. */
+TRACE_EVENT(damos_quota_goal,
+	    TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
+		     unsigned int goal_idx, unsigned int metric, int nid,
+		     u64 memcg_id, unsigned long target_value,
+		     unsigned long current_value),
+
+	    TP_ARGS(context_idx, scheme_idx, goal_idx, metric, nid, memcg_id,
+		    target_value, current_value),
+
+	    TP_STRUCT__entry(__field(unsigned long, target_value)
+			     __field(unsigned long, current_value)
+			     __field(u64, memcg_id)
+			     __field(unsigned int, context_idx)
+			     __field(unsigned int, scheme_idx)
+			     __field(unsigned int, goal_idx)
+			     __field(unsigned int, metric)
+			     __field(int, nid)
+	    ),
+
+	    TP_fast_assign(__entry->target_value = target_value;
+			   __entry->current_value = current_value;
+			   __entry->memcg_id = memcg_id;
+			   __entry->context_idx = context_idx;
+			   __entry->scheme_idx = scheme_idx;
+			   __entry->goal_idx = goal_idx;
+			   __entry->metric = metric;
+			   __entry->nid = nid;
+	    ),
+
+	    TP_printk("ctx_idx=%u scheme_idx=%u goal_idx=%u metric=%u nid=%d memcg_id=%llu target_value=%lu current_value=%lu",
+		      __entry->context_idx, __entry->scheme_idx,
+		      __entry->goal_idx, __entry->metric, __entry->nid,
+		      __entry->memcg_id, __entry->target_value,
+		      __entry->current_value)
+);
+
 TRACE_EVENT_CONDITION(damos_before_apply,
 
 	TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..c0fe26e18af8 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3424,18 +3424,54 @@ static void damos_set_quota_goal_current_value(struct damon_ctx *c,
 		goal->current_value = 0;
 }
 
+static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
+				   unsigned int goal_idx,
+				   struct damos_quota_goal *goal)
+{
+	unsigned int cidx = 0, sidx = 0;
+	struct damos *siter;
+	int nid = NUMA_NO_NODE;
+	u64 memcg_id = 0;
+
+	damon_for_each_scheme(siter, c) {
+		if (siter == s)
+			break;
+		sidx++;
+	}
+	switch (goal->metric) {
+	case DAMOS_QUOTA_NODE_MEMCG_USED_BP:
+	case DAMOS_QUOTA_NODE_MEMCG_FREE_BP:
+		memcg_id = goal->memcg_id;
+		fallthrough;
+	case DAMOS_QUOTA_NODE_MEM_USED_BP:
+	case DAMOS_QUOTA_NODE_MEM_FREE_BP:
+	case DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:
+		nid = goal->nid;
+		break;
+	default:
+		break;
+	}
+	trace_damos_quota_goal(cidx, sidx, goal_idx, goal->metric, nid,
+			       memcg_id, goal->target_value,
+			       goal->current_value);
+}
+
 /* Return the highest score since it makes schemes least aggressive */
 static unsigned long damos_quota_score(struct damon_ctx *c, struct damos *s)
 {
 	struct damos_quota_goal *goal;
 	struct damos_quota *quota = &s->quota;
 	unsigned long highest_score = 0;
+	unsigned int goal_idx = 0;
 
 	damos_for_each_quota_goal(goal, quota) {
 		damos_set_quota_goal_current_value(c, s, goal);
+		if (trace_damos_quota_goal_enabled())
+			damos_trace_quota_goal(c, s, goal_idx, goal);
 		highest_score = max(highest_score,
 				mult_frac(goal->current_value, 10000,
 					goal->target_value));
+		goal_idx++;
 	}
 
 	return highest_score;

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.54.0 (Apple Git-157)

