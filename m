Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795434;
	b=EkGlEmPo5IOHtGqp244bAadL6/5FjmfuYjb8fnRCcAyUySKkDuMbQraSQ0GkBhw7W+ox
	 UDPK3emPCNVV1QO/yUU1ftqUSnuujCgXKiUGWHL4d+Dz5Vfu3Ltkm9AvEfbzdDO4IYh5r
	 0ndzMW8m+dMCGFpWx21kXpGegQh2GImKMCW2PPtR4+ea9f2rHzoS2aIgPaWoqQ0m9pSiZ
	 b7EqH37kxarQUZh3pvQufUWmYbYqW2cx3L0V3denGYdr1YwLlLRNwMM5EFky0o374dpD5
	 CFU7DLCFC+EVzr2w/rPn7CXdCU04qsOhCB3LgSstjMvZ3SYueZT/BDgR0EfBOGi+6Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
	b=T3CswRIWX1DefGEBBXH6Nc02x3iNHHXaqk8wAqHbmy6lDDjW92sWgHgI/BN9VmgWO4xX
	 lpatzP9rYJRRn97e1b7HEbk0uxmWLw11XQXpY2KkRJKN13A30CpewpH3v/yjiTRWo1O8W
	 qSargjvNSofZxJ+dXQR5rY4QovA/uyt4ydRgwyLst6HqWzGL/sR14XZamu0uDFLdKzM5v
	 t8IoQHOxAU28yIKSClj+fMydOrYVWyV5FIDQXKpg6Aqoz8igTpEzxtm/sLMw9NquzsgKr
	 waN+vHALcptxVlbSm4CZkYGg/CrsjYeiQX5BamACEkheJXsnqHNfiQYQVcx+zZr3e6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F/X1MI7O";
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702B2606A332
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702B2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/X1MI7O
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b8e373b9e4so3208377b3.0
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795433; x=1798400233; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
        b=F/X1MI7OFDTSaO57pQBDh+5d2GOh4CNNiH6+2S51zI+Z3te/UY4VQwg5gG+4S6wI4K
         IsYsQYZhkC5F48YChZatM6KcCLDPzC5WJRtE/7BgFRmUTgqEAH2VbWSGbotbF0bmsWRP
         PxoxwLlcPBKm4rJiLiWPo1NlWHkFoyPEbUUS+w0GxlLqtBmQyYVeqoJI24qz6BjmXJxt
         bk3cBwXbgXOuW1GgYlEFdftm4ojDjg8QGW9T+/X/zxTAJarV61PX4n12zRAUCA6ERkVr
         3xoe9Mf0oBrxUu3s5Y0YLLLVqvDK3gLQAO7dLnTE7M4DZpqblgCshMsNcRkiRxOYHQtu
         xGkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795433; x=1798400233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LDISCm2oll78fbrAI0sxTQQ7hrrD5F2siiR7xedoik=;
        b=DsL21egGI/F+Syei9aytWDdVBcue05WOtxa03jbLA1rR9hQMfcTYrzvWqh4RbpMlRJ
         ON9RKnSoIKPuHBIITPl5gMmKpyaRj5AnEfC7Qha7tK6iT5d51269vPm63kfgikWJzsUz
         Pqxf1nYn0W6vTkmqdax9RwlVZkYmvf45N8KPzfenuoOqQ0k+bSwkBKzTSNnYu2Wh8mJl
         FubQI2Fm+7NGYwvlOVQoThdD9zaNdtiwFolqrq7gTgbnOr+sdfuiZ4Y5h2oI32i69k8A
         Lj0GQ5Ds7KNJQmKCGKnWsjyKa7S513Uk6tqvjKTpozUAWFu11r8zNJWGMny+sVZjL1S7
         YXVw==
X-Gm-Message-State: AB4q+uGP/Oe+xJVBgsUmtOmUZSMaJhlG+DsrX58bRtPCb7XASn3+dubb
	mTKGREKw0xof59jeY25YfoN1Tsm5fdyWhPNMGszYDxnnXnFIs5XDTJw=
