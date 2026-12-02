Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202733;
	b=SxIE3ct+tZWBUI36fsqnxgxEUPwul/NEgJz25KETfVyPgxGhqvkjm8IR+sJ2McKPCZ+a
	 nPD9ddRmiJdpsJ38LLLVRFrCrRh1D5Lmzcf+lAqKy2OWkt8+CPz6OUIHNu4ujt6B5McYG
	 5gQJ04iPYocY/CVmfpyl62idCdrhhYqMgLNP21kTY6eHMpS72WyL8S9IJwQRrgO5apeYK
	 Fxg2JrT9NSDNQ3c461pKUVsijDP20ECENvwlKeU52cIeliTCk+Ae8Fm4s/XB4XIrLIBOd
	 AxNoqVSzf/kFQanr1R+dZuc4W2mBTBX7b0A4yZxuXU+iK/WHum8YGLeo5u55OWTOh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202733;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kHpiD6qYJ2QS3K3eAVFbXtuIGh8OVzUGPUxo3ukPQfc=;
	b=XAvX6NiwXGHeztRDeNX6MYfdQzGYqQ8WsdgLdsX/qjoIdaLv9G9R7npu7k0DqFJwcEYk
	 +3MP3Ksniik0IJOFo/Re9QpZvLC8U2lLzZsnw2qfuQOyqmfPQPQLchc7hDAQOR0n4f6Vp
	 BkzRRKP/BVx7ivc6b1yHZboWpWSxIg11S0CdL/3cMCY8NOYkJjUlHFuujyyKocye8DgBY
	 VqI54OO3/H5Kehwrq9jTpqPwc/Nl0Z5+DnG9kOOQVfTD3aPg1WJ3djz2szxIZ0uLjyJAU
	 +8Sc/Qk+qU7V4ce6/jc3XmWXkSrVNqr3q4NmBU6n/UYJsF9P1bplj4pXkuO8mmRi74g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD49606A329
	for <damon@lists.linux.dev>; Wed,  2 Dec 2026 09:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD49606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6f27a3aeee3011f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:960ad006-654e-4c8a-bb6c-0211804285b4,IP:10,
	URL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:960ad006-654e-4c8a-bb6c-0211804285b4,IP:10,UR
	L:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:d9899abf7fac105b50c951c20137b95b,BulkI
	D:261202171206YPWWFIXA,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:11|95|82|1
	,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:
	NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULN,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6f27a3aeee3011f19a56ed5b684f684d-20261202
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1083385828; Wed, 02 Dec 2026 17:12:01 +0800
Message-ID: <b3c2c706-03fc-4f10-9a71-4afb213d0901@kylinos.cn>
Date: Wed, 2 Dec 2026 17:11:48 +0800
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
Subject: Re: [PATCH 3/7] mm/damon/vaddr: implement sz_filter_passed for
 migrate_{hot,cold} action
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-4-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-4-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On 11/30/26 03:14, SJ Park wrote:
> Support of DAMOS ops filter and sz_filter_passed support is up to each
> operation set.  DAMON_VADDR supports both for only damos_stat action.
> It intentionally does not support those for madvise-based actions
> because applying filters could make it unnecessarily complicated and
> expensive.  The vaddr implementation of migrate_{hot,cold} action does
> support DAMOS ops filters but sz_filter_passed.  There is no real reason
> to not support sz_filter_passed.  Add the support.
> 
> Pass the sz_filter_passed pointer to the filter applying logic and
> accumulate the number.
> 
> Closes: https://sashiko.dev/#/bug/linux-986e8b64-8e65-4e32-970f-4d3ebdf8206e
> Signed-off-by: SJ Park <sj@kernel.org>

I tested this with a tiny test program that just allocates 512MB and
loops:

  # ./m512 &
  # damo start $(pidof m512) --damos_action migrate_cold 0 --damos_filter allow anon
  # damo report damon

Wihtout this patch:

            statistics
                tried 533 times (22.106 GiB)
                applied 0 times (0 B)
                0 B passed filters
                quota exceeded 0 times
                0 B
                tried 44 snapshots (max 0)

With this patch applied:

            statistics
                tried 4,304 times (178.858 GiB)
                applied 0 times (0 B)
                178.033 GiB passed filters
                quota exceeded 0 times
                178.033 GiB
                tried 356 snapshots (max 0)

Thanks for fixing this.  LGTM!

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
