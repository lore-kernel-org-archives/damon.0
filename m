Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905007;
	b=5JMq5kiOvO+WLRju+tOhZ2aQyYiE04RMP0GfpUQlWCn8dQtnz8MZWiKvt30vf1l27sMx
	 i6GfMlr+HmgaHjFJCXxdPaZA3cZQV7XD6HXs6uH+F+Z1g3IQi4pOUgx0FSi4asMtRn3Pc
	 xf20FdNxM0CfZIWws+gRUOcXVgSTi8pbA5y5C6YjalKQqWlzKpx5WmW6+AiSAoAq+RzbR
	 3DFhv2RgmaN0x/X5vbe8F7LVkRJKiVX0W2EC8BKb5n0TR+T6gTGVnZ1hWRGh3ZMQNCgyK
	 Yq383d3Suh22/nl5g9P+jRbB98dvaOP2OBjMu6k//tcifCRSmiCBrHCcRfsUO6BD24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OecnIjLpjkWcHxe7KlobxBI4GMmD+2y+ni7R5B/HWA0=;
	b=N0omaWf5tNT4PEzLdgfAbqs8pULI/aO4teVXpfByGnJWiBJkKcT1TNzO1YoZFwKVbLDV
	 yL8yUTffKHUEUc0HaE2ysQIe1e057mTdKMINFn3bn/VWY49qF3o7aSMfYF9Q/+4fHUeYg
	 368kpKSqLsyuSA0r4PCRRc7qoZ8TO9wIc5h/TUBPA0d3b/+u2ddvZwII+G3vFaKV4HkoT
	 rg275apBYQTU+h9hLLjel6QNEVbXEEBAtY041VLw+wwquZYdtuK8wBe+QL2k7PG+Uca3p
	 nEUDaqzJMPy9CxT6QxBDJM3J5PbzQFKzqqKmoN/RhjVp7xR1L8x5h+PpO2Ne93SV7eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wk5bINze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA84606A326
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wk5bINze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F371F00898;
	Sat, 28 Nov 2026 22:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905007;
	bh=OecnIjLpjkWcHxe7KlobxBI4GMmD+2y+ni7R5B/HWA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wk5bINzej3ywfDH0xPWOY2hKn/vbqn030fn4q6m5hpHFqSYlrY9vfrfxbBLPTakBh
	 /iXb6V3TYKU9bpQ05n6LieLXv47JOP+BHpSVlkCvRhqv3dl3609wUE7WLmSvllinIh
	 sqVJAu5OxLaY9uaP7A6B4adR1yft1v/+vDsDhvsEgtVP6L/3vfsQsIYNB9fj046Hbb
	 Yhnvuvk4LOCoNGKQsXG2nOSpLn7rdffRz81UGXnuD3JSLgMyppYgnioeiBoH7HRow8
	 lukgp5svMf3FobvHkm8QWEFnLyvhlncT2F3EejC/x1+VAw5IkSIf/JmKMnvrP79IZZ
	 SDoxZ0Va6m1Hg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: [RFC PATCH v2 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name type and array
Date: Sat, 28 Nov 2026 14:29:55 -0800
Message-ID: <20261128222959.585723-2-sj@kernel.org>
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

Define a new struct for kdamond state file user input handling.  The
struct explains what user inputs are for what kdamond commands  Define
an array of the structs for all existing inputs.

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
