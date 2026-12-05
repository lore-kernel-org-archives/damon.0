Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491062;
	b=KmMIpYT/chKZnTLYNx++aC3i4DObfInjpj4lyFsOkxGZ/b2JTrnjhjNL3WojW+LqJNWM
	 lF7YEJB3b/B5MNJJpnwYTNtGpiRa4R7H6vNaluZ/N0RaNBUWlPRBMU/I8c59lVmpz9JVX
	 e0lLWl1/6d7x8f2c62BrNqxDkam0CY4A0ijn3lq7ZBYMgOj2yAjFeyrS0Cuuxk4Rbt67K
	 DvCOAHBH3goSt7N6o50BkSYn6fzCoFxWnos50xy5vB776RCFHRKm8kyjv3kXEwqMYGA6k
	 1+leHPc8XABWi8KJhlQU2orpKuEI64dXHnrwwVE3TgnKyLnmuvh6iIjj7tX5gzywOgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
	b=c9G3SKFaILT6L23somQFuY0nWmXcj8FaLthxvW/h0Pnyye91yiVrtviJPGb9gh3Q8NB0
	 9H4tQ1GVGaJZEcCImNiVgYA9cbBJKQGxvw+sG9LL22x2981Rkqypn4KJk/LHyKiE6Wqm/
	 B3hcv+6P5+AI7BnN8uso1Oc+O8nfnMDWnsVzC1YKMAd5PlUNmqgh7yvKOjNDihLgjvzNj
	 dZ+dSkHclTF+ODeHq23bExiU5RLCewBgliTkx3t8StmwHCMDL2WYnTNIgCbxt6L3WsF4F
	 quZcEJduD/ZF6WE8hRyunqWHdi8vTo8qP55ROgbXh68Q3MhLhQdGOy72I0gIvU2mokQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Yg643L1;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6CA606A330
	for <damon@lists.linux.dev>; Sat,  5 Dec 2026 17:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6CA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Yg643L1
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so431138a91.0
        for <damon@lists.linux.dev>; Sat, 05 Dec 2026 09:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491062; x=1797095862; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
        b=0Yg643L1Xd29MpaFgmmT+QznQS+6waj3YlqAwCfJ6aZhQEpRcM5NGFYQV152wQN+1B
         ifUud9owYFwHDYaI2RUBRvOdFGqK9qv5jfUhtOHIlm014+sP05n/kAdJWayfPU/yhw2w
         jYuWkE4xVpDIBnYUlHS6hSz1TBtwZTTeRW+usxp8cjh279X2fefaw28VsPc40khpgC5G
         K8Ut+2pL/1Mn/YxfX9JJgOwLwUpV8jNWbe0DLpU6K7+5C2YXBeAVPnO9ZTZFpLo1dUve
         3Mgq/SRmhJq2fFRRR1PF1vziw7QVZWX8RN4Z2/GlbueEU8cDRxoMcQF7RfASmtge/mQn
         /viQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491062; x=1797095862;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
        b=j/dA2v3txHr/X7XpU3W7jCr/1LOe4iy3Z2Y7S+dRB/snITSg6iXHHm8r+m2gHxu860
         dyTMxryIvisPvJbug8V8tZwgPYlVzn6WqUni3vZl0utrX0z2M4Hxh8PZutKczi8KezZy
         FNGTSMUJRnfgpY847fJCDpVQIi1nbER3nrHg2YbGWE/M1mEIjavlX51qO9U7+X1Ul/zG
         8u5SrYhrWLmV8+Cigh5VjYpf+waCjH6SRMGaPgxLwkBW17KTKTDduKSbm1aj3EcrOtvo
         dY3g5N2XE1nYPXc4aWKwjrTG218TsDG21IwJNIJDTp376z9WJO3Ze75mPDG7pnzxC0jE
         ZEBw==
X-Forwarded-Encrypted: i=1; AL+hErEBbEi5PIRAfUTK/DWXDpPkKHUr1l3if/Uj/9YIORMvWA1AQ/n6eC4eJdUfmMPbttaVkuD6eg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFjIsqujLNnkz2F4PAkYkYQKLAQ4xKKIQvnsFtxfsSgHBQA5l4t
	BB26a5vaPDXqoD2mVkqYzrl3K8cnSdrQOYv4HenO+OeaGPzMXeBbJDvE
X-Gm-Gg: AZFdTZd4gskOA7NVF1H5hxEnJgbXidyAkRSSN1AWFox2IkJwnIVWQYqC+dg7f2tRQLv
	d+y/6D7qi2QyKb9j5EbI0ob1q6E+Jv5bioJ1v3aCYPtFADR6+j1EvnoCvDObJqBNwxjioDEPaZZ
	9cicG2lNHenG4NX+DXDudGPsHzrrO9Hz8QvPrqZGW6+bmKbJWJdyjKfA5USD949OOPXDo85iDSw
	+T7v+SV0Ov7fMwOJZDhqDBmiBTymQPn5dpgsRFbqGyQ3GJidcWss9vE81kgFtD5u90zq+oZn0jP
	oh8nOT1Xdq58CBmHTqidAl8mhXwunJZNgh1Jn/kFlXKcomgbzs578DTSaqcGtgQMGToZsa11l7u
	ytbFKrioKs7Ywga5Y5Emv9LMy0Vt/ZFSohqTscKh4RLNbhAipSo8eYbVDkxyop08zs/qvqU0SgK
	vXzz+oQAfIII/cIfPttK+IGPNpK/3MRgUafO5in6VZyDlZyd0Tq1Lg09n3GXWdgZ5s+rwEB7HAU
	rN8Jwodrp9ms8o/9Q88ePhqObUZXTYJUABwlbMnTZLgAsjyNObUAsc3oubeJp2ghERlUpQfqDZa
	LxFFSHfyvzxGb2wv0flTxL4gAO5PxDmcab4wKBAuOKcjBDCHMSvN7WXEz3ghPHDZXHrqsZS+RCD
	ckVEoJlMtHA3yRHG0KhZj8v4FjQ7a0DMUrNEn0u625x5S9MrvzhqRzUvdJN3iFw==
X-Received: by 2002:a17:90b:4b02:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b5e0600d8fmr4435842a91.17.1796491061613;
        Sat, 05 Dec 2026 09:17:41 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm15381867a91.3.2026.12.05.09.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:40 -0800 (PST)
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
Subject: Re: [PATCH 2/4] mm/damon/ops-common: implement
 DAMON_FILTER_TYPE_ACTIVE operation
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087812.104716.470941636811035781.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-3-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:08 -0800 SJ Park wrote:

> Implement DAMON_FILTER_TYPE_ACTIVE operation.  Use folio_test_active()
> to show if the folio of the given memory is on an active LRU list.

Looks like this doesn't work with MGLRU, though. lru_gen_add_folio()
clears PG_active when it puts a folio on a generation list, so
folio_test_active() ends up false for pretty much every folio on the
LRU.

In a QEMU guest on mm-new with MGLRU on, the active probe never hit
while meminfo showed about 130 MiB of Active(anon). With lru_gen/enabled
set to 0, the probe saw roughly that amount. The existing DAMOS active
filter has the same issue.

Since some distros like Arch enable MGLRU by default, it might be worth
handling. Would checking lru_gen_is_active() for the folio's generation
make sense to you? Or maybe just a note in the doc, if that's simpler.

Thanks,
Aveline Noir
