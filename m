Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428635;
	b=KSGywOoNO0Fui8mUgUoLs6sAf54gFOsmjt9ZC7rUrjakB1oDQ1SFBYi5twSqtjawr4op
	 DYjhP7ddM268ozKGjkNPvjwdiGgJuFWmc89FvQRxdb9iCpQBtUs3HZvVLDmdxdY3fJts6
	 4OkBA4TtRrpx19SPkpV/7kHOg+3NOC2GFa9ej05Yg+CUOv/zdXGYytBWwAJX73+PPSZSj
	 IDaSdRv0iBqZPJwS/GxLUFJZjuUQPAvyTPa6e/icW0oiK4018S5T2aUkL8rCovDGL59J4
	 WdiWTrZRYnyKszUj3B8cdhhTFtn0NQq2hqbAwvY7XX6hfzpHfCJIQwGUbOd95DbTqRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4w3RjLmSGFjt36DgkT688pTNSIfIbolsfUvkGWqF4GQ=;
	b=aJ8mZFzEqi6sfLz7xL/OdfeWJ/nNze0tFwSkrRKcXnf+lTjNtWb0WgWNZ1f6nU6FqbVA
	 IZWvvciBGxz/M/YgbsmKcjZjZWFq6bJ6t20vBa/UjVKFsRg4M+OtuuLVfK5b1OxxMce2N
	 Bv0LW1IiSQ4uJK4wQ01zMdQ/V41oOfsujUk1CnDTt0pqZ/uGddZesV7SKtMAfZu3caPDw
	 6e8nulp9jE1SxrAZKCF3KC8svmlGYEZRCjzPVj6B+JpZTGgnYQiTm/PXj/KhpAntzaJYM
	 ybacTxx/j0lbjF1hq6Js2Z4smdVKNuK/RY8kYG1EtIPRf+xUdCXWAage1ybzvwzwwKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S++N+Gzu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E7D606A682
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 23:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S++N+Gzu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928881F00A06;
	Fri,  4 Dec 2026 23:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428634;
	bh=4w3RjLmSGFjt36DgkT688pTNSIfIbolsfUvkGWqF4GQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S++N+GzuAcueOiuW/TIRkkrxDL3PBV82uAmp6hLD94P3xzdGvj2vmjZjujYv+vlUv
	 7YSrjIEA2hfb9/rPB1gKpKvBNny5AgBfQAmI2c99u1lqzsmNPNhBtW/8rt9fZMQiJr
	 n7Ek3x/CymlfG0KZMRCCgrJtF+LlP/vcXS/PQTnvihHVLmPJH8BDgnjpDRIG1GkAuy
	 6T4qdQWgMNVo3aYvcenMVYy6xTlbw2WBcqvZiGxtV1r6KYVJumZrysgHTQ+ZQA1Wgt
	 rXxvgj45UNnLh0wnmG+096YSpexCMGJ9Heyby6iSbxrf4IAzCywPA29ss9OvAmtNCI
	 AE7S82GNCrO0Q==
Message-ID: <sashiko-outbox-250822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] mm/damon: treat DAMOS core filters as a primary
 target selection method
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: damon@lists.linux.dev
In-Reply-To: <20261204234637.93274-1-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 23:57:14 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204234637.9327=
4-1-sj@kernel.org