X-Gm-Gg: AZFdTZdHS18/2sUqIJLxnGRYBuRGOgT2z1WoEjaU5naHno6L4F+9wkutuhoYS41wDSZ
	sPBSo7pTPlJ4AefJN2Y8OQKGM03F7wGpmFiNWK5wLINiPTEyWJx1ep26BR8uyFQbY2SP1XGUcJM
	ved06sqB/C9KlXyFu8bpDgN5jP9xOhxEd1juFniYuAzWNHuBCpZ2sI6WpDGdxvXp1HNlydaIbbC
	iVzz4BLnR1sDHSXi2fW2GVSU8kAioCM8b9G5HP8Qp1Co/1NmmMDA+9eszsWN/e/llkc4FZXD7am
	421UE/mNQFHFAOo3RtiHzNl59sHAqxPdjXlrAzi6xvCtaGSfj2ULSO1U6XOAURmundxxBMH9ozb
	N94IOs73URR64KoV3Z7N1mWFXJbaMXkn+/ZEpruIak6EP2gzAieOwurxLvUEivszkTS2aSkJLKr
	DrID+akKCwOxwh+994GhTAqkWDUG1TAZRKriZTaZQIChf2UUPkD/RINkCINJep/0VxDx2Jbm9Gu
	L5DOTV+CDJeN+XRoKxctSNW5zlgEiVqMXyH578WlMEFxI+Fk1n0qJrX0sWazS5ohUJcEBo3z8Ed
	ZeBAb7FUtrrfvv2FSFET5Aq/U1Dv4uSPhFWr3L0s49RwVew9GQm55BY+GhCzEX05U7meR6xq5yu
	WCloFdQAwoNla3F80bQ==
X-Received: by 2002:a05:690c:e1c7:10b0:890:c0ab:2303 with SMTP id 00721157ae682-8b8e4d9cf1dmr10052767b3.21.1797795433541;
        Sun, 20 Dec 2026 11:37:13 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm16907907b3.22.2026.12.20.11.37.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:12 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Sun, 20 Dec 2026 11:37:09 -0800
Message-ID: <20261220193709.65224-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com>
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
goals at runtime need that to know whether a change has settled, and
the live current value of a DAMON-measured metric such as
node_eligible_mem_bp is not read back through sysfs;
goals/<G>/current_value only stages user_input values.

Add a tracepoint emitted for each quota-goal evaluation, carrying
context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), and the
goal's current_value.  The current value is the one used for the score,
after complement handling.  context_idx is zero, as for the other DAMOS
tracepoints.  The indices let user-space tools associate the value with
the goal configuration they supplied.

Document the tracepoint in the usage guide,
including its fields and current_value units.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
Changes from v2:
- Drop metric, target_value, nid and memcg_id. Keep the
  context, scheme and goal indices and current_value; users
  know the dropped values from their settings.
- Use trace_call__damos_quota_goal() under the enabled check,
  as Steven Rostedt suggested.
- Drop the redundant comment and wrap TP_printk.
 Documentation/admin-guide/mm/damon/usage.rst | 37 +++++++++++++++++---
 include/trace/events/damon.h                 | 26 ++++++++++++++
 mm/damon/core.c                              | 19 ++++++++++
 3 files changed, 77 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
index 3258139dc1a9..7a906c3d28b5 100644
--- a/Documentation/admin-guide/mm/damon/usage.rst
+++ b/Documentation/admin-guide/mm/damon/usage.rst
@@ -1077,8 +1077,9 @@ Tracepoints for Monitoring Results
 Users can get the monitoring results via the :ref:`tried_regions
 <sysfs_schemes_tried_regions>`.  The interface is useful for getting a
 snapshot, but it could be inefficient for fully recording all the monitoring
-results.  For the purpose, two trace points, namely ``damon:damon_aggregated``
-and ``damon:damos_before_apply``, are provided.  ``damon:damon_aggregated``
+results.  For the purpose, trace points such as
+``damon:damon_aggregated`` and ``damon:damos_before_apply`` are
+provided.  ``damon:damon_aggregated``
 provides the whole monitoring results, while ``damon:damos_before_apply``
 provides the monitoring results for regions that each DAMON-based Operation
 Scheme (:ref:`DAMOS <damon_design_damos>`) is gonna be applied.  Hence,
