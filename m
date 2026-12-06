Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538285;
	b=QzFEaMwy4nVn6ZjyBf7nHv6NoaTVC5D9dWQrhx8i8sVX8zxrzLFuaaGs3pRSPT+xnkzG
	 ANJVC5ydB/XuJ/ilgusW4uJ0qu6i87wndTAcQkZtAtX5M2sFgoEZpnomw7Okwlq+AYc7u
	 ryf+LLP6BRSTWAFWwhHdZWvb5UMXMMNJB2KNUYzloSv4gfXwC0Lqdauv4gWuoe7oCUBKa
	 UJvTJSrKDnzPhWwuamXeWSBqWoHmPZpBzXFUbu4ZDSnf3bv5vBSGnGbB2/3yay1xjAbKd
	 A6ezhwTo4Ba6KvAeP/LaNpNTod8hLDff+EgE/GLdYTbWyXxmGpZOuIL9AtOUG5RQ0jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IYpH9MBsiqnJbPe4MTAnFOMoYfawE5GkOBpwPsT2JRU=;
	b=4xY0A0b9S8TXiKZMn9w5ea2cltVOoMOXjNUMy7cBGZb5del+G2xYjT5D/52+nu+k8TsV
	 o3Chn4rxY0IC1bUHJOe5C1cRj8GJMj1lxw3ufyCtLRnWWPlgp2mSJw5BCJUL3l9Peg+M6
	 GJypWNsvjGL4cmB9MSe6q9sZG/wKMAlzdJBKuU2FGn7LWQxzQEunYVgE9j2U4yl6t6emt
	 cMUSDJRLEp8Z0yXQrobXy30qAo7vrfa814vgQHpFpH7DgUf0v6+ATQ0VnhZ2w3i/YPZTe
	 RllRaJzamS23R0oMUhkQ7kzqsdDCUcWglQ2mjQN1dfoDWEdpuiMGlY7DIXnDfPq+RMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJ8w7Eqi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9049E606A31F
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 06:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJ8w7Eqi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8D741F0092B;
	Sun,  6 Dec 2026 06:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796538285;
	bh=IYpH9MBsiqnJbPe4MTAnFOMoYfawE5GkOBpwPsT2JRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dJ8w7EqiRvP4W7Qc/hpQvO9fpPhhcpk6vnghJ771lK3zbWYIqHxWEKy5fbsiFGhSK
	 D5nA/VNWktCZJcnKY+nWcaGyJ/25xIKpl8VvHsCE3B/jEV7N43eMtAjIR26gFRxoyj
	 FrZN74hwEk+C26jpxW6KPBsV4/G62pKxXQlc9D/U6Jb2GuPf9DVGKp838pH5hsiMNV
	 J5rgB59u8CDyn/neRJbGZSq2zqBWy85TrEkfuB0HojXZnf+4mySwQF73h4jP7e+O0m
	 hdkoAYsrrZyoKhSHc0IpJg6a6FTaYbOCAO7UqwcYbFfoaeAHZNMBLknC0CAfHT7YaN
	 KSmN6XOhilFjA==
Message-ID: <sashiko-outbox-252221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in
 damon_set_target_pid()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>
Cc: damon@lists.linux.dev
In-Reply-To: <20261206061915.294783-1-lienze@kylinos.cn>
References: <20261206061915.294783-1-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 06:24:44 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

> damon_set_target_pid() overwrites t->pid with a fresh find_get_pid()
> reference without putting the old one, so calling it twice on the
> same target leaks a struct pid.  On failure it also clears t->pid
> while the old reference leaks.
>=20
> No in-tree caller hits this today, since everyone calls it once on a
> freshly created target.  But as a general API it shouldn't rely on
> that.  Fix it by putting the old pid back before installing the new
> one, and leaving t->pid untouched when find_get_pid() fails.
>=20
> Fixes: ee5a5b0a2813 ("mm/damon/core: introduce damon_set_target_pid()")
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206061915.2947=
83-1-lienze@kylinos.cn?part=3D1
