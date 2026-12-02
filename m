Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178876;
	b=xyxl8ARQPNHPU2wVGcP5LbWCueePcy2OgItMLo//yRdh2DeZqIBSb3lb1lzakrV3udkf
	 JgCSZL5kjCgHnUQl0MoKPkZs8X5ARqaplKVwPqC3HtFkROasfXT2RLWULaFR1p3MPiHhL
	 Cah/WxNIyzSbtw2uqkK+KGSnPChdWO1ZkJ6pG+vmQ5hiO8PO4sxejnr6qN4AnFXpJHigH
	 WnGunAJb1/DMQwWOq+aQdmwnAVAXAXwXfRzJkBGBZ9y4gPMm6p3bd5LffB7EBu7X58muF
	 5JKa/CLlGFoGdA+egUTLGMTYeHLaVCAXFcYFnHvmy1PEAhUUipPovRUaV2f6dTDiqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3qTymF3fTMQbZgHFZFgFPxIkR7cQO214mb/ixCrMotY=;
	b=CWxwpGFFDUGpZna0UkoYqrYFG3OVlxrlrPATN02Y9kkcyhoDq95/hl58OVQ3IwBb4zg9
	 TVS7dfFJ/lAO2zWzfSXNx7JKyukNqe/SZ+3wQx1D+lDq5C1aCbh5cPu44hkNETfsTLoj+
	 k1o47Xu9xGgWf/i1AH3fH6Bim7C3T6r+ug6+gHtJ99xViEbSaja501Lw2E7rDYeKZ8hKB
	 TJCgANLVu1Xo2HZsdylZuxaTHcz82yhOMPj4F60fEjYys56fYKccuW3hVkffaPuRT3GyU
	 Hxd94UKXpz4mOKaoOkqaArYqBBE990kVlnM4U8qQmQ8HqsKzzN/DA+8pAVrXTCBy0aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0jX7vjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25F8606A31A
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 02:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0jX7vjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686CC1F00896;
	Wed,  2 Dec 2026 02:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178875;
	bh=3qTymF3fTMQbZgHFZFgFPxIkR7cQO214mb/ixCrMotY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z0jX7vjmwz2GPD2+Ujr2OyfwmRm9ThW78ghJqyTlF1RePy5jh5YKXS8KqJE03IGYC
	 Lo/CR4Cqmaqb12OausWQLqVhHCOqXhj0Puq9xV2wWmNfXfdqX8iFZjG885XnoWvEE2
	 1a/whnRhWYsBM11lNh0+FKaTgr7+2g2FS6/L0QXT4mp3CLbb2IJw6/+Ivi74K9X+/j
	 rRlSla07z7dVzdUodV8lwfM7Psr5e2H6jpMPs3RZj3MTFFGeLq8f44j/qLDZEcn3Tv
	 TXPYnK15WGXsEJfSQc8dbC/cmAGw9sDWXN8FGSQjh3tAE62PSp6h4UlKlhQ0DC1lMr
	 OZHsnVDOv5FAA==
Message-ID: <sashiko-outbox-244660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 0/2] mm/damon: aware attr-only mode in DAMOS
 quota region selection
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261202022833.93546-1-sj@kernel.org>
References: <20261202022833.93546-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:34:35 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202022833.9354=
6-1-sj@kernel.org
