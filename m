Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334682;
	b=Gvb+9mZXiqT7hTH3XNA/4JzUldiYVD6riyNFgJ4UsFL49M/9x+EZABQoezF9WJXoUeit
	 EbZvhzGEvasPLLtKl8uDDlNU2nhCuRYRVDvJQVJtvs2/IJ+iC2QK3uReKqVQSitHVhsZT
	 godY/nDHeHL5ttirH0jVmWDGaP5s2StV2JwLAnWuW7AGXrWAlJBNHtN+J3R7c4TRskCY9
	 O+emxUFj83nCOWT5xQ/SypmhATA26ZBJ/Q2/njqPQTbfBvKoYgY0bzDQqfoVcjICq5iGP
	 UKH/aaoeTl8hsilUqHvkwU7qDumz5g8qp6HwFbZDnXB+ksXafQgzPp2fAOdvcx1fi+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
	b=yT3iR/jzEYxhfKpIVuWwgEhUtYYxzNb2I6Ra/4jDU8LnengXmo18u0w7/JY84F822QMq
	 kOym5uxMBU3x0UWYJ2v0vKAm1uLibTeceHap36+MSING/NfUZ6Vr/cCE/9iK09Kd5tmua
	 UKhigx2g/DU9hyMGUpv6FtC2buCGaSpgvdXDaM9XB4LQxfK2bbvcW2It7kezas7eH9sSe
	 6NgFp24qaNZQUqdd4TJOB+4wBay9XX74MkH9lEdQaWVh4xsA5DqGpKIbgEUgio1GqeezJ
	 T7oljH9dTXnd4Qnu8tVDhnN2toR0b4ouOGsu5Anvg+WjTxKG8AWgZDA4SaQO4W664tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LoeHuEOk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JAXVJdc7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFEC606A321
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 11:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFEC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LoeHuEOk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JAXVJdc7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Nw0K3215851
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 11:38:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=eBwPQZLu8l89bV3UpUXexx
	mh/fbam1cDZ73c7IzkJ5M=; b=LoeHuEOkPMgoePs1KZ90kHMtSaIvcLy6eeNip5
	I7ts7B29iMF3EUwPbX7t1QaPMbewPVS7WEf6Edimv3/KW7XyXujYPWzjfmLR4ran
	NJJuTfmP++q854tTzSLDYZqUbAcQtsX1kj/N2dcPc72TqLSAxay7ldZ+JvfL9FUC
	ji9W3xyGnkDoC1O1ujzco3vX9tyE6KS3Z9PhOwCvPPAQeT08kmpnUSv69xWRGm7w
	w4pmg0XN66tiYyxH3Ofn8+aNK7F/D14LxV6FS9N40T7ZVcCNgYZP/F8E9HS63fb3
	IxOR8fT+XdbmEyniH13hZ42RPpxuNrSXlVEq0H1e9n+ZUMJw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gu33g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 11:38:01 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a486ff73aso726228eec.0
        for <damon@lists.linux.dev>; Tue, 15 Dec 2026 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334681; x=1797939481; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
        b=JAXVJdc7rNoFLz9NwEktbX4fuQncONazYxBGVRHhEZvtPM7h4PR5rPWqNaN+zNfioZ
         HPK391pMEjpXXMog1WUxMW0CgMvnVrBBvDHwKU6x417maDv6u3bXYAkMqllV7AqgN74u
         PpRgv4ifG1UMIEZTe3SnymR1z8oJupyN11uQxfhUwQw9iNo69xNuNf3c4ZSwKiptf8fV
         qnbTI+rUb9aXuSoCnr6oTIAaH8I1yvrg/K1Ewbfom2DHMk0AoMt16Pag6lCLCwgHCylE
         rQ3XU2pkB38fWZHo6yP6ZLH685qn64e+oj7ytBtcBQl6hCSkNLXuZGb+IDajnYtusN3H
         Ky7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334681; x=1797939481;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
        b=g4In93WWSkmRIMzBMWLtH9TVFY+eILjfQVzhFvVGsBbQzAd/0B/5VCAADl0qcs39ZB
         /USVY2Cdu2CgmFpqY3udXoPcQVgx17Mym139R8ephRhNaNGdZBvFsZqAJO2vWfgHeVdm
         9CCVjucYY222sCzqzZHc1DJ390iEbmo3cJauRNfEuxeIS1EICqdK2Yswh8W0KLypAQOI
         CaIPUIln/nL5thALmrR9ws6ljgA6MqIL3lnlcMF2/WL8DIHfpRhd58nJYto8MUhQTEnn
         pT9a0CmkaGF8gn3JYLFfe+JoieS+u4gh2dB6sI3SFbfRy+/T8cmrIV3bZBEKPRqBml+i
         j94Q==
