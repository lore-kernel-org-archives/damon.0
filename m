Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314436;
	b=mDI1bhvZSPhoTscTK+SbCFhs9IyxHSXjDV5e1J1FkSVVOMQ0EttM2e4M2P+NL6BbctbG
	 AhRvgg8CpkAf8SSaGyVE/y3v/DQ6F3xSeOXRFzTz2wNodRC/Dd2/wM/M0o1FrmY6n9H+0
	 UcuxWUrJzYkx3ekO9WjokbCcBoR2jpSNlpCLe7l7ENjS65bDMiIzPLBgud5NnlGYAuGOL
	 NFIr9UWZMbBE/NVCym5A+6mSY+SJwmgKFa+M+5neF9Kb1ZhWUNbXHDh+KJBXn7BFmPN3Z
	 1ZBntNf8XstcXdhqpjnj75yREnsbTUr1G7NmFitVRttAvNd5kAl4zrldB9re2J8RzZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314436;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5srQXPpLC7OFyxjg7sBGE/fNb/ygfa+WSKb8E+V2t0k=;
	b=TQcExRWPAgMosWauN6jGGq2Cjau30E9Fi0q6ierl/fvuyMPXeR/PJAfnh4TJMto3no0v
	 V5W3wjFglkK0vw5Pk5B22PTvfkK5linVr+aA3MQ5ph1PXLp2vmn2OofzpQYejKBwvz7w/
	 dNFACUbhGde3Bx+mvwZnqDVdkdX5ND5gQOQ/qAZQSUcIiITZb+Nwqi3bwA1xbJAqLXT8s
	 qsCwGMslw0p/nBBcEEETSxGGzQybb12YrgFP2s3FftI5C44kf0yzowHT1osRF7xbJy1Db
	 9/efyl2A32+WBhAoxs17r6t92uUlwo0jFcie4PG1drnKcZPrNrzhcdyvETQeJd1t7rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC65606A322
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 06:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cea28a3af84c11f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:0ab14a20-e4a4-4db2-9044-a192281ab319,IP:20,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:0ab14a20-e4a4-4db2-9044-a192281ab319,IP:20,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:3f6184a4de48b9ee1ced9e372eb5b641,BulkI
	D:261214162157I1KUAZH2,BulkQuantity:3,SF:17|19|64|66|78|80|81|82|83|102|12
	7|136|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,Fi
	le:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cea28a3af84c11f19a56ed5b684f684d-20261215
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1580475538; Tue, 15 Dec 2026 14:00:19 +0800
Message-ID: <cefeb412-c814-453c-946f-2b0674f74168@kylinos.cn>
Date: Tue, 15 Dec 2026 13:59:56 +0800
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
Subject: Re: [PATCH v2 0/2] selftests/damon: add support for 32-bit systems
To: SJ Park <sj@kernel.org>
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org
References: <20261214152522.97165-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261214152522.97165-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On Mon, Dec 14 2026 at 7:25:21 AM -0800, SJ Park wrote:
> On Mon, 14 Dec 2026 16:15:29 +0800 Enze Li <lienze@kylinos.cn> wrote:
[...]
> 
> As I also commented on v2, please share the revision plan first and wait for
> additional comments before posting a new version, from the next time.
> 
[...]

Noted.  From next time, I'll reply to all comments and share my revision
plan in the previous thread, and give others, say, a day or two to add
comments before posting a new version.

Thanks,
Enze
