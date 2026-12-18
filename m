Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616397;
	b=VktC1ca8C5EXkE9GkCdFFg9EYSk7shG1TmQpmp4CTh8qfLDKHWq6evRjpUB7ChE6ORXu
	 ky+vmZoQ+qjfOMEEp3AGiCdcnoy76fMVqRjEDVT/7VRX01JD9269V/8CGyBl6iEC6OfdG
	 1ye9dOjBB2OlwPYKty0lGn2NnpOMXacuET/HzC66ZCAVGEJaMytma/IRLQ+3n73Y9M2cu
	 Z4SF6cxgaalEhSWwbXNdJoSE8PoB56/6JpncUReGF4YBdTilVOx77SU6NxMPpk3tCsJ1+
	 rpXTqNhV8Dc8LHzYQUvXdir8PkQ3ktdtxo6No5mygZcGPkdpumsLMFpizISZp08v2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:Date:Message-Id:
	 To:Cc:In-Reply-To:References:X-Mailer;
	bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
	b=C0Iab+BN8a+J4P2cDPhrH9oI5oprH2LuQswQLgbcbQ5AzrpxarCRYtyLtbLvv+hqOdBP
	 O+wmajI98UP6NkfGBugq8XHeGQGmQZXZokknsCRNnl3Mu7GCWMeGsvmrNykTbEioHkfQZ
	 3Kg9HZt0lZ9OgudpUIV2rZmJ246IKy8X85CUPKh5EuydYB40JO0h5+NqOzv49Y27eCJrz
	 84ugVWIKB79J8rq5cYJqBOxPBgfwx1CXr8LR4uweADStu8WwBUDSOx58R/6mgR54MAJBI
	 kalefqW32a9G0VhRAJ7kdeEvgsE8q30gKlH13oHg8qgiFEsjocn3tHsLUV3S84dx2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTLrrFxY;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210F0606A333
	for <damon@lists.linux.dev>; Fri, 18 Dec 2026 17:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTLrrFxY
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3e6d57868so1151363a12.1
        for <damon@lists.linux.dev>; Fri, 18 Dec 2026 09:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797616396; x=1798221196; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
        b=hTLrrFxYk8q18jHkxXjr0TjB06hdchALxGFsUPxknR5LxzHQQF9A58PhmR/mzETKLH
         2ML0wiaYPGnVyY6nodueb02zr4Eu+/LwU1alM+0eHL2VGVWbajlf/Cc5f3cuEu5WmyE5
         jCjMeGA/Jk0C1ewyIu9UBkKH51TGBRxhuIDQzjB6Q2DQ3lLkcSSu1AJ+NT3rE6qFT3J4
         goPhFOdpUchcHXhHtZgDvBqY71Y3PYhp9hzZYSqJot01X2RT5aACyshfBeaIuesfsaC8
         egrv8Mm3BC/jvGYZlXi6hatDMrbxU3PI5yd0L+GZon0v+LlmLdhmMruez9FSXdxMIVsJ
         LuNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616396; x=1798221196;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBgN7zdrzF9l9AexttwnLLvixCX2IASXPHqgSTj3UQU=;
        b=AzYnB/S/dfZnOGmN3ilFHihiQQkO5sBuZdy+6oQmPezx13LRGrT4yh4Kb3FY1QOCYy
         5GjX0hG9utrxb5MCJvN2V4pwmwLvAKag+PvSz9cnKmkZiAhdYIHd8r49teN/q/1PV78N
         7NSELzHKxFiXr5rfZMVTAzq6ZLYJiO8sg2zsJTVTWL5sOiaWDSVhI9P56x9e9cpH2Nb8
         mE7oWNjLi1KnnwN17WAH9LqVOcHHQHvLfucKRFQnYYqzpe+1VLeSN1TJHuigr+4ZR9vI
         VtHKZOodJqudZ/r3sq8H0wLNvng8lc84mqrnodhqNARZLGCe5rt6AqXe5sl4fLwmA7bH
         FF3A==
