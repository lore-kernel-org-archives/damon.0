Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582458;
	b=RW1dcCgpk05u1m5BT7JkzBZ874iPXDMVkocyaqyZm45JPp4dwqzMPaaaLENnGr7vTRtC
	 B8RmRtCeC+iS2UrXYpNTuykv3qEZX1PJlR3wd38975CsIj70Km03YFqODUCkBx28pRKBk
	 ucvjHC7XGgmAiyBic5SvotteZG86i4GX+RYI5vRJObI/lrUcwJ0y1ZQUCRtFPq/s4NOZG
	 Q4MjN5T8cDLbb5O79TEJZXYy0L+I3W2Hhg+nV55h0hKM2AXdb9bJz/OwNvtTDswdijxeJ
	 F83RKZIOr2NqKXwFXoNqv5xqKa4ZlrnE1mdwbhfkQEFp6Uz1FdZFuTZqdaJDVbc4giA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5rkrIB8PqFzPXM1t9jpsJBanpzrQYu3po8RVl6ZmEyI=;
	b=C9BonjVSqsnXJ2bH9QMISWauJmRmRFYWk04oT9+8o4yQpA+H1m6oob6cfo6+J5lLQrBe
	 tobdsEd/IGv3+hAaXBV1OC2f1PLT3MLF5EDBDJzHZkCjQlznUwauU9nvt/csyeDOhGEcg
	 c7nsEBwIEI1dvxlNcgU2LUdL4+mOju0wap61alyFXVSUPfjWMDyq0licvF/pNeSRVFOji
	 ZB9Py/7kwC2hd1mH/+1xKdElULn0JyGBXUo5OXUb4ADWCkMR76+N9O6rCbwzPuWVCe5B1
	 ixixmaRwAjcsddM84n8NlfdnGB74Q/9V/3MmEkamtkmZ/nM8SPBDG29IDEyzvW5np2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vd3pLIF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A782F606A31F
	for <damon@lists.linux.dev>; Sun,  6 Dec 2026 18:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vd3pLIF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227EB1F0092B;
	Sun,  6 Dec 2026 18:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582458;
	bh=5rkrIB8PqFzPXM1t9jpsJBanpzrQYu3po8RVl6ZmEyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vd3pLIF3RorjmkqnA3pnxoHjzoF7QAkHPB8QHu3G2ImDRYNL69Zy+rzzTyFXPNiEd
	 hJU/WAHMIuBjEvjN9V1pnzniL8jd6YXL66qT0p5SF9HN0HrPdpUdyWHFWwEjFr+T5t
	 kCX0kNRspuQLs6AhgZ150Z8aQacim6hYFYc6DjYT4SjZK3hU5TlIYkGrBavmz/UNT8
	 JfxMIYwMSVpluycNdu3OB64VzMsbKLvCagAcri3d8Ba+2GBzG0dYO30ThIArBHsz6w
	 QjkRcyaea5G/dXJRut07Bz10oX8+gIB0Zmlj0/g4XLwKnSEOwsBgLuF20XvGfc0/dQ
	 B/5RzD1cmFM3Q==
From: SJ Park <sj@kernel.org>
To: jm5905938@gmail.com
Cc: SJ Park <sj@kernel.org>,
	lienze@kylinos.cn,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
Date: Sun,  6 Dec 2026 10:40:50 -0800
Message-ID: <20261206184051.86693-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CANOyQmHmPoNOqavHTMvf9PRYLvs0ByGwuCiyY5he+MmDAZ9xAg@mail.gmail.com>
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

On Sat, 5 Dec 2026 22:34:13 -0800 jm5905938@gmail.com wrote:

> Hi Enze,
> 
> IMHO, the code itself looks good, but I'm also wondering whether
> this issue is worth fixing. SJ, what do you think?

I don't feel like this change is needed as-is.  I replied [1] more details to
the patch.  Let's keep discussion on the thread.

[1] https://lore.kernel.org/20261206183846.86531-1-sj@kernel.org


Thanks,
SJ

[...]
