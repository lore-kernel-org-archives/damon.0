Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961239;
	b=Y1GI4B2YTUCnwQmRzm3wAXW1/wNdIABuCzywJpNPaJ5R2Z8Gvb+XEtIlPfKlI6hNM3Yk
	 4lDLszwOZ+wKxpZtFZ/8mrE9u0j9d3sOwc53n+0WKMygeFrAejGMg/bJ5vKvfGMLa+z0i
	 sJ3NZpjsjpY7xfbkYsOMRMD6/foi8WYYRNg3IHmUcrPOyVxc5WJW2zesfePc5I67+irr5
	 TwkfLp8yHQOLIGc2wQS1ITkiuo8KKXTLVB9zE2BWtsl4/XLy0G1s0PNDiWJ2MoglJTY8d
	 a2GhtFe7Ca0nUKZy/gYaDsW1RaqZrbsluoZMng59xocEtaLa0OCFfZlwftdu2i9hU0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CSV05NgHkNj58BRM2neF8swuE2m5GMQ27B87JMHwP9g=;
	b=cSQGxzhsw27mxKMTEW/lr609cX7IlibWfLAEEFLlEFdhSLXeuhlKHo6jNUWr9Xwu/0Ms
	 piSQWIEkeZwxoagseVQfkiU4znWcFr2vm4whiqRRIIFHVpxdwVrzKCLLZ6UCOm4Z4MFrQ
	 O9+0oVkiiHRT2/YqFG+u/gSLMlMyp+oTnVZhb6RWvhIOUgq4a2Lhgj/72rVNeJRM6RcbC
	 NDIsWB5i7Bqwaf40517q3TvbsggbuYZOGCDxheHgGh264Jrz+crDBaVMRYLYsAo+fERJi
	 0au4/Dk9QV0C+Xn1Xsm527lpRujz2ePwhcVNfs+j9uwN2j1ZfJdzj5HeT2iAlHGZeQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwTM+Tva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEEB606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwTM+Tva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77891F0092B;
	Fri, 11 Dec 2026 03:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961238;
	bh=CSV05NgHkNj58BRM2neF8swuE2m5GMQ27B87JMHwP9g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NwTM+Tva+swZrkMPGXwn1gxFIoJq5nFPXwpVAt3HkQrJkU15pgMHrokjD0OD4HSAz
	 vcwsWb+QauNwDu3mQgo0ljYXWqFmPBd7nqY8K3kQu2jc+aKssyKBEpQDwy2oQAhUsV
	 e6j4vVw8sruSsw7ZTnuGWlXpzMWvpvnN9H5X+Qtc1ELfLZSi+CrlvhdLE8ywyBNt4h
	 B4eyitAkXiZI9q25dDY3BZTl3DeQ6tPFEsKclwjC/8TKKTZ05D3Bx83P/SZ5mqQn4w
	 57ChbbytdMBsJrknosHjvVND/KKHMzlcQPoEhKEiUYTl++MuXh0JdWT0uMbRiLRyZj
	 uCDgObJF0+vcg==
Message-ID: <sashiko-outbox-262535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] mm/damon/core: fix 32-bit overflow in monitoring
 calculations
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com
Cc: damon@lists.linux.dev
In-Reply-To: <20261211030914.2026084-1-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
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
Date: Fri, 11 Dec 2026 03:53:58 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 3-5: no issues found.
- Patch 2 ("mm/damon/core: fix 32-bit overflow in intervals score"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030914.2026=
084-1-liujinlong176@163.com
