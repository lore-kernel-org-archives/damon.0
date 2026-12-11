Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996959;
	b=5L+4xDW9NLdCB2FKnEYq7iI7/SlFuiUiZN5XqdhAnOCuyVMeP/XljyowGyPnXDKSKtSe
	 iSEIxRl5ZvZrx+wKmlAoT4VvJLIKNnn07jwSriT7sF6KzdRtrPmH3FMjSHOHpyj+2UP0J
	 eklp/xJBzt9q10IiHAQi/Hnq/KFe/yzg75QLPu08DcISf995uS+whxs1/i5gbyulUGrGJ
	 stsjgYIFYYR4YR180f/Y/ZyR8CUpis3u8g0akBTNsNbLIpivlDHfF+ZHYR5b6fVajrBDl
	 WCnKgsKSHjkHN852PwMuiux33wFkNPFZrzPH8NMTxrJNEU0bDmYXBXGvlpK0XUvk91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=8gX/OMrWtarzqJO6xvorR9RUSRGMKkN9LiV9HqjOSv4=;
	b=P+jdHKe3FT81ZUmIVeP7VwFU4Z7OvoO8z9oYEx3sXZuLeIhS0Jy45GScQ9R0zPrB9bMM
	 HhOVORgyUtwuzM+/WWDzh4Idu8Azdi9o5YgtNzsBcbmbwiHERjDgQLJRlPehSNz+DsEt6
	 /uoKqugc0mOHXUvfxfk0iUQ5X55ByVyPeoQe2LXFecvH+VlzfnIQxC3aNX/APB+wmvRsB
	 8MihS8mKSzcGRDuqu+FrvWqD1YoaFyZGGbcEHAdXQJ6p0oeLZINYiJ6EoirCa8n6Rd5cy
	 LZHareDjGOd6DmNpN7xsGC0rLXuEt1qgIVweBkrY17k8xPpjGwMCl7Zoe8aW/W3Y5+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBPS1k1L;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22509606A336
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 13:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22509606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBPS1k1L
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so219644a91.1
        for <damon@lists.linux.dev>; Fri, 11 Dec 2026 05:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996958; x=1797601758; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8gX/OMrWtarzqJO6xvorR9RUSRGMKkN9LiV9HqjOSv4=;
        b=JBPS1k1L+IiJoBMtVNrwm6oy92TTht2i34QK+OjuyIZPgo+eOcuytHUxT7svYAxruT
         htgWtfSIOcYqfai59siMqbNyBWWoJVMJteW8VOIwwyVBQrGmUHTPkRwbwf47cuFQdGcB
         EaD6QoBvnRh9BYx/6WUerl5KTbpmskN0vXiGTqU17qvQGEasoyDJg4dXr6VfNf1JKW6A
         UE1ocksW9gZu3JbNe94z4sJr3eYxSiAF78NwaAwacZRvM8x61U2HEzXZpErYKfIaWnso
         rTEyusEDXpAKoQxcT+cfdBiFfNV/ZKwMljISOfV5HhFYaZFfLzTSU3uG3J8CHJUnSUk0
         yK1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996958; x=1797601758;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gX/OMrWtarzqJO6xvorR9RUSRGMKkN9LiV9HqjOSv4=;
        b=a3NeDO8p4sUsnn1Oim5+xMwRT26xCA8tZgyQo7kKMAwG1rHMPsUMPnSnyFhx8TZee7
         /fQ9HCGKbaeocXo6FCQUT50t6EdmGWCMIcN+Afm8B+d2W/mD+yFrCSanExi5CFXUR6wI
         kSCasRKNLu0dMUWmSFn1AH8KT5bCZXwPVDiJReLvl7rMFm1o2/v/cg2ryY04J2hxOWax
         awvTDcoOVq4CI47hOJTq5itWyJbMppfTc+UryfHhC7R467dBb88QeQyJ9aElWtb9L0py
         NCw2aUMce5gAEYH599RcsPsqU4PRWbyVUl5LhMy6TuvjXpodg+blLFVEJsQaILHvkizK
         KRCg==
X-Forwarded-Encrypted: i=1; AL+hErFDv+TVIpef8KDpGD25YlwSUKoFSvNTRRft5uKo6s00/TMc4OUfmH+k+EVv2B02blqS1SJP9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhWHwzLYHha8i8r1cbWCmI6HymA+tg29yy1u16O5kto9oqCfcN
	tYnek2ub8r1rO5c7iftXFnjR3PPD/SxJrwBkT0pTzo7hfqTDcFer42sA
X-Gm-Gg: AZFdTZclvTLomoXZL00rthD9MiKR9NdNW+U4ObkLX9K8zGA8/tSMYNZB3qlTZC7dz2O
	Dns9AtjPYnYZlOb749cFo3DgcpBa0ikbROg4EY4F8Y14MUfrcx1OPbKFlTnuqmlSPitFkA8PfqW
	fHZTLW+DKI6HVqFm7lajeOs3WliMIiYZOsaeONgaLlEu3uEGqwf6AQqsiazOEucJKhMHf9zD8lV
	rXVkzPlfhmwBcJrkhsdv3A1vHrPgVC5+mK2LAfAqirPc2VwhYJ4Cej4EfSfc+yG7AQoEWJZz4K1
	oU9qWKXz+YQdS/2w6cAV0sQZcjND89wFUum+9rxMrV03cEaFwx37XM/STFSFCcLvFnZ82IRw9mE
	//FDKlVTQShFvmyV5Tt/luAZ8QnoUwAJ2rPkFiKDeqdPPdm9EtnTumzevYfpwV3g8tqDzcrOYw5
	DxiG7NyauaxkeKHjToFHE7EGLjrXT+uhZPubzP0MFuRGHT65q9vqBpNI+6agbxFcGJv9oROEUXP
	boJgLwKvXqT5kWISqT7FBJeHJ5gu7swsdEpnLBZ3COkjaSUwT1idk4JxzKi6uhbZMajB9D7q20B
	EbFPZ0tVdtn7mWTyhgSxyStsMiq80CiCnvC0BgwDiBy1l6+W96LKiFZDWHXt6MgyojIDorwOd2T
	S3k2lsb1sFn+E/KX9/R0dMk4dKy319a6Aujfnsxyy1IS7FEbk3WnwytVo6J4XMQ82OvDE8ACcw2
	GZ3L2QiUY=
X-Received: by 2002:a17:90b:3b45:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b8ba6b8370mr2278124a91.26.1796996958311;
        Fri, 11 Dec 2026 05:49:18 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:18 -0800 (PST)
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
Subject: Re: [PATCH v3 3/5] mm/damon/core: fix 32-bit overflow in
 nr_accesses weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:22:21 +1100
Message-Id: <179698094180.10.18404337704167177441.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261211030914.2026084-4-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-4-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Fri, 11 Dec 2026 11:09:12 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
