Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907054;
	b=sH/Ni9qRLUkSK8Ey+Ggab6uicv8QuS0phFV61iqdFpbH8X95vid8r035clSadP0bRE88
	 sRiz+76A5CnKIBsxfLNMQQOBZmJ5XEmbrp7EQy4ATqYY/SBpQw8CKowxN1naMSvoAswgR
	 AFl+Rcsv+eazyYeaOxtcBpPjs3V8uMfQZ7nK9UUAmzO6UG+3jKu+L9V0G8u5vOdLzdNNq
	 eT21noUJqt8FubcIU9O1gVcDcklddLa84t4tPtzO0EP6cfZnFr7hFxgRZR+LehKqKV4mh
	 gSdO2OC0OYbFZIWjEINYGSEufuAJQoM5QkErGJwvT/tyM9jmDGAAFWlt9xtaSTbm8dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pHBGsfOlfV3RA8zCBhjUp6RdDGB6C7/Gvm80vtRX/38=;
	b=AkZfj0NK/GRi9ak1A1zdyZ5DK3cHlEipAMKS/ZVc+/mcIBWzh2H/f2dNtA8gqRuKtvKN
	 kxCFIUIYWr4S5AetSVRPTai/b+nSoKvdqh1cwoZZejoRqORDBtIU33jBOKfKTmWNd6PPT
	 Nl+Tg3qcOqjr2mAh0ME5sjv1OfXvTkv8Y2YHbR+fJCcYwDJt4KLhJuxxc9osra8ITRhPf
	 acpqxXdJFUXODQN0zhmiGR1lflpygQVD1DPz3WqufWY9vwfa6tgl1qjNUqr9jRrqEeZ1l
	 oPCP0GrT2XXmWRA336JR2sL9wIriTRWdcxyWIbEmh5lyGMrIp6XbUX3NDBHJnvA2XwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5SSkHV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FA4606A31C
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 23:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5SSkHV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2875C1F00893;
	Sat, 28 Nov 2026 23:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795907054;
	bh=pHBGsfOlfV3RA8zCBhjUp6RdDGB6C7/Gvm80vtRX/38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y5SSkHV9qa7vqr8Ou1YRy/u/Le4Fyz37dhE72PWwQaxbK5PjxX6DvaLEy6SSEk8er
	 hG7tJg4dm5Z5dsfOLd/o1wAHLEtk+b65rpWxLPFiaxvF8nkJcukTeYLm/HdElFWeu/
	 GnfsQH+C6vRLEABbd4nXSdRfPC6BAM/gp9SMV0cr9uqiU+z+M0s10+capvT49xM/KM
	 az1zttiebKJxvFUpwUqMkM0Xm3ynrsdM9/sMTHcbVdY83ViKda8DjgKU6lgFPT43ZW
	 Niac4HU0nkxfA0KwMU93IvGngZ8Sc/tm2zmBcsJPF3BlHR0/y+O1k6jDq2P4/KNJ2e
	 yWo9lyO5nlMRw==
Message-ID: <sashiko-outbox-239136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/2] mm/damon/Kconfig: update documentation for
 features and kunit scopes
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261128230153.590355-1-sj@kernel.org>
References: <20261128230153.590355-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 23:04:13 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128230153.5903=
55-1-sj@kernel.org
