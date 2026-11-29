Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978922;
	b=NBZ7HImVAo0LOVMcxXo4OsekkUKAglJAZuCu3Ub7WyXrjN5Vxgu+7u7Qr6VFaCf0yRaw
	 O0/DWljq0PHa8+UIMccubbFI/zmwkoxGkyvpHjMQUKcREhJQJg9+6NKFadceVhG98YEr7
	 Jypqz+bKqxLdLMmTacjx9oWTyljDb7a0RcgXzoLc0F20WiqbkB2IslduQ/ry1dQ+jvP36
	 ciLr4bw8KsPcIhYHGhlPcu2GQo68bX83Y3crl1Kq4Ej0HrtUN0z+8OuPdvV1HoOQgvrss
	 hYa9Fh6BaFXNeq31bMSpSPIg2n5Bjvy0USRM/V/u+5kQIPWYUT5gdsBA42e/zseODBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gDH+FD14O5Jqqs3e5dRTUJfRO626XlTlrG4ayI3VIuY=;
	b=uarGEurTX/r3Ns8k3usCsqGdShG8q0mSvJ0FpZ2BCEGaS0B7IMbMoAt291ZR0pyeWnZj
	 R2BLGthD6GLb1KQtKEweBGB5qnhbI+h8lOrAQPQlZjbcuULK2dSZcgUd2+E4mW4Bvzc4L
	 6zgThwGy6fOAXNicQIS6i6nx68nebnodPQcioj65848SMq3cKw+Dqbu0OU30wrUcA5BLM
	 ExrnLdyY6Ix5j/CkaWnyJ/fpmGSM0LkLbqjerN2fegqJfygW725ffo8MXRv9/ONDE8VjX
	 xCi4ORuJ+OyD6h/xXxuPATui9Y7RvLt88cfPnIdKcneJte5DknnH97yBvSnqmh+k6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUp4phcV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7ADA606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUp4phcV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0B21F000C1;
	Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978922;
	bh=gDH+FD14O5Jqqs3e5dRTUJfRO626XlTlrG4ayI3VIuY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HUp4phcVnpSX0jWOazBo4jLgbh6x39hNz5rhpk/YmwzWtCC2275p7+oCac/MIpLVx
	 3lKfL0CHn62NVTYFHfJqEXYxmvCJZWIHG6koswZYElr2XlQ8+JcoA4tymCIB3iJFB2
	 ZQTibFUgWwXWZFByZxHlh+KL7aJ7PI7+y11s7h91x7zJr/a6bDXcxpGAiTcFj4Dyph
	 rIoC6dTjswLTAgqpaqbYCmWvfj0dQKxcHXx3On6Y82yBoSCxUNKwBg1qTAdPI3OMUe
	 +GMP62IukU7VWRPCFU+P/rqQjS/zsENx9ZINxsUxN2hSCTEYg3aGt0q7iU2vJ1lMkt
	 J0ZV+adc1XYaw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>
Subject: [PATCH 2/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
Date: Sun, 29 Nov 2026 11:01:49 -0800
Message-ID: <20261129190152.89889-3-sj@kernel.org>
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

Update kdamond state file write handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.

Reviewed-by: Enze Li <lienze@kylinos.cn>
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
