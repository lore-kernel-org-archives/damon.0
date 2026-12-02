Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221512;
	b=sNhvPEnGGbn38e3/LCVQvF4MAKkQVqXa1YHWawK6CAa6P6968apwiTM1hZb/rMmfQjQ8
	 cidcjRVyQwtciDNCgg4tqOUrc/eZfE7IpTPxE76iBDJm/ISeF/SMnVdp6W4uTC1cJzyiy
	 4dFhb9Wx0dYPSomn2JMeuZ7w6lpsKe2Got4vLwCnUTRyETMnw9OlbyMVSZT1K1fXwedrI
	 K34cICwnUP9vndtDuRsD5FF7/rZjCGmfAN4GxjWfaBHzkffosAlAFMOu57JSqXe5aTyaP
	 V3CGHTBqh+ig9+9FsaJRUYVwa4zW2oLDodLL+4pTiaqh9ZxRDyJqOpukhXniagVvb7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=5UsKVREcvO+mdDh1SXtgrmUX2xA8uBsylK8ROu/nbGM=;
	b=WQxz0OMb0F8c1fBZ5YL2inCiMy1FRB6IElSbO+dwZ7ZHy9OBDCopYuff5UabmTXjOH/E
	 F9od4iB5yLekWQjEpqzHZfSXqRzK3K8cS6bi0vNmyqrI7pJ0/g6fHwz4+2b9sn2s8hdAg
	 JifnWV63eLOsfdU7U7cOoR1/QRYGEL8VThVUXgDBlZ//g2FaOZfS/+gY/uLVNcW8QSvx1
	 Pdasp6Lx8rLIZqk330WlpcDj6wsx8XScUyiQdSZwvA008VTyt9Xsz8R2+EKcMuNgX+Baa
	 dXIuQamK5A0BjbDgmyBUhOt9IG+1X3vA4I3nyf39IXxBrOMkGUwmk8Q+9YkoE1xyLkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGYdvZqe;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AD2606A31A
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 14:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05AD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGYdvZqe
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f14313e64eso17258945ad.0
        for <damon@lists.linux.dev>; Wed, 02 Dec 2026 06:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221511; x=1796826311; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5UsKVREcvO+mdDh1SXtgrmUX2xA8uBsylK8ROu/nbGM=;
        b=KGYdvZqeoCWMmVsw9fBl+ztBkMUTrqP68NI/vKLwEoum6pNQIE6xmTrh/bVSBbFyGL
         bKtnOOzVU/6cEp7T0kpRmI0lttzaUzYB9Zy8ksBhyC4zTqSHSdJbbP8J7vckQR22LNMy
         Iv5KBeAGtJDBm2GBJw+mmO9tIykNZhtHyHQoJLVrwufkrbn9xsNFXvn+O+apEGoAGcrY
         BIGX5mjW2dG84duBKGMMLNg31d2lVaL8bGtct30iMTqr2oMH/ylCaP6OD8oFYbrz0crF
         Wx7WHFwvQCH+QSviRhdj2Kkx7mODIVNsH5HJcNvJigMrZdREtTWZ+yAs4kHQ034DdYqP
         7o6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221511; x=1796826311;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5UsKVREcvO+mdDh1SXtgrmUX2xA8uBsylK8ROu/nbGM=;
        b=C6mh4sM8LatuxiNpKn+L+n8Z0FjgUxhGMRXQ2Pd5ZJPxLtsqO3lghjQYs6eXkAi3Zh
         S3ws9k3K7yjLvljlBTqDlM921Xltw7e3CWguJ7KxbVBFHp9ozS+en9RuEIsaZNt+na2v
         tOd3oqkz8LyKGUx5y6DyHv0U7JRqT1D15WotExTfTxOMIMraZmCyF8Tl+j8Ioew++wNb
         ASeqdrIP05kC2D2aCnOznmoqAvTvgKO5IuoqMT6YMmVw649OY7Kn/pJPmSbEFlLn7EKA
         zMeEA1+tRARRQ63y0IdqmE5Um9jRw0LA8YqwqSk/h/z7Zs4NarSfbYZGcJlAH4ujUTSL
         Zp8w==
X-Forwarded-Encrypted: i=1; AL+hErHpIj/ZSHSenOoUEfLEKP7C9hvGUP3gcNILYmDxorjOPsQC4klxUu5jQOJAytYXZv1CNAiVPw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/XzrLJXf/COvQt6RuAaAxojlNX7cTJISRvsjdvQ3H2TbHD7enX
	8TVuuioDT0yV8TM/obJf/NrRDxdo9YlyXQVe5JdCsR9TMH1DHTlaSpA5
X-Gm-Gg: AZFdTZdoFyIyAqHaxERsLlsL+BLYTzuLhVz1VIgppb1RPkBm11D2ae8bPmelhpkIM1f
	RB5UgpJmNHQN26n0bT8ngAZfkNVocyDNufCOlCsp4PQ0TP3UbFMxqutX2FsKIYYK4gYLtwetG5s
	2VDK/4cEAyGUzOXa6tosy7A/ls6QEfH3SwFZ6uTAQ3otdcbrm7qUSP5cUvpIlVpRInCikYKWPLv
	jddXkWETwZa5qzs1gElQPiwcoFuvnvnc0fiN4Pg39saAlapPk7D1m08QtJgN+JKckmYUfGBOgvM
	FkbpodbuTcZf93nkdMF77NhxWtl18UEZ2BVaM+Buzy97DbuDYzpgjhIqRKlMXk/2GN3aAnlxdxz
	oYyR0inPAyYk0R4WdV0ioMrp1hXYLAifJJpJk6STBlkGm+qyMMBblWAX2knJZfpxAK5REgc1KRa
	sFOhL8NCiuNoptQUXKKoqtCM/A1B3QmQfOd1pHNWGkZ4dMFZCm+QSciH62ccwTI0DMyry8dhSyQ
	Arwttaz+a2oo8VrEdMA3HsEY1PqhDe2VSOX2yU4Npqm4TpOYywjo5fjP/yyaQYviey58tHgA0HB
	tLRkxr9GGKS4dYP+vDDqe64ESR21VwZET2EQ0z+uTxhJp6o9oinqoyELVccgxpZEEriQ6auOGTB
	0DTKKqrQwIUN6SDzBRSVvOHZDDxeXeUZgiu2DX7/d/0Ykn6/y1LBPZd4OJ7GzO90MXXvJ7eCY6K
	q7KYLlkh8=
X-Received: by 2002:a17:902:f544:b0:2f1:8c0b:8917 with SMTP id d9443c01a7336-2f18c0b9d1fmr5385595ad.2.1796221511152;
        Wed, 02 Dec 2026 06:25:11 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm201926515ad.17.2026.12.02.06.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:25:10 -0800 (PST)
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
Subject: Re: [RFC PATCH v3 1/2] mm/damon/core: expose
 damon_has_probe_weights()
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 03 Dec 2026 01:22:59 +1100
Message-Id: <179622137953.20.13123320679575364094.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org
In-Reply-To: <20261202022833.93546-2-sj@kernel.org>
References: <20261202022833.93546-1-sj@kernel.org>
 <20261202022833.93546-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Tue, 01 Dec 2026 18:28:30 -0800 SJ Park wrote:

> Expose damon_has_probe_weights(), which is effectively working for the
> purpose, to DAMON core API callers.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
