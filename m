Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869338;
	b=1H7+vUfDTgCQ3Lvu5nhMuKwBzo3vBDze1kpC8kbpnCwxMOh6TLz73Oy3Q23Y8qUJPN8o
	 6JCebOPFG5WQtgdqZSC4OliK5iW9SSYxVmcjbhfCaSRUEjIFlnE4Dn74Brgol4B76q306
	 Xw2lmCwTaGOCr3LdgGmpS+om6JXyFwav0GJBbZdGghEiUec9Su+GJWh6kHQVe5enJe6wI
	 VMKzu/snYB1c0+MA621pUqgLzmZiZpyPkFI4EtHjGFhtDffRtyuPj5Twbmm0bdTCbM+6b
	 9J1+7HJfDjJaL1T8kIjc9g66I/eaFS/Kipp/2laS5GkoReCd5PTTkui7CwBxluKNZaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IgJTrvMAGxnEZ0op6VqVrY0KyUVjPHe3CIcXhm15AJw=;
	b=PxSlZilZFyV6dHz9kVSoHbo5pf5kEtVqCXKtSWE1Q7xRudC9mP6/+2dRKXRCx6hMnMrq
	 4RFlwSls5jqawZpJqELNUYzI2u6x4Ez5QG9f+N95HZ2fRjMP0fsoI3vlEuZTLfKYAk6Pt
	 0dDhXjOewjT9/LtAeGBO09Zyzeu5M1J39ZL1NNOZiwANP2o+cWEVUmEb/1/t4sDYTAHzP
	 9fl/nYr/WG+X+0wPBdDSlLJoHno8xZhPufntm34C6HBt/ZfSH6IN5+aqtyOM24dobBgao
	 qjRCYcHExeFl5WC3gBTNJ6/Fb2t27Ytl7SYq/kFman/gEdHJU9U8Ju6dkOhpVqfUo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rh+xKAeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D9A606A31A
	for <damon@lists.linux.dev>; Thu, 10 Dec 2026 02:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rh+xKAeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 814231F00936;
	Thu, 10 Dec 2026 02:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869337;
	bh=IgJTrvMAGxnEZ0op6VqVrY0KyUVjPHe3CIcXhm15AJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rh+xKAehqutj5CG+QDf7z62v+FoC1N42HbNRRWO6QdziC2VxLO4K6OVHbyzISkCT/
	 SoFgD0xdK7WEHMhq01yTOzbYL0hmXAbs/O3lR8fhXA8V2R/RqeTxdgdes04r3k7T63
	 JYm/ONiBQRz1y2auc0vKxHSUHNuO894vPs4nH/BWQlnOppZCSlImh332uTfui1NoLi
	 +Ntqg0/zV5gLPC9w/sqTX0pJ4w3RI4/LJ9uOG7mfqBx86yVM1muoeoDfTEnVbjZcoY
	 1xvbsRzZl+evZqe0humrEG6QzIOG8tl6sDI7gsmKMjR3We/g7IAhBY89syyT/Z1kVo
	 6lS7AiJCSsHww==
Message-ID: <sashiko-outbox-259991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] selftests/damon: handle early access_memory exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>
Cc: damon@lists.linux.dev
In-Reply-To: <20261210021206.112209-1-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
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
Date: Thu, 10 Dec 2026 02:22:17 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210021206.1122=
09-1-lienze@kylinos.cn
