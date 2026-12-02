Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233174;
	b=NPVvwHqzMKE+rVSjfdwku2YK9a6XU63zo39O3ikTP5k+JgzeZfyPSYUO74d73xNu54fx
	 i8aor9axHsCt+AKVjLej4Foft1WeEpze5mD+vIjn9CSpJfsFnSG5lG3pBvOfD+8D+eSwB
	 iohJYHRod76xmvrrWWosjE5qKwA7tYGZSP4uaKuNqBs7WFQOu1je/4kGUv7WgobAUFOyZ
	 M+lfDRPBh23ElL7d6iZdPWI0D56rJxl7mhluh6rGduBvMUtUFL6Gy9qgo6aaB6h7mW72n
	 aI4OWSe3T/SEKLyigh7KYSSm70ctUGNMQ2f9Ttm1g2WhQcg4wIcnAbgDNGUF+J63fEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Zi0vf9EIbU2KbVdyFDJHXGj0gb5kgW3LjvRDdcT1qFc=;
	b=e6+qGnpyj/EptgcsSNKwNIX9eVa7L+md7HAiObI9VSwZGUZZDBOgWs0V1jgv5ozkEy1j
	 rw/A4UlI6LA1HjxGMQWyMBxU6uI7/C/0/Ibo/hlx9vE1HQyxdwc5PFp1TFwZ+5v6dKtTd
	 yPRJNvH/daUt+hbos7wMG3KHivuPCdlaufnBF4UIm9OPoUDuaG63PH7xoCKDa+gx2wUIr
	 ZcSdusrHVh8F+ji01z/eW9JtgcnL8C57gPP4j+yd1/b4lNMlBEq8aVINtrbVAviDS3fc9
	 XIGoF0kt7Q3XzBejzXYDO4YsV7/dxMPYOyZ1d4jwOkrXFRbej/6N170e+rMRbEK+U/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ENVvSig;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0098B606A322
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 17:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0098B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ENVvSig
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1275bdso3558150eec.1
        for <damon@lists.linux.dev>; Wed, 02 Dec 2026 09:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233173; x=1796837973; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zi0vf9EIbU2KbVdyFDJHXGj0gb5kgW3LjvRDdcT1qFc=;
        b=0ENVvSigurMEp8qNIdLcb9FyeUs4m2qZzX1eps67mutejeJ56oUmIHS4cgI/6gBeWw
         4rB6+wIJtZOa+uWnmJvgJWVvY61rQrI3HFbrFkEQ9jTQpmC3KAqAs/y2TYnF7/O4l5fd
         /m6DvxYJyT46/yZBG4OfHJh7SLe6SEAixENm2T8lGhGK+f41OBdD2obI1Lzp/vDyuqSj
         WnToJ0Wso5ujlifZVFZBkwwdnKTdCngGe7J4Ic5OyYFrXU+LNrT3m1/tdO1qUReRGEjO
         XL76HWDwl0xmo7sFueMLF0o14dImju0TygiNn8v7LG6Oq0g8LVAmQyM/8kzYWzCuRMj6
         PDQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233173; x=1796837973;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zi0vf9EIbU2KbVdyFDJHXGj0gb5kgW3LjvRDdcT1qFc=;
        b=wxX5ihO34n7t+lebyQWBclNs1VNXhzb+ydEPXGoC+jdA8iz3+rSZD3f5DhDFeO3JZt
         +e+rtS3PYKcQeg+xqVnaozeN4a3ODOMaDXi9G2AgsQQBxydku9YI/llq9wy93zaan0BV
         Y4WQqwVjE/p2qpFdNhE77aFN5uLc01lBvXrqZHxg9PmBYYlJiOR9UJnDwfiq5sS6MF0Y
         d9PKAlVzyePmW77D9TmDWr2nWA763LGN4IYLyRazaYMfLGc0ObaqI4XONXrmeJMMSNXf
         han+Cva7AQY90A+CoYeArO4TbR2zj0MeTC9rwia5CU/Q0cG+MOV4YXySE2742QusqYw3
         MfuA==
X-Forwarded-Encrypted: i=1; AL+hErGqBTCqA4Bv0ISJ1Gs2MNvaBN1c9gEMgjcgQp+5TNca7BodV0T1wF6LWoop68EF+FRgkWhZnQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9XXVVe7GeIJ+i8vOAEd20fXI6lzv3mbvzyEL8zmoDLqJFvWcDA
	cV3x2otTTOhyfPvpNORjVcdd7396nxb8rDuuyYEmItWsUSfRylO8D49ErHl3AQsSfG4=
X-Gm-Gg: AZFdTZczoA3VjW7dyRvRHHmh6i4vlV/McatHPA/vSetCL17Hnkp9YhufJ2O2v4SpTiQ
	WpDeBdd90yMajsFdz4wYkmD+FU8XL75bcQAU3r9G5RqXAkPBOr/WzCpaC8YEa9b4zBqvg+ZSP1/
	3TCfJ4+OYaJkh+fAlhvX7mOm9o0qTrovZK4NTwdK26x99MqvbXRpVb4Z29vF2yYE8aKiVsvUx3y
	YjjSVq+YA0bi7YK+N7gFAtZRVQOveff9hN+0YvZNpfIlJ2zwjxmPlgfx5CZLxCghN/XMF+vosP6
	BpDF6I9KMR1TOlnD86wV9/g9G0fBCXO3KE3EezyUBGhpZqNrOUFXoQcWVIiOOdSubEzcoDd/6Hy
	6aZQ15bS1JNQviSInFu/Yj5p3NBFQYeLB9hOQqcdzvVQlPpqAEHYlDCOLPyd4XC+m9H07t5AhzZ
	acw/c+Nvd5JxQy2M3kCo53HZuh4IxeWEfrgSHeu83YDRiT5t/f51jnAOBIyWoE0CV4Cs/dr0N5m
	tFBofMDZIR9i4DSvT2S8eAnfLr78hQ9ZN3pxoD/QGj7hpGjHwg3kXLvX2UBQAKa1W9iuNNcUdWZ
	y4c76dY46LZ24eTpZP7M/fc8WUm/I0pDWs717k62akS/xfI8KPGxU084n4Q3gDcdpV88ne8OIDF
	kLtANMk8u2HG1ub9NDzt0MXkGOEFvGVHXBQvsJnZCSYIo4ERe8GGeoCp8jKssNFWgCQHOYrDJYo
	v8mlX8LHcl
X-Received: by 2002:a05:693c:87d5:20b0:36d:9900:bb92 with SMTP id 5a478bee46e88-386a0ab6830mr32889554eec.10.1796233172810;
        Wed, 02 Dec 2026 09:39:32 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm120394285eec.23.2026.12.02.09.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:39:32 -0800 (PST)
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
Subject: Re: [RFC PATCH v3 2/2] mm/damon/ops-common: use probe hits
 weighted sum in damon_hot_score()
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 03 Dec 2026 04:33:11 +1100
Message-Id: <179623279152.18.12629425945716322074.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org
In-Reply-To: <20261202022833.93546-3-sj@kernel.org>
References: <20261202022833.93546-1-sj@kernel.org>
 <20261202022833.93546-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Tue, 01 Dec 2026 18:28:31 -0800 SJ Park wrote:

> +	return mult_frac(num, DAMON_MAX_SUBSCORE, denom);

The remainder times 100 in mult_frac() is still computed in 32 bits,
so it can overflow. Otherwise, looks good to me :)

Feel free to add my tag once that's fixed.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
