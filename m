Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796368;
	b=VFHQLFn3WcdJoI4Sh4OWeNCWF0vRaOS8xvt8YVoB2PwYQdhSxm7CJRD9xGTVGR3Rq1ry
	 qBpk2Z+pMG7Pxedx0EDOCKRMTsJRAkOmygXeiVweI9wtd/5+nFqE0wmTF9jS1+3W+01vk
	 nNn0B38/brd443iaepzhssr7eK/5XnBrhjh0uxOwHlMAQFIeT8zgv75wioAKlwP5vpjJQ
	 Uzk5XB1Fmi9e6nnVv5RgmLEE6zZAoZURDfk+YewWh2dMNs9sGw1oWdyZJK75XUdDI0osg
	 3p/rQ9CZ8Rf74E2NBNPHMoVTIIj55OCXw2NPVXtOB8Pe/HsPpZVvwMbCwIE3WWBqa1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zwRPhstd48NLWU6dFcjvO+mKXD6MUij7U+AWyk9LQRg=;
	b=S1Bx2J/N9jq4r8csFrG9kp3Lp43DGoGec9s0QVGqL5StFTr7ZW2sSf6+bHsEAE7MlFvB
	 DriEU0QujfoXiBBznOjHGeTGTiqPgZNBdT62GcLy4l0whlq0aHeHURh3OBqIJjHc1K2vf
	 I+Ml4eL8jB3j/v/dfL92VcTqX3B1colCgtPvS214iM2mPpJ/gDZguWEPe3av31cXXJygT
	 Jb7zpoWHnPt62DfoKsc9rem01TJphIotSFRXiGfj9cF76WhbRuZLBvAqINQlV2RHhRK8P
	 ttcmyqnJJXtX/7hNlG2QzYBMah3tgW9XItcijYw3/hA0ihwBf4WssrAne/4joYuv5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWVcYYqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E094E606A31D
	for <damon@lists.linux.dev>; Wed,  9 Dec 2026 06:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWVcYYqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5418D1F0092B;
	Wed,  9 Dec 2026 06:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796367;
	bh=zwRPhstd48NLWU6dFcjvO+mKXD6MUij7U+AWyk9LQRg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hWVcYYqGVYhU8GPMxr4cJkbrwsQMtPi00W+2GLleOgM1ycrLU9PLEEmKggPzYRkw0
	 GcxJbKRkTXcj+3o3KPf28rV+gIVWn+Ianbq9bQ8BSwr9221Xan+2ocD7X2qkxmPLO6
	 Gy0P/LIZSZKLkK6NCNgPpNZSoQbQTqeh9r5PFcQXcYb0GhhqXzA1vf1KzTQgPvxIDr
	 Beq2h9KLsL27NpAHSDGBw4+ZdaM16TfHeoaXIV864VDjwKhpXhEx2mt5puKfHCOLFf
	 wqEmzw0EhQ0D3toeKb6Tbd4J8pmQ8SDS/Q4vWwccoL+dEQD4t4UjPQbnu5VMND+Sms
	 tgNg/W8Y6mJCA==
Message-ID: <sashiko-outbox-258093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] damon: fix typo and whitespace
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com
Cc: damon@lists.linux.dev
In-Reply-To: <20261209060155.291104-1-liujinlong176@163.com>
References: <20261209060155.291104-1-liujinlong176@163.com>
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
Date: Wed, 09 Dec 2026 06:06:06 +0000

> From: liujinlong <liujinlong@kylinos.cn>
>=20
> Fix "Enable of disable" typo in DAMON_STAT module parameter description
> and remove a double space in damon_probe_hits_mvsum().
>=20
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209060155.2911=
04-1-liujinlong176@163.com?part=3D1
