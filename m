Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905007;
	b=t1sSiTgk4lpRTghDcT9NZSWAwjqXXvsounOUAWVpW3T/o3mv1v7QlyIjW/iuEAnMykkw
	 yl2kdHuh0IeIqFscTCu/qpKxYSy7jIqbNx6MLqm9gWumZpe3ZMDshr4YRb6qdbbjZysy0
	 jh9mx0JTsisIKC6TZSztQUsuO7jbZuUtYlftYFweMLkGzkcEt37Ba1rcOO6ICeJxO8eWu
	 eW4HWuFMkiEClXQbOjryv9IIEGj2FyNf+gfOKcFqbDZrbw+ZxlhqfqPtcMiZC3/Vhqc+f
	 E9w8E0JLNR1Tm8tY7gOx3tnIBj/bVr6DKnLWvzJGlR90kAGtBOsNjsFsDUxH4I4gWtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+PzoQaClTRKvaoqAR+38jIYz5NmM0W9T3iYd+0Kzvrs=;
	b=4Sq64xJWvH+RymQnonzTEDKyzWuMPD6C2jtqKUMB9dh7hBMzzqJtNGXV83dKp8ceCNJ+
	 iZkLW8/d2dHOZY3ZOgClostIRuukIpZqPisQXNWcYhY3+nHhyzzJiUixHLDlxgui079lw
	 oJ3WWnhZaYZhdIZBymAqZJHImkLH12ZGPfRTwZAqWsSszfG2V4sK+m+o53i+jaFVE5tdt
	 Fs8oWwz1Bg90jTffWoTpQmwIaSKBc7rdCOThARfsJeaytSEJ2VS1hwocTB6ksrkq92NB8
	 gU0S1h7GTcHa+DDhRNMaXJsYJM5NclWhxPMImnR8X7qs5a1J2bvfoaOK6ZUKFIjuBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqGSanx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6981D606A31C
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqGSanx9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9351F00893;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905007;
	bh=+PzoQaClTRKvaoqAR+38jIYz5NmM0W9T3iYd+0Kzvrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kqGSanx9eBv0rir5rpBelRjCMqzTDaJeBQmtvamryj2BgK0Zjhvd8VQ2euA6JtBL5
	 JI0ddPLASp0LI6OUYFGJRm4LxpywynQh8WOB4MQrZPWmBLnDVuvUEn89YjhTuXt8MZ
	 an5YN0f7vQZnx/XoH+W+hIhbnuCYBa1RkF12BDLZx9dUgUF6c0iJ/Ngk+aVgkOtF9+
	 TzoUQNVQDJuGs35lfJ+b55ZKam331faNF/fDGKYC9ssrKHFBYWOyY7LlbPDV0hDuP5
	 RigU//YW0Pzq7jr8lyfUN5TY3myIwGbdrlwLmLlX3VgaRaWMeH66CLa4TH9LXhWafg
	 hnFYdEARYDDOA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: [RFC PATCH v2 2/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
Date: Sat, 28 Nov 2026 14:29:56 -0800
Message-ID: <20261128222959.585723-3-sj@kernel.org>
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

Update kdamond state file write handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_strs.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index c76063b703a4..e0ddf4ed5dbb 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2848,14 +2848,17 @@ static ssize_t state_store(struct kobject *kobj, struct kobj_attribute *attr,
 {
 	struct damon_sysfs_kdamond *kdamond = container_of(kobj,
 			struct damon_sysfs_kdamond, kobj);
-	enum damon_sysfs_cmd cmd;
 	ssize_t ret = -EINVAL;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
-	for (cmd = 0; cmd < NR_DAMON_SYSFS_CMDS; cmd++) {
-		if (sysfs_streq(buf, damon_sysfs_cmd_strs[cmd])) {
-			ret = damon_sysfs_handle_cmd(cmd, kdamond);
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (sysfs_streq(buf, cmd_name->name)) {
+			ret = damon_sysfs_handle_cmd(cmd_name->cmd, kdamond);
 			break;
 		}
 	}
-- 
2.47.3
