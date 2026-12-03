Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319644;
	b=Arffau0fAXE6bX13AVKSQedyDJb74yD/dYV1uN7VV/r9ucmUsDvtSvoMHqmTOO4VIdZ9
	 fUtBGZUCmhER56QsNlEaEkLaUzCtKVKlNF5/mJ4t9xeMRgkLFSmw7b9ln+0AtoPvq/DPy
	 30dzHa6c8VlnFFUsbqsAWefarHK1w5USq5xjvOfF+JOZcVq2RlHk9Tje17BnluK0yqIoN
	 d8Vx5cpQ3W5vjzwfE/OFTdRFj1d4fjD3SeU/F1Hol8k9r7ZTAWF1+Ea/FE9Ts2xVwFMgR
	 XP2cac6RNHMnqMfgtqe/7gsWgq7/OHYL27pTnNBbg8zjwFSj7Oge++xNhzBP1viEIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
	b=CJhUfz87wInwLS+9xamrIR2fCiANOQewCZoSIRQ9IKHfRZM251SAZ5IFQy/hfqzP9xTu
	 +bvxreVDaennILLR6d2bA00c5iRU3KLJWTQIpfbgDGUvXlP2SqYm4vWr7RcJ8rn19xK3T
	 MnITpMxzMOEOpfti17G9sIRQfNkaOBNujViX3UmVkKJY9H+YgpoNZLzf0Dl/TBtxVakjl
	 LQuO3XCmHKv5viMd+Vjq23V7RbQL9Q0/dnLyuHcFAXPGvc5cZQHoj9uYoK63cAQWiLlVY
	 avxrioCp+oIqRs2AtzqVUotk4zP3hfqbA7SMH3AYmBDmhc08ebBYNCSaMi16tZnLIFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEMPzDoM;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA61606A32C
	for <damon@lists.linux.dev>; Thu,  3 Dec 2026 17:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA61606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEMPzDoM
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso797045ad.1
        for <damon@lists.linux.dev>; Thu, 03 Dec 2026 09:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319643; x=1796924443; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
        b=oEMPzDoMQ6wZiHC/usFdQdFi7KtAbJPevQvfkZGD6yppRQSQ5cv4p9PXTrlY1uo/Bn
         BGdubSBMXj5GAkWIIVOwn5WZ/JgG8AvbQNBk/2pAURuOZ0QLbJycDEdO3lmfO7x8YmEz
         jXUNcvplCtGt2QS3Ca9f2xKqJs7VUJ0vwVGWPYIYO90w/SnYMiI0A8tcqpMeyo4Ul1MK
         ynfwbFPTXhyO98rikzrtKsqsPWc/F0n7RrJ94Mk0evLQHvtEGNTDIWcEX+A4nPGbzMZd
         yH2ZFeH5zL08aueH1El8bCCKqocOL/grfJ3RlNdyS6lN2h8FVTEEZ6dcczRgm8oj1Tdm
         hj/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319643; x=1796924443;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
        b=W/m7FxleUOiMKRQXAnZ64I0bfeXrZUV28YyfWOjXzEGUcz39QCBQRfXHcUQVoGo8jx
         eYKKrBWkMOYyMu4UxEGFr8ys3kE3OSlEgppFx3L3Gp2Bq2tCCTeXTHOER/p5DNMoh3Qm
         nWAfEsxu6Zy+JDuoNfue8TYZxTQQnKZMC/hDUc0AwF4gFq/cLvL0jd1IDmftdEog2tJP
         GH7EzaulkuWEGTIQcGDhQUDP6EtJcmM4oZunJ6i6Kxcef1optX9r68FYKYTKXeUplLUa
         3hi0fHeCW/A/KDxwRWYnOAgMxjatcwrDzREVO4EFLFC0OyuU3VgJ6eByfXulfwYviZx4
         UvdA==
X-Forwarded-Encrypted: i=1; AL+hErEXJDWPrHxvK+l2QQrbxcI/VUBPQ65NNJwAl+dYm8hLPBSBNcVCrQU3TKDSYVsGp/Z4wA0zpA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/GVDI1xC9hIZCu/68jVkmQ5+3yAVun805KWP7uqBAn+t6bKFbg
	08luTeVlBYM0Gz/iKxbrdOYncA52ZB3WrMRuWf8d3WBn1p7Zw9+gsMbq
X-Gm-Gg: AZFdTZcM8DIa78v3dqoh9ZOGGMBn0dM++vTLtW3yhIc9N4b87r6jwnH9Abqi/6joqam
	+d/Ax6wGLbecxOrOgmVvfH58flNunBqWtdqDdn7XR6rGT03+QTmja4fnmcik84iV0DROgBRNDDX
	nw26IsxfUQabpCSNwzuibi4hW6w3sqafoDlLvdexT6Gac6vgBDEZAQA2Z8X4vk9CT+VPG7gLAOM
	QNnoJyfcfHMUrrvX9TO9uYHz6GCjRPpfQpJxy8sCIA2JrBIxgaQUFuKKl3Kd1hMpodaIgd53soF
	QYyKLCGmtf+CMuvT+X0it3Z1djJ9gR3COh86m9hLo/lMCYtTdIpLYqoRHvebosdti1JcejMv2xw
	A5BGHPBmQeXjjvPjBJGwUPfC/WFfm+ufCouOwmEa2y3trOkMQOEldZAEVrMn2Fhu7ANnOiP5LRs
	iMpXDW7Wa0ctNDA3STX9ZvWUvnT45cXjOUMBzjlFU/bETJZn4uBrFFHfUz3+ZmXk7HQwrXj671Z
	/TEYo7KEcVwSJPgbI3/aCxoJF7/+649Gy0HXYPLCDKpWXiFDdui/DZqqgPQbFWSM1Kx5g2SGY67
	EfMrt7UOliyNT4JDfJMES2gexN+qeiv/4jJFzGzrWMqACtZIxre2j21BdEJhRIeQGTRHY6zkEg/
	3NwmZwH7XGjj0PT3sRrMfSRbMQEqOSDYiCbiuC4VCf50Vam4twWK83luWGBMDC+o=
X-Received: by 2002:a05:6a20:244d:b0:40c:7504:b73 with SMTP id adf61e73a8af0-40c7504a1a7mr25478180637.66.1796319642631;
        Thu, 03 Dec 2026 09:40:42 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e456a7sm24258420b3a.29.2026.12.03.09.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:40:42 -0800 (PST)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/damon/paddr: prevent address wrap in action walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 04:38:23 +1100
Message-Id: <179631950347.120748.13154279814127682244.b4-reply@b4>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 SJ Park <sj@kernel.org>, Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <179614474316.1073623.13833808548597202010@skku.edu>
References: <179614474316.1073623.13833808548597202010@skku.edu>
X-Mailer: b4 0.16.0

Hi Kyuwon,

On Fri, 04 Dec 2026 01:43:55 +0900 Kyuwon Cho wrote:

> A region whose converted end is near the maximum physical address can
> make that addition wrap to zero.

This looks hard to trigger, but the consequences could be pretty serious.
The code change itself looks good to me, and overall I think this fix is
worth having. SJ, what do you think?

Thanks,
Aveline Noir
