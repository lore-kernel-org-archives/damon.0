Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541513;
	b=2+Qvr+HEXp7RDxW6k7yGZtuG4FIYVT3ULTnEFrWVEybAfkhm1scpmVwdC6ROnFNT46Mu
	 pbf9bOc53J4Tn5mlqsVRKtwJrQ0SOOSKiCIOZrjR/MOmalsQkfiAt3632GiXmA4dfjeEN
	 nzgXRnbW1hxYp0fnSc0Si38elRXB/JTIDk/dfawwU4SyLX+sRR4Fsyb2OsgNRQ5S4v0xP
	 j6eTppcBuLrFhH3AjL0w6lsy1HO0IZB81LDg1o8giKLD2SJ5Ypyq3dDr3IGzyXG9rUSoW
	 L8GzcA2NxyUs4tRRyObULb+Qz+f+X1hjBYFlBSSk+aoBWTCAyvBP7JMZ4YFtR3lqAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TPNDvXAwtd/czLnnpgVztHEFsOPMIYsRqcuE6s8An2A=;
	b=hIupJ0luPXD889jaMtAOkozEwCJCN1CeJJ53z+6Icr/gqU2J6YB81ern9vJqbC6aXGZv
	 T2Y7W0n/TzeSsSinH5LnStn10RVnLfkAtv6GPFHI1ASCZR0XgdlAgVVC+g4mTEwuEAOyD
	 Qld9zkY7rBIQYmtl/acGQA2sUUAmX0khOtIjybabqV2LyGhq3zKxYZS53SU2COcYIEjZ7
	 s5gwTcYXJJ8yhb3QJZ6B/hqGFytDMvoj9iWaXSzCo5jbWRYUgjiPxttrv1WZjikcLRCAi
	 yBXewtqOxSX+JW1GDPA84WpUXTZAUbYn9OJfYvRYlJBmv6MJXpmODOBqcrYV+RmFrNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYaiXWEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317D5606A31D
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 21:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYaiXWEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECC2F1F000D9;
	Thu, 17 Dec 2026 21:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541513;
	bh=TPNDvXAwtd/czLnnpgVztHEFsOPMIYsRqcuE6s8An2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gYaiXWEWdRPSIVfmaLBOO9dsC8JF11f1ZNIdjIHbM5eC0QvBPLeMx3710KOx7H1LI
	 Eqp1eZaQuokkLlpEh57X7LAPXlAMOrgZf/+S+95IcuXnz4a3BdI/cDqX9J70VvT/OR
	 UrPqkddoOQH3+ms4s/EVjZ29XqMVUu6X0K/sBBjLOwgLGqe6IXM3Wa4AfIg8n0DbxG
	 zwYsGpTS7hVTrxcPx8mLH+hfKHJKqSNpWeBZid0ly48sWLu0uOfhNHqkL+A5139LN0
	 ZTqv4Bk8NCxJMbtuAk1s2H7lJr298D56EJ02nmrgtf/unDzr5VjeYvSo7bfz5v2ga0
	 cPPBAGHjqT0uA==
Message-ID: <sashiko-outbox-276219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] mm/damon: harden report queue validation,
 accounting, and tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: damon@lists.linux.dev
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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
Date: Thu, 17 Dec 2026 21:05:12 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 3 and 4: no issues found.
- Patch 1 ("mm/damon: expose busy report submission count"): 1 potential
  issue (1 Low)
- Patch 2 ("mm/damon: reject empty and inverted report ranges"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217205845.4277=
2-1-ravis.opensrc@gmail.com
