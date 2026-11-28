Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909546;
	b=ZyFeBE1x0DlJ14UuTAUHzBLOzENw+XNs44+Ii1HdbFIJHH4ASeTC8N9JEa1oRpQi7Inv
	 mS5ux0prlU+ed5uqP4PI7DNdJ9N8V2bZR46b+WiKe1sKigvnL6fHBTAjDZzvG0sVpsWzO
	 4WVJn+W7ogqPP4YuQ2FVBXoUdmdEqa19u4SqKgU7rrUsE40OYvHlN0h4YPL6J/oeJ3Nss
	 yO9vasPWo2qx+QISDdVJWU5X7qLNju7/oXTHath97oBpYOleSnFVPMPg6unIDw87emvY7
	 6i8n7mCNbaEb1/Zvye93e4jOz5/KdSyntGiubRQuHjUJIm9H4Nn5wVsJBn7yvFYp2LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909546;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KqMChXX0afifKnDmMYIoSWjgn/FfOFDUPNwZASXyklE=;
	b=d5pJFyACUafAlB9H6iptLxi5JsQiAJcGJjG1Zr17c5Cs4Lj2M0axZYf2HQlTkFycAfkJ
	 2TYgRID+pCcCOTmd49IiBT3q4+APPG5V671mMGWUrev5ES+cd8rv+O1TRQilKYBNSejdO
	 2UNDpYxKSc/wWvy3rl0zM3LF3NN8QIfAkMZWwFjvI9JOosdJWbe6PjPkJAYBAbkPhUtzk
	 WVwz8gVYPalyDCPcLohfZljZrblNj/2s2XCGo7hnAubtc93etzCpx22Mm+M5MorPIDrLE
	 mbrIW9C189pg38qUg1HP+099nthBgANBTwuixhgrHnXOHhDY9ZvrqYJSWeOXvug5IEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DMsUJhVl;
	arc=none smtp.remote-ip=95.215.58.80
Received: from mta1.migadu.com (out-80.mta1.migadu.com [95.215.58.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08190606A325
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 23:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08190606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DMsUJhVl
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=evUIFWoWb/8hwxJ4Zvnu/VLLju1lQr6pMUa4D02e/lo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909544; v=1; x=1796514344;
 b=DMsUJhVlKwMiD+FRrTos6zfJUZgZSfY7qdZQaKJ5zPGZNPdm6D4HLVMhRfua7FUAN6g4ox3t
 hkrkFD/2//nFE+6G/q0xf4PCg+LgdD0+Q4wOY/65kfDBqrX//IeGWFm5n3mqxD4yBJy+y4F6FJM
 VASee1j5xCS0s32wUHZZv4+E=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 081f3a0d992fc730;
	Sat, 28 Nov 2026 23:45:42 +0000
X-Mizu-Trace-ID: 081f3a0d992fc730
X-Migadu-Flow: FLOW_OUT
Message-ID: <cf79bbbd-12c3-4e42-bf08-daaee2616071@linux.dev>
Date: Sun, 29 Nov 2026 07:45:39 +0800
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
Subject: Re: [PATCH v2 25/27] Docs/mm/damon/design: update for user report
 support
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, damon@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-26-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-26-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON design document for the newly aded user_report type data
> attribute reports.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
