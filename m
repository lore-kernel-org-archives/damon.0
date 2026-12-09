Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807783;
	b=wFPVh2cLpZZqMGmdAYl5C+NxyRkIs6nEAsbhZBqyT9GCGy/rR8oti47AXnAHGHD37TTt
	 N9IY6Ob3sWYxsBPnyzVzMAvuTGhIQfVx9IyAY1UtjoEXoYWQPoelvH83uwA747JiCjwcI
	 lsQhG25z+kLc7mYRP/7lhZpV2/tbEacYsUl9HUW/Zf9WqCNLZyK7AKoaPiMlvrfwXGGAu
	 kJycg3URvkb+zC39l8xNObG5soC3yNyzZNT9G+JNbN9/pbVYas0dkQkmqfUHPkqUdfJEq
	 YYr6gSr+LbZAVuYmJx4ReZDckxh6Ae/ygW+/wwKbH51AZImF3K0REMtocCdVBg3l6kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807783;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=t+nw3fb73idSBY8z/+hMMdwcj/CWj6Rg5IwwMqkLWGs=;
	b=gsXObjPXen8bApf6WLRIXRpImYwVmCeExylCxSH1NMmYLEncacbGdODl4dvehBS+txCq
	 CzskfqZEFFGnXAMu4UDqBqcDxOa6hqQe1GX2mbS7rjoeIGnTu03UMQPqY1DFjkgABGiI1
	 zLmmQugfuFoT60Py/0oVvCAFZZcVvlYttyvUZTachQP5ODcCalIcGuUbKY0hb79XvdUGM
	 2u4ZzTifjm5G6IVMtb1brxTNmi55dM8Yu+7nXoAqGlH2drh3mC/cbfXskMLKrcLX9yICi
	 zrhFh+0az4wBuo34n0w2turSh0vnlvbhuDkLBQnpfcP5iKgboz3NzLxB0ZCe64iEy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=elHEtRLU;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33389606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 09:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33389606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=elHEtRLU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=t+
	nw3fb73idSBY8z/+hMMdwcj/CWj6Rg5IwwMqkLWGs=; b=elHEtRLUGvDPYgQX9E
	YKyfIzeDDCOanWEa2veYYzwipzGJy+dU7UjEmQiXZZeLrEQdh700/ORGjooTxAQx
	efAMf/MzekYBCkP7KSr1f1jZ69ESHVnFCio0ZgOYvqFbauvOlRYkfeCil4PiWJvb
	ZlSyhmLOCsMh0mtmbB1TBl+Zo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P5s_HBlrM3BTKw--.989S2;
	Wed, 09 Dec 2026 17:15:44 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH] damon/lru_sort: fix div-by-zero from invalid active_mem_bp
Date: Wed,  9 Dec 2026 17:15:43 +0800
Message-Id: <20261209091543.846766-1-liujinlong176@163.com>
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
X-CM-TRANSID:PygvCgD3P5s_HBlrM3BTKw--.989S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF1rtFW8Xw4kJw4rCr1kGrg_yoWDJFX_Ka
	yvqFyUZr98XF90gF1qqryfZrWvv3WDury5WFW5tw18J3sayr4aqrn7Grn3XF47trWjyFW7
	Z3W7ur1kuwnYkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ha0PUUUUU==
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6AA4S2sZHEB2OAAA37

From: liujinlong <liujinlong@kylinos.cn>

active_mem_bp is a permyriad (1/10000) ratio but the module
parameter has no upper bound check.  Values above 10000 cause
unsigned underflow in 10000 - active_mem_bp + 2, producing
invalid target_value for quota goals.  When the wrapped value
is zero, damos_quota_score() divides by it via mult_frac(),
causing a kernel panic.

Reject values above 10000.

Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/lru_sort.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/damon/lru_sort.c b/mm/damon/lru_sort.c
index 64e086985eb5..044c304422c7 100644
--- a/mm/damon/lru_sort.c
+++ b/mm/damon/lru_sort.c
@@ -233,6 +233,8 @@ static int damon_lru_sort_add_quota_goals(struct damos *hot_scheme,
 
 	if (!active_mem_bp)
 		return 0;
+	if (active_mem_bp > 10000)
+		return -EINVAL;
 	goal = damos_new_quota_goal(DAMOS_QUOTA_ACTIVE_MEM_BP, false,
 			active_mem_bp);
 	if (!goal)
-- 
2.25.1

