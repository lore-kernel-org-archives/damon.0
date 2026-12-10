Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914673;
	b=X/Jr+aW0ayB5eU4D7cs13aC6XuEJEf4pZ2yg4ZBcysRLukmqqNlJjZU7vcPx7h97rT2N
	 0e2706HUQrDvcp/VGLDGGKhpNIvK2sByVGs++dpaG8pB6xtjSEog8DT+QVp+Kvqc9U7gq
	 HobdjrNrP+v6SKgQ328cQVeOInr0VhcwYJtEq/G4gYOyME738wjuRrjCi4A8USygi5Jxc
	 S1SxLP39Oe3+J48FxQpKqmdx1BkzMQ6WiayiKbGYrHBJ7xAazZKIxdRdBDYj7yNqhBp6j
	 Bf4ghdi2LlbP9T+w229g9QkPcvVbYYM0V/ByTfRvR2H372C5L/mQSaXyBiqxUqHWltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9sk806bzmU5HmkAdK8DIcASs4cFmGjhCuXr92yiCIH4=;
	b=TJAA4OQCLnWO56Ql4dqLSGKFLVcBcoyYqN8BFndw/Emk1QRUyKv/xE1yOlaZ98arTgwT
	 /f2OlUyz+kR2McCEBxxG2AXa4OWFuYBfqgrWnzSIYSTE8hf7s+EMcBMlbIJ0U4SsOOfBX
	 DEUt3Foh6z1yIIvOtWV81HadeHwmIAhWnuH614pTo0fkP/94ZJhng1rDmLY+YR7v138d+
	 afyNw8Ov7w+CgJaDaZZPbOuehbkEFrS7lHXZu9vtsmfLluYsoSiWVuOaGH0BaR6gXyYEE
	 SlR/9cWv+YIC9j0QbbodWDPMbQqV7Y3z7lANxJJkFGp+BojGMw2EbfwKSprEQdTPaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbqXC6nz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9249A606A335;
	Thu, 10 Dec 2026 14:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbqXC6nz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400131F00A11;
	Thu, 10 Dec 2026 14:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914673;
	bh=9sk806bzmU5HmkAdK8DIcASs4cFmGjhCuXr92yiCIH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GbqXC6nzt2wSQ+AzmswCoWCjNwVKA++eQ7JcYX8qC+DXPCnEmCauFeDeGCpa2RHYu
	 WkXKNzUqc+lohHNBRaOlMCNOonoMZjTDRnudJuSnOgbxnT0Al1rz6VAxx5rslrvHS/
	 PuCeYZZOo8YqA7ygALegw+ZYWE46uzVM/bv+EB+/sxlvbvU1oIMNGBCFI0clWXSLjO
	 G3dEckqllAin8LRQcAeuwIKRCYMVF38nN19pk8xumWNLK1n2L3zdRaqE026p92vwoB
	 m9Uub0hy7QSZo3IUFfwKIN76WiH62S9fvfB25asDIEkWNpPZBog3yEG3roiFaW/vee
	 PTy9gMkRpLz2w==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org
Cc: damon@lists.linux.dev,
	Yifan Feng <evanfengff@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH 6.18.y] mm/damon/core: fix damos_walk() hang with zero watermarks interval
Date: Thu, 10 Dec 2026 06:57:39 -0800
Message-ID: <20261210145739.98617-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121005-tint-possum-62ac@gregkh>
References: <2026121005-tint-possum-62ac@gregkh>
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

From: Yifan Feng <evanfengff@gmail.com>

kdamond_wait_activation() cancels damos_walk() requests while all
schemes are deactivated by their watermarks.  But it returns without
waiting when the watermarks check interval of a deactivated scheme is
zero, which is the default of the DAMON sysfs interface.  The kdamond
main loop then runs with all schemes deactivated.

In that state, kdamond_apply_schemes() finds no scheme to apply and
returns before it calls damos_walk_complete().  The walk request is
neither completed nor cancelled, so damos_walk() waits until the
watermarks activate a scheme again, possibly forever.

For example, with a scheme that has the free_mem_rate metric, zero
interval_us and a high watermark below the current free memory rate,
writing update_schemes_tried_regions to the kdamond state file never
returns and cannot be killed.  The writer holds damon_sysfs_lock, so all
other DAMON sysfs writes including "off" fail with -EBUSY meanwhile.

Cancel the walk request in kdamond_apply_schemes() when no scheme is
activated, as kdamond_wait_activation() does for a non-zero interval.

Link: https://patch.msgid.link/20261123150049.81317-3-sj@kernel.org
Link: https://lore.kernel.org/20261121025626.75981-1-evanfengff@gmail.com
Fixes: bf0eaba0ff9c ("mm/damon/core: implement damos_walk()")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: SJ Park <sj@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: David Carlier <devnexen@gmail.com>
Cc: <stable@vger.kernel.org> # 6.14.x

 mm/damon/core.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

(cherry picked from commit c66912d6e0beb291786154849f4ab69901d1e607)
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index ac6a7e2d93474..3f3ef7a0c0b8b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2371,8 +2371,12 @@ static void kdamond_apply_schemes(struct damon_ctx *c)
 	unsigned long sample_interval = c->attrs.sample_interval ?
 		c->attrs.sample_interval : 1;
 	bool has_schemes_to_apply = false;
+	bool has_activated_schemes = false;
 
 	damon_for_each_scheme(s, c) {
+		if (s->wmarks.activated)
+			has_activated_schemes = true;
+
 		if (c->passed_sample_intervals < s->next_apply_sis)
 			continue;
 
@@ -2384,8 +2388,12 @@ static void kdamond_apply_schemes(struct damon_ctx *c)
 		damos_adjust_quota(c, s);
 	}
 
-	if (!has_schemes_to_apply)
+	if (!has_schemes_to_apply) {
+		/* The walk cannot be completed while no scheme is activated */
+		if (!has_activated_schemes)
+			damos_walk_cancel(c);
 		return;
+	}
 
 	mutex_lock(&c->walk_control_lock);
 	damon_for_each_target(t, c) {
-- 
2.47.3

