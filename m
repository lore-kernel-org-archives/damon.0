Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091211;
	b=VnfmCGI7wZAWrC+ipYvM7oIpFbOGpVcAySlyh+g/pfZo603J4P+Mdh+tlL/Aog8AU21s
	 DxQkWvomBH8iO/Tl4zyva5Qu3dkwJRdPmYwlnRI5Ssve4zkUPm0Pl9HV3QFjChhMVN032
	 JmtU3KKsYtwpSHLislNlyQ8Zy22dxNsCgjvY9W6BqwUJ/70u0ShJZTrfk3Xc+N079Y5m3
	 BpfUlP0/HcjCEM8g9fvz4RogFqdJazcaujDKeg+uPZpTouN6wA3kX7bsdOa4uV+5U0y1b
	 3KguXBIxPyCL3uxMzHu87vjXY10n8rP6IMv2o75iK2n7t1yEA9wBxMxNKBn7PurpCLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ItX1+vP4eFAYIisvaG/CyRoGrwSlIufEWk1J9BgxwWI=;
	b=Mr25YJ/XV8ubpgSUkNZoiVnqUHP03DmJM0qV4gzB8+fRBf9LCgxtKrTp+CR4W9UXsiCP
	 EY1DslcGMp7dal3vX1iMvFfc2n74LFZJAHIlfBVLVZXGJPxO+w2fHOnnWF52vgrYUtIEu
	 ioUg2SRN6JjjuhLQQmQJFg+XEBnbNKLKzAN4Y+u20bctctr8uSvhB7M95zVk/+eVbcXIP
	 9yikK+UneQeO+9Kbajtw8UJmmFU4mvEkgi6MdD1oBx66+i4m5f08ukrqBvJeA6ekI7f1D
	 2mteHJAqURVsZhGtnGjLmVGzQgwU4q0eTIDL5QZZ7i/zGFj7u5c2P/lVDZxEjRMghyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlaIbSdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8BC606A31A;
	Tue,  1 Dec 2026 02:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlaIbSdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8038E1F000C1;
	Tue,  1 Dec 2026 02:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796091210;
	bh=ItX1+vP4eFAYIisvaG/CyRoGrwSlIufEWk1J9BgxwWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TlaIbSdVZS/kVTx1umxf6irn4o129Vm2egnzCPB+J+J8wIkzp/6UKXTKwD6m3Y9Kp
	 pB/kapYJLybCom31pcTD10ydqMzR2edZA8Lo+g/bJA651/B73tFeDvE1cH4saA2wzU
	 rgJwxSmTNEVdxXJxUTK1Ab3ydULiZ2M8uPnKITBZXbl6McK8fiqr0+rRqHLEviz7Jx
	 IGI4e+DoYMLaGbFI82r6ln56XqFicPalFqYoVSaw9ff5Ngh0gIiSr8WmoW3P0xPrv9
	 J5VjSIXOWNalDaS+EqWV+l8p28GhWGpz0+U3OC4VX8SosPItVngGKauw4KdB6KBdgh
	 jN1o7Y9qmcrVg==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Arijit Desai <arijit.desai@crusoe.ai>
Subject: Re: Wrong example command for auto-tuned DAMON-based proactive reclamation, and solution/workarounds
Date: Mon, 30 Nov 2026 18:13:23 -0800
Message-ID: <20261201021323.121811-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261122202258.161562-1-sj@kernel.org>
References: 
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 22 Nov 2026 12:22:57 -0800 SJ Park <sj@kernel.org> wrote:

> Hello community,
> 
> 
> I suggested wrong way to utilize DAMON for auto-tuned proactive reclamation.
> Let me explain more details and correct way to do that.

Arijit confirmed [1] the suggested solutions and workarounds work on his test
setup.  Please refer to his confirm mail [1] for more details.

[1] https://lore.kernel.org/CAFb32_CXuUi=ntyNqKCS7ZPmqQbayLdHQuFNGgZs=VLxqSHskg@mail.gmail.com


Thanks,
SJ

[...]
