Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137343;
	b=2HSAKCCGAD16XHFIjloNLfgQRPWv9s+RQXX7et63m9kIxYmj+6pXmwtXlJOFruOZeC6y
	 4Zrf9kI+OihksJToxutrII2HwUzqUcmLAyWyTglIWVtopzhwgN0bXMtf9qSUnv5wAHLL5
	 uRokIXd6lcsNnlPBcTs2C/MHuFlxn4KXLKFI6OEgLuv9epUfpuW7GeOENkmeBfoQmxjTw
	 Mxn+Z/xpDbJp8TGsEU0IjBfv8TvzNYvD2aRoNDdc7EiMz6k97G0mXP9kzS4OQvzoovvDB
	 Y/esYRJ4iU3RibXgOPjMnyDtuL41+aJ3paYaEy3VoUbw0CzXk5I1Kg4uAp2udtwu1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8Oalv4zwwhY9pvaDBbFeGbRfr5xABdRUI8day48AFRs=;
	b=eTmkm0Uc+YcxDvpWML3TCxnVkKZ5VuulZAIlRAR6EZQkevbQQaAdyvbSYVnTeSa7rpcL
	 uq4wFQ+ZwRDwR4ffR1cZsaM0d356tiBT3j/oPsqeoOHypopZPQtoy6OiacU+W9A7pTmhp
	 2EUz221CrlhwNdl70YN5/kCgTuowZbEPA7J8UD0m4Q/xjSAn3r8Jbxe9uTb6k3un+jRyo
	 Wer0dPxkyD1cxAp3b8rwCBg4Y7z56ImdY/XbZofeOyDUV5p4q0zuXk3EhQM6SCTxF2n0r
	 OXanHh4kI1f6q0TqW4Dkdumc+af0SYneIy6pe0Usry23qVMXLpBcJl10eIdfd3bfjjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsIadYHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0943B606A320
	for <damon@lists.linux.dev>; Tue,  1 Dec 2026 15:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsIadYHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EACFA1F0089C;
	Tue,  1 Dec 2026 15:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137342;
	bh=8Oalv4zwwhY9pvaDBbFeGbRfr5xABdRUI8day48AFRs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lsIadYHzTTivOOhguk78pDao6uhB5XIyLT4Ry2rvIsLXnOGpwnXiZ4Xcw/q2wFUc4
	 kiYtBx5a+P3XDBJBFzyM42rxugygP+7blBJopjtXhPsVZopVENkQZDcvXCKgIId9oh
	 gKFwEuwhez8TOaVJ+OSEZ5LRIcBPiTIUYXya8MUECPY2FBIz9Ao3h/C8fiMx3nxaK3
	 uFgduBqv+q0PhE1VpF4ZPfB3oxwGo8N3JilD/k0cM+g0oFbnD6fCJY4ZRYIChFij/x
	 lyJxQRv+cyNLLcxtk5JtZsnbRvcm/ByzVUmqyf7npsrzWsPS+QRot1C4Mop74aUbNl
	 9mfk1Ev+JaFEA==
Message-ID: <sashiko-outbox-243549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/3] mm/damon: treat DAMOS core filters as a
 primary target selection method
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261201145302.91868-1-sj@kernel.org>
References: <20261201145302.91868-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 15:02:21 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201145302.9186=
8-1-sj@kernel.org
