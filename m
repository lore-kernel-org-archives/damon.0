Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845465;
	b=QItwbHnIqFuXqQ4ow3B5Tx5UsfBsYO2/8bRZQphlsI6BQk14gtwccMhoPMzbbv6w+71G
	 kC/2yJDfKANtQlc+pkm9RF2mbSACUcFurCc4yTimYP85OfIqx+52ycR4dRF55h+Vx5v96
	 SO2Zy8g+Ke8qXURgYLgfE9Zlh3msK7VRKUi7P4vxq5Gsh3fu6R3rdk3hxka1AtOrJnbxt
	 zX41T1hV7Uf7UMelcN//XLinof0CP8DtFamGLXplPqnQOzinDEWkqaZRi+VHTHleVQxTX
	 sag7HL6FCEYLlCUVODLCvoJPmjYivAo7gNp5WeTbUZu8wLweiifqHwh61tYSyfLnt5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
	b=SXpVxFOv2gy5DXstSBhtiKMRpYz7IsmemIuJA/kEjzsbpaNq77OALgV9bSoPKnCHUtLc
	 LLk8jg18CMOJ4odL7+BG4zCeoLxmnjyjXXfGyFpp/0Sa/z15ijnqc+3uqV0oR0Ni0bshE
	 cHOIodXfD/8KJDdlpW+I5oNP0vtYdPCo8SunogvDl+4xbt3SJ7l+n3YDwPAx2sEIiK2K7
	 UxPBttdsIqFi6YPfBbm8HSj7EdasuRDKb2b8FMGrV2QtCYNo/orfw7uu1EM1aHx852jhZ
	 PTv9LyYoq0nIAYtWTo6gISVo+SepjGUIIJM1EXvyJYwo+/GgKTzXjLQKfbHpPF4L6oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2tUD97A;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86C7606A337
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 09:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86C7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2tUD97A
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b5850629so2118199a12.1
        for <damon@lists.linux.dev>; Mon, 21 Dec 2026 01:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845464; x=1798450264; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
        b=s2tUD97AlmW2yY/rk2avBdNUiCdxMz4GnPha8y/kAzWQTBcXqfPlBCR9UmgmH5OGvH
         mcC3nFmaxQxcynpjIBUupGBNLXs+yND9ObZUWmODBdZxeQBG39K2fnKXaEb0scSj90Sa
         5ybVNnI2t2cRKTautFTPEWy4ctIvZmeKOmvtoqSM8kXHGBh4WYcnM2EZjVVOKDSxBSer
         EbpH+vH9e5HIrNVmE50nbY7PczjgqXlbGaeb1GLmqQ3g6fUsxVyItd/jxnt2Qt3b8Zms
         /VmVLnyhg3oyIyXx5SDEGKVf9KojgAqokXJqsZaCKWnNxw6nkcNKhsgtbKQD1NFWPPco
         A40g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845464; x=1798450264;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGrpG0s/hC7mnj7Lb+Mi+SLxcPnGazp5LxW1fysLQ4s=;
        b=JN+Nqs8HGeEaZhJb6fKPWXMI4kRymWM5JijNw/wH/POEUy8/pmO9mMoE75yVxiW+yy
         MhUYPmYAIsWTPpakfRQ0NG2TiUBQf21ibD4oUUXaqhqU9S6C7JmfMeW+KKs4D4EdGHDA
         ZNjEK+815okdfo5Xhln6QpIpc7JsDh5D1WkUdtl/2/jFS0CvBFDgZiw1KBP+MmK649p8
         vejTKBFZ97AdzF0Z/g3K/VafllDAnt5A0RI1ZFnSr4G5aPiO484LpNRrSQg9KwabCssg
         1iDJB//ZLBaeCsoyYc+tWzehy8SeDW4NjDPC3xnpWNpG3nxugBZj1+xL84JtmHLhmzTH
         PDhg==
X-Forwarded-Encrypted: i=1; AL+hErEMvflY+T3IR0O+6txObvl8eI0hvCWsPRi4iXRPYANPMi539uU8+5EnbczKqMLMlQc+sZqM5w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEgR9ExohQ3LSfAq2Js7wOVwU1NkZ21AkgNlMnb9/KxcQX3fuSE
	rXIEQJu6pFbNS1dCKWhjpSaRZyxzuKRjfJHSW3cSDGc1JPq7alolvwC9
X-Gm-Gg: AZFdTZcpli/YO7MCe/bKK6JvW1EIozFL6Tk0f5iiM7YVkDUxQK4bjIHdWkZYxkIE7jV
	lwv4a2F2BiV/Pf7y57TuEhiSDM+77oht72I7slp0IJ2DjWQsd0jQ0ptjtjUOY+j9weXJyZXdfav
	5Mp4ncpiDCLr41Vj/GAmgFsrS7EYTxoPVn+lUHmV6EsRqxswI4z/sMU4Y9jb8bPyckt/HY7fzqv
	4wnlvmeF0tBO6AtBlrl4iUxYKo9x2qsA0P9S7cI4s4kRDjeTE9vGu9GiQRXg81v6Zd0oxk+5hUW
	xiuw6PrrGctJppgSCGux64y9XCXNbXWbT9SNwSggDmvPCNKHUq0C4GELfv01SFM7Njm18YG2sGn
	W2YerQY8pffq1aBHUdhzv1pThqa/yKf3Fys9kaLQHBWkyvstzhaJjbVp3rAZ49F+rJeRwt1vbJD
	Y9I8or+TaTcliPS6+/t3yosADB9NzGpuzhnJXnU63Su8TnHsLxB8vspK0LsO3fxKu+oXWEXTUHH
	oLPZLX1UFUJSIsViviQ1BYUbt36DDCURTqy5Te84mxWr5d62pnW89hl7V8+eptr8/BeG8rBW905
	Ys15vtSWK2We0c+SyxgksnJ7K2Rm/h32SMopNAV0TpqD6UeMZxGIHb0aEZcyHCHdCGiazKfmU7O
	8XGiVzBK69ze5NIdEsOLHNga/T+e/RiunJMRetGnsIux3ANpVdyBKaqaf6+sW58UrzL6+TrSOz9
	QegsOIE4A=
X-Received: by 2002:a05:6a00:94c3:b0:8e1:5bda:7c2b with SMTP id d2e1a72fcca58-8f24613da71mr5261826b3a.50.1797845463688;
        Mon, 21 Dec 2026 01:31:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm5115642b3a.21.2026.12.21.01.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:31:03 -0800 (PST)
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
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 20:29:37 +1100
Message-Id: <179784537748.700216.6077791876406439182.b4-reply@b4>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>, 
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
 <CAGsJ_4yMkjN4ZnH3C_td6bO_WJbJ=nv2ttX7icXZt8J+ce+v-w@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Barry,

On Mon, 21 Dec 2026 17:00:44 +0800 Barry Song wrote:

> I'm not sure we need all three Fixes tags, given that they were all
> part of the original MGLRU series. Would the first one alone be
> sufficient?

Ridong suggested those on v2. They all landed in v6.1-rc1 anyway, so
fine with me here.

> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks!

Thanks,
Aveline Noir
