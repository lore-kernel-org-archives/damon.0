Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978923;
	b=rGkcGDc4yNYInrQX+c/Zi5U3Ag8pTxoqjtilh54/jrVuwoC9BaDRqTf0ZkRg6mp+CLSr
	 ezwQ6JHcCCowi46KV+Kw69syck1ks1RR+0WrdFwNgqHp7Nb0S9WIwXdOuVjSal1eum+fe
	 /+doF2pP1js+zumLn4pUsvS+sn24Gc/xis7d/hCDroGDLa2puDmUVe6SMlSEy7NmFqHPI
	 nckTO3VipROfXxpxTWSWGIEl/1vkqAeGoPEVL+t428er/N1uZoCPsua/LkBULQw6WJ67J
	 +VGnfHp5lF87is9GcTQYBkwOgQ9tpUS5u9CRn6T0nu+tQTf8HX5wISV3T0xL0kFlj6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MVqGE/Tsr4KDf7mJxXv6p28d+Or2CzyglhUOvnH8Ziw=;
	b=fff3cxojFLKoTPjymoDMa1LipgwEmpTVqQVpUMrXbl2bTbf9LKMA3M7hFdGO9T+DlnqN
	 wVgCnyQIzaSwAL3dFBG7iAcErUqujrsUUjnn7IwIL5ddPycdKjd3lLwTo2joFaKf4LNH3
	 tYAHAsBdLthUbEIkFVTOBpV226C7YP2jiz1HMS5cXpXAQ5Ig/bP5GwmcXM9HFPtFpRiG0
	 Tm0KaYyGozx9X5rHShbVdj0UPIYS4dgP3MCpIhzkfU3pBXZR9qeVT0Q+MDVuOp0i5xKhB
	 S/AGsLid2VeIDON20Ob7vG+iLXgnxQ/MZac6rImyWm10j7Zg6K1lXKrSXFoazOjIcAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VW08CxhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E629606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VW08CxhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A731F00899;
	Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978923;
	bh=MVqGE/Tsr4KDf7mJxXv6p28d+Or2CzyglhUOvnH8Ziw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VW08CxhQJyzQzXjaOxZmDujHKBFOBXEi7GkKqaZ/JXICL1RTh4IOz07lBqfCq4gZ4
	 jTfWt1jOQKPHwG4jVUPm+EUkvQCISRsvGDRUV/hrgE5R/QpXXEbC7AK5sSf7SF1Vzp
	 vFzdb8FgISJRDYiQy4ymi8UE6MLUZ0507075nyhfLuqb4CDHf3sMwjNa2uktUmZy06
	 4C+yco+z8bn4+F/e9VxXDceQyZeHBfCF7EqqCmF3ynQUlaocZxjqwSqM2G+tQjztQf
	 5I8fgHad7XL7ga2iXc6I5dIamR3u4FegtJe5Iv3ms1jNh/90dQSV6WSu/w5o/4YOMR
	 5jX5l39W30yew==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>
Subject: [PATCH 3/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
Date: Sun, 29 Nov 2026 11:01:50 -0800
Message-ID: <20261129190152.89889-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190152.89889-1-sj@kernel.org>
References: <20261129190152.89889-1-sj@kernel.org>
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

Update kdamond state file read handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.

Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index e0ddf4ed5dbb..5a91a1c3e438 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2309,6 +2309,8 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 			struct damon_sysfs_kdamond, kobj);
 	struct damon_ctx *ctx;
 	bool running = false;
+	enum damon_sysfs_cmd cmd;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
@@ -2319,9 +2321,15 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 
 	mutex_unlock(&damon_sysfs_lock);
 
-	return sysfs_emit(buf, "%s\n", running ?
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_ON] :
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_OFF]);
+	cmd = running ? DAMON_SYSFS_CMD_ON : DAMON_SYSFS_CMD_OFF;
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (cmd_name->cmd == cmd)
+			return sysfs_emit(buf, "%s\n", cmd_name->name);
+	}
+	return -EINVAL;
 }
 
 static int damon_sysfs_set_attrs(struct damon_ctx *ctx,
-- 
2.47.3
