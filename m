Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491097;
	b=o1i+UEVY49qhw3D8WognK+nl5uUBbMn8tuFOREdNQXxaqFrBeqzzPwKzOSVLYCl7q/xo
	 bfejcVosERuc+YP+N09SMoTgXAaHRhDX9dHj/vxdbehE0xDVM3VqBzaQ8YW/QQ5/tgihF
	 XhYEAKngE20+tbR5w9xzZVgj0ginRzG+T5ebPQDxsXTnbQTMbeBih2WL7kJiTXTGMNxsL
	 OYz0tegWhs6gQ5CAmpOHWNArGuJ8y9oTGzd6uzm+lF+7OT9hK2nS2OZw4clwpm/aHtSXC
	 TSE6oRfAaWYw2wlxWuHjwwGoGr8RWwifTH9anoHiXQglE2r3WUxV7oLbE1jTKeA75rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
	b=Ke3YYNvVFOMBno/1IZLolSP+S0q3AMT67kh5/OmBGz6Buyqk35BQDyvh4fn6MKT2zfjJ
	 eVU5kkU1NFGex6Z+nL3UHB8ttpIzZ3XtHrU5aUQ3TazY2m/cbEUgURQIV/HSLJDzTZkDD
	 Chcnp0K0kNWBlf/QiTh6qMewGhDRS3Iq580jovNB6QWEAUJLmIcuU5L4K3M9fYL+GGKXY
	 Vb9UaxjPtO5JNaYkGFwBg9TlE9MrWssoKazIpkntOLJLh2r6oRNN0MC/EqCiw9hnVzgKB
	 eC1Owaq6Uz+8SW8k/xig4HF6mTq1gufHfJ4Aw28pxe3MS/osTXWvlZS6aB5E5ntZ+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RmRO1GBC;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F211606A330
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 17:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F211606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RmRO1GBC
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso5738805ad.0
        for <damon@lists.linux.dev>; Sat, 05 Dec 2026 09:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491097; x=1797095897; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
        b=RmRO1GBCQWo7+7df3tS5J5+qFK8bSdnBeN6cJlpajFbQJlXl6VLHziGK/qrHGN/coX
         ZC/UmziV/5Lk+LlIcLRsJ5NsgmTBIMd9qsKvtukfSwuLOtMrQVeSg98b9JqdoGDTsvVS
         MIb0xLAmOz7QPCo8DnWzf3pIfHtIEITR8Eex1XLxoWoClM1MrhgUnBVkr0rAnPpq0MUO
         NiPLIOf3KeP03I//dyJ2NMgHElIA6QLD6bI4yNbfOZg40XRHtRCcpt/6XqcUyH67QAmr
         2iS0mJyTd6ZQQciABJY7oO+tkABuoLroAtT6G0GHmhkbMMJjJqDniwMVuX39sBef3OVw
         yxfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491097; x=1797095897;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
        b=aRl0i41wjVsWNnP/WPbxDBoTvFjucwaFJ4iTPAlLfQA/Yew1OwRL6csUAHSWueK1Ew
         BhEp7Qzrzvm3Jv2qqMiAFes3VnPqOjVTBzCkjM0tDUUcaIaIlVBX+Lu6TXVvBB+tUNSo
         hNthpDLIqrNaR5S+nCaoLVPiEvE6UzmZY01NxeLeNR8p0doJXysVgU5wY01970dx8UP/
         bt1UB7IVXW2j6LlAgMNPRJRxNvVkLb/BK1YOHqU30TJAOO2yu55zleDVRi7r4AgQDoDP
         UcfufyAFXE8ST/ZV3yJ60XQn50YfyFWv/7feZy2J/aVujpWgVPqDfrh0mLn8WlukSUfc
         gAEg==
X-Forwarded-Encrypted: i=1; AL+hErHOX2dyRgpKqgMhD+lbY40/6kG7RXnDmV0WCAdvbBmiRQQcOEccfKy4s7MUiu//mPLhrINHhQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFF/d6Jj8kTMiuATdczov7Pc/cpaSax4DShgOBU+UsttfyiAZBF
	vkF2X+jlobCxhDut/sllK94viNN6LkNAmBEBPdqKU8FcwLvNDlgBn5Cf
X-Gm-Gg: AZFdTZcfrgTSMxrllvdK4szNA5Nq928VUgCJVGhPk8diUzieYQ5Dz0TtRYDODytinKl
	RFnc5Dtv6UuSsDcdCvMjjzWEMKD293XF6lGeFAsaRjE9x+Mor8IOV/M14D+dEyT0Z9G/PUFgUVx
	rJ1iH5td6GyKGxxwzKRwp5R86Dr02FbB3CYO3od4O9f+7rclwwiR+IgZvf0bXU6KMWW+ME+nrbf
	MlPPCFqWJkU/o65usUKtNLam/UZwAbWV6sL3u2ENbC+EIZeisp0vGLpfm9ya8szDQ0n/k4ubyRH
	v+gKiPx28rzfSi7hIMc01IfwwOb+x2WIwPevu5AtIsLEVxuPW6k01zRKTCeXglkC+fpLl7n3Ddo
	JPwzhfaWi6UuHFfdQnQYHk8nMabCdfO3y63FIxatUjIov4GpFIAB+74Siju3cQG1OE/cl9KC4Ip
	bHaOAbhOWRC6nycySGxLiRnH70tVLokIVF0/WO64tKZ+/0d4WqEKyo9SReKNL8I44LtAcUGcdzd
	nWafFdldC6hwUN8XT3TD8/TvCvHvsaCvErAxoyoiSvtcsKDGaZ47bBW8/n+SZ8kaelU59KckyXA
	CppfyD0exzWMMIbUfhiVEsv2/UwV4XPkdQefWHFpAKg5QM2UQjGHwrfzWQgWo5BeCbHyeUXsoON
	R54qJFfmABadADAjV166zs1ZYXs9kWTjkXMpj/VUknJLgyN0BKSoQMwzdUex6BQ==
X-Received: by 2002:a17:903:22c2:b0:2ef:e864:e102 with SMTP id d9443c01a7336-2f1b9ec75dfmr55512575ad.6.1796491096594;
        Sat, 05 Dec 2026 09:18:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fab9fsm28247945ad.15.2026.12.05.09.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:18:16 -0800 (PST)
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
Subject: Re: [PATCH 4/4] Docs/mm/damon/design: update for
 DAMON_FILTER_TYPE_ACTIVE
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087838.104722.13116699003234234587.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-5-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-5-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:10 -0800 SJ Park wrote:

> Update DAMON design document for the newly added LRU-activeness DAMON
> filter type.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
