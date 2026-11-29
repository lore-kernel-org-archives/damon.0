Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912117;
	b=kZ8eMZJdPrteWF9x47BNGDCBzTMAwNXxjSWaw9aopmZ4nCBsqr7QvGbaY2JzMqEv+htu
	 a95EMwBttLIL0KTJjAwyCfS5Wf1OsPr/O7N8GrWCuul91zcQJBdR5fJtA2puI8gfAYkph
	 22epz4rUV1ad/mgrw57c9aVTRl0KhUGgYfy5rM73O5gpyxGKaR1mKXooqR3vGBfT/Pv/K
	 3A14Ols5ZQgfyWZjusaNV2kmo2zwuCEh/lFXTUPdiHdNYGssXnWnVJaK7p1eGqmrqX4c3
	 wJxPLadyJf4RnmiGafmlcHvQyHuz06CxPiqCYZKgF6JDqRiykp/IU+I5xEyda3YXC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912117;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FY48IAG6C+p0TcRccB9gpejjYeZnPv5m9YGKInTGw+s=;
	b=Gktr3iwNwNMSHLgSM7SPhHwN/i2xbttdtm2C+kg5YgB6rfjdR0xo9hD4WQG3UqDBy3cJ
	 f/qNBnXCAMOKKosrKjf8V5aqkXsx1Wcgc9c/vviDUoMZd5CGYgyY5q9vsM9WWrt0/oNp2
	 R5PxjepML1lD3RPUrDtaWPfTeKrTfZZbJT4Ciipr+C6q/Jn4jWis2DjoOeXRnhCI2EPZf
	 +lcM5KvEqgheOnvB9+mytkXwqfsQpfv8QwfddfwchSCiktrHCQ2a0Ne5TdExSxmrcjMSI
	 l5BlcYe74X3TZZoBGwjJtZnGxICiloo7/7WdEMIzoOT68Q/94XWo5oTz+xqjOJEKfvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iyb3GdMH;
	arc=none smtp.remote-ip=91.218.175.43
Received: from mta0.migadu.com (out-43.mta0.migadu.com [91.218.175.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59A0606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 00:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59A0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iyb3GdMH
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=PGpNgGWNSY7fb1Gz7j7odtGi4Ri5N92Z8X5NoPmd7ow=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795912113; v=1; x=1796516913;
 b=iyb3GdMHJTBSg+8FIo1L1ml3938zDWhLfLa5P4Og9azGJp+F1PFy9hTOywd8KbDXIqHewyKZ
 ocxltWulDunDVRqXCkkKJBKKO2WcTLNNoUQK7GcEnJQ2W4vTJaVzcT4g54+Kj/Y/v2+4uvPV62w
 uFAq/2v5fvMZWCmidM5PyAGA=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 06d8cf640bae2878;
	Sun, 29 Nov 2026 00:28:33 +0000
X-Mizu-Trace-ID: 06d8cf640bae2878
X-Migadu-Flow: FLOW_OUT
Message-ID: <6ba8e16a-36be-49b5-bcce-9136aa22f504@linux.dev>
Date: Sun, 29 Nov 2026 08:28:26 +0800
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
Subject: Re: [RFC PATCH 1/2] mm/damon/Kconfig: update for features other than
 access monitoring
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org
References: <20261128230153.590355-1-sj@kernel.org>
 <20261128230153.590355-2-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128230153.590355-2-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/29 07:01, SJ Park wrote:
> DAMON was initially introduced as a data access monitoring tool.  It has
> been extended for access-aware system operations with DAMOS.  Recently
> it has further extended for general data attributes monitoring and
> attributes aware operations.  The Kconfig documentation is still
> introducing DAMON as a data access monitoring framework.  Update the
> documentation.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

LGTM, thanks!

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
