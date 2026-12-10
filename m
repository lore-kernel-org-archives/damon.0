Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872035;
	b=caHJQQ0KFPsVqwZ6JCnyOK3tSoeagVzsx9vHO1b5hhsxFm8Qqd2hXXafN3tVWVcr4GrP
	 Moql/GdgnuvfSx2LbLOdi8Gb/sep6Tf/QA8qpR9mavJ607PcF3C79vnSQfRWw2JAvUtRy
	 ndFRuYRoXQctv7DajzY1vZLbK0iOWU+x/cbnvl44wrPq+tMTeOtmyfQuavUCSE2rSkCz6
	 zO/qZarSsfO15+UtA8ENXstY9DzwHI3FVOG0YW/hN2Nk79NfwwPT2bGhFovNbVA9QFkr1
	 jrcj8X1BkM9LZ4PVGxDvCofX83PdJ20Zu3j2MXC4fIRIUH15OhvruWEeazOxj83jiAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zcvJM6Hgwz09IA7v8dOF4PG5jt/NPxXAIGwIPRTC9E8=;
	b=04CXZkNnVlIfXvyT8MSfN4BY6wyjrQ7cfZVL3MXU/yTi1Npsvgn3vLAHYEhK/H9euIWk
	 tCge6gf53LPDaaz9s3cWttQLcsVqdnrk2qbKzUG8Sxo47krmAAFPziO0TkWFFz57OFWV7
	 8jUQFkjEAXqTrJ2faIQN1ZM7d3NF6M9/t7d0/aI/q/e9lDH1UsnhCT9aSvRyAtemrRdke
	 XtYB9WgSCpegKdpO09fNh4YuzU+JCSDCn87CQT2rO+NVa/P6ZSSkcVR9h2XmeLbm8k2iz
	 rDQz0alEeuygVaaoa4cbfzykkuyC7a7GGibui42jBlYRlWLDDVWJqCx5GdKHbQ4el8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq8MJncl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9EC606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 03:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq8MJncl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75E11F00A04;
	Thu, 10 Dec 2026 03:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872034;
	bh=zcvJM6Hgwz09IA7v8dOF4PG5jt/NPxXAIGwIPRTC9E8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jq8MJnclX7CZ39PmRMChKWGbmLP5p8ARx6SRoW0bSPyifQXHTul4luXLf6OZd3LbP
	 lV1eXp4P14XvPr3/Yx6W4f+Fpvnq1OJg1IIlhgSZ9sBZUWeRp1rSpb6T6LCilJ1TpE
	 mAVvQnGLwjJC1LEcRWM9vsry0cDqzSNeBFfO0I3VcydAmtHHiLvtQMmRnjTqPfUOsz
	 A5I/X05cDGnzVQzZ9H+dktejI6gBZHQusx7d0YxY+uw1F5F6IG00FFcaJOw0QBG4We
	 tRFtkRicoRpz/Et15P1Vyiojxf3rngzzVFSEs8TIvw8zFbxSqS9c1jy/5dFlrzmkN2
	 CyYNn/rGf33pA==
Message-ID: <sashiko-outbox-260025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring
 calculations
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com
Cc: damon@lists.linux.dev
In-Reply-To: <20261210024934.1501204-1-liujinlong176@163.com>
References: <20261210024934.1501204-1-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:07:14 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("damon/core: fix 32-bit overflow in age and intervals..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210024934.1501=
204-1-liujinlong176@163.com