X-Gm-Message-State: AB4q+uEYE389uMKLwSvnWyboAvB5IJJqaOYUMhdnp9XGRwc3RqoEs4OA
	aIbjIk3bWeWUUqNILqdkKVM/+DjcGuNvfLtX/grBoWSP3bf/8mZQsuz93m73ikPxPg66Mx/KLpF
	mqax9I04sTzvJBk9mKNzt8LDqoL4MqYLtj4sQYJfKagn+Qb7aeodHMZ6Y8A==
X-Gm-Gg: AZFdTZdpP5wdKedA2tzEClusFN/TeGtoLblDAHkBv0ghJnMLLuRWSgAYtwLd4OKzrSq
	fp1MrEiuWw9H3ybcKUpc7mvcqjCnb0uyX+Mluda+HexPhtCWnDgg2HEorDADb5WP3vz2rLt/WZo
	j+H4vKCVayqy7nBmllfyuvA3c+S4Y0khBtdn828OjCeGzkB9ttspAKWAgs9C5zNBbwhtxjqKVxg
	taF1XDIJbN7B3fjgQDmlEJ6J1k1/2qK3a3g8tkmCYGdsPqIcLj6KVPpjzg9mPbp4m5ughLXLK3f
	65DkLuhf5iVFb5XXu2IOqLs08+UCGnX5VkcLSul3Edwbnx3Txsz8O5CrpCFf/b7E8nRx4L9dPOH
	L0kMKI//8SEVAHjXK9qXXylssZsxcbzFXSbEC4MotbwvMqdr8BJdAhGWv2LgybixHxK6SVfZ3Yx
	py7hrp/4QzoalEdinY31liQxylaSOrpg==
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389fc7ffc2emr11747084eec.5.1797334680601;
        Tue, 15 Dec 2026 03:38:00 -0800 (PST)
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389fc7ffc2emr11746932eec.5.1797334679858;
        Tue, 15 Dec 2026 03:37:59 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:37:59 -0800 (PST)
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
To: sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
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
        obabatun@quicinc.com, georgi.djakov@oss.qualcomm.com,
        djakov@kernel.org
Subject: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within a node
Date: Tue, 15 Dec 2026 03:37:55 -0800
Message-Id: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX2wf84A6JVJsU
 AJkLBRAaXHy58QB8mOLfnRufVDy2ySLCTo/afAFsoYJaB83sy/GK89qeCsj9VynJo55fxvNpuBa
 ec+jPLMh0NdeSabvx5zWOE618XQCJ2s=
X-Proofpoint-ORIG-GUID: e-3uAhsB2JCm5G17p5KZ-ALyK4nyFFB_
X-Proofpoint-GUID: e-3uAhsB2JCm5G17p5KZ-ALyK4nyFFB_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXxnuoJWGUebBl
 q41mscW6UVG8HV4tspGYI38ElF9Xzu1RkbQc6hMO2yKR4nsytKd6mSuEpv9GIBg6rA7KgyY/+SQ
 avHBOjGZ/3LNJ2dZqZ39/rl/+xHWn41HRMPEP0aaJcV1amIr5awnD+/P2PsuFWvNpLxjU0BVyHJ
 EXGnIpqCzsWlVFcHmo5bEMfpjXU9IPmScbSH8lMTAZMq37OmOY25xTX95vCLGJ0FKvfQIxA77B2
 +dVn/kSfSOW6DwsrluXj1N3MiOzYY8tJ31zbQ6Shp9E7Ogd2F8iocxrnIBFE9f4CicabtJt8ItB
 rIyWblw1UjMWNA1EBMCQf0uT/Tdetee+id1evSBan+QvJHEP7wuj2t2Ld31QiWhD/hwj6mN2WVz
 7Iqem6flLShH9nnJByC5nSZ5h0BGxn4/jXARUwdUWTC0lKaxs1xEBIWGMt3cjAT8MZTCOWpeZ8q
 USgsQFUKtlrnMf17VHw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b212699 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7c2DSRdwlPQIyOYFp0kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
