Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905007;
	b=W7lCFXWFkviPTBVFjHVO4zz1NDTqdiZI79DQJDjJ7+BvWteE2fukAYrBTD8eWgw9UnRR
	 hNMaRFbrX8heFFCTJsbMVGBue3UORvg0nbqMd1WYSx5eohGWGb1vmuKMzhIA3iIKCXjAo
	 OyxrRDBEwGn27YamjHGOkKIt0Wuw1MECGBXKM4Jg6ZFbfxF/243WGLUx53XVuV3g1T+ti
	 ZFeDOq38JcLkSiROiuiIYL+lYdvhr+5i1mQPpnb3G1S4NJE3PAjzeVT0OGWIG8kappwob
	 zy6lTnXOHzod03uLtjp9Mfr1oU/WdChERKfEaj/yZNwi2Xsa5Yg2MFJjIXvsPejy6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ql3pkESod8ZlloJ7yOm3r9fSZu/rPM8DIYfBuzD0abA=;
	b=33KHqGOl+eIyoxkWn/PxVe+qcgMyQaFcWX5zwVzyS0xkLyq5Raw5dHNE0AF+qv+hoVQL
	 yK6hSQkt+pXoB9utFIIgz8JwfOkle3IDZtuemlzWGbvIjl8le9hERlIXq5AiFFXNqJdSD
	 A7n4SGoeBUzzqaEoKb5XfHHIc9bt+/4WrzcNdlHhnr1uLC4wXQMTUDsV1r2HiPsTI7z73
	 6+c30GBnZAFICelI0wsJf0qVayEh9OHBFkdQUGPKp8fSam6gseZlMpP+AT3geWhJbXoth
	 phGn62IIf+ugc05X2R9DiKaXUHpNljjFNcMhgN+SODnfPY8Q5WlPNSIqQoDwRZWkqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyD0gjjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFECC606A324
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyD0gjjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0A01F00897;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905007;
	bh=Ql3pkESod8ZlloJ7yOm3r9fSZu/rPM8DIYfBuzD0abA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hyD0gjjR1q4qJQObcUV77fHX+k0AM47jcJpMH2ix2Nlpfs99fx0/xmJgWo0hJus2y
	 lhoMM5JzH98LATEruLKFBW0nhzWp2MFflVY9HcIbAzKURgt+VQp4xErDTC8e+C8gah
	 45MyVUIj5wn6LR78qL/09gcKc5WVmTWXIa6iL2d9sd2bD+qhIodsXNPVDOHQqXX1Fq
	 bFH/dw3dDSNkfJ/Hvx5AzihjB0/HmLoh/hqvBhroh0ss6mErhNU9yMHz88xGeeKGdo
	 YxC9lAXHETYyVx5dqs4LjWc/TUMceCFfi23ROnJwCvS7oZPadhJjHR3EYgubhuwkkJ
	 D61zW/DSP3qFg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: [RFC PATCH v2 3/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
Date: Sat, 28 Nov 2026 14:29:57 -0800
Message-ID: <20261128222959.585723-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128222959.585723-1-sj@kernel.org>
References: <20261128222959.585723-1-sj@kernel.org>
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
