Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667788;
	b=vPQOvNreXRtLBKke+TtZfgrDFNDETFo7EfJtiec8E+BnAnJhyngThkfj/99xL//G92Nd
	 GdH1S4ziDeMkd4k1ZZ3avo/PsLeYH9pYN4mply6ipfUzxME1l4W/g6RaGBOf9eUGthzvE
	 9jOvIQUtLl3qh8TMSZsUoBtER+fauXiz1L1xARBur/BeKcahcuin37kJKtpDJFZlHQkqM
	 MiCzrWohioAq3oFe2HJmwsdEVPAI6xY5k9wlYSlEXG7ST4T7KIX+S8edbEZVyB0RWAV2F
	 fyFSXHijNtvkRhT3exNb/9s4saS7oicNrNVT6rfqfMbVP+dCcwlG+ADwncwIDTtTK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667788;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/JCtEvNtc3kKzWLbz0T6yxH7qpH1CY5aKuY64FLmUfU=;
	b=ZnOW7LrzkF8I7N+UchYhHVuQ6ZAwny1yLWUyP6dVYv8oyXyRgEk6UVpPzoRurv8Og8w2
	 PjjfZctat17ABxKhyWE7WIy896onJe1jDcIrKVBbEmUAbsQCp5AnHQ+gE/LBi0d+wA2gV
	 vLbmR9hdQrAbGfUJgAuiiIJ9j4kV9YsTtvYlzfL42uiE/2Y4kwbQulNsAgEsTzqsTsgVF
	 T6EsJtgXD4ljBdrT+qvFy19qYfKm445ylo5viZabJTPOfdmpP6r3/e5wyCFWTVuNZ3SHT
	 zpfC3LR8Q8DuOBhv7RuGT4FPAFGhUTlA4YL2MII4VmUVpgdGfPy2y+h3mNcYinQsLug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XFDumpe1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B252606A686;
	Mon,  7 Dec 2026 18:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XFDumpe1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6F341F00936;
	Mon,  7 Dec 2026 18:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796667788;
	bh=/JCtEvNtc3kKzWLbz0T6yxH7qpH1CY5aKuY64FLmUfU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XFDumpe1fusE8DHgWD2e2g2mXYu6/3Z3WH4LSYFJQPzMu9ATVVgu2alWDEc3sdlYC
	 eLP7093yPnSOt0Z1Tb9CDP20wu+lP7ixZYE06nZ4+HwKKhLV+qgLaMyNKlyT6yVwuX
	 GnqveWVV4qXloXaoFbCm8RgfgMg8ijRLJyYpVwgQ=
Date: Mon, 7 Dec 2026 10:23:06 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: SJ Park <sj@kernel.org>
Cc: Aveline Noir <jm5905938@gmail.com>, Honggyu Kim <honggyu.kim@sk.com>,
 Hyeongtak Ji <hyeongtak.ji@sk.com>, Quanmin Yan <yanquanmin1@huawei.com>,
 damon@lists.linux.dev, linux-mm@kvack.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action
 walks
Message-Id: <20261207102306.cec65d5af9e4540cc0bef39a@linux-foundation.org>
In-Reply-To: <20261207152024.88566-1-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
	<20261207152024.88566-1-sj@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 07:20:23 -0800 SJ Park <sj@kernel.org> wrote:

> Hello Andrew,
> 
> 
> Please ignore this.  I will repost tomorrow.
> 
> This is for a hotfix, so I based this on mm-hotfixes-unstable.  For the reason,
> this will cause merge conflict with a patch in mm-new.  I was thinking we could
> fix it after this series is merged into the mainline, by rebasing mm-new and
> mm-stable.  But, depending on the timeline, we might need to send mm-stable PR
> without such a rebase.  So, I think this series is better to be a part of
> mm-stable PR.  I will rebase this to mm-new and post tomorrow.  Sorry for the
> noise.
> 
> Please let me know if you have any different opinion.

that's an easy one ;)

"mm/damon/paddr: skip non-LRU folios as a whole in pageout"

threw this:

--- mm/damon/paddr.c~mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout
+++ mm/damon/paddr.c
@@ -268,7 +268,9 @@ static unsigned long damon_pa_pageout(st
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		folio = damon_get_folio(PHYS_PFN(addr));
+		folio = damon_get_monitor_folio(PHYS_PFN(addr));
+		if (folio && !folio_test_lru(folio))
+			goto put_folio;
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			addr += PAGE_SIZE;
 			continue;

for which I did this:

	while (addr < end) {
		folio = damon_get_monitor_folio(PHYS_PFN(addr));
		if (folio && !folio_test_lru(folio))
			goto put_folio;
		if (damon_pa_invalid_damos_folio(folio, s)) {
			size = PAGE_SIZE;
			addr = size < end - addr ? addr + size : end;
			continue;
		}

