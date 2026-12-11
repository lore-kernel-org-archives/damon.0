Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994871;
	b=CqV5FEH+nnRKLSIbO18flcRByRDXJ9CzY7uxk2Jx20y9qrr4MC8XP77CX40uexrcINcq
	 kWCRRUPBRcvCrB9boCHreuoKn+/b8xU4IOZRBoNNzjqtnAwrN5DYd3iUIq/k7IqTSozAR
	 tRPTl6LrK+byDlLcPa/jPg8nYBqZx5O3RtzgvHCR3RviS7nl327/RHO2ALaKAqkvc9GJU
	 YnMHF5Noc7TJpi8W1Rk/Z90ULpZuwMZ3SSJ0pFjarUzdDyQmeTvfCEGN1I96pTSHJCR7E
	 yaEwwwkp4x8UfG1zTywHesL/e62iCJqVpGbZIJmXp+04947FAphm9HblSvZpHgldTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994871;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+UYda3tLGzEkOlL/5+z+ZMishRjhzjZM1p2WEzrv0sM=;
	b=WtMt/LSy7gu8DnZkP2dcjdZgrzMIvXCmqVIeDGb29/rKpm+Tlrb6WZxlhg7Yyfy5Do4S
	 YEO9tki/YHwXBOxDjXC58mgDCIRb1ySWY+kFiWZDKo/DqHwFB/QyvUWgN9Pg8XsIdbDPG
	 egyKPSavCfS1SKE0upzGmD3/uiSMRl0nu4J61iIw2Ztqi02fwbXCu+d+OzdBHDNONb3Kh
	 mKhYOJh19gheOi8u32o93PqyyA/9nEXm5152Ykls6XgJox3Tfq0bvGrV7bh1AMYJrXFLX
	 doX4mkFts5rEjPMHj5KXTGW73qBa4eJLDDHtqAipOFJFHn+bS4PW1YndU5quR1TCC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B5D606A31A
	for <damon@lists.linux.dev>; Fri, 11 Dec 2026 13:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: c6d389acf56411f19a56ed5b684f684d-20261211
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:19bb9288-df39-4ccc-a401-46ce14791956,IP:20,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:19bb9288-df39-4ccc-a401-46ce14791956,IP:20,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:f884db15748dfaf9976a88bd75ed2046,BulkI
	D:261206142458ZEUJ5M5E,BulkQuantity:5,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,D
	KP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c6d389acf56411f19a56ed5b684f684d-20261211
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1049662643; Fri, 11 Dec 2026 21:14:20 +0800
Message-ID: <e5ce8f2e-f484-4f2d-8801-cba2238c88aa@kylinos.cn>
Date: Fri, 11 Dec 2026 21:14:16 +0800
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
Subject: Re: [PATCH] mm/damon/core: fix pid reference leak in
 damon_set_target_pid()
To: SJ Park <sj@kernel.org>, Aveline Noir <jm5905938@gmail.com>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org
References: <20261206183846.86531-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261206183846.86531-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ, Aveline,

Sorry about the late reply, and thank you the review.

On Sun, Dec 6 2026 at 10:38:45 AM -0800, SJ Park wrote:
> Hello Enze,
> 
> On Sun,  6 Dec 2026 14:19:15 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
[...]
> 
> In my humble opinion, however, asking kernel-space callers to use some
> functions with a caution is fine.  I don't feel like the rule is somewhat
> really difficult for callers.  I'm rather concerned if having a guard for
> unexisting issue makes me confused.  If the rule is unclear, we could improve
> the documentations.
> 
> So unless I'm missing something, I'd like to keep the code as-is and improve
> documentations if needed.
> 

Agreed.  The callers can follow the rule without a guard in the code,
and documenting it is a better way.  I'll send a v2 that only adds the
kernel-doc for damon_set_target_pid() shortly.

Thanks,
Enze
