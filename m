Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415874;
	b=4uJxV89QKbhalhtf591t6zlCEeYxNyDxMWVulgfZ9Uh5UaLAKZEjxiFBwMiLs/K08hf9
	 hOKMVxKihjKzPC1HfHzX5vvYZoFjEpZoy+57W7Zy8MDQh7/Si6pFQTkFSAH++wfi31dgt
	 xcxACyIgcSZJatY0Nz2R0b9HwygiEFU031WKNwH5UvKDgay96kGkc1vp4ujtnAD1ND3FX
	 MD1N/5h2LXP5vKv+aASSNYdg3gFjlPKnmXSUkF2l/cqe4w9kT8TkqPFEx34k1630evxYO
	 +3kvJoxtsJ1o91aKtwYx+KrDX1QDA7Ck8C2F//FB7zoUva/L2Hle6i8BlbSv3z7iP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
	b=jUgkuTjBDVSW7we5Zo7TLBHgoeXzq8qAFe8ZIvFtKbqQu401/4Y5tAv0InhuDGs4w1Tu
	 mWvXvj7m8ZEUVpzKHBccdMNy2wD2OJRYhdpknWJeLvBgHOnOAXfy3D7q/g6otgEngc8xR
	 8yt/CVF+RXfFQUI1rt7yihhVUGpoazIgR0uG2sUBkpsvkeLDIqWLy42qh7y+71KNsMj8X
	 pZ0/V8wUfkXdPS2+FLXAewkzjGxFmYq+0GKkMUTGX7t+go2C4Nl2zhZ9S472RdDRACRG/
	 8sgeQcxETC4sNOonJ2hJhbc8jRXSJhysrEV8kS8ktinYX3rJ5vwUQ0FlO+n2XRnZG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BTlfxOrL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B00606A324
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 10:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B00606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BTlfxOrL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qBAm009098
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=; b=fp1qnakrrwTXx68+
	2y7fN77w+1tsY1BBN8MaWRmJSw3LREdLRWq5CoPd7CJ27Qj1UmSazW0HQPK2b9XO
	ioCvAEecIGRKQeJBpMgJswYg8LBUHPr8gAQ+AzfeMtMS7gEUd1DmZGS7p2C7Y7Sb
	xjwS3SCkQ7EbsKXMsrct1bfSHYb+0J+TPufszQTq+qtIHgYge/9SBFcQ0bZTQF1U
	0DRWT1sYlOJpKSYRHH15nmMGesTBBE0Ugq61eFCh1xvb6t+k0wB8eO8BspksIbRK
	d2AvdjEHv0yUlw9jvHDk7+E17kxvKOC9j7Vxlb47sXV1H1W1HMovYP7JSu2FoQQ0
	C+rVzw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0g2x7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 10:11:12 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso36330836d6.0
        for <damon@lists.linux.dev>; Wed, 16 Dec 2026 02:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415871; x=1798020671; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=BTlfxOrLAe/ttToUVubxT/wnxC475vAuzJfBHI5nuXkCp3KLaFP9DoG1RE3vtwmsWd
         AYkmUm78P/DiKfL0hrCPrzvuBnXW8oqDLLqrcfTDE9Tu/Jvz9RlSm+t6HzPBr9Yhk1SX
         eLO0l/EFcPHdyYzsPQp4m3+3lzJ99MUYJnY53kukvZXRkjHZt/NbtF7ZwcNcXZ5DLpki
         tjBkzt09BnR86pKKM5y09S3ZdVMTvfN7AjbFTbK9WFNM8mERwKj61oyg6wPg+xbc5jbI
         vCpYeVl2q06MulXM6qR9l5Q6Ldpl6wuLxJm6fPfsetTdpY4YFsoHu3rwznnG3LE0KCGA
         fMPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415871; x=1798020671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=D7gDnkpL31etVSaVmkspgJUc58RyD0XIIcFZglppT9AG30bEcNmvyIA97YEyhHSvIa
         ko73ZPOSy5o9q//9haMcQ/96V3J1OAeoBFypWKi+w3QpWm49M/Hc9fiOpwR2fmKwv4I0
         +8YHqtWF+hjutaGIEYJPTEuA6GlKxRQrfPKNup52lrGDcZjXA7tvEhoxAVvc+48rxO+Q
         oEBFC2UqZ/VissPGXCXdU4qYXKEMLJ6IhQ82QJxeaTYRhygOsiwOYg7M7gAGOyp60qtd
         QKLjl2lFUVz2aIeSZTNrwLMBpmiPjwAnQy7/6VSzHxZwTkR87nDtLmaTXnPIM+0ICME4
         pjxg==
