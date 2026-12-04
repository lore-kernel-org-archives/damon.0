Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399216;
	b=TpTZTwP2V/gaaJrNLzX0n8lKBOjCLTgRbLOEP7rAcf6s4J6vKE4MW20XXJ60kPMUdvNZ
	 jaUzI7ZUz9m31wiPkQVOfUUR/ubM7vF3IYTzmkN829PF/THqA76JVA5PoaMxL6zhR+dCW
	 sLRMGbKtgX175g61H7MAvIkEH/to2Nqe47NhP6ErOJoLSDCz2g8x10HuZFTN0MQxFrkhd
	 xybhIM8fCQoMouIMUfDORPzjLUsyqrImuX8MdPDwuSHIsEd9cZokOzVS2ffkW3IbYp4kJ
	 Da9pycaXJBCnXqav2i7F8jDn6oLaSJ9qJs7HBwNo0hWW5wALqd/4qMfksZ2q0BUuiiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
	b=FFi+tANscNJI0BR11ZkL1F54T4nYSxzn2LvCSbE7GFLOy4ai1Q3KPUTwmlgPBQBl7CUu
	 iXhjClurQhbrAEUJMRv2+Fk7PFSik5E39Y4wp1E4YH4RkWlQrDbfNWuc+FDX18iUu9hCw
	 FxfZ0x6iV7OMGo8iVtdvR9D96LkJpc2/8yxkKCjkSUYN8TJVvGTuxbztZ8Tm5dtx4k8WX
	 +RDmYjJE9K5/P9GR4txvSJxEb9nWH8y0l1LRsESe7Kw7AGZ2kT6de/8O1pNZrmK35sV6I
	 t/1r7/PNsSOqA9rLb0eDpz/N9gszdzpCEMfebYq/3p0M5Hi3OLKtMZS24qknzRTfPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNi8cNnq;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71092606A332
	for <damon@lists.linux.dev>; Fri,  4 Dec 2026 15:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71092606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNi8cNnq
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so234841a91.0
        for <damon@lists.linux.dev>; Fri, 04 Dec 2026 07:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399216; x=1797004016; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
        b=pNi8cNnqekTPkzoDRegc0yClwtGBqJh0muhIu+aj19dZvfPn11JijD9XN7y8g5MFUW
         HQkzmAe061YmEcZ27Xgf3XbV70iDutZQNIMncueHhBFmM3QT1ZEcd/6wVl0cHVCrTZrG
         /tmNeA1IMUgth/pZvBPhX6Fk7eZWRHM7ciiFXVU8GHV+lYW+3cCTMLu4P/DYGHeF9QEE
         GkdRU2jA+jFL4SZuXjEXVyE3v7i1tUC4WKruzds3gh53c9G/sAug0g1/6jpzTKa4VYLO
         6Fbfa1QxqU0BT8IiDhE4N1nnoA1N9icwC6M2Nx8BaXojT1r1ljU6G9jVphxt1n4C+JcJ
         BUjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399216; x=1797004016;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
        b=QLC1b6PW16m+HUxTQn24A4oHJ+gjayLDrGvY4Bxc5us2yllOU6c4EMK8x4uxUxvDCi
         L8VKA/3V+oigHVK1ALrTuLQ0D6mkVl+b6UMmf5bfzHF64aGrMo75kRfAf8dH5cAVOQZp
         P5Om4S7jpFYZ9uOYJFGwAJZzmi2JhK7nwKKFTuZwPSHDlEva9AKuBjMgCmNYx+7RfRBZ
         3ALi5Fq7qjGZlVNKbJg2NZuIfYoLR2mvgaHCLXLwd2xLtrVXHXrvumwnSmhg9pY9e8DJ
         YVah9X2JRFljT2mDxybqNzg7+hAKh89RrDz5sonzpGOC2UQttr+1uRXjPTJDP/wq0lW+
         8q3g==
X-Forwarded-Encrypted: i=1; AL+hErGKwNC/qKPhiwSQcO6i4dEDNHSdtBiO58wzf3pC54AbcoaXOjZpPMWYrWKQrI1NXEov/1px0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFs0a/LaJB/gsymg7FKErga3xo7b8SdMgOdgMdhMLNXwoxMjrYf
	knItd2pH7KrPWcXNZNAeYbyrzXjT8D63MA64q5Qouv088bauuUkSwPhZIViOcVld
X-Gm-Gg: AZFdTZeFHEyqtxtW/lAsvAdyMANPnHcF6qRJOynQDKa1HXJz68v44vI2SzqsrQ5IZNB
	kQKtC78zU4ZtlJha2Apc62mk4C0FLLfHJyy+CWdfXmLY1+WaJ9RqU2P1J7Px0jeUM9Wa0XeA123
	z46+RFHMafIKOODe09Ly8vl87DNGjG9WZURNO+2ZtHjtdmPooVlXQ3lteEeBwHbfLX+7a513lnj
	gu/tFFEsXrNg9kVQ130p4jzsb+xE75y+D9oMcHh1s39TFGiaFlTx3mDCupGYxYKj1YANFa1vshf
	A7IqRwv7coPIAOUsU+vWu/PpL/ultoBPgw5mCGxKFnZ4WzAoibCpdxw7POianGKuMsGIqsiEtgx
	EXAsqS1WASThFhYE2iLUbK6YH3oeFbSMAAP46kwRkq+PwW4PtjwNGL8yYAypKmEWvq2IuvY0zDW
	2o0IC8IdhMwY2vdi/3qlCrH1ZZ8wJnqGiTAEY2qcaGejGXYENCXJxSEVS11rvyXEQmrVrPoe0EU
	oStnBplX5+x26yOJWZdZDuKHpEtdmSXW/CVKhiyWR2YkMbVBNYn/jEZMEyggaTq5f0IEzFJy4p1
	tY6+QSf8gyao62/sPhTg/nwi5T75cNfsSzRXtQ1Dh5pI81Dm945kGfmVLGSVFLGNC5RlQily9j/
	DIiX0Gsa/P98blrU96huknj0AtpKX1Iac1ULHeZhvMVz3aHzxPDel2aywnmeBUM8jBOBE+WaHnj
	xeoc9vong=
X-Received: by 2002:a17:90b:48:b0:3a4:b30b:b501 with SMTP id 98e67ed59e1d1-3b5e054cedemr2248672a91.9.1796399215762;
        Fri, 04 Dec 2026 07:46:55 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm4604815a91.2.2026.12.04.07.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:46:55 -0800 (PST)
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
Subject: Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 02:36:53 +1100
Message-Id: <179639861328.2.7469336170758098705.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261204145305.581638-1-sj@kernel.org>
References: <20261204144750.581395-1-sj@kernel.org>
 <20261204145305.581638-1-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Fri, 04 Dec 2026 06:53:04 -0800 SJ Park wrote:

> Also, seems this Fixes: is wrong.  The issue has started before the
> commit, isn't it?

I thought maybe this is the right tag.

Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")

The original pageout loop already advanced an unsigned long cursor by
PAGE_SIZE. v5.16's debugfs init_regions kept the supplied end address as
is, so the cursor could wrap even before addr_unit support. What do you 
think?

Thanks,
Aveline Noir
