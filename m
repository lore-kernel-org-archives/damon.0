Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796165;
	b=SOHZPb4A2VCR7JBoDpIKFwIR1678JbEs0KW76/Cu8D+39Q1KFhVkPGEcRdT5Kfj2FfBV
	 ipzOGr3ZX5xKF7O8e/FG5wOP1t5A9TigmvxurYvaOdzWFl3oBmmhCPrPIHfCOKklSOgFt
	 MvLpi7yU45r0uNDBQbVr6UDnAyPrmJ5/AfE0v+2jUDPNAqnCKg/Z1zkBsyVs/CcdBmy2B
	 J6m5xnRj2pBvrpGVd4qW1MPKoXXNu+UaecW8D04Ht2alcxF96CIpLGdufVDmvqMFhwYZn
	 T2IRZ0NNpNqLMW22OzBtvrK/69aKhtXoGi6uZ97LhwWYtrQ00IKEmHtfS8i/LxfoqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796165;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ATvLItTRHijvISlsk5eHS70vbo27Uewc4Gok8DhhdAc=;
	b=lt96lG0qoRbOr1eLrM6WCFPV76uLPdC7BuYoNE7y/ifqyzU+2zRFsJCW3ILRl/BFrZLl
	 uEBzCieOoQe+zkFM1IKgSU3jtUO0Exy7eQ1HSt847TyzqNEorR7kGthG5QLHJmJtBvOJF
	 qo9PjAlYeXhrt5puN8uFNZVLLWN51uEABGBAHAj+ODpw6WAsj1FG1J/5mR30Xos0/cDR0
	 iAHzFi1TDVNvncLM53hjcU1MRvTqxy7JpST5PnyhksyHUfj1vGmdMSN6P4+MET+yBiWyu
	 7DmY+CPgobdZh50aNZanUoRY/v3dGjtn2dp/pIsdVZma1w0RLhRBT2L6dEBN3zFsCCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WeqkdYeF;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E370606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 06:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E370606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WeqkdYeF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=AT
	vLItTRHijvISlsk5eHS70vbo27Uewc4Gok8DhhdAc=; b=WeqkdYeFvryeBqk4rQ
	Qg/DOdm+2xkwUJAcRyoDOkmwbxQPsUxP/KGZEeUV/MLmi+9fE+/iVGARLi728NHI
	eKJNCXlKKo137JN4ObydhvW9jJVQIWrvYDF+97GXn58t3ayd8ksPPps1+RMlrc0U
	ffpSjEmIavVsDrRLuAFBoGDzc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDn77zT7hhrK8y+NQ--.18723S2;
	Wed, 09 Dec 2026 14:01:55 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH] damon: fix typo and whitespace
Date: Wed,  9 Dec 2026 14:01:55 +0800
Message-Id: <20261209060155.291104-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDn77zT7hhrK8y+NQ--.18723S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr4fXr1UJr1rWryfKw1kuFg_yoW8Wr43pF
	4kt343tFyYqr929a1kAF9rAw1UK342gFW5WF93K3sxAFn0qw1SqFy8Jr4YyF1Dury2qr43
	tr92yFy5Zay3AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbWrAUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BPQ42sY7tOniwAA3q

From: liujinlong <liujinlong@kylinos.cn>

Fix "Enable of disable" typo in DAMON_STAT module parameter description
and remove a double space in damon_probe_hits_mvsum().

Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 2 +-
 mm/damon/stat.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a1ac9cd65c33..a6a356716914 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -354,7 +354,7 @@ unsigned char damon_probe_hits_mvsum(int probe_idx, struct damon_region *r,
 	unsigned long window_len, left_window, left_window_bp;
 
 	sample_interval = ctx->attrs.sample_interval ? : 1;
-	aggr_interval =  ctx->attrs.aggr_interval ? : 1;
+	aggr_interval = ctx->attrs.aggr_interval ? : 1;
 	window_len = aggr_interval / sample_interval;
 	if (time_after_eq(ctx->passed_sample_intervals,
 				ctx->next_aggregation_sis))
diff --git a/mm/damon/stat.c b/mm/damon/stat.c
index d90a43becadd..f6e6c4857ff8 100644
--- a/mm/damon/stat.c
+++ b/mm/damon/stat.c
@@ -30,7 +30,7 @@ static const struct kernel_param_ops enabled_param_ops = {
 static bool enabled __read_mostly = IS_ENABLED(
 	CONFIG_DAMON_STAT_ENABLED_DEFAULT);
 module_param_cb(enabled, &enabled_param_ops, NULL, 0600);
-MODULE_PARM_DESC(enabled, "Enable of disable DAMON_STAT");
+MODULE_PARM_DESC(enabled, "Enable or disable DAMON_STAT");
 
 static u64 estimated_memory_bandwidth __read_mostly;
 module_param(estimated_memory_bandwidth, ullong, 0400);
-- 
2.25.1