X-Gm-Message-State: AB4q+uGHFMfvmPt0ue5N5cPWQClrST0/fgJOo3D0D9R9YIxQFThClujV
	RlT645O3eYHvg04NXL8PCpwr+1d0Pvnv7NrEeStEU+YFKuOnmiwSeEFw
X-Gm-Gg: AZFdTZfQSmbOsGZ43mMP2FuBerZ6ibsrv+ucLmpLFDEdpfskPjb42ZmEt4iNWmsqlGj
	P77r/XZn5N/3a5KDWuc/yNeukBSD+/b1SNynaPBFBcGpyyHoc1wExhcBi1Z0Gadb633Xlb7JuLs
	aC0a9T3MeX/qwWXpfSKQKuNZ9bXhLXTz0KQX+4yf0K3QVF3Y3kJkVp35Jp1Odf6QrWOLEh41ZPB
	WJteZvry/N1o2ygmAcgBQ+7iuhf3ZSPkTiRmvzhy8Z796kcRZ2y2wItX93z5QG06vTXc2q4phiQ
	h2nBshqSreebzBmZ0pbMekUvX6Sng/bRMZWo5F99JDvjRRUAVASFxhZdeanmrEMuniwPvdAOYt1
	KvBd7+RStK81uz5C1x0XTL7/Ms+Qr8skf4MAuOwwJXN9EmnH0D6I1FfPx9tCR/4UC6rmAWSJkQu
	pxAM84bG+Hc3rJC7J0ABiEX6pSbbM9M7Us81/DTGRlSIFYnpwgGF7dnE1MImRUvief6CZ0be2Jt
	ddMPUaFnQEhLGPgd6WXPutdOrwOxxmqeFRJgsDdUMwa5iihSCn95LDqqHNas/ulEBuQFiPBhfwB
	dmfQUNdztkE7RkS66RZemDDGxrw1TAopTZ8ikwaL4RciEOmN/u7GEdExAjUFWzisLgavhQ0VjP3
	SzkptsHa3Px+PJ8monaT4l7T6rmbImc+CncDG2zLPAPxEN5cIVaUXYfbEDzcKprsqjqOpAfQ4fQ
	Hf6YorVCxw4IzYNQWO0l5ly8wOYL9+l+glYUZ+gw==
X-Received: by 2002:a05:6a00:8c4:b0:8f0:6731:1975 with SMTP id d2e1a72fcca58-8f22c5729e6mr3152207b3a.14.1797616396309;
        Fri, 18 Dec 2026 09:53:16 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm11600259b3a.38.2026.12.18.09.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:53:15 -0800 (PST)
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
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling
 memory tiering
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 19 Dec 2026 04:51:16 +1100
Message-Id: <179761627632.1326392.17995499648514288394.b4-reply@b4>
To: samera liu <liusamera@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
 SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
In-Reply-To: <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org>
 <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Samera,

On Thu, 17 Dec 2026 19:22:59 +0800 samera liu wrote:

> I'll try to reproduce this using
> move_pages() on an unmodified upstream kernel and report back with the
> results.

I had a quick look with AI assistance and it reproduces on mainline
(b83b037f934e) in QEMU with a CPU-less slow-tier node: numa_balancing=3
until the slow-tier pages are scanned, switch to 1, move_pages() them to
DRAM, then read them.

  Oops: general protection fault, probably for non-canonical address 0xccccccccccccd2c4
  RIP: 0010:task_numa_fault+0x7f8/0xfb0

Your analysis holds here, task_numa_fault() only checks cpupid_valid() for
slow-tier nodes, so the stale access time gets used as a cpupid on DRAM.

BTW the first access after the move needs to be a read, for a write goes
through wp_page_reuse(), which resets the cpupid first.

Checking cpupid_valid() for top-tier nodes too fixes it here. Happy to
send a patch if you haven't started on one :)

Thanks,
Aveline Noir
