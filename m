Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979354;
	b=3GXV04Qy7WRbDFAG53q5r9fiTFdJEeSfctK5xZ6cSvW+0wbi+5YT2GUaskicjAjl6oT9
	 ufF7X5PtL/YptLjXPNPFAfYqOfbxJeZDKeXHuIbsuA6eyzQm2zfALKZijpJcoD9Sozll+
	 1aBQqy/W1GbMtVAXsWWWs5WvACbeLpr/Y039UMFRrsET8E5zY8siFWovNW+wabJ0jmW+s
	 lF12zdgOT0kCl60BaiJIpUIrLlOqGmq0U9g9/BuAqnGzHBBqMjWc7eoqPXA6iAXUSMQzd
	 HBPD6lfgGAKtgY6+tXwRgYrCcrv0RG7rdOjqF6Ow6c5MDwYUbARxngaaIckI46aBckg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WBZu0AKWIh7fza3uiYhcszMQgIuvIfzi81yEYYhYzgo=;
	b=Kl3e0m2bp/anE4Y2n1vapNVwSWaVK813dPlCB4UO8D0ftSzko5kVVfk825TRkhWSfMSZ
	 Z6YekVfvTGhEgbQurDgjiGf38Y0SMtbVt4W44jMe77bgywO417b/4Zx3jO/oZmhgkgL4t
	 FrZjKgHcmFP0QO09tE1ZYe1scCYsWxlr5PjdV75xq85Kd6Qu+vMNWaEbMOiqljCu9wYwD
	 o/N6A3n2GvRtj10dtAMwd8sJFpaK75CTe58OXdAtMKIO6LPLa2Qv9LAfJm2LU3LYQmHH1
	 kXwuCJcx3mkOW22lc/gmNE8K9HiL7r0hfNvwxbS6p5kjfzuvtNLYYr+sd+oRq7z0dfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2v1WJpH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764E7606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 19:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2v1WJpH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBA0F1F00896;
	Sun, 29 Nov 2026 19:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979353;
	bh=WBZu0AKWIh7fza3uiYhcszMQgIuvIfzi81yEYYhYzgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F2v1WJpH0NDkD2v1mwhwUWarlRcdbhqI9Wrrj2NuiUo/lUGV1XjEW3DrfzhQrnqHA
	 fI/s8yeooFlt2KfP97KoXa6MXSHIPfFXr5eV8toehKeDdgbm8BnCwuFxYSnAQCQ9Ua
	 natckxwQPdockeewRtvQzZZ73lne2tLZNpDmUM0sIq4GL9mZ4a/tvRGTM9iFs0+Rgx
	 aEwxf6VpX7kV0oXY7BCOCLJO7Nlq8xH2vjRy6nXLDK1iGO6HiwqanXZjDEzvtL3D//
	 dBdSA+bldiVszOC493e+5uqDRkEJ0qVVkc3eg3VIjin4msCOvWfCXvQeUN6YjFtqXt
	 OqCHwQt0Zio+g==
Message-ID: <sashiko-outbox-239938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] mm/damon/sysfs: refactor state input matching
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261129190152.89889-1-sj@kernel.org>
References: <20261129190152.89889-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 19:09:13 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129190152.8988=
9-1-sj@kernel.org
