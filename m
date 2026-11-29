Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795913483;
	b=Rb0E33iajQCPsKOwVq9OrdqK/CVtGw9n0DH+Z0xpbsoFnUmIpCvGlHCLLZnrMtEeTBeO
	 /aiEeIyXIXRF48I2TPkLxdDCW5W9JEup4inylTEQp7ozAv/0fV2Zhxfl6nP3L2yQARnrj
	 GkfHhKn6nZ4x5Lh5xeL2RqQDP9bYmNkD7O6+6i1NXc1q55AwrdWbMkM0G0rKpKKG+PR4K
	 TiZMqpGYhZmXdOX3REbXZg+cgcZIMdhmS1S/6Om84wh6ueKp6WLhuGUjJy8bosPWUn5rf
	 oskMTgXUwiWYOiQ7ne42NaxdtmJF3X3rkLfQkZfhMFzkJBNFn2X1SVZ5IiuM2oPXjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795913483;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=V42FmPcsuY4YNNhaOlkxTR+lkTKFLGI7winc5BoW68A=;
	b=LEAqjr5OB8fjdwIOfRLivGqPqAplLBA5DgGvq6McmkmCArDbt/nsCIaObrAKbSQZlkom
	 FoAYbTSYvV1+nX+P/vcUk1ri5BjrvOcrnRTHwXhXUOYVAy0Ge3qwKLkHWaCXHBKIK2THQ
	 ToawtOEHpZVQYgi/YTbk7G/Y1BegNRQf71/19Vo/VjQqvX5A2l6gzM+iIltD1yRiGPIL9
	 GcT+b8ZvndxWPTcre/0b4cn0J87pRC3YgBcQu5DuPzBQ465nDUmmQ7/11urHrfIwOt6bl
	 QhPXL12VYhOSsU9WEideN2KYf1moADSvsJ/LVR+iLn1wDQ2aQPIzefy5/rmd6QKP/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T62xoV83;
	arc=none smtp.remote-ip=95.215.58.139
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5237606A31C
	for <damon@lists.linux.dev>; Sun, 29 Nov 2026 00:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5237606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T62xoV83
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=S/9GfVlKDLyFPpFHtqC2+DB2a71OYWXO8VmBKmgNDBs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795913479; v=1; x=1796518279;
 b=T62xoV83MVfLwvZK7yp/1ND3qIdX10mNsvf29KC4tu90ElsnRA3ufZjs+el/6W9+UjtNnmRl
 iCB0405TIRmFmBHQ8hKg4YBDhZb7b+CAXDLuHYgbDsupAFaCSZIALWvMRy7lGimUbzkEw/jgVIG
 cnJXR+IfTFbuVgKDAh/IYOVA=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4b6af29a2bffce74;
	Sun, 29 Nov 2026 00:51:19 +0000
X-Mizu-Trace-ID: 4b6af29a2bffce74
X-Migadu-Flow: FLOW_OUT
Message-ID: <91ff543c-613a-4416-9f34-c9efbfc40bd0@linux.dev>
Date: Sun, 29 Nov 2026 08:51:17 +0800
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
Subject: Re: [RFC PATCH v2 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name
 type and array
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
References: <20261128222959.585723-1-sj@kernel.org>
 <20261128222959.585723-2-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128222959.585723-2-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/29 06:29, SJ Park wrote:
> Define a new struct for kdamond state file user input handling.  The
> struct explains what user inputs are for what kdamond commands  Define
                                                        ^^^^^^^^^^^^^^^^^

Missing period between sentences here.

> an array of the structs for all existing inputs.
> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

LGTM, thank you.

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

