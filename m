Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312272;
	b=NS0DsE0eDNmR3P2s1clelMm0/SnEUPeoTqVza3NxwCAB2DCxkY9o5YV01Mh2DLGijKRg
	 NOUz9XsAwQSKGuJyy2orjDyLIbiduDPNALEhKglzWXgLwgRVAXGO0REgbUdKfROoajuID
	 osc5shIZZsLX6KzKWTuxy5BD6xJA+KT/ups4f4xXPiyCBoSrRMscnREZBRMul7hK6ls7E
	 2s39Lus6DrT1hSDvXw1p3U9zw0/jejy3jn5cHcOa0panpQjRkaCbJFjnur4JarlYO09kz
	 bYwMY6XlP4WC9LJ/QqRtjEtmjsVGKeW+Ty3b9tV9/QQwglJjuy2Xua7OY8FCZp1gEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312272;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ubzB9yGsUoiGEhBGWfcm5fR7ZF5+Wt+xk00vFjhCIP8=;
	b=0u3eF0BwdPSEqvC8T4KigRkPMOD45IMa9Z7XUwTLso4MGANsxHwuVOn4ljYXVf2OWg1+
	 GAfbogukpE/+zbr7Eumnzz7uvucemjvVCMZ/B+pA8pftodZQZ+ULtZ0NAkObBv4UtKNR+
	 m9C4FhqZjGBSu7pIjniXpYDHfXjCwVosqj2MSv5P3H0MOzqlrChfYJqyBjqZRP1bs7Fob
	 ltLHkfjFtL7t/FTsDs98f36cgqCHtTIdpNUgIyJgYzEdY8RS74f6f4DzGUu72WO9Inw/z
	 s1jdoOCiFgbwa2gVTgcp4mkoL9KyiILc82KIP+6+SaucTcXk54Gn4E4zJvoJI677BWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgVyxW5T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0A2606A336
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 15:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgVyxW5T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631F51F0089A;
	Thu,  3 Dec 2026 15:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312271;
	bh=ubzB9yGsUoiGEhBGWfcm5fR7ZF5+Wt+xk00vFjhCIP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MgVyxW5TgGE9qKJ95YlLykAezq+/NwK5rORQz9H2f8+0EZ0z/tbBLHORNTOMhDW+k
	 74ZmtK+i+I2gsDx4uNHe3vsgBuiqgp8tGBdA14IoO4qIxBL188FbW/aFB7Rv9b1rYM
	 4qYFJsyau0A5WecbD7cPfIi7vUVb7CV+HwPvG4jAi9r9QWNWiQaGBwzmpDcjH6NOgQ
	 xemDh0V5R35NUdbpH92EutzEXP/O9mFkQtsdhv6ZoYF2o0sqAhI6JxASVc8jMfOaDh
	 zww+a2zNJLpPpoBR9UsdGGblk8FxE7YUPFVnFB9s5rTuerD6Sw9pZ/PcOP2xNq1KP9
	 4+ji0ygcjpOoA==
Message-ID: <sashiko-outbox-248131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mm/damon: aware attr-only mode in DAMOS quota
 region selection
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261203151352.731319-1-sj@kernel.org>
References: <20261203151352.731319-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:37:50 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("mm/damon/ops-common: use probe hits weighted sum in..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203151352.7313=
19-1-sj@kernel.org
