Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810514;
	b=C4w5SdbmMzYHOxlVf3C8TcjS5Y1Q4IutAVTbcFJH8KkI8SXBPa2xLwyW9A3q/zFPB2GO
	 kGfiMXrcEcB1Zv7H78VpoO25vXyumbS6Gbqthzu+NS5g8EkYgEMt4wfgjpQDnUImL/xpZ
	 u4xmQVQrBKe+mX9tFUqFjBX5oDue67kTTom9hIDB+hLzYo9yY77yakleOZb1tLeQWYKom
	 J4CrMKjAXShcUFrdH4ERdCOudRUWdevWqfEJEumN5OeCrL4Kg9DFIJBo+glDT3eh8GSbC
	 xBqo6mUcKLam34/qGkqVvTiXSes/Lt7RnkQQFrMLlJ61Eitr0s9Fxh4GppS4ic74HUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
	b=dZektIMwh5yKEJcXFr9lvRAwEoaF6HZOxU8B7vggARvKR4XZ/LIHVotsPEmQFFagiHHB
	 utvRriFVD4BhDQMo3p2057ecSFgeJBo3wT+aRR7jb/vOXOzk+jo16v7ehglySl3SOIe1N
	 JxYxEaNsAnQBWDOSJowEw/qvhgYaa2M2IdA4lWJ+gsbeoCo61TG7OlI3d3oNHaOqYCq7u
	 511Unaet/+J5s8gfcaJK8dCFDh/PqK4U8jPI31EXBS2mpKpU0jzTNe9xJcBIBaueyEyjq
	 E0pRnsDvTxyANoHGzaek6TdaHs63gqNWxl/mfn9L4JdW1YD5DphKq1fmXpH+7q7Z0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tu/H/VJ7";
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC68606A31A
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 23:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu/H/VJ7
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38aa598ee65so925037eec.1
        for <damon@lists.linux.dev>; Sun, 20 Dec 2026 15:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797810513; x=1798415313; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
        b=tu/H/VJ7MRG09ENx5ngLjvS5xfSemN9wenShbIKKiiJeiP3/u3fmu2MIdLmeKlglBD
         r0bfnuJAnmP8Hmr6SP4Z1528694QhZ1LOhzNw9AR2bPTDhpdw6NUhW7MJWal/jFdfSMM
         zOrRwnXmoBiatuMI6Qw374MhzE4hpNHlxSHh0YlyRQuXwnrfPzYECmEeXInZ8DxRfoDL
         sHeaUpSk1uzzK5zqQswMoaCoETMN273qGq/P+7AtoZewvYfUECuAnMpxb9yhWgEvuSb5
         ZjCP7VRlwdFAiszZEoCJw9scFwK5CtBbqjU+JqCRkf9YDz8Q6J31fQnhYU5soEY7eFGm
         S2PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810513; x=1798415313;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
        b=U2yL6jqCoAwbTdasFxKIVANw+mJ4LEaB8B4GZtPcB8L4BRX4z5+xhSQUYtGTsWmrpv
         cOIU6xYCSvExi62/rsh1FRx2mS/yfgS9MyEG5PjuGBpU3G5AA77FbeJKLqWh9S7fTvAh
         Eb8YpNvTCuqsEYYlyhjxisaDncop/q7bPQtSPH7XG9/LhScYpVkIzLvOL707O3YpALCX
         LYjLYGuUi41Jaf2lsSAcZWb9kHBcfpHV/AOiC843g2HAGYTcD4+i0Gv1yacmxh5ysAvr
         N1C9iN4bvAcsFE5VZW2WOO8tR4ehHgv9TbJoSBTn9UTX4t7h96LyZtCzGQTx9prtq7HU
         vmVQ==
X-Forwarded-Encrypted: i=1; AL+hErFlL7KMicAPpiMAQWeQ3nlpuhtLkkTDESqy/i22B4GUwsiSoA5D2dG59dzfq6blthc5NomP6w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEUoulQ094xUPQfC3w7bUJ632OHjzy/0g/dICIVwHMoKDp7SRW5
	QxglOy6lSxrLwCwGaofMwfGqcRHWZdPkGuiVmUqLXtm6uQcxAOeru/x1
X-Gm-Gg: AZFdTZdPClbuMI75jhM2VOna/ms8dR/zhg9GDsD01AdIxXc8nhylCDMrwZBQXkQjyqz
	MiQX9+BCXGKez+nCcmZ+l9ZIGBNXtSVk/kdorw6SXpin76tnnFqRkamK77UUomJ/Wmqq3i0NF4L
	suv2Tb+0C38VIYQBlH6JJdo7EO5asGlGE5kOfnAQf3zMZtcC8n5zQZ9KH71nBfmmgZl+W1PYqmS
	qHp/GK1OBby+glDeNOPmHQGYIkwaKgQBnbBuiHB/azYDs4bnEpWJ9b1ayQej0mdhIhKfgCIadTU
	RnRv0BpdlYKCTrVnJb/LFShIXKXwM87TiXK3PlB9y2BJn9QPcnQskLfXTC6Y/jTmEdxeRQFMjet
	FZiHm5FfTDefi55QS4PRVffEFM1AEcPNwclxIfEwNzWV2FpX9tH0wzZttBs7I+sNXbIOrLpewzu
	ngmv1gQwaShK+iau0jgiMGvQuKN7yGp2wLkiMyMiKWLQu7UDebVmT1//jYAzSEdYnra40VxddyL
	fz+gbIfeONJlctJugvIMTo3XYnxcxSsf27vEfL99HtJrdC+MzjXbsdHYZL6ErZOBg3exhf1z5NJ
	w+is1oRNnYHwJp9U4/R4qxtVau44Hjooe3kt1FSyg9oaBCwFq12+qGYN7QDdk5E6OWxQay8l4pd
	uoqcPJL1NVVgj+Wrfdt/mDwk8NqagmZAVSJFYsWXL/R+ZGCB/ugJy5uVFXCFe6gvilUgk+z6FRy
	g6ivlyVndi
X-Received: by 2002:a05:701a:694a:20b0:1bb:8e57:ef0d with SMTP id a92af1059eb24-1c14dd4bd04mr5691280c88.8.1797810513135;
        Sun, 20 Dec 2026 15:48:33 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm21118593c88.8.2026.12.20.15.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:48:32 -0800 (PST)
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
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 10:47:13 +1100
Message-Id: <179781043307.43889.4209524417477288864.b4-reply@b4>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
 <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
X-Mailer: b4 0.16.0

Hi Ridong,

On Sun, 20 Dec 2026 18:29:11 +0800 Ridong Chen wrote:

> Nit: ac35a4902374 only covers the folio_mark_accessed() part. The
> look-around and the page table walker were added later by
> 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap") and
> bd74fdaea146 ("mm: multi-gen LRU: support page table walks"). Maybe
> add Fixes tags for them as well?

Will do :)

Thanks,
Aveline Noir
