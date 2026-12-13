Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182699;
	b=rdAqp6pHNe9lgmvq72EEoft8ffUwgDHV3fJpTH2rs3wyrln0S/0JXPRDvdIB/jO+ZCMM
	 vqzXURdX8rcEG5vaWH+jSA0PgcV5g1dVcRgSdUdHF7eG2Xa+tJWJASpIQ2dlbEDN+agjG
	 Ud2Z7CESzU92Go9lOMby3paqqoo0CePtWyArbzo/qMVPRzyncqxFyXMgmng65Q50LXNjO
	 92O4DXzIuNAPsUCBAjtYdX1Eijxd+xPevs40CFywNr6V6IqbHSo7Ngfkypt9nf24n1FYH
	 MTBK0xJKG2wgBx5xXGiB7WaoW7bBFjOJZjjAm2lpbEbkSR+TOjjr6PjXDHvVyvAks2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
	b=3eNOfIsyk1BbanrBW3XvJNa5rqTDibPJfx0m+Melsa5clJtJzi7CXZRgL/O3gq6WMAqm
	 McnkfHLayDCyyp3fKAQRDMAR1hN0E5yFRO7rgLEO66bHD5EwgdLyf5Qvioswzwst2D9yS
	 I6PcGQlXjM7ZoSSgwgz9I8PMd6s861MIlKpLEwi/yjrSSEE2uTIuql9kAbLASavM/3XsJ
	 ou3lrkIt35MSUmfbyKVJ+GqUhkDqdVeyoGDOVST06Z6JVRXoGfLbVlGXSA8JGByeFgx6w
	 D3o5Asit8OLOwTUKAPfrwIlWIf8M9ZohYtWpiigEWTLknMHnEG07MtfjIEZZdZMsPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrihRRLq;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC40606A32C
	for <damon@lists.linux.dev>; Sun, 13 Dec 2026 17:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC40606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrihRRLq
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso11212305ad.0
        for <damon@lists.linux.dev>; Sun, 13 Dec 2026 09:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797182698; x=1797787498; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
        b=RrihRRLqaTXKZ1UwUWt/1Tb+bSRDoY+nm//+zd6LlIgvnI5oSShzZADNsWqLnasMcv
         x+nj4Haoq577v4KQryTOE1JQbAQF+Zf9T8yxEPUwAtdeeq2d2wTc9bui+QQBRJByAta8
         o00UysOF3Z9BbWCWXTibJyNsKsIXfW0QuXj7X1Kut6M3xTJmKUfKiIbj2YqkfkbFq8CR
         DflcmH8+yuxQo9Kt/Ykcm2jRGy1h/7W1QYPW8z33LA4p+wgCzOi6c8UG+OfqCZEIBhac
         eZ/2trKqtO87+b+MLvsGuAbxcG8pPNgvUbaTClWaD5szZEhnjWlOLdy2g7gTcwzYR67U
         OM7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797182698; x=1797787498;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XqrYnZiwv+AJcjLLFn7ayCD1moi1GWIx5X/xvswXPXc=;
        b=akQZTWp1JZWCY4kje/nSomQcbTzC5wOWVWh1TvmLvwxfmyElm+vcZinnIe/4SgGutq
         9NCqFyQRwn0neB6W2uwZjRYtEw2QzY8Bh13T/HUk4oqTfyDhvCBGiBUB74IAgA3CX+oP
         38k0dDjyIo/HgCZ4BSmGgF7AC34W7hZ4zp2EfDPIs11zpc6colUFlCQ56hYlijL8CrSG
         jLACTIeUa/veLcYDpxJkmM8cjuwBkM1ZX+fer9V7lRh/RvekhcYq0i0r2kRg5e3ExcPH
         R+l1BqAUBYqTxvr8pcTjq9U8o7cf1VRxJ9kW4w56TjaOQ/+wauAvABIW99pm26d7SfmO
         R/MA==
