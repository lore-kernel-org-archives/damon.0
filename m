Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419762;
	b=QLoBMIK/Q1IkgQxYHEojA/Cz4BmItSrbcc+MkJmhFyRMpIxcc/Iu3ST9xzWxgRJwzETK
	 nigKtm1KDG3MTxrVIffxffhZlOXqCYUZkA7r+00V9QQKv32t5gajjjQ1IaJNoaKEnnT91
	 23sLeW4NWpehCs1K6ze4t62w+cE5CUzEIC+1KPSGmHR0UVfgrxH0Ynwv/b0V/uonPmpvt
	 0LJKGPGvXIBnvLcZdgI+Ztk9tYUW0ZOCKr25Ws4Ur5zVQCkaRQUpc6DOHzy1Zw1edci+7
	 KtGtAW9u5TY6X89cQVPJocyy+uBQxuCGflx5eWSoXLuEbCJQerOn8mGHcxFrDNaakuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
	b=CAD71DRbxXIFMqzALdzfd7/OHr2NbUolaa22lWAdL+Hy7hURbW5nftP3PW4h+UwUdSWS
	 vDe4tTp3E3C5xW/8Zsp98CTmtRdJFCgtgZI+9wBXC4j4Gs3z+hpp1i+ybBdPLdfi5VZX/
	 dWXJDFFrxEvEduWRHsk7/rZX9o8mAU6F4NWO5swC1MxhVUe1qgTH2gDBzpuBKN1koF6Gw
	 psWxwmGEAdFBAWSR1WL1YOezQNb4rq07UKAExHiBS6Zs+vGQ0m/ORyNIPjfvRRZ9RrZ7M
	 S/jdCbe+U9x+CJ8dcLrDoXSC1djw80F/QYldQNlGs/dkLfhqFtVPFcrAZWHRVCUE5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bp3126d3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A54606A31F
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 11:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bp3126d3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qE1w009136
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 11:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=; b=ekxjbUDG10sFMvG+
	s8oexUDe2dEwU3vZaa9/EmZXrD03V8e13/Sqk6nycxRLZWUMzasKIYjM7BRTQPbK
	Dgyv1eBCYHSy2bx/R1kNB8yXfpZxQPEK10C3C/tHxU9I1yffewC2Ns5MDAA0JVPr
	NVsy4TZMas9D5PHg5cQteEnhbeLVLAjMHp+Kd+3tje+jlfIfQ1twt9WzDDd9Qma/
	3mbuba2NBtAgACs6f0lF30VDPaidtEwITJJTOekYAMiGZlXQhUtYAu8+JT9+ZwsD
	R4LCo8vmWH43r6J8R4RDAXeCEjeF60MUFWDjl3NmseNKx2TaimoAXQrq/145eDrM
	hc7RjQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gefk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <damon@lists.linux.dev>; Wed, 16 Dec 2026 11:16:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so316963685a.1
        for <damon@lists.linux.dev>; Wed, 16 Dec 2026 03:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419760; x=1798024560; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=bp3126d3mXNb2GAHDahh3T3B/4ZOE/E06W1Rdz6Y/LiPX7nPCULMOIVWjURmAK6jRW
         kg2QkupH04fXotFV2e2lhLDstXh7zcgHSmoN3SlEjjASMgOvDs5ockdeSUELqqFjkOOn
         iFskz/PVwDbFXhwk15QR5cZE/bE56CiRTxqTNfYAneUIkaUJ5gcxpFIMfEJQ2UowPMbH
         adjJqRhe706ALmAzk9tDoFwPtbBZYKWj4vs0ExKyuiOIeG1o1Ogj2eNpUruL4HjZ/Vdm
         hufK3dYK8BKuJ/x5qXND7r2zO6Q7wR+CaaYDfNWDbveRkev5C0sswvQ0DOZ2Q5O2v6G+
         AY2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419760; x=1798024560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=17+eLZOo65WMd8M17LEes99vH+r720lDxctP6ThuktI9019+eEBykAMB+EONsBsgSi
         rvulW901LS2EorsLgTk41VXxZ22dpbGf/LD2jMY/9rZFnBcc+W3GTKrSBwVUOt7eiGKd
         Q5o26Fz5i3tS8qTgq4ba8YyO+u8i5R4FpQxHuJV1d4nJB/D2Oe7oSbNVT/j78NI8vBkx
         kuJZn67Wg1/8MkaG3fn0SdqNVjRkhfr8K8wx4ToneaaCTMzgrIZGj+oJN5egUcU2QLCi
         JGyoeby0zuFuu9/cYzEQNLWaabEKCcZxHaP5Mp8ZiZv4pTnZDrnZFYUL4EcqxsL9ERO5
         KU/g==
X-Forwarded-Encrypted: i=1; AL+hErHtr6tBCwUPHyekQL/6JSmxakceLT1p+i6lXupoZhfFN48T8aPtjRsn69eEHWu1jZDectcLOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFdqrPw3wANN5sIFg06GqccuzqrQgeIgH/tV+s+iuEksleNOY9x
	bNtJ1oH2kf8Y9vUD7E8uNSzUctO9x1FfscWZXRlJO2Mv7iMv9MBC/th4a2SjtaNexd1z1LIdCZf
	zjBpqaV1t8iism5052rvJaavMY0RTuxMCPJPhE1n39b6nwExnFTtSMRlm4w==
