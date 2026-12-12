Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064991;
	b=taKlqt+4GB1NIP+UQIitQbrvwH6QywEF7CWBi8XJX4eZ1vOSUomWxa+J1Mkt1Rj3R7tU
	 G5BQc5bYexses0n68sn6X4BMcx3WUc3MQPuQjWDF+I+9O1UJfv2/5dIoUY0MVkaEtkgEg
	 /YCwyRwJswZbBx+Y4akn5DxRP561lrA2m98j0PsfJdSiYFNehpnv/ZTRzFMpJfrIUbX94
	 yxP2lhsUmUapzE0Gd3yo6EEinTat3tqQPTyErOrpvIPueS53LAAGus8h1ISLHlNNeB2rI
	 2W6ApldErzHVkPCR9nD6PDgW1fli6P3kri/Tf/OrK/DAXYi+x7LraRsM6Qy1lkQ4t8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064991;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KvrLImb6iVGQ35tyuEi5qX+sM9fPhIJQR9lIA6bLgL4=;
	b=TqCyCKAJzeVQKEcn1GYTSIc9ya3Byo1+8IpoWrO0tiElYS+wBFBacF2oYy3mvQIknh3b
	 Wn+BLjtHBvoF+fqiLp0f3IXuExmR8OlK8bYNpYnuflFAJnh2nstLg8al/YibI7zkkhiDL
	 5MiQtZyLuAJsH0K4FNCc8VRECsfPWTRHXHu5qy+25PlRA7faAVCElXgpqTRrL93f5DisT
	 j2oKO7GjEEJqhI4fdbPVmtSTGix15PccGqyz6fFRhZmlHEwYQjYoUV3TOfIdQKqhBQWUC
	 ApCPjLJ7fRLbgVTmMwHbWYRMkmqwhpDhny05OyyBaubTXROV4GMBFGt3odoIrIXJ/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B02606A31A
	for <damon@lists.linux.dev>; Sat, 12 Dec 2026 08:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 08b340b2f60811f19a56ed5b684f684d-20261212
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_7B, HR_CTT_TXT
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_LANG
	HR_MAILER_MTBG, HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER
	HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS
	HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a5cf8fe7-828d-4cbb-afa5-711bdd57def7,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:a5cf8fe7-828d-4cbb-afa5-711bdd57def7,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:fca683372d577228934e61451525537c,BulkI
	D:261211214339KHTSX9SK,BulkQuantity:3,SF:17|19|38|66|78|81|82|83|102|127|1
	53|865|898|1209,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:n
	il,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 08b340b2f60811f19a56ed5b684f684d-20261212
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1206918624; Sat, 12 Dec 2026 16:42:59 +0800
Message-ID: <e9769c1c-a05c-459f-923e-f3e8f78748e0@kylinos.cn>
Date: Sat, 12 Dec 2026 16:42:56 +0800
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
Subject: Re: [PATCH v2] mm/damon/core: add kernel-doc for
 damon_set_target_pid()
To: SJ Park <sj@kernel.org>, Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, jm5905938@gmail.com, damon@lists.linux.dev,
 linux-mm@kvack.org
References: <20261211161045.95446-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261211161045.95446-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On Fri, Dec 11 2026 at 8:10:44 AM -0800, SJ Park wrote:
> On Fri, 11 Dec 2026 21:37:50 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
[...]
> 
> I think you posted this too early.  Please give time to people for adding any
> comments after you shared your next version posting plan, from the next time.

Thanks for the review and the note on timing.  I'll keep that in mind.

Thanks,
Enze