X-Forwarded-Encrypted: i=1; AL+hErE7aS/Fa+QEmp8abyrVRHqrZ5QfM5xi6R3/fDQtHTJWt06ZqggJcjAM0i2f4Oy5iI4ZLtJPvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhxnFUx5xWMxx2j6KC9W8iRUb0P5cxkB7JagEM8kjFAAgG97+t
	/YjSPvzxjui2HtN2BQarv7PExsA7xbJUWnlkkx+CAWskzn7L+RjuyZyO
X-Gm-Gg: AZFdTZdiIrOpdcWTSP0+MuEIJgqYrJIy1IwQ4yUdMceo2mC3km42QoSB5vGPSLam4NX
	2Ea1NycdgJ84Z4YnfZBVAZN3NyVzx1v5rnUyGOR4XHFY67CpnIeyPr8Fl+bxug/gGDKTnZLo3R7
	g0OqH6EPXO6A0mf3VS1kdeb8GtCz6ujKbImOk6uDg12clzKerJafpijlEUNnCcVD/KQZOishfG6
	bhB8Bt0jO3V7nldIWokjKf4bf7JuQ3ch3/bN3xOa/aOoXK0xv1gqo9hhAqthbzW1tYGvd9ci2Gu
	9mUM0wMroWsgHFRw0FQnNZfLmS4qYMX8qkXk5RCyfyWpHBs/qbAyH3gWzvqzKox6dmGVYL3ed0e
	nR6qOJ5xjLrZnmDwiLIda84bluGmWrA2c9/Yop4a2SxY6dssxigPMwPpEosDUdmFi7v/xm89obo
	HfKCb5ackFeaOeviPxkGK6wMKlpxdMNapvd2RG4BsYQgHB8eFe3QNOyyaVUBvLe3xpba0Ugazsa
	gJKIWjrmypCDHEOAbPx3hR2TWdd9+Gj0H7Zz83mXso3qpFYs2sCLq8k8AVtYiwnC9Nuku4zLx6z
	V4XgptZ7aKR7gWUfqRay0awDGqTl8kdNS3iJsr726zNRQ/M2o14hCgK0tgpCUfaSFbvRdElUgP4
	Y2y2LZV27BJ/0dgLmzKtEz9Ovq08Ckn9vhPlf+N/2xSIbCZQSkFwTOsv1c7BcCA==
X-Received: by 2002:a17:903:3885:b0:2f0:3382:cf52 with SMTP id d9443c01a7336-2f4a9296853mr33947175ad.15.1797182697851;
        Sun, 13 Dec 2026 09:24:57 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba958sm20598525ad.76.2026.12.13.09.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:24:57 -0800 (PST)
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
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 14 Dec 2026 04:22:32 +1100
Message-Id: <179718255268.388778.6537896078957883212.b4-reply@b4>
To: Lian Wang <lianux.mm@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261212092649.40485-2-lianux.mm@gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
 <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
 <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
 <20261212092649.40485-2-lianux.mm@gmail.com>
X-Mailer: b4 0.16.0

Hi Lian,

On Sat, 12 Dec 2026 17:26:50 +0800 Lian Wang wrote:

> As a short-term fix, I tried clearing PG_idle in FG's existing
> cmpxchg. The bitmap then picked up all 128 pages I read, without
> a separate atomic clear. I can send a small follow-up patch for
> the walker if that would help.

Thanks for testing it. I think the same trick covers my patch too,
since folio_mark_accessed() goes through folio_inc_lru_refs(), and so
does the look-around when there's no walk context. Clearing PG_idle
in the cmpxchg of both helpers would handle all of them in one place,
with 32-bit still needing a separate clear.

If that sounds right, I'd do it as a v2 of my patch with your
Suggested-by. Or we could make it a two-patch series if you'd rather
send the walker part yourself.

Thanks,
Aveline Noir
