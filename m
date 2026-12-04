Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367543;
	b=VlVXiRflV2x31q464t2aDOIz0of2xr5Xw38u2FtmWcV4bUWd75pAEeGBlDemoAXsafQk
	 BF+2NHM58Mc4WkDQ4geQjoUt5GA0ql5HlMmkHQCXkrM/9AbsAOMhTj2AxO9A6cTjxQYbU
	 9jZAcG0gxouQ+CgMWvqzcDUU31y1X5d6dHjSSNDOx6zydc0mdMrdKqoop7x+v43e7Ghif
	 yFu0TQxxdNg++5iF6wvwpu0FDtEP9iAkg+9E8b9U0PirihZhR48dbT8dQ/tcZ6eAiAmEF
	 Icu83IPtF5nHxV2JWBNwE3HfkPHCFSHQYEDYCKCkQAzShdM5WUgGSvWzYUXF60LcbtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367543;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5/L48c3TDntEtAOUZ+6RcOcFAoUQFbhDO6EA+QFuAug=;
	b=lR2CT5f+uaiwO1KyNaJOp+ujaGd4EODlPg9EFp2n2AADaEpS/mKHzGgTezZFbMwXx6c1
	 2wGR/cIeACFky/xlBr8sF7mlsHF4TgSQsohb8XAVyqj1lDtIAH5E6swmNGugU0SgRs+Na
	 hBASki/7ZNlIw+xTEnl4upQY4NmqQzN+5t5IqZgmuX88dZIpAhT2nZdGnRh7ISNaifHvX
	 v6eGS7Hp1FIF87OYZXPREx4hjqNuASl9m14bxcaTSRHAiLNgSnFr5+ebJsBc0lzn9s/fg
	 yYRV0f7lIDeLgWKvdHehvNJJDXUnCrskKIUlAAm+hYaSQ8AD5zS8HHt+oBqCTiEdn8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byFxBR03;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CBC606A322
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 06:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byFxBR03
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466B71F000CE;
	Fri,  4 Dec 2026 06:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796367543;
	bh=5/L48c3TDntEtAOUZ+6RcOcFAoUQFbhDO6EA+QFuAug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=byFxBR03+WgR03k7+k4OQIGsL5Er/qPF9wL/2VoG50XDZqZ9RC/rXOmzYKYGNFHbx
	 +AkNSGQE8FavbiVOCCZt/7eQNwBYiZCEgou1P0KJPl8XQ+aTJVn/6J+cwroqV6mEnx
	 8bZoMpjgPpsOtpbMnUPbzgu5zAlNBQCVeoyH3802pO7PiaqcUZsas71yn+F9plOCVf
	 cZAyNE7GEF3Hy24JKTeZVPmJwnawk/AdghkF67mAQVKpxYCYxVHryblKE6mrP5FPA4
	 NEDa6hor3ZD0L2IvGnlLqMZ3waqCraKUZZLa4wo5vDGc0fmBpXHSXBLIvuKEokN1Mf
	 /AI61PMp/wOog==
Message-ID: <sashiko-outbox-249272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action
 walks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: damon@lists.linux.dev
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: <179636379461.1106205.17118044826561378975@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:59:02 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179636379461.110620=
5.17118044826561378975@skku.edu
