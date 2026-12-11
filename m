Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959761;
	b=z5uKRSfxSR3B68wLxE/x3wwzrBDmVzeiLtJjVLeE73/3JyBTZoqIWPxUWiP1Mq96T001
	 tKQTRXLkp1Vz1fnHYhTrduedVMFqiobIe0sgoR7Y2kTHwt/sXlAY/MdplpqAtxj+5Px4X
	 l/QS0WlXLDkuLCCx9Ps7KriKN6w+5xSGPNGAdqSu68WPzvdO/NZy4cL1vfHPsYIMOfruL
	 5UKG9RB5kc+zVmZ1CrLGYqF/7TahtF0B4sL6nR9lVPXnIWaMg/2JxRYivmCyetu+SInPF
	 spAMlsVtLuSAJsLGSlq+BQNVhv52OBPFgP+hA/8UPDoGUjZoKYTuZY7AqnE7gtfqmDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959761;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/r+d7YVj/KptKFAzDEMuzR9Y+gsLFKu0VYilfU3Fx5g=;
	b=1DgqTw4IrkCKAWKkcUeZ9xslRhHrE49xBHVwbHkIRojXsNVBjEEKR3wTjmJoRZNbYscx
	 9yMn0u3MJktnCjY0LiEqv07s8jpqMC+NOmTccXQc74ATfq7hRhT2FypYiFJ2TmVYQu1NZ
	 J7gJ82p1X2mymH/XlC7PkP2/hsSF7Ocmo+JhAi/zGSLGYWWD6fdjEOhKkHdX5Yvku9XE0
	 FFKQ36Iu+lODiX+o9YlE9784Z6ondUcKOPuq7fXaEzGGDhTpLMjAiNDDzFyzN6zZbNPQF
	 5qq82KScwfPUxpeCpn6FmNIcBAnP16aHMxnl1U9XkSiqLmqAdIxvt8atOK6l1TeVrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dDFpFU8A;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3164606A31D
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 03:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3164606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dDFpFU8A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=/r
	+d7YVj/KptKFAzDEMuzR9Y+gsLFKu0VYilfU3Fx5g=; b=dDFpFU8Ab83Q2Q7Phu
	xI1CWYb9hh5nAU4T7KuGjxkSb4PBtHVVSBGRgT28HNW4mjVhbPxFEVwTiYN2TztL
	R//c9PXK5U2Idpeu/UhYDV29igMW0SheObK4aNOwkukNo70eJixJVonnZHNhYE0V
	r4aT+/AM1v3MkOm+44oR11U+8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3H6n1bRtroYuBNg--.63353S2;
	Fri, 11 Dec 2026 11:28:54 +0800 (CST)
From: liujinlong176@163.com
To: Enze Li <enze.li@linux.dev>
Cc: SeongJae Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/2] damon/core: fix 32-bit overflow in monitoring calculations
Date: Fri, 11 Dec 2026 11:28:53 +0800
Message-Id: <20261211032853.2078847-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <f8256750-6cfe-4033-86f0-cddef695f99e@linux.dev>
References: <f8256750-6cfe-4033-86f0-cddef695f99e@linux.dev>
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
X-CM-TRANSID:_____wD3H6n1bRtroYuBNg--.63353S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUYHqcDUUUU
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC5xY6TWsbbfYLvAAA3a

Hi Enze,

Thanks.  I rebased the series on the latest mm-new and reposted it as v3,
with the fixes split into one patch per overflow:

https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/

The region merge fix now follows the damon_for_each_probe() loop.

Thanks,
liujinlong