specific zone of a node, so that occupancy can be rebalanced between
sibling zones of the same node under a user-defined policy.


Motivation

On single-memory-node systems that use ZONE_MOVABLE for power management
(e.g. phones and other embedded devices that offline and online memory
blocks to save power), a hotremove+hotadd cycle leaves the zones of the
node badly balanced. Offlining migrates the movable pages down into
ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
movable zone comes back almost empty while ZONE_NORMAL stays full of the
displaced anonymous pages. Allocation requests that must come from
ZONE_NORMAL then run into reclaim even though there is plenty of free
memory one zone over.

Nothing corrects this automatically - the page allocator fills zones in a
fixed order and kcompactd only compacts within a zone, never across zones.

This RFC adds a generic "migrate into zone X" capability driven by DAMON
policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
capability as the existing node-to-node mechanism cannot express an
intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
of the same node).

Patch 1 adds migration_target_control::zone_idx, a ceiling on the
destination zone of a migration. alloc_migration_target() reselects the
gfp zone bits so gfp_zone() yields the requested zone; the allocator 
still falls back to lower zones if the ceiling zone is full.

Patch 2 adds a per-scheme target_zone for the migrate actions, plumbed
down to zone_idx. With it set, the operations layer no longer treats
same-node migration as a no-op: a folio is skipped only when it is
already on the target node AND in the target zone, and migrated
otherwise. This makes intra-node zone balancing an ordinary DAMOS scheme
(e.g. a paddr scheme over ZONE_NORMAL, action migrate_cold,
target_zone = ZONE_MOVABLE). Exposed via sysfs next to target_nid;
defaults to DAMOS_NO_TARGET_ZONE (-1).

TODO:
- Document target_zone (ABI + admin-guide), add sysfs selftest
- The vaddr path not wired yet — only paddr migrate supports target_zone;
  vaddr weighted multi-dest path stays node-only
- Figure out if "ceiling" the right exposed semantic, or should it be an
  exact target that fails rather than falls back
- Check if a NUMA_NO_NODE target_nid combined with a zone target (migrate
  within each page's own node to a given zone) is worth supporting
- NUMA_NO_NODE + zone target (migrate within each page's own node to a
  zone) is not supported yet
- hugetlb - the patch1 zone constraint doesn't apply to the hugetlb
  allocation branch, which is fine for the anon use case for now

Georgi Djakov (2):
  mm/migrate: allow migration target allocation to be capped at a zone
  mm/damon: support migrating to a specific zone with migrate_{hot,cold}

 include/linux/damon.h    | 11 +++++++++++
 mm/damon/core.c          |  2 ++
 mm/damon/ops-common.c    | 23 ++++++++++++++++-------
 mm/damon/ops-common.h    |  3 ++-
 mm/damon/paddr.c         | 14 +++++++++++---
 mm/damon/sysfs-schemes.c | 28 ++++++++++++++++++++++++++++
 mm/damon/vaddr.c         |  3 ++-
 mm/gup.c                 |  1 +
 mm/internal.h            |  3 +++
 mm/memfd_luo.c           |  1 +
 mm/memory-failure.c      |  1 +
 mm/memory_hotplug.c      |  1 +
 mm/mempolicy.c           |  1 +
 mm/migrate.c             | 33 ++++++++++++++++++++++++++++++---
 mm/page_alloc.c          |  1 +
 mm/vmscan.c              |  1 +
 16 files changed, 112 insertions(+), 15 deletions(-)

