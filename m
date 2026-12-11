Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996969;
	b=1sTNacIrZVOnk2TdNvyEEHVEsaJAthZ7jOIlk0nsNO06nwzq34BjdMjkTldjeglKdeXE
	 M+KJLnsM+5vD1W5upbz/WPMBX9BJJheGPM8eGV7RVn+UIiaB1d9ngCQZ8fKNV6dWLTsJd
	 Wf8n1nPoIY11+XkSOy++n4nIVnFEgfgZg7tFQORK/wvn4hQhOPZU9FVWHoM6FZ6Ra2+qz
	 wpWArzJz9/bnj+zA6RkMepRsxGlV+MV21S4I7sFy9II8uziTePTxRQxsAwYqIBHPvB0G+
	 XkUJtaFs6ceWgvKKW1iimYt43XJgMPvK04boGsy9qnsO+sUzyGHbB2EfL2ffc4F/ayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=lgNE8/7SieRvC/9/23D27F+SeIa4lRT2DhvlxdHsW1o=;
	b=bwm/BwgckPJGDkO9o6zC6EGwLS447pcJAOkA5Fhc1T6XxFOC0jIPIw2U9CQIFq3QiAY/
	 X0qlKH3yXwYP+ATuKT9x2G1LyRyxYhRlsfKmzqS9SVLc6vIfuxKkIxjTzh8DlRCpXdj7P
	 AD3D9/Y8T8or+FzUTi6SrA77f9jUMvfGLoitPpppT4fJnlae/6APePa+kjnZdMD8TpbOS
	 s55gDIEe9K2UgMjCadxURwuL4X+RRGbQKcHiS2RNH0COv5D4N21eIeSOARO3K4ZjEXyXK
	 XeuA0H3vM7+TdVsY9ug3TMHqQfFmwAKE/odk9F6Pf0W3DAtQS1i42rgQv5oh+pPLKvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcQCgP5I;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1385606A325
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 13:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1385606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcQCgP5I
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so247851a91.0
        for <damon@lists.linux.dev>; Fri, 11 Dec 2026 05:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996968; x=1797601768; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lgNE8/7SieRvC/9/23D27F+SeIa4lRT2DhvlxdHsW1o=;
        b=JcQCgP5Itjm4VoeomIGtJKepe0jNgUGjcGuF6h9c7Ijcl0zXCq/XQztFq1Tc1u2yE2
         1zaxSCgRi6mC1qjD0YJxGZMCI4ORzsTzX8h/vGfKY55/He9XaiFjbeemID5xUgocpKzE
         Bo0MCBP0O+lnvVINiLI95BNtBkPvq26dYQYlSXS8OlsAhQiBY/dLSfhpN9mgOf6OXHlO
         r/C7YVyT2nHJDAPytQUUdxap8Dv2tUerM8DTNR3UTkGoGC2gtgZTyAj1eZPnE8DbXB9L
         HaFeTAzmosEUpSqTLd1phZJGpf4mmy2kBNVH12L0bdyxYUZsDc3H0a9ogbIHIS337sAY
         gveg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996968; x=1797601768;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgNE8/7SieRvC/9/23D27F+SeIa4lRT2DhvlxdHsW1o=;
        b=p7+eeOno6QiA0ZD3uRNivT7SYv5g2WDh/VhfyT2Uyp8TmWsqZNk+4gamrgXgGifQ47
         aba23X73nAlUrOe+8NO9nWlJMrf2kbu4PGnZgfGRb39wryNwOPQkJSB0sDipo+gdHmV/
         bMDlZsUyAdqCMuICtI8JYnS2O/yMUvQZKPgJBj+e6Dc/rsXjklUHE//rs48/kmt0UQB0
         XsXLuc2AK4rU0NQ0RlF1qeVdj6yaLQAZBx2n4gmuRP09wYqtotLycodBtjYt2gyJhmtE
         bIBhvHk/ReQPTmxtP/vsTrYCZnjLotS6z4itn0nucbRWULYPZPbUUi3fZSSisV09DE1n
         7p+w==
X-Forwarded-Encrypted: i=1; AL+hErG53cp80jL8obXRSaOZd8FJQjSZIMYDt3Q1FcNIPZEP8xwO/E/IrTxSVy04Mb3APrj+meVb4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3KXpG06WidQCyy2GcVcpNP05rBQl+61i44CqV5zdLN4bmtRBJ
	WPaSryQ1ZLO5nCArp5SRbvzIG8Nd9W1RYOp7GyZvjNncGxz6bQvecqbv
X-Gm-Gg: AZFdTZfmVxbTF5QDu4nY6mXqhHKe5VFsc28aM832IjKC6iuutmbkQ+p566BEo0M4PJm
	648BkPBl8S0JmS0W4MZvFCqlZiRtlnMw8b/GhpV/3h3pRfVekjfSIDrlH6Rr2KkSZXHXULbN2nm
	CnxnHL1X7tZTK7A1TDLqWytIDIHvRQT330zhwW0RYTPhSNfNPFmBxrHR59Z/mj/U4UBh4wBs5S4
	oV1+OAfHLT/e7EIz8ErLu43P4vTi3m2VgV5b2ZzH/BdrHm3U5nRDPTxIJwoO9Or4dWDwSh7zlrq
	Sr7JIBWkG90oMPjx0m6++VJcie7SRCTIUP0KO3I3A+D229abyXxKgLjZJZPXEmAE971vNuu2qoC
	A6jkO623v88o/jtv3a9CaHNt1jkZTNXOrDFUVWKqqWIHH6G70Kdlu7nwH4pfUg4pIRVhP0Oo+g1
	dg7OJeuzZRbVGGcg0X4H2ULXTZZKYTmnFFMAw5ynVfuGy/iwYNHyosXEGc8Y6WEksQHgejJylsz
	BogSGCd9xcqObDC+18HhgQ5yRu3uKyV1OcvL6ZVtLCDzh4otfWznCixWgegfWlwe0cwuQwh0rBM
	mNceyBsWaMuwo5KrmqsK8Fxp6FponpLtpQXRB3T3EMnpM7UD8uU4Oryz3TOuE6DeOHDjPK04vbX
	HQCtiWvzZqHB7AVIj8igaZm0YxAG6xTJONL5twwAOU000MXXaBq/VImCEWhjzAQ==
X-Received: by 2002:a17:90b:17cb:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b8ba8772c4mr2390381a91.41.1796996967946;
        Fri, 11 Dec 2026 05:49:27 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:27 -0800 (PST)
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
Subject: Re: [PATCH v3 4/5] mm/damon/core: fix 32-bit overflow in age
 weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:22:22 +1100
Message-Id: <179698094238.12.516564965339322054.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261211030914.2026084-5-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-5-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Fri, 11 Dec 2026 11:09:13 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
