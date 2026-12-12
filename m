Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067623;
	b=hoci7NO6EmFP2oGSqdNXQQRpLM1Ik5mbzTnGuobEV+M2j3w233RGdoFQQfteFgvG4oBt
	 I9KewjYoP66YHTn6qsctHzrOWcXLqveRUkU8OVv2u+m4+/LJI2SAkR7da1POZoyCoqXvC
	 NfclPiAHGwldoJ0n/5H6NFA7W9BOkbXgSnIKlHqOZaaPQBmocwwhBysYt6PjcE72LDykE
	 Hfxw7G/fxyHp/Oc4sGCrj+5/hs7IXME2gTWf21vbwQc/fGinWOKOLlG+7hf57iOdlQqZN
	 HLhISsiw6Rsvd4tavUZHQER7F3Z1tJbw6O24x8Iy2zJkIAQCE6Lwvs5EiZ6nXaApKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
	b=y9PA+qyWSri4RxSpxG47qictpOMqKlHqTwnkpFaEKQObrqec1PivveVLP0T6hp7qmLlx
	 HwIbKFzzSKNm897ITL6/LqXaX+THwQxTJFfCKm4X6rUJ3RAD8YMRwVTxUY+Zkfo0Er/UI
	 +uEyI1Dp+hK0hGu4YRsCwOiTnunKzRfK2Z8DYwZ9v/CYaK2FjlPT6Qn28K/7mloEknwO0
	 Weejz/qmataAVGiHdnXIVhEfHjezeNIW1Yy2J3qTpgBs6HtifbL4GJueZrrmpjhFxUSlZ
	 +4zA/2AMR4QW5DlckhmJquuVXunJXxu5TjrlKMUS3k/rtNUe9H78+mklIjYcjo3Ub4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lVzKfZoc;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4695E606A31D
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 09:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4695E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lVzKfZoc
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f052ae3c86so10290245ad.1
        for <damon@lists.linux.dev>; Sat, 12 Dec 2026 01:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797067622; x=1797672422; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
        b=lVzKfZocK7Hvl5d38HXYTc6s/EQ/hz0wB+IWjGszudAEx48ae4pTB8i5/bVjU46pPt
         CzkHgNozZ6i8mBJG728tMvH+x8Zwv9cC+0TwyLulzHqu5vnOXZEDuzaYv1QuWZf+AmvF
         SN2Q0II0ZE0pxXk+N7gB6oyWjpUrvgbCJMQZXmkoyUaMzNsI5FO6IRVrTxM9p5+p7nd/
         4/mTKcSLUIVv/xMkHW3Vyq5hlLPW9viTL8VnlCfZFSeGY5VLIYde83Jn9Pq2Spon+5+D
         eyuQN2jZ9inkSzlHYN8lX77svQP/mz0+k/RkdNf5iE/oMBC43aGQS8KUU8twpCU1Fqfl
         evcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797067622; x=1797672422;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
        b=K2dmoYpdADCIqv6BaXJQWP23mhVw/7M8V4y5TqXINGyZcD45ed6ovqYKDmt9KdaUnY
         iEwf700+qw1egwCT0Yw03qYwdoZorVvVZHoNrVg6uYwdY2/C7eJZl9+3sC3hr2OSIoPP
         PHy3bF6BUKXErjXyShxguPKVSzTAUZxI7MuvtXQuuD18ejsqyY5Z+gflKBeQ0W3n7axf
         6i0w9sHGWqET+bvS1ipyldZ3zvqWACzaqxJcKSajUzfPlUgxHVULU2iEYr7OcCUfi3tM
         gXky7XaXpjMdnol1M4/wt++awXu9h2LQrFubZbzOYOsVqvoRXCqPBTFfoqNAw2sYGUgZ
         WqJg==
