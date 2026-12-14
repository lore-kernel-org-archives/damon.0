Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272776;
	b=n9kOcU9siRHTdDDs1F+ELCZQZnyjuFr+YCbsq+Nky9OoCBZregrnpf9JAEstKGjYE30i
	 s0CAJUKAFsSZxse+tHPsbLB1ZU2+Uce9/MbYyPmu5Y3pviPgRfs9cbWNLWqSCMSX2AF+s
	 3YVTXidrVauIOmbrmlv1nU0na2rFDcUGYl7JpWjoDM/hhVlCuVm4aQSLdSQO9XO8kXvSj
	 ejWwIr2yA24YRPQr16czoaabXyFpiQjmfeEledURZurbDkv9ulI88WJTT5wFxaxAozNFa
	 vF66wLbZHjA9JYGcQjgeT+aJoyw2EjyFeK2J9duDrrexPaBMMKc1f4CKZ4VTfJrM9kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
	b=1Mi1GxehtbNwaIuXyltdKAui7qVHgGKR/QARGBSxUNIsA/8lVj9toeYbyXiOoQlR8/tu
	 0DAeeZt0Lc4YO2UTcMz0IIgfQSwLE0LFjBHunL/IHO4ZgtuiW70zRNuOVAHQbepXyZIRy
	 yWRCI9Uvs8+pWDuE9YZ0Z9Z1oHObRsZ+onWAGSsfXvDAhGyiVL7HpgDg0rDMnPWFOOdID
	 5HefqrWT8B+DUILEW/o3mDoFGnIzw1MBEBoH2KUyMNhS2+K2IpG6x5hu+4X4OZEoPrJ9a
	 82getSux7M1mL9JcNH1J5wq4RS4QxKOhAeid6yp6HlUv3plaj+RMe9sHY+KgS31MBPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl3ye93K;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8E5606A31F
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl3ye93K
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so536185a12.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272775; x=1797877575; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
        b=bl3ye93KlaZaOtI7OmKHkhuRE31PFcM5y6+tSNvsLyfO1M1VB1KjgpzJyjZgRJdRbJ
         qFE7/XrBPZA10PZ9mD7LGX4xegJiM1thmJuakk4iMZplNCgHMEEyC9D/cYPJt+OD+Ig0
         /kcYE8KfNEtLx+3eKWkQPr1KzDqcRdQmpXaiq6CpYeFKcrbHiA92pEyL0xMvihU4ga5Q
         Kc9zyWBNFF+Vl28pygrXG8jIguyPaziGEB2ryAtrK8cs9IWzfbN6rkf2Pp9KLZrb39CR
         TArwx2HZedOEWX/0Sjs9lljyxZcMgdomTKyHaHcBBojKzOZdTyDQaR5ek/TzdhusNhw7
         tQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272775; x=1797877575;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jb4F4BWy/xqtTPnJO+FsFo9tGTnftEQXtxdHAMswE5Q=;
        b=IZyytpWme9YdSI2R5EpAFMz/P8xhYHhGi/Z1dLIrroRXlFEjXZ4vNWy1Aq0fs7CPuC
         G+D+Mjfd4SfU8/aqEMrBAMWV2GECu6aaZQO3R386gyy6XDkQ+sFOyNQt9yN+0uQvrr9X
         djx/EEC4nrVjs+ulUIyRjrpbUOYU6S8qjiCkZJa4xQXN3QsgPfZ7Xxtzbwo1H3EoFdcP
         CbTk2iXzlvKn6L4ObQMxHQsoMMSnS8zke8GEozQ69qFLwxN70caVX/CY+JobKmYG0YFo
         O2SLVdBj1YSQ5Ufc3o6dOfNF6/CO+aSkOqAf35YsBYwQ48lH7UAWADTkDafX/44ruMvc
         aRqA==
X-Forwarded-Encrypted: i=1; AL+hErFRWWFYjhPQOZeRvxD7loDMF+ZZi09YSG/YqvWhL1LfoPDD2+P8fmXkiDmsXm21k1H7NwV/uQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8eQm0bbaTrsxvxYdkSDbTS4R5PcEKp40kLeCh9RgwQ29sgtj8n
	XXPKM+IutemrVcrK76weKpD9BjeM5JRnZAGNMLvGTbCjw3WTQoGXb/sP
X-Gm-Gg: AZFdTZe2oe4CkjfwGKkMm5GB0F4HAaZqmg7xKlFpd4UlvgqJgVGOq8ugoj41yyN5H3R
	kyaIhtdIDamWQ+t5h4au1J/95dnPYPUYdZ1YMaQLj2K9rO5PWcUWiP8R0p98tOwrauTwYkpkjrY
	VnYne2JCMq3P+6qVomGa1WQALXal3OndGRkiY8Csa4aVPtQs8ahUvtdPrhuO5/3cKH3jDU3w6zl
	c+oaDrqs1carBnEU7czVjmZXtCRTVqraturp/ZWJ/QFRn2nbebso5ED2bwgNJslVG2uLZaZtd/8
	fW9U8UInhk7HEHV5gciDADVYjctsotomI2gAV+I439mGsXBSlzbS15EdLsPCcsF89xPLNF9jTHV
	f2CUCB4q8wZA4yZruScqlkYbKay9IeiFmsHn9PReoriW5UMFO2UCU37//zqs1t9xx+49IIQ/XDl
	7qPRdApLtTWUb1/mm6mBpJxplq+dB8xBzop+2nW19ErHFuS9EbBuGZFVOc/agZv4yv9u+RanVvW
	3wHotaAlpsZy/F6ey5OrOYlu7GmM0azhkEMxelTMCBL0wl+aPmzITaLfIrfKUqnPKxciecfZJj1
	KGqfQSb6AkqNB1c3DxoLJnW3NECsYGtOFAQnwgSl70WLkiAOZIc+3aID+qaM587VF383SqcfB4D
	+LNWlTvr/fV4ObhvvksPFGaJqAnwPlp53VkiZjlkqjuX9UrKOOpxro0U5vK0hug==
X-Received: by 2002:a05:6a21:9192:b0:425:3a16:530a with SMTP id adf61e73a8af0-4253a25984dmr3035443637.60.1797272774924;
        Mon, 14 Dec 2026 10:26:14 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:14 -0800 (PST)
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
Subject: Re: [PATCH v4 4/5] mm/damon/core: fix 32-bit overflow in age
 weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:07 +1100
Message-Id: <179727156788.81.2452345418950148866.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-5-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-5-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:42 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
