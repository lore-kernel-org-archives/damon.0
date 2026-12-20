Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762565;
	b=ndx4Evw5ogGzomme6WTVldf4nW2NcAfx62EQddxVsMppafksXNE38iF5mVUs9AZ9B8bA
	 wVfZrwQaA2w06+oLpeKKOutUsRdppuuZU6mrwbKWiWBlRMq/2SifF3W1V9x4N/VVX5QFp
	 h+TC31UGlBHSsgid6klNUgGtQLaOhrFocJ3x95Nm+/BXxyQfqEA/npCmf9rd1wHHqe+dE
	 MqgYa6tBANuEW1tcOj8y7Ty+Fa4sqLpw+sXHldzwjALjq79Y+A6f9KCEZtgqmrVrIx+6y
	 fy0w8WEbzYoTxwrcgVTJJ3yylYKW3GwEf4QUEt4wWNg4/2+VoYX1o8voN3RNeLIAHbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762565;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oc6AcrXQv9hhQcFjfq+8jpHWUTBIeHiMbp/V/H+X1qc=;
	b=jlt7kr3RFVTqyo8kZxbjpoKTg4GLJ0QI40ECm+WxF04DmjVGaqDeZeaLifjL9Az2troh
	 EcCE9DyD5psLj/NmaYYjVWmGy4x45bCJB/CkQA3In28ornNTaf29IZiEIVS4ivZcEKTDI
	 3vnDIHHkotf/o/ZZrR8dh3Xt8Vwwp2kOLDOgyCUY2HFQ48YK1nzkJkSNUPMHjeA8rFGaN
	 5lINKJ6iN4Q58of/4TiNm9m2z358qiqE9f2DXfCm2Ddt+cn//afL5ZSKjgj/N0oI1eEBC
	 RJ6Iavz17vO95fGHS0yo+KOFo3HrdgeXX2SnROwHH9HAPhTcdffcn+C/Z4QJb+Z/fhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vzkKy5E+;
	arc=none smtp.remote-ip=91.218.175.214
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB8C606A339
	for <damon@lists.linux.dev>; Sun, 20 Dec 2026 10:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB8C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vzkKy5E+
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=fJ9+mLvB5hkf7JscA5AgoBgplhajwvMqftin71Geu8w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797762561; v=1; x=1798367361;
 b=vzkKy5E+VmA8xCOVVXuuoUo7C49NvyQGFakZ2coRjLaw4sgBWUDchkcg02vPu3rc3jC1QG5V
 doKYjBfCaPea5US7+4MGoi/puWd3r+cvnRkN5QU0o/uMQPJ4IF1bb9vUkmLszgZgeOsu1VhOE/I
 kA5EfP81iGw0xmKJEG2YxDNE=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d2501ba63a2c3c7e;
	Sun, 20 Dec 2026 10:29:21 +0000
X-Mizu-Trace-ID: d2501ba63a2c3c7e
X-Migadu-Flow: FLOW_OUT
Message-ID: <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
Date: Sun, 20 Dec 2026 18:29:11 +0800
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, Barry Song
 <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>,
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>,
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng
 <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>,
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>,
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yu Zhao <yuzhao@google.com>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/19/2026 6:10 PM, Aveline Noir wrote:
> With MGLRU, folio_mark_accessed() returns right after updating the LRU
> refs and never clears the idle flag. A buffered read of an unmapped
> file folio leaves no young PTE either, so page idle tracking and DAMON
> paddr monitoring miss the access.
> 
> The page table walker and look-around also clear the young bit in PTEs
> without clearing the idle flag. Clear it in folio_inc_lru_refs() and
> folio_inc_lru_refs_walk() to cover them all, and in
> folio_mark_accessed() for unevictable folios, which skip the refs update.
> 
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")

Nit: ac35a4902374 only covers the folio_mark_accessed() part. The
look-around and the page table walker were added later by
018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap") and
bd74fdaea146 ("mm: multi-gen LRU: support page table walks"). Maybe
add Fixes tags for them as well?
-- 
Best regards
Ridong