X-Forwarded-Encrypted: i=1; AL+hErFzI+G4/a1qc9QiUY69soT3y1mhnF68zGi6hy65QEtyD88lgDoZ3ERYbe3nZk8z01VdPlY31g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF8bUDrTIv5Yv60cFqmmTs8q02Dm/NJ4jUwIofZhdKZup0ry2oX
	Lj8MBmoNu+QuVArU6xYk2N+E37SEXoOEZAhAGVOG+/OKLOF38tqFWwCS
X-Gm-Gg: AZFdTZckcGxrndgTMwggcuQ53Ocmm+g9AOd1oHiSjQVopVCwHvTeQ8QgBMdnDL9g8c4
	ezSwD7CVwTYM3OW7DX1Kf1I5ZI7y3gYFudafDGC+9WyU59KN5Z8dEe2UPUohFgzCXYuDPxs+rRz
	SWJn5dAbPpRkqDvxstxLwbsR9AhLAZZphPOad94o052ieaj9erMB+kp4fkw61sACPtv6cnehqvs
	Cw+9M+ox9zF8+DJmDTJpaPBzJ9hlEbv69+VBpIQegbol2vX6EEbwcntyBsAUQOr/hrKo+0c+S6m
	W/7ElqwZKKUEew3WEk/BvYyNtIKWzzbQ/Dd7ctPZQziDMpY/GL3ActNkRBmPq0tlb6qNW0OTgB5
	yiMfb7BDJTwVCXlb7OATOX6KJiW/2YIxyzPOXJQ3lW75TF+g2W/VD4Kuum9BEUSuKGn/UCMV0QV
	+hm2FsdGj8L/Jq+OdH74BIdVuYNIzYi4RocJsurAMR//CbK0WVKYDyFtaqnTmQG72IEu7aMYnOj
	CjCcZAsjNQ36be9fY24Yjp6uU6PCJaW2TEgqxh+M7Iw/8/6dKurx/zwj63ftVQmU98jWLhRmw9P
	9Q4oslS9Jz+HIrL5yvv9I+vFs3xVo/R6A+J9sPcZipR7zgHGePIDZBAXaAkAfyHmQXK0VzoWU6k
	0TH1YXMg=
X-Received: by 2002:a17:903:4b2b:b0:2f3:e984:8a12 with SMTP id d9443c01a7336-2f4a94f2111mr3994495ad.47.1797067622532;
        Sat, 12 Dec 2026 01:27:02 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ade703bcsm2242515ad.56.2026.12.12.01.26.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 01:27:02 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Kairui Song <ryncsn@gmail.com>,
	Aveline Noir <jm5905938@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Qi Zheng <qi.zheng@linux.dev>,
	Wei Xu <weixugc@google.com>,
	damon@lists.linux.dev,
	Suleiman Souhlal <suleiman@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Yu Zhao <yuzhao@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	"Liam R. Howlett" <liam@infradead.org>,
	SJ Park <sj@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Vlastimil Babka <vbabka@kernel.org>,
	Barry Song <baohua@kernel.org>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
Date: Sat, 12 Dec 2026 17:26:50 +0800
Message-ID: <20261212092649.40485-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org> <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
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

Hi Kairui and Aveline,

On Fri, 11 Dec 2026 02:27:03 +0800, Kairui Song wrote:
> Hi, Aveline, I think we might still have missed the page table walking
> part?

Yes, I reproduced this. The walker cleared the PTE young bit but
left PG_idle set, so the idle bitmap missed the access.

As a short-term fix, I tried clearing PG_idle in FG's existing
cmpxchg. The bitmap then picked up all 128 pages I read, without
a separate atomic clear. I can send a small follow-up patch for
the walker if that would help.

> I'm thinking that with FG, will we be able to simply get rid of the
> idle bit, set idle will be just a folio_inc_lru_refs with a special
> flag as parameter (lazy promote that folio directly), just an idea,
> will that work?

Longer term, I think using FG to free up the idle bit is an elegant
idea. Kairui, if you're short on time, we'd be happy to help with
the implementation. We can also review and test a prototype once
you have one.

Thanks,
Lian