X-Forwarded-Encrypted: i=1; AL+hErGcC+cuz4q7CryPmnmZOSpZr0ro2ZACz1iAbfPLDk6uqsFhTMtkQmLuswqK3DHvOXkNZ5aAVg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEyrmlCZnfjzQEvF3sRJKTMul3bxWyswcsAbeo/ejzWia4NRooi
	Io023P7PsrGU7Vw6Cpze82qj1Eruj/02CpzhDhr7xvJ6wwf4kLReZ1lhDPUF7FS6jxCJwfhDvpM
	DSPvXufVGlDy4uHwcRFH/oXSrS6GqBUeE4M1RnnahTl8dHk41RcqZCIPCdQ==
X-Gm-Gg: AZFdTZeiHpEAmyElJbi8yndkJJ4TfNsQI+GIV+gXPqeOcOig6OQZgIOfMy4VjW9QfC8
	a4wtRZCFMVS8/tUnyLX1W20N/72kXHbyxOy2sNAahw9hqpjnJQVsjtoLHml0UjoUnHuSgpRcBH2
	5BPTWaf9++kgAVkai4TXo7u+5/KxWlxHa2DyWW/mnOYoBJKBWGmSAvfVV8Mvg620MRGgbGuD2C2
	ulqRyd7OExb6FVPaDKjMtPrdzzD3cXP4MbQNdaAPW0IkHH3pAVz7UzCFWxJKQF9LzksUIT5fUCQ
	cbvRJDR3dbducEehb0LqapfaZnEf5VHwyblblpFkUgvHkla0cOxXT6lFdILDIn8tCBteklMEfyh
	C/xU3KyTCxJKaEyh93gIf8WKiq6bPh6+CIIvvQJ1A7rdACDUzGx0lZYmemNCmxqxa8/+P2Br7kI
	K+r3ovBelg+/HuBw==
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20188261cf.21.1797415871432;
        Wed, 16 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20187821cf.21.1797415870810;
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm1635492a12.15.2026.12.16.02.11.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Message-ID: <0f9ff2a9-d812-418c-a494-348b497e309e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:06 +0200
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
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: Jin Jo <jinjooo0321@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
        linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
        jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
        tatashin@kernel.org, pratyush@kernel.org, linmiaohe@huawei.com,
        nao.horiguchi@gmail.com, osalvador@suse.de, gourry@gourry.net,
        ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com,
        ying.huang@linux.alibaba.com, matthew.brost@intel.com,
        byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org,
        surenb@google.com, brendan.jackman@linux.dev, harry@kernel.org,
        kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
        shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
        weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: QEYeVItvkwmhzrYBhUj14bdX8ToQ0QHQ
X-Proofpoint-GUID: QEYeVItvkwmhzrYBhUj14bdX8ToQ0QHQ
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2263c0 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=qOQG-nqM748sf2GxuccA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX/q9x/vLzTzeF
 /fRKRTjZHCpYP9+Qcp4ZHuUCESiFAPIUK90R55v/maLtXQf+X+s6ocR1kjJU4hrWQRrAlDDraxL
 3LFp9sSScqD+hfwtUXwHMxF2HblT3Sk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXxbqXeKR2OUuZ
 E5QKL9X5DgHLQBRoACYtuoFKtkbTDviYgXAmhwwmJlo+dQr4DH9Ik0MJT5ip4WSRLxVjw3waDYy
 Oxk1CGnUUZJs+Wev/+U4IRVLGjbvxZl7IkRFiVcUvNbKmTEYyHD7bMOcW2PgYvPuivA/oR6BrHA
 vEZCHJpJBOJlzuju95sYL3fOAwPxMZzHspIra/y8AwbVlOIFVnDnKhczXBZehaMEAjrpyQG/KCj
 Xx78xt2H9Ed//4kHEp/X1QD6GBNXh7yKeW6VQiNW4WDRVecZ5x15JdyExZCV2gOgl5N5uuUH22u
 lNNOqFtpa7ZrfI3K/OHlWKsqbs3j2RegUD+liS7Ftwrdvqdr2SgVTyi6YdXepPqaDgs23UdEkE8
 SFbkUnPfUFRh68MFgPTVTkerAEItPmKd9NZfu7PuoIELEBLM5Eht8ugNZA9rqcJXtVgOdNvE8Ay
 pUGz09mVoUgaqUHGXmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

Hi Jin,

On 12/15/2026 5:11 PM, Jin Jo wrote:
> Hi Georgi,
> 
>> Figure out if "ceiling" the right exposed semantic, or should it be an
>> exact target that fails rather than falls back
> 
> I think an exact target would be more appropriate for the
> ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
> ZONE_NORMAL and the migration succeeds, we incur the cost of copying
> the folio within the same zone. With an exact target, if allocation
> in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Thanks! This is a good argument.

> Is there a DAMOS use case where falling back to a zone below
> target_zone would be useful?

Probably not. I will take your suggestion.

BR,
Georgi
