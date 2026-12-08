Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693117;
	b=BhfOkWsYbwkHUBOwR1Jt+PDhqGQnUbDoIH8ngm1nfq+K6crCVmhRNmwiBwk+5Y64A2oy
	 dTzNYsqoi913QHg/BICg7auqpyvYqNEehVUkJRcyOxb/ddVTNqCl//qfQ79RN54+v/hjn
	 RojYxQN5z8K5xvKS3CnEOu2WU04uXBnjQRE+QRsmn9xhj+RFajpUrUSbpVSELoZah3nkQ
	 aZpaVJkffbDoN8W5o8niL6UGs0tjDVc4riSG1gqgdgg0dm1hrSWp++VllqKQKHAV8ADcb
	 omcWIIYfZiQcCusIkq+UkHklYVohPpjq1dFUWokBUQrCxyXGzeWAxBulYWhUQOnO8SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YSe++SvPbtXwyeAzYOTL2uf1PTivazJ/TFQaBWjp7Ww=;
	b=K1zNPPuRpS2Np6abc5seMiwjXjtxC9fdImRfLKTT6vU4gJ/DgBn96foK9JUYciEsHj2d
	 kRdME6gQ46n/eUQXUZGsxLiKdglucEurFioqdMPazIbvvEYNgNw2VM+zUKS6uC3i5uKJl
	 RvhWsmL1yKUS7I+wwZrjVfT43H6LiJGZUFZR29E2lVIwss0HxnpziTDotRiGD9cpJ+lHG
	 O4NjF88E/ziSLm2YRDP2lByv+3G57ZbLblFCNyPUUFSTQiuRy8kIj56R6EDhEZtNQ+yZi
	 x2XveqYPQIEpUguqCwdFsKIv2dIjzLzGzoBEmrVsJoLT5WnyBEOiClCovPiWPjhDuOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB8Mnzi2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921D6606A31D;
	Tue,  8 Dec 2026 01:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB8Mnzi2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41111F0092B;
	Tue,  8 Dec 2026 01:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693117;
	bh=YSe++SvPbtXwyeAzYOTL2uf1PTivazJ/TFQaBWjp7Ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nB8Mnzi2Rd/u7rVIjPi/6StFld+1CCXmy59ugn2iqbj58fkQoCwqXbKlECs4aQoCV
	 nFfQhmWA08lPLNiv7v3VqWsEhjvmquwj/vrno6LpjEsVpNgBprmIgFtmxmI7OzpF4M
	 6xSx4WId4I5nEIhuqjnNNXCvorbuIUW7GTXEv/I9IG76CGQRRD5r407U9CER30JJBH
	 FcHj+Cj/Qf++Ys/7vMoDN888tojDG+4iFU4RKoA42b3fZ7TmRqh1+N36SlhrrVaLSI
	 dP4o+qOiDO/zOsXBDeo1cmFURhYCNVroEiG3rVFcTTn5LdaKqDX/0LG2p76AnPTvlv
	 zB7jLRzxyClSg==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Mon,  7 Dec 2026 17:25:03 -0800
Message-ID: <20261208012504.93594-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207102306.cec65d5af9e4540cc0bef39a@linux-foundation.org>
References: 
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

On Mon, 7 Dec 2026 10:23:06 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> On Mon,  7 Dec 2026 07:20:23 -0800 SJ Park <sj@kernel.org> wrote:
> 
> > Hello Andrew,
> > 
> > 
> > Please ignore this.  I will repost tomorrow.
> > 
> > This is for a hotfix, so I based this on mm-hotfixes-unstable.  For the reason,
> > this will cause merge conflict with a patch in mm-new.  I was thinking we could
> > fix it after this series is merged into the mainline, by rebasing mm-new and
> > mm-stable.  But, depending on the timeline, we might need to send mm-stable PR
> > without such a rebase.  So, I think this series is better to be a part of
> > mm-stable PR.  I will rebase this to mm-new and post tomorrow.  Sorry for the
> > noise.
> > 
> > Please let me know if you have any different opinion.
> 
> that's an easy one ;)
> 
> "mm/damon/paddr: skip non-LRU folios as a whole in pageout"
> 
> threw this:
> 
> --- mm/damon/paddr.c~mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout
> +++ mm/damon/paddr.c
> @@ -268,7 +268,9 @@ static unsigned long damon_pa_pageout(st
>  
>  	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
>  	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
> -		folio = damon_get_folio(PHYS_PFN(addr));
> +		folio = damon_get_monitor_folio(PHYS_PFN(addr));
> +		if (folio && !folio_test_lru(folio))
> +			goto put_folio;
>  		if (damon_pa_invalid_damos_folio(folio, s)) {
>  			addr += PAGE_SIZE;
>  			continue;
> 
> for which I did this:
> 
> 	while (addr < end) {
> 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
> 		if (folio && !folio_test_lru(folio))
> 			goto put_folio;
> 		if (damon_pa_invalid_damos_folio(folio, s)) {
> 			size = PAGE_SIZE;
> 			addr = size < end - addr ? addr + size : end;
> 			continue;
> 		}

Looks very correct to me.  Thank you for doing this, Andrew!


Thanks,
SJ
