Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909881;
	b=csM0cOvXj/+JC7KGGzA/yXbSRuVHjcuRK0SPLb/AoGcfrVKZqucl6Wgg1gvgS3i5uSxV
	 7uGNR0A5Fr4ED49efR5sVKwW0d+SbX+vB+lsRIQiLnq5YAYgEIg2uD4vt24zHAgU/PYH7
	 qiFkkfAmah0eyOSBz4LbX2XZsklcAvv8/g03R/EIpdZ6B5XzJVPu8363y7m4jzZoFFbbe
	 T3XfcxB7xNiZPG89VxtCdrLaYZFLpok9bRwZNyG/0IXQ62w8jEOTDedeYRWdaUCrDxqsH
	 S8QATcjl+6soAEqJbJ1G2yixgiqx7Vt0dkMZUlh34GBH/mqhgs/TVfsmEoXWLQ4uhGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909881;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KUxoL1KitZy2kt7LvRsolG+oIIKXJBbI4akFc5nbsY8=;
	b=eCZZ/hTLl4ieFLJMTRPSDvxTWe9Njw/wBoj54lQHZHzMpqK1rZp4Hc/66okeLqA5GQX6
	 53vg5n/AV6Qv440TIGEtKYaNoQ+2GHy3nEcr1cWUa8iB3sgUbqn1QHzov8p5rWX0/+SIb
	 gBl9m1OLjPzgctRCDGCJI+leSSNPWFxUBkXTAOGFLQzYPMgU9eHdmB4+WS6n24DCucUyW
	 H4/tIp8NJdZf8ER/9I3sQGna8BSn2dH8umlpDpqIyqMLVyDqqeQ3d5i51jeT7HeKMnLhl
	 ky5+ghQofBVfmfTLzhdNR34zS7Kke+PU+IFqDmxxVzLRiNv/fQYGqQOATVGNPA6MbAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RE81LFT4;
	arc=none smtp.remote-ip=95.215.58.102
Received: from mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2450E606A31C
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 23:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2450E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RE81LFT4
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=4n5JW6GYgmY5MuplvhkdcROglZrZUn7PDDcUwFoHeSU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909879; v=1; x=1796514679;
 b=RE81LFT4ybS3zIYGCQu3Sz82J94ryQ4IEzegY88TWCaVzIHHlRONxXde7GJySuBftkDBuQjY
 l1Of4HQCu7OHOM65QCyre/BnNoh7h13uGD/MdB0812EQfzqQ3SAiGZH8TSij3AEjNT7ctUfK7zm
 7E6f2cfMrcbZakrIGw/txIiQ=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3dd895a2671f0c4e;
	Sat, 28 Nov 2026 23:51:19 +0000
X-Mizu-Trace-ID: 3dd895a2671f0c4e
X-Migadu-Flow: FLOW_OUT
Message-ID: <a78b5383-6e6c-4324-b6d0-1a615484f927@linux.dev>
Date: Sun, 29 Nov 2026 07:51:17 +0800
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
Subject: Re: [PATCH v2 27/27] Docs/ABI/damon: update for user_report report
 support
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-28-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-28-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON ABI document for the newly added user_report type data
> attribute report support.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
