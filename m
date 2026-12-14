Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215075;
	b=C0xICsGo4Gc9R0/RYOQZ7HOORnkUiIZfwhd3cxP41Ir3CT6VvbjDOnFP3bnIiCdYyF9a
	 d41zk2qWVHP9oPCQyxxXguEUVj1Z8SR1XPE9ztrMspgo/bqx5DjlhpTZq/tLN4fBiER2/
	 RCzjruR/YMVxUJejSbPPq08uP55BP2wuv12M6QtbkTh2YGynpIvYaX2O5QKG05HeldIdC
	 OvfHZAPUhPcyr6SE2n3IkcPvGlztIXVvHXUjbnWx8FPcG2x7RnSAcR9nxQSahzpKfNRHE
	 sakD5qllAawXZjv8L91xd28jLva539V6Nc6gd8ZIP9Vf2fXNfxJxQd4CZ8+/CTO7eOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
	b=SRv3EFrdyHQgEL0fjMzWZ/m/pCJFXjQb2Am7pxA69ylFwQPck42q+Z3U4n2b7R2L1jQA
	 Fr84tJkwR7G3QsZXiFaAp6/PTnD5FLrVpe0mco2y4PrN6h2d3CDGHgs8rq5hwLfr4fBhz
	 2P/NeZdpqCeXqYiPJZ11/tlVl0zDkSU7UPmY7sYOYke2Wo3uzQre+75AxIhOxChFLtBjR
	 LpJVGqe/t6/AKGTEuUnnJ/kyVm9fOyKZy7pgszdrtRBFuLhlSbz37Yg6ZlVfzLYsT4y7y
	 964vOSQA35xRabLUAN+gWzYzP12vATwURpH4+a1naDLZ/zZNtqvWSYVW1knKDymH3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1hKSAYq;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DD4606A31D
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 02:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1hKSAYq
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b586179dso383346a12.1
        for <damon@lists.linux.dev>; Sun, 13 Dec 2026 18:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215074; x=1797819874; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
        b=z1hKSAYqyqtd422y4bQi0b36SfvAW8Ji2V/1uhUMtQDnggYkYj6YrzHb4TVQD8yldN
         rI3/QqC3HPYQw93n9Efz35xC4sQw3xNVcZIN6o/kEjO3j7ql7PYxhegTZwvvY6UzkxKQ
         eseICoGGfnVDBNP46w5ZDsqvPS5N5NIqHBoBcyEP1yqT+7fLSvBwtEzUvwFwlXq3lyUm
         dzHW7C1VQa5izbO7zxDl9+HrUHlxwXt/ebda9zqNaRB2/RKDgwhMI39mEAz40oqhzZ9R
         JjH6zJfILef3c2+BZTgtj9jeJO6zehwRRTHoUuyHZM8QFoA2164RabMzVuq+oUWTPvBK
         XZRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215074; x=1797819874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
        b=W7AKmbf24FY9Bw8vlU0+tMBrfOLfan0hdacM5hp5C9W2xcMGaW0OFUXYskrxtrV4KA
         cU4/d88K2cpMf/9EFk2n68PvZsyjZNJ6+XwAGYqHb34bzqmlXPeX/F2502TVbZnXwhXl
         lc8nxB61zPjFlr8hsjfDVbvR7VgmXqPxWri/zb093ZNzVLclbnvE566KEPg+2LX2m2oG
         wZaYZfm3r45YZf2+aeh6A84PCP6cIcuuyhKS/pX4Y6gvyVHjX5SHMmSm2caasv675Gr0
         cnrcrur76EfzKhhk9FTRFghgfYtQDI6uxkZ8j995nJlgPDgZl8UwedhREs4YJZ58CTwa
         2zYw==
X-Forwarded-Encrypted: i=1; AL+hErFvGcrrQMsmySRNdCdyap0znJSzXc/ZrC33S0Gt/FL5HkaDYhsU8ekadUgypnkMeB4XVstj9A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/30Tlr93AHZ0+3mi1G6i2AQOK+FBs+0Og2hW7MTp73Cr5QhrHZ
	RFvTa3nK+ONnOsuJU1KiDx/jDco7lwHGzMTiROHE2k7IrTXpZprC9OZaOZZPYY3q
X-Gm-Gg: AZFdTZdgCTbmENJapE0kjwsnh7qXxMqC/vOBNylljww3HDo87upCFu4epQyafTrf3Nu
	8Brl7f9smML+oN2MdD1BPapSKemgTIzEgy6YtNqLnowcWBaToj5Cm+tzz0ZY/CBFs6G/BljAdB7
	Vf0c/VJiysfNVcwg0wUv1iU3NezeQ3TNn12MEnzPvhIsDcB/A6dXC0nf50feCQwTCdt/1OE6VgP
	VhL5I7sruzJcgynxzNwPaF6P2eUVnmAR102yMhKPJuBxsThUxwM2wU/WiNilCYPkEs7e+cLpmct
	0do8Y8pVq5MGJjYol6P2vUZEwrmfPY8S+ZOGSq288KhZyCFtIAH3rOaNlR16tCxjaBtHdPqalDR
	ygyuK7Y5ydpkjILi8srnK1fQhQ0xtczhzqOAJ9fbIc0n2X5WrornX55sBpRnoSaKW61+x4DDoJr
	mXseSXCeEWbscPZ05sYRNcz4Hocyn874x/Yr6CIyVI3lChGa5NgqmPU3k83HVjbD2mnkPxlp4B3
	dE4DK1EvYiNRJHoTWbBp5ETApK5Ymc89+ZUL0vyid5pCf3eUMWCmxG2rhT4NKUIPi+bdBHkvska
	EIiJkuPih0FY3SzMHW9UQcVYX7cNteizIt1qbKLi1h/JSUeULJjS6Qj3wj5Tkj8xk16CShdM5fY
	HEIsXxQ==
X-Received: by 2002:a05:6a20:2d06:b0:3e2:d2d5:68c5 with SMTP id adf61e73a8af0-422b7411ee0mr3399338637.49.1797215074021;
        Sun, 13 Dec 2026 18:24:34 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1e0a5bedesm480234a12.14.2026.12.13.18.24.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 18:24:33 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Barry Song <baohua@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Brian Geffon <bgeffon@google.com>,
	damon@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Kairui Song <kasong@tencent.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Qi Zheng <qi.zheng@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Kairui Song <ryncsn@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	SJ Park <sj@kernel.org>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
Date: Mon, 14 Dec 2026 10:24:20 +0800
Message-ID: <20261214022419.38109-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179718255268.388778.6537896078957883212.b4-reply@b4>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org> <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com> <20261212092649.40485-2-lianux.mm@gmail.com> <179718255268.388778.6537896078957883212.b4-reply@b4>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Aveline,

On Mon, 14 Dec 2026 04:22:32 +1100, Aveline Noir wrote:
> If that sounds right, I'd do it as a v2 of my patch with your
> Suggested-by. Or we could make it a two-patch series if you'd rather
> send the walker part yourself.

Either way works for me. Feel free to include the walker changes in
your v2, or I can send that part separately if you prefer.

I also have plenty of resources for testing. If there's anything
you'd like me to run, just let me know anytime.

Thanks,
Lian
