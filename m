Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978922;
	b=AxhoZ6wr6Ek4xWt1ZQ9+VKdIozjaJFk5sjWWfJI1Mbq0K7m+ihuxd7rMVp/Yk20aQ0f+
	 euy9XtVomIm+1jq/B7rchM3OftF8D8yN9YXLJEv9APpRZemGbQHdovuJzn0A65n0pqxpL
	 AKvgE0cUb+cIkF4QzikVZz7yH2K/wOaB5ETKlfO71CPCSJaYuQA6fFpsr/b4b/0VOe6fm
	 V6gBW95Pv3lv2Xc1X8vwWaaooudgulGLLmnncWzY+nuhvK1+tIuvHdVhmwcbuF+I9tgeD
	 f3WsJKzqNehavoUQTyqe2kj6MM8NkdsEQf+qebEWPKKUxs/A9KfCgcQRKKDu/WZ4vLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kX8rFZPLvCSokm18muNDFkpILHAhDvwwDSOtmUzFVm8=;
	b=vf4vnI4jXIIHVKDibgCii2iVo6b9uCctqaRiCBbEWVhr6UF+3ziHszVR/a25qG7goosc
	 7t9UTQ0h5LYz4LC2+EQWINXH1n1V+YLjs/xcg3VxpRRxPFFJA4Dr//WIFkHAjMeeD92He
	 57/k3g2amP+De4KnXdRT50cx0GeOeWwZJ5qm0kO929LJaZXQ/GfUl5azabeYrLWjc2+cZ
	 qekUhkC7JIIY38WmniESY4fAZSX3jl8Su0nnrYPxYKsEnNfzu8Trp8ywvza7DQCW8Adae
	 5yLyGfJBwlOlr2nQJrRRHiEcbL1tYzIp6lule59c0x42hq3fygAGmjpi0ayfhF9sssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIQXSn2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BD6606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIQXSn2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30971F0089A;
	Sun, 29 Nov 2026 19:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978921;
	bh=kX8rFZPLvCSokm18muNDFkpILHAhDvwwDSOtmUzFVm8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lIQXSn2Sxd3TlWgS8OUbgm5y7+mlFTzcqPfYcbp1UG2Qq2X5EHwEZQYz0pgAb14YO
	 o17aG/sxlO0p/K3AOwx1Ql4L4cUEPkmMhfZlasCRTn1lwVpbb8fZX4RRZ1sI6YY+oQ
	 K+KFQ6i/dftuMgxuCpk8J1i8Q4ByM9hEW5xQghp2W5fb4B7Zil/xlWgpfVpwsELEQB
	 aakYBO8wdXu0S3wlAMTuBQ101DKfq3M7KvDPlE2GR/3nsf7Dak+ZjvQXULO+RZAC/w
	 8ZE/DppiIfRg/oE7wPfkMQROe7DlTkwmbDAeAJxhW1n3PmdpR3eU0BqsHPVOMrEdU4
	 IE/4gMBNYI4ng==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>
Subject: [PATCH 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name type and array
Date: Sun, 29 Nov 2026 11:01:48 -0800
Message-ID: <20261129190152.89889-2-sj@kernel.org>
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

Define a new struct for kdamond state file user input handling.  The
struct explains what user inputs are for what kdamond commands.  Define
an array of the structs for all existing inputs.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 0049aac6ab97..c76063b703a4 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2254,6 +2254,54 @@ static const char * const damon_sysfs_cmd_strs[] = {
 	"update_tuned_intervals",
 };
 
+struct damon_sysfs_cmd_name {
+	enum damon_sysfs_cmd cmd;
+	char *name;
+};
+
+static const struct damon_sysfs_cmd_name damon_sysfs_cmd_names[] = {
+	{
+		.cmd = DAMON_SYSFS_CMD_ON,
+		.name = "on",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_OFF,
+		.name = "off",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_COMMIT,
+		.name = "commit",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_COMMIT_SCHEMES_QUOTA_GOALS,
+		.name = "commit_schemes_quota_goals",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_STATS,
+		.name = "update_schemes_stats",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_TRIED_BYTES,
+		.name = "update_schemes_tried_bytes",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_TRIED_REGIONS,
+		.name = "update_schemes_tried_regions",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_CLEAR_SCHEMES_TRIED_REGIONS,
+		.name = "clear_schemes_tried_regions",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_EFFECTIVE_QUOTAS,
+		.name = "update_schemes_effective_quotas",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_TUNED_INTERVALS,
+		.name = "update_tuned_intervals",
+	},
+};
+
 static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 		char *buf)
 {
-- 
2.47.3
