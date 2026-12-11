Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996950;
	b=FyQmKtGwLcQaGGsL++i8JQJNSiECrvO3JQ2hxj4VvNw5l7ks2qHxO3jHZK1Zi8toHLL5
	 cp5rGZwSabN8q5oPWwqCyD1K3nM7bdMACNT4VSnMixouGMw++SaFI2D643T+UJ8D4OfVC
	 zhXViQFyS8b1VmI43HMll865bn3jIWAdxJoHxFR9wdUQCCEpNhlxrl1Jc3fG0fdHsdr5G
	 B0CLuK+4dHKbRvnKUhqmoGCNHHBUHnjZgGpq3EmSNVaOqDGk2XmwyeVNeBZnm0jAc5GvR
	 VvW1TiC+wI/orUzWGDxtCPzApwEovKX/Vr2b0jz8021HPOqMFsgNfVMxm+iqWXvizBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
	b=MEpGKWsQ26TCiuXGn2s9td1tN/3IigzgRq6InO4Oa5JfgXEYIDEfvOmrrlCBnTEhWPzK
	 rgfnQ3Sbnmpm0wcbDlcbT7WEIlf0nCNh8ZzL4Iy/tNcwXIeZPoGWn7PH3Jra5z5zySzHN
	 LN5Seb4wpNSAG9t2CEotKURCIUWgevc7Q9ZocxIJg3wlFrD9GVwZYiRBjKe7KdJI9nyiG
	 Qzyte5Ah/aP4BhwkWQdeow6nsPEtblH/gVTyy4s+FL1eWkJaw35x0BQVk0aFQKj8qzEqD
	 OTvqj6JAFxATUgkEFi2z4aafA8bfiwgkbGq0tfOasGfuKyfQ+GEfSYT+eNI3zeejEOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf7lyWFY;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F40B606A32E
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 13:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F40B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uf7lyWFY
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so269101a91.1
        for <damon@lists.linux.dev>; Fri, 11 Dec 2026 05:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996949; x=1797601749; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
        b=Uf7lyWFYwHqj8QqMjLkp9aYWY6fRPKsXGsSHjzO+K0Vdbh/elgPgCIECOBYV8hoHJ9
         A9CLbcWJ7hu/JQTTqmcYl9fohGA1rYVAdvXvKySNQb04Mx1qQJE2nO6C5mLcMNT3673l
         MbO9D041g/+fdQ83j4SitxBfhcoUa6azU1C20mAXTPBQ5O8kCHBtYB1bRf49IT7/EzG/
         kT2RGLO0doPcFusZA0r6P3fxfzZcWMoDONHou6TYyFBY2zcLvLzPJSL5xroDs5Exczav
         h5UFhyuA9ijprg4JB5gbGiBcmzHhCks2uRHYN8MjT8N5ogvHE/Y0riqcxI4poYy7idjn
         pe0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996949; x=1797601749;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
        b=HpTEWGL8CsEQz969+l2OVKUByj7lHw4N1nIY3piDDqck8QwcCYeg0AmMsl0pPKsCp1
         xufBeixje1GvTztjApanJr5V6SRRfyemp77PjMnyvHySsR9p9CoAN4CmGrCxIcf2BHbP
         hVI4r7V99fCb91LcGkXPRHex/tH38WTt+Wq4c3sAJaVoBii8rX8ivOKJVGPTaUKbx8bl
         Wbthn91+aYN+6CD4Ky2QvUk9EgwuIvrDpl1WFg0tTUN+9NhXyVnhjUtpjLxEUm24LNRr
         F/WwZDapKHB/i/OxDpIIih8iwnZ8TubZoCcBiwWXSCeHSeVobVAEVByiGsb1z8MxYVzZ
         zp1A==
X-Forwarded-Encrypted: i=1; AL+hErFSt562xAZtAGUHfcl4GNlU18U97E/3T17nT7BayZctKbeRon/xG/CmGiY7lfb9lIr2zxu4Yg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHaJ+CK08KZZlMohgFW8BgABX/+ZM76KC6kwbfpAMb48Hzjj6iy
	OL7jXubYFUflLqLAewRN9xv0szJkVF202XA/3cSbhplx4B1/ljBCvIOW
X-Gm-Gg: AZFdTZf2/75EyHDhKy2EBDifTPSdchuUf3bq0ZcuS7Y9fwewRAXMeNgr0Mq024Lmsem
	r/wUrITnG2DzL4kSt21LoapuKSnYlSrGioUVhADnAkBuWsG3Vo9Yh018rQIL1bchMBhffTKCsGf
	uHxRtBvT7ekZpgMQsmVH9hXybm5sSEINzIzQGe++qm2JXQ15s/b2sI0un3Hm7hQUqBlyj1DVKpw
	xde6PfGZ2uPU8tXXo5464RVuvDzTeTy/66cXBT8REZrrELlhikPdcaB9VnO7AE3XZA1TJQo1izX
	j23w1M+Ty4YCyhvtcH4WfYMhHB7KKJMotart4NgrMxe1DDayT2rKrqmc74I/WSzWg4/LlYhde7r
	9eTdI2FdJLKDDJnUTy21bEaFn/707O666s5sxXZeBRfBLxotfMm+aOb0My/BirO2/lLvnXWU4r8
	3jwq6Shn9QTEtb1ChrL6lHXUZ6CSReH2cQRQV+tULam3iafF7R1b9wP/iAReN9aIgkcnCd1TjUr
	x86YPFRTfRyalFszKBl68aKL9onuasm1F2kB6J1RaZZSOQbkqbj+Z/5e/II3Bn6rShI3k9qQPb1
	QtIESXsibg21eIcWSd+Z/5VDYu2r9iPg1vcZKpFcuc8fxYaYVY/jEYc45dKBTMcvHRFzwmji8Qt
	TA2FlgE3xqByIHxlNdKtOF5YW0y113npGTIrCodxbeqpmpn7MPqiqLYNXWZEUfA==
X-Received: by 2002:a17:90b:2f07:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ba8350dbmr2632543a91.35.1796996949323;
        Fri, 11 Dec 2026 05:49:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:08 -0800 (PST)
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
Subject: Re: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:51:46 +1100
Message-Id: <179698270693.6.13241478464934983537.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, liujinlong176@163.com, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <sashiko-outbox-262520@kernel.org>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-3-liujinlong176@163.com>
 <sashiko-outbox-262520@kernel.org>
X-Mailer: b4 0.16.0

On Fri, 11 Dec 2026 03:32:19 +0000 sashiko-bot@kernel.org wrote:

> Splitting quotient and remainder with div64_u64_rem()

Agreed. Note that max_access_events * goal_bp above can overflow too,
e.g. 4 TiB with aggr_samples = 1000 and goal_bp = 5000, so it may be
worth handling that as well while fixing this.

Thanks,
Aveline Noir
