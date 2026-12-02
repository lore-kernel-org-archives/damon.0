Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224935;
	b=3fqm6y9z6CrFdBB3953L27GVsBug0bBDX0+s3R033xQ+YADBVBEsNzB1ffiTGlIn4st3
	 xdvZiI+JsBr2Dzf0WoT9eyACU+3kOA+Srt9/ospbrvAI75a0zKpKEhZeWX+YEindbOojX
	 MCzX5kBgQ9fvFNDVubVZICASM2dipLBNehAS6eFnROUxCn4CJnWD9c55IofyssZDeYTp5
	 IWNP591KKCe16LO/j7rfFc+bPCPsyAKsVL00qJkpy4lJN74T8YEaVcn1gXCBmlTuJpe4u
	 m+zwq5fBD27ZCmj0WlgyXAEQ7p74S04SlvsTrqQSV0wbzdu/wW/1OO/J+r2jV0iBw4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AaegfCeEqGX+6w5/npknW1nfDqB7ZI+4AzeEl/cQqs8=;
	b=Df2Buf4a4BLKPWqQ1mkYsL92XlG7c7WJbJ1mwciTatUrnljMB731BPuQ9SSj97HIdKlU
	 xKei2rAtARD5kljJZwQZhQrmPTfF1f4OOPNq8MDiate83e31w1TO0QOJY5FTsq7ApB2OE
	 6m28jHQdUh20yVkEuMkahXRgjeBsJCHYbhBJQdMdZsMVSg3mag8KIEZX6wwpz6ukE6F0x
	 uxA/24VA+yWy3FJReLVwF8PDm+asvOpsw3iA2W297ElF5GNhQCKgR5u8vJ+KO+8NeA9pf
	 TVMKnOdBd/01LDeoQihLg7we8oPhZfir+FfUa6aNcOGPfY0vhAnqYmmDTyF8ZuJ4TWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJkT+XMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03204606A322
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 15:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJkT+XMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56D61F000C1;
	Wed,  2 Dec 2026 15:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224934;
	bh=AaegfCeEqGX+6w5/npknW1nfDqB7ZI+4AzeEl/cQqs8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RJkT+XMOwsOOf2ZsVsU39RCvuIehwo44dMI1+K16LSvlhHbpEz4ZmuGc2KCpLq27l
	 pIPvTH0ODe4sSvVHjrg+MN+T5yZzdL6Pa+WFDWiGNf6RXvddz9ahTkbQwYKCyS6ZoP
	 3gERM2orKWlQ33Zbixv6rG4jjucq9Va97ePTb73g9JddDY/sGWh0874WKsFJZx3aBq
	 2/MT8yj/bpSiGBtZd4coQJFkTrNY/XErvToQ9Q/gd8iBX6wxo0Xv/i9iOSTZJ3LP+6
	 ZFZwU1L9RIz07HDkDTJbzv9nxyiFfrnobOyBlhKEDh33Ow8+BSBEMgfC63PcIQQCip
	 4xUeGvTkaY1BA==
Message-ID: <sashiko-outbox-246080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] mm/damon: treat DAMOS core filters as a primary
 target selection method
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261202151518.618069-1-sj@kernel.org>
References: <20261202151518.618069-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:22:14 +0000
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202151518.6180=
69-1-sj@kernel.org
