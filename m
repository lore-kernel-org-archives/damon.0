Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909180;
	b=xABGv3MV6GdXNM/3Yc2jd+PlczyUCyzXTkWalSDm5IAf6GJOgFGk2zySV3Fg1PpnSEcU
	 ffnOWQDf+zc5f6g9NC8ilH1ssbnZQnFh17ZyQZHOCT6APV6N20/a8PmREzZQ0P8qx3HPP
	 k4/HSxbihkRriOf9QBh81ICg+IuO1iuGxklKo/d/q4suLFUTUj7CrMfzBv57S7E699vg6
	 QZT7Icb0cNa/LBQ9qF7BXhcCRiiQsg23MxJCL4n43jOlmfXt6QFfeAJo/6ZNuzsgffUdg
	 mfyAQZ/oAZb5yzoa8SFO+pvJGf3GZq6fymIvxsbFk3Y6f1nfmzM/2dtYyt8Cdk2H+sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909180;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LFPoZvXNPoxh0tLDuwkiY1ktu77tv3He5ewnJGJxN6E=;
	b=M7JvwDgfGaSH9YGy4/AwSc9Dzi4lenwRkhw5YKykLp7ASAloxT5avLIdejjrNNvQTKUn
	 E+1Vyjf1A2BzBum8yWYkPY7tbMvXLh12faAVRszKzy/39NahJnSFSAdVLoxyNmvHQu0UZ
	 4AtqMNTXDjo37sp8IcpSAB9YOqFgXhxJxd1N0Y1YClrV04P6Aa9vNaWLwL4Iyf61ohUQO
	 l4Rboa8wxUttCM2s/59GwKXVpSvMZbcTo8aCncfcEQ4IUdKDpEKqc61DM6czgrXruhz8G
	 fJqGzam/7cioCFMgkyb6j/rDDpc579dAaKlLahqpUrA4/ywuJzGG5KG7TR3M3ENtXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O6ttJb2T;
	arc=none smtp.remote-ip=91.218.175.62
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83824606A321
	for <damon@lists.linux.dev>; Sat, 28 Nov 2026 23:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83824606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O6ttJb2T
X-Envelope-To: damon@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=aRZXBTTmpzDOhrQ6Op5lm/+x+oqvei6kYDeT7cwvV3o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909177; v=1; x=1796513977;
 b=O6ttJb2TT45uCjHVEk91k072lwSifXB29svSwDG59kQdDw3VvEMNeKdk/IQLGTZnYZBZ8nWq
 k+17gPZD6OPaq9afO92/s4EyUTWc3tAGb2Bbt9Most6VtlYmYZ3dpmJjZA+QTjxLxiO/r/0x7e+
 l5oHbtPi2BYOXWOvO0olLMg4=
X-Envelope-To: damon@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 77b6fc151041e982;
	Sat, 28 Nov 2026 23:39:37 +0000
X-Mizu-Trace-ID: 77b6fc151041e982
X-Migadu-Flow: FLOW_OUT
Message-ID: <2913d329-5c12-4643-9463-aea18aa44722@linux.dev>
Date: Sun, 29 Nov 2026 07:39:31 +0800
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
Subject: Re: [PATCH v2 24/27] selftests/damon/sysfs.sh: add basic tests for
 admin/reports/
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, damon@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-25-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-25-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On 2026/11/24 23:36, SJ Park wrote:
> Update sysfs.sh DAMON selftest to cover basic file operations for the
> sysfs files under the admin/reports/ directory.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Gave the sysfs.sh selftest a run on a riscv VM with this applied, and
it passed.

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
