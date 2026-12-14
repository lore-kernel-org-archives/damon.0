Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272763;
	b=la3fBodz9UNgrCI0xTwZXvWRnHkoFJ5V3Q4ufMVyPnJz0f5LKAy7EJQIerNQ7Fgn+iUk
	 yhcM7pv+g7UMv8fxwp8gKQVQQs47G4IhZXuSUoq513l/F/7tL/N7+hUpptjNZOMXHj6N9
	 ww+MqaQxJDVfZgOVPd1Tx+N+9BYPq51h5Li14UMoiF+lkyB9/RSLoYQRXgbliJtdrSZEa
	 JfsqyFyO8j8DbOzq/VurGK2ZqJrZPGb/mbY1wL4ehpF2DalBanFjkRFbcJs7ngaLlLjUc
	 a2GWmH0InQRhRsmDFibvW7N7e3lEceD56sW1HC3isPnCOyPjTcc3lhTpUtc/6aP2emQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
	b=TwyBYdEfQa19BorcBVT6gf0ygLn6ZCyee6uTivkbwVeYYN5j1QbgnOa3IjBQRPC0ZEeg
	 Y0P2EKMRg66kDpLXZwoUaCtFP2fFl+Uo1aVZ1SRGcij4/gI4sdaAqmCymMrdjvxgT5ARJ
	 iVZPdqZCBYCPTI+fVcdqdF5o/Ze1wAwFDTf5l4Shoge9ye1gLH/zcnJci70sZIx1jHEdr
	 SNYQ9vjsR/6oowGbAryOkD22ALYndLG7knYG8mZLvUVlJYCyTQpHLa3bD+bLNYAoz/QHz
	 2WAvzpNrAtyJq1uAX+ULIBfDeRBUwWuNxN2M78kHKT/+L81uNPfoZ7zK2yoom4fOHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TooNyBNM;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3FF606A31D
	for <damon@lists.linux.dev>; Mon, 14 Dec 2026 18:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TooNyBNM
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce1703db2fbso376505a12.1
        for <damon@lists.linux.dev>; Mon, 14 Dec 2026 10:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272763; x=1797877563; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
        b=TooNyBNMdT5xRuC6JxrKzE/Jh7VZHhVOpimDvQK35XrnfCW17bMIXAlBbmgPAOl3ez
         4YsRxesazj83APHyTRhPy5ECpBvpMvmViE0r+PJvwzTvZPjbrQi01MGZqpmL+SHWtq5h
         epYsvxmuFSrtQbLhrVvUsEyH1/Fr1FvchLxbKt12fJ88m2OhMymsYSQTYWSsRFHwLW2B
         XMT2uzcGGUv6pE9+4ZWTVmEx23Y/OHUXk2jFxlGHv6amPhZQ0Pwo7OGm4QSYyNOu7pt2
         Xll6c0vG/88/rSKXwhygh7E8RH68rmJ/L5uWhBrn9czjhNRWBCRyfLkERmOwRX6ieBMk
         Texg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272763; x=1797877563;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLAesociXNHT2PPpP3YkUdOUwTXiKs6E2SwbDcJ4e08=;
        b=TAz6RULPka1XFWDr1nLoPCSy1cMM5uhGJpQ+YHQAIigoTMVrJTHgmpBMZuuThhJkOz
         a2ns2a9xNgvg4wquzSHn2ilB4iV4G6p45aGZANpKYV1xniWZ6QMMi3o2aHPOmkrE9XVU
         1UnocNdATMJu6grvQm1UlDCbT6h+HBbfvOsNJAvjLwcfHiAO+2MkYrpa5HKzx4YB4FJC
         BH8C+z1MLjVIVsGngjoxsHg/nhij4PPHjP1QjwX45ErvRbyt2kVO99kIyCSySfhpgu/C
         GpOQoiXsCf4B/gCsAmsfZGU6cuvXzaQyA8YANRuS/eVT/s3qWgxJ2lrP1PjfdQYyZhKk
         M2BQ==
X-Forwarded-Encrypted: i=1; AL+hErH63DvvJq/B0DsqJOKfFiyBd8LLQkQspy59snTktUR03OwnjVoCQ9rTRFn4yyFRetcizFJPPw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+0idXSljQIMbMhxqNQ8SsEuUDFmISliw2lKAzzhVA0XifXzuHP
	z02CYIKXJhBOcCXlfL4n3yK143IUzKeSJDuZd4mMaOKfZ5nG+UwbIrpphngyaoZWIYCD0jJH
X-Gm-Gg: AZFdTZfcikKXdTvWdMeXjxREt4VzG3b4XVdK13etqVoPKJlkIbw7cPBUxL7QCLVPMcg
	x1geScF/IGomU8AoYoLy9pa2DxbGPQsB/E8W51cwrZLE6gVjLx/K88PHJbnMhu2eXP4FbqYY36Y
	A7Pv/l1m+6eAgwCzfChSVwwRZ2M8n5sqg9t9rbrdNdhHP6JXidJPlPViAnaV5LeQqh41YGhLSgy
	BaPROXUtxvCIGWdw/L52j9YYL5UfGyzf+/Y6W95fWnxMJVjH3WqBDpy9hQsF+eSI+1PnYSfmUSl
	z+YE5cU9l+/QOf6Haq3RsIQWoEIw91BVYaOqf9TO+DLV6MwS79MVVsgBPT0XtFv9HUsYdKkbIwS
	uiMCtuUROoMgka/Xbq/0GlyU+qe2J3CT+lJ8w8K9NZiZJv9MO/+6Cq7nPxMrf6QX7qjmNjXVeXI
	JuzA06fjdS5o07xL347DPu5AiweSVqklDCbXd83C3TSeR8VMqWxbONWccObRxb6kZsM76hyKb3m
	fykDVj83IFGDK8/u+bckv1XhShTFqnf03/vOKsiSf4zOghGHNRwkhpqcWHXRkHvF4w+SLiVgAdU
	1QPqqIzw2VxEnHzeAWVGwqtkjGhS7UOZZr7thUehGoHdPfXlWOn8YbjMseYXQ1zstAUbulr11ob
	Xszf4ZfzDQaupYcVL2T5nyQsWwK5IAjydAHT/BnsLStjucCIyzAK8Dfa8NKcevA==
X-Received: by 2002:a05:6a20:c899:b0:3fa:10b3:c8f1 with SMTP id adf61e73a8af0-422f4675f9cmr5988329637.41.1797272762537;
        Mon, 14 Dec 2026 10:26:02 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:02 -0800 (PST)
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
Subject: Re: [PATCH v4 3/5] mm/damon/core: fix 32-bit overflow in
 nr_accesses weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:07 +1100
Message-Id: <179727156758.77.6190007833080057870.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-4-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-4-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:41 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
