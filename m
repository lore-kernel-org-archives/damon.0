Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372026;
	b=IPvkfcrIOEx0yiojl4c4bMwgQR86Sn2b9xJx/xIvcYE15Z3PfvK+QfZuZ72odSNwoBxN
	 h9l5+06T+r4cBf8vZZ4z71+Oji2hCFyfzwkcue4FuGnsA87Q0zI+/D3tdXxCaJfwfaFd7
	 t+hTOgU9rJZ0ezqHPv0Jn8rxQLBzkoGCRJj/eS3yHWkbd6PfCcMAmRQz71nC3ozVDKKtQ
	 EyWqowb+OWa6NA07xhcMmdjYSQt3TAHdbMzDoyhyssRmY0/CsxPm1MqbP2LpSYcEc2iuZ
	 SD9xq+3XhM94oElNnUHd/t9TevxAA+ys+oQWUaDqloy0pMh6uAKkvGJ0e0CCKETLj2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=r5xJj80Ng7w2uXzbIOy5nlMw7ifJXVHhSDKJ0IDoIFM=;
	b=hFnS+S2qnvRac9ziDIarWbjlM5CtrNRPYB6dXDDyVxgvkEWby1efBuFgWeQ098rRrwF7
	 AnQ1ORvJDSlunHpzfoMjzFmBnSVlVe3q/6LbWz2kUN5XzTOYFBUFawZG6k0thMholkj+n
	 HgH4FbmvzQ0qYPjpvu1iqhHFboR72Z0DJGnZmZA7tlbmb5RdCvyZBTIx+3HP+ZMl2gXVa
	 JaetIibDv+jSBKzbK5U2YOa7J2jGQaIHg2Lyt/cohT01pNg4ENwBPGPm34t5ib5gfauww
	 oqbQQhvJ44kf0jdAfVoZubR/o6j4smJhioncrK4mjBBrxCOTMymGN/XZIGXkxmji91A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdgHhYwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5459E606A322
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 08:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdgHhYwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C72181F000CE;
	Fri,  4 Dec 2026 08:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796372025;
	bh=r5xJj80Ng7w2uXzbIOy5nlMw7ifJXVHhSDKJ0IDoIFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hdgHhYwvn33BnwAxjND/nUoieiNR8G4TxiIsdyusA0umiHAEfTQbZxx+yXZ1eobtl
	 Utj/LXLDM7AxLeBYAq0v5NTT5/xtgWmfW+QNczGR7cN24+SuCQQivOhoHmYAYO8WwO
	 L8yeq/W7SIGZb4i/BzKci7S7Rom6gjwFFtwvKt5sM6Bc06MUUCV+Y+S0qp43xZmza7
	 GvxvNKy/rJ8RRs/K5bDR6kxrlyxKx2c/FVtRYd1f6Fov4oqo84IJcKNXRkjGlZtts+
	 W8LrpZVX+HuqI7eh1XgnWNowB+GYrmlmefv58f539FCxtUavvziBTzrU9CNbpEG+q5
	 rvcdGJ8NUo82Q==
Message-ID: <sashiko-outbox-249378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selftests/damon/sysfs.sh: fix typos in test messages
Reply-To: sashiko-reviews@lists.linux.dev
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: damon@lists.linux.dev
In-Reply-To: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
References: <86DF2C16EB9B70E8+20261204081128.377190-1-zhaozhengzhuo@uniontech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:13:45 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

> Fix typos in the DAMON sysfs selftest failure messages:
>=20
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
>=20
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
>=20
> No functional change.
>=20
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports/")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/86DF2C16EB9B70E8+20=
261204081128.377190-1-zhaozhengzhuo@uniontech.com?part=3D1
