Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236508;
	b=ZwssZNT7ufxSXAdN1sMgHT7FsJRD9ZYPT2eTh8BJn1SFYdXtL69DNuA/SgUsDGfuBYV4
	 gF5bdo08/kcysK8iMRE4Qoiu/DLpUykqo0VAiO1R0+R0K4U4PTRue9dLzqWzSi39zdUu3
	 KQlrlpVp0QS18vn88RjEIh7aFS5Obpcxg+mLrnqf5YKL57Ut5u6S8GujgMB2pq7EdNZU8
	 Q1FyrL2ihJu4E8gZAXdV+hCkZBRBr6CioBbDwJ8L9YZ0C/mTaOuJw+c6AD58k6dQ539zM
	 mjDwLt8A88QgkaQjI6XzYFY+HS+SGKyR2T0yURk1Ql3iyjn9u01qqJ93IXub8+HLLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wdATRsO/6LSFCLI/entrDL7Mo0wSbmAbrcAS9g2hC68=;
	b=bDQFsMc6L1uUbx+AQsUpOy2//5BnkJg+LdppKvs3ESPYxLlTAXoOV0dkqJPXIjjpm9pb
	 /1D1c3/X+N7jGY+12uOofs+us+pPe0G4rmq0hoQYTCncTe8PD53gpcPX6aa7HAzpM0N9k
	 hpaP3uxWsJzKbq+N0KZcJWGM73UbXpPjZ+W7M2qqE7RPr1kXUC0aqU8fxL3SWRohzN1A2
	 q98+bIKHvjs6beDI9WRMuqt4Ee7SGTodze2utNrFv++TPuNA9POdMqgImGdmpBLmzlllV
	 Bqor8kcO1PghQNfFhi6ckkakd/DMED/kzrO78d6R8b3x7yaJRov4ucEak6Ro62KGG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1koeydJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDE2606A327
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 08:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1koeydJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 662391F00936;
	Mon, 14 Dec 2026 08:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236508;
	bh=wdATRsO/6LSFCLI/entrDL7Mo0wSbmAbrcAS9g2hC68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X1koeydJ56djIcubsijlTlIgRWhwE4y0KLHAW+KYgflNeCo2AhPuQ5Z9BlpxCtPEN
	 WdzEg5VkPMzwKx5SfuapfJeVsARq+Y9mos3KumHYkFv35XGlLKjwfHpHAgV6D+Rg2N
	 T+P60bK0LUmYROYs4BR7+hylEwt6rVmPr+8Ora4kxVcj2gLgPpvqRxx3qRONIhwD3Z
	 /mPIyn6Ek9+q4k2eVjTIFm4/jPkYN9Kc1hDUWcK59X4VTGN6XUWP0DrJoc0NBPRGFi
	 jvZ2aQQcU950ZBYS/6H0snOTy5VRznpEdcmjjhnJ4iRmtU1tB1lFXQ8C6cLn0mBWCi
	 89I5JI/Egpv2A==
Message-ID: <sashiko-outbox-268084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] selftests/damon: add support for 32-bit systems
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>
Cc: damon@lists.linux.dev
In-Reply-To: <20261214081531.501398-1-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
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
Date: Mon, 14 Dec 2026 08:21:48 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081531.5013=
98-1-lienze@kylinos.cn