@@ -1091,9 +1092,7 @@ While the monitoring is turned on, you could record the tracepoint events and
 show results using tracepoint supporting tools like ``perf``.  For example::
 
     # echo on > kdamonds/0/state
-    # perf record -e damon:damon_aggregated &
-    # sleep 5
-    # kill -9 $(pidof perf)
+    # perf record -a -e damon:damon_aggregated -- sleep 5
     # echo off > kdamonds/0/state
     # perf script
     kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_id=0 nr_regions=11 122509119488-135708762112: 0 864
@@ -1123,3 +1122,31 @@ fields are as usual.  It shows the index of the DAMON context (``ctx_idx=X``)
 of the scheme in the list of the contexts of the context's kdamond, the index
 of the scheme (``scheme_idx=X``) in the list of the schemes of the context, in
 addition to the output of ``damon_aggregated`` tracepoint.
+
+Another tracepoint, ``damon:damos_quota_goal``, reports quota
+goal evaluation for schemes with automatic quota tuning
+goals. It is emitted once per goal each time the scheme's
+quota score is evaluated, for example::
+
+    # perf record -a -e damon:damos_quota_goal -- sleep 5
+    # perf script
+    kdamond.0 46568 [027] 79357.842179: damon:damos_quota_goal: ctx_idx=0 scheme_idx=0 goal_idx=0 current_value=5731
+    [...]
+
+``ctx_idx`` is the index of the DAMON context (currently
+always 0), ``scheme_idx`` is the index of the scheme in the
+context, and ``goal_idx`` is the index of the goal in the
+scheme, matching the ``goals/<G>`` sysfs directory the goal
+was configured through. ``current_value`` is the goal's
+current value as used for the score, after complement
+handling, in the units of the goal's metric: basis points
+for the ``*_bp`` metrics, microseconds for
+``some_mem_psi_us``, and the user-supplied unit for
+``user_input``. Comparing ``current_value`` with the
+goal's configured ``target_value`` over time shows how
+close the goal is to its target and whether a runtime
+change to the goal has settled, which the effective quota
+alone does not show. In particular, the live current value
+of a DAMON-measured metric such as ``node_eligible_mem_bp``
+is not read back through sysfs; ``goals/<G>/current_value``
+only stages ``user_input`` values.
diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
index 4dfc9467ea4b..adaea64f647c 100644
--- a/include/trace/events/damon.h
+++ b/include/trace/events/damon.h
@@ -74,6 +74,32 @@ TRACE_EVENT(damos_esz,
 			__entry->esz)
 );
 
+TRACE_EVENT(damos_quota_goal,
+
+	TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
+		unsigned int goal_idx, unsigned long current_value),
+
+	TP_ARGS(context_idx, scheme_idx, goal_idx, current_value),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, context_idx)
+		__field(unsigned int, scheme_idx)
+		__field(unsigned int, goal_idx)
+		__field(unsigned long, current_value)
+	),
+
+	TP_fast_assign(
+		__entry->context_idx = context_idx;
+		__entry->scheme_idx = scheme_idx;
+		__entry->goal_idx = goal_idx;
+		__entry->current_value = current_value;
+	),
+
+	TP_printk("ctx_idx=%u scheme_idx=%u goal_idx=%u current_value=%lu",
+			__entry->context_idx, __entry->scheme_idx,
+			__entry->goal_idx, __entry->current_value)
+);
+
 TRACE_EVENT_CONDITION(damos_before_apply,
 
 	TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 5077eaf32a34..120a91fda46f 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3906,19 +3906,38 @@ static void damos_set_quota_goal_current_value(struct damon_ctx *c,
 		goal->current_value = 0;
 }
 
+static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
+		unsigned int goal_idx, struct damos_quota_goal *goal)
+{
+	unsigned int cidx = 0, sidx = 0;
+	struct damos *siter;
+
+	damon_for_each_scheme(siter, c) {
+		if (siter == s)
+			break;
+		sidx++;
+	}
+	trace_call__damos_quota_goal(cidx, sidx, goal_idx,
+			goal->current_value);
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
 				damos_ratio_bp_uncapped(
 					goal->current_value,
 					goal->target_value));
+		goal_idx++;
 	}
 
 	return highest_score;
