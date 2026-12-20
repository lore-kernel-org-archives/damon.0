Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793203;
	b=3KdAadAyS7ow8dfq+VuHNoLhCO7qwXTHYMrbyHoG79FMqysI/kYyUIIiMOUKv7wiLL+8
	 QTLWe6Pwmg8cADHg6xs/oQ7K01qCNis8b/Efcu8ZChizFQmLNkY/B8DtWmRKCUPz9FLGD
	 k7tHA072glYV9HInIq9jSOHHvOr32ENzTUEbnPv5BIYHeiEilzyLI0k+vVd24CvxsMq5N
	 pZkH9tZjO2cHJTYoiLSQFWgjHzki66qp1dMrQaUZq7f/eegl9L7/JfcnYwZx94F52uF+8
	 rSJKJSJ/eRl2Fvqmdh+tDU3zcGxefXIfSquY4ScF/ukS0nwUH2yxVRklFxzDrLX1I8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
	b=E9rtHPsTJOlHsXjyeIIGC3Fc9fU/gn1bagZTv73dEwhHEerG1Jwb+IKfbD8Stl9l4esL
	 2Q3wIORDmtegIuyoCIOiZR2ylT0Ksg49oUS+fvRvCcWs3UoHE67W4HwGrAS6P+urdfUMC
	 Y2f3TDqz087YfOhE8chFUHKLq8CnLCd+77LH5sc+qwXo/DaPUh7gviAvopuYBkN5/E5E2
	 +nkHhU9anucei5qO4NuXKYPFjwau6elQj1JD+HN++5VCTF45IzxQBSEMArvH0JwWZxXBa
	 YZxApSVFsNq/qe6H+twk8ihLT3EFa6sr+KtdbG/ebf8dPaIzZ14kE4bP0kwN+v9sPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZhZvJkH;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA63D606A335
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 19:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA63D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZhZvJkH
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b8ef652c9bso4054927b3.0
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 11:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793202; x=1798398002; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
        b=DZhZvJkHv1j6PqHLt9RVfB5KlK8xSyiFPUeHIiF/9/AtS9LrsK1cD8DkuVROqui2gJ
         oMzvX+ewnauE4EYb9CuZnZ1DqFX3Y2QnUQz3JPQh6chYQSUp31mKXxy+KDt2Q2TEXOa5
         J+PSCObpTNyi+ydVnjveALwgafxJddH9zDovcohCvCnKFcQniwVaRxygdlE/+Bhatpya
         3qY4zChfYmLhixNVJjjZD5vPdzuBBKh7LhJCDjP+Kzuu8UGIrHGhxeCq3e4cHauGiVH9
         isu5drxlvCWUwuanapin+CYid8/fBGr1gn2WKucHKhqs73KFJOU9hsv9IapQbAlEaW0K
         JekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793202; x=1798398002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
        b=12h8fNqUt5a6RhTG4z6X/dRKM3X2bOw7HnucgXuW1ns2xO0Up0Tm03cUsPy0RPdN42
         T2HHZQfZKwvinyKCuJpXz45PD8X7NXNO87hmL2y//3dLlOy3VAX07p7YfXxnbhV1RIM+
         pAgXxmDQqsdGVWtgyaLQRLDfzQXxzKHD6ZoHhJFyF52BN5p/cr92P7poRdgutqf1C0Ar
         7KWHbY4W4B6xwJiV6UZ4YkLg0HnIOy2xr5Xuf9AzznQ9sT19OIGCc83vSwHERrhiNAF3
         S0nKsADFBSMaPp1J6raZ4VX9tv+iLAAHGA1rkor6JDIQ4cJWOEY/Dek8ZWzphtAppj+w
         rWZA==
X-Forwarded-Encrypted: i=1; AL+hErH/XkALDHxf4QwLrekodn26Sn1CdxLkhssrd4kbFUCWP70u1wp8lp9xuw4/8mDe7SLQpB97pQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGV5JJONP4PjWSFSrULD7Ndmgb/eQRgXrMTMdXAhcvZ2187WmPm
	LPRmoA6NB5BjosDo+xroRvd4uLbpZak06tZnpk1M0QZuCsL981/r6Ds=
X-Gm-Gg: AZFdTZe0L7kVxVEPfxIb8d6qDDFvuisfiuHJBZCxRCXyCz7EReoqRtzQILm00Z/MahL
	Aw6GPpofWXTaFZ1rn4dI9mIgx6d0YQklZHx6F4zknkBzGWPlwS+Juyhava4MaWhSVvFV5gxatWn
	6hlRqOJZ8fIixKkREmG5N1EtDc3dBZb+JIi6vgNz+0G7pNt1c9/PUKBEK4JPdSHz7FyMtNYwcTN
	LmMy1u1L140vTFn7l3rs55HPb7vab357EZdCcyFAqG/w5AcaN4Oq8J7eWpvM5J4QhUqobuZesK3
	vkHGkSpJ7NaGBMGaqYViT+NUJD1WDuxs5EsFtqnQaP5+kxK4B1CkgU6ZBx9mOvtdkuBf62302TU
	NY5znD+v3fhRMhPrq+UfeSCiR5xiH16rJ+60ead+GXQ7Bilm1P1+urac4gY+Nmlujfr/qmrNa0B
	hBZr1nGmsx/ZfXAhUMW0RpdXcotVaMRcAWurrOYKa7ygdsfruIizAFmfaran9MteOG/6+j0yVD3
	GA6o9zwpb8xquBlSYIgzzv6wWTQNcWyzGH3wSoN7HTDzhcHP6Y1AwboJn52Hpwt7mQcj4FypXLC
	Ui7oDkxGtq/D/UwTx96KcT7iybzRN93UJOBziUEBiOLsmzpf558CjOgfSEpekTkpxvQYr5s4pZq
	aMllMGZagWe5i9PeX+DE=
X-Received: by 2002:a05:690c:dc4:b0:8b8:1305:68 with SMTP id 00721157ae682-8b8e33faea6mr20887737b3.58.1797793201967;
        Sun, 20 Dec 2026 11:00:01 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm23410517b3.38.2026.12.20.10.59.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:00:01 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled producer
Date: Sun, 20 Dec 2026 10:59:58 -0800
Message-ID: <20261220185958.63423-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218054825.184609-1-sj@kernel.org>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com> <20261218054825.184609-1-sj@kernel.org>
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

Thanks. I understand milestone 2 gates RFC to PATCH and the
interface should remain a prototype until then. I will address
the other points in the next version, which I will share soon.

Best,
Ravi