X-Gm-Gg: AZFdTZcXkSogIPsvWofr/xmsjXaYOW+Dx8xEM3fJCCB0VE+O7Fz/f9BgGvhgXHLeIOe
	3ZyGNGVs/VlEhQjkbJVeqMahwVV2ydjVNmdZCgIdyrrt3SNxYvnsK51NaTKS//yhIKomu+JFuqB
	BjN5FzeQPwI30w6NxLQeo1qvIttoho9++ThmdaIEMoAWE6PZxhb1lZbR7yTGmzIuvJ6cOgP5T4L
	G40p5TBhRpjo/3YVUHyvea6iwsHquZpWXdd9BUiMstg2UrI61Ssq9l7UWgeHWXHRNVijaoqBHQa
	Etm9g5+xfXryJBp5Rt+9F9aWNICAkBjXqn01dg6PWncsFHBF9c+eIBJspepz5f7vI+KTkm4cuT5
	xDTYSym80Qe1U1V9YJb/baH1bOY2idH1RupHt5iFy9NYbgdlgZ2RKJXqTwcGpfySEbv7aKMj+WC
	bJyWdkOWjC0BU75g==
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39539141cf.52.1797419759560;
        Wed, 16 Dec 2026 03:15:59 -0800 (PST)
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39538751cf.52.1797419758976;
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm69789266b.78.2026.12.16.03.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Message-ID: <159fcd5c-df8f-469e-97f1-be8abaf26a3e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:15:55 +0200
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
To: SJ Park <sj@kernel.org>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org,
        david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, peterx@redhat.com,
        liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
        mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org,
        linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de,
        gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com,
        rakie.kim@sk.com, ying.huang@linux.alibaba.com,
        matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
        hannes@cmpxchg.org, surenb@google.com, brendan.jackman@linux.dev,
        harry@kernel.org, kasong@tencent.com, baohua@kernel.org,
        qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com,
        yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215151851.84985-1-sj@kernel.org>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215151851.84985-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: kmQCaVpAfGBCW5X5HvhVAyOUGmxW2B6l
X-Proofpoint-GUID: kmQCaVpAfGBCW5X5HvhVAyOUGmxW2B6l
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2272f0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=lAoUk9JokLukCJM4c90A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfXwY58zXnzVOUt
 wRBfNsPj63RALe4iWnIdD0DSPHD3VzDpUFPblu3BKdLDMA/wl1164Fw+98XrdROgt1L2GmddE99
 45DGuZ9imLQitwh5Adobatt+HNas+6M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX9wYlScwpxSI3
 6OI1yfSVZalenw7uYBAGK6cCzZO0JbRAn9v/V/Mrhl+KiiP1qR3ede2hakwaZApp5KpqRoqwzlz
 d20UfRDPKYYNvwC8WkPf/Thk3ESoq2m7aS4V49Nrhz4XVEFS7NIXk+EnWCk9bjkesvO1jpZUF1g
 0v/oM42kMf0VJL0eyjU5bzqa5u2kgUnTkMx2PkrtfQAfweteqKdHVLufhcNm2dR04wRHcMJ5g80
 9QuyfGLPSrpfsrCxprZBAOupV8JyP8Wo5LCS/YmxTmhklROn2BjLXwx709WMpHnpSZ3s81T2LFS
 Nuwlpv8pZ1fuxCk1biDu7NDiYfZ7X1iNvZpnFLFSTAqHN8LqGK/1Tzl/vVXtVFvhCd28jjGhUsK
 8jeBbjP4C7sRCtj2BYbDZiPQb346Rb97gqFmwymrqfKLAEcSZLfzJtCTCo14GudhGItCAEFCX8x
 AnpTngkP83PKYQJiF0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

Hello SJ,

On 12/15/2026 5:18 PM, SJ Park wrote:
> Hello Georgi,
> 
> On Tue, 15 Dec 2026 03:37:55 -0800 Georgi Djakov <georgi.djakov@oss.qualcomm.com> wrote:
> 
>> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
>> specific zone of a node, so that occupancy can be rebalanced between
>> sibling zones of the same node under a user-defined policy.
>>
>>
>> Motivation
>>
>> On single-memory-node systems that use ZONE_MOVABLE for power management
>> (e.g. phones and other embedded devices that offline and online memory
>> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
>> node badly balanced. Offlining migrates the movable pages down into
>> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
>> movable zone comes back almost empty while ZONE_NORMAL stays full of the
>> displaced anonymous pages. Allocation requests that must come from
>> ZONE_NORMAL then run into reclaim even though there is plenty of free
>> memory one zone over.
> 
> Thank you for sharing this interesting motivation.
> 
>>
>> Nothing corrects this automatically - the page allocator fills zones in a
>> fixed order and kcompactd only compacts within a zone, never across zones.
>>
>> This RFC adds a generic "migrate into zone X" capability driven by DAMON
>> policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
>> capability as the existing node-to-node mechanism cannot express an
>> intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
>> of the same node).
> 
> I will let MIGRATION developers to comment about the migration side change.
> 
> DAMON side change looks good and reasonable to me.

Thank you for looking into this!

> 
> [...]
>> TODO:
> 
> It would be nice and helpful if you could share measurements of the benefits
> that you can get from this change.

Sure, i can do it.

> 
>> - Document target_zone (ABI + admin-guide), add sysfs selftest
> 
> Thank you for calling these out.  I wouldn't mark these as strict blockers.  It
> is fine to document ad add tests later, in my opinion.  Especially selftest
> could be added later.
> 
>> - The vaddr path not wired yet — only paddr migrate supports target_zone;
>>   vaddr weighted multi-dest path stays node-only
> 
> It is ok to have some DAMON features that not supported on specific operation
> set.  We don't ask all operation sets to support all the features.
> 
> Hence, if you have no plan to use this feature with vaddr, I wouldn't mind
> keeping it unsupported on vaddr.

Thanks for responding to all my questions!

BR,
Georgi
