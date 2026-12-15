Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334690;
	b=vyoZxPtnzUJ1bQoKeR6iaLVbm2R3WuzfY6APawDg7ZYB0e3JMVsIt1yXmESCvO1sOg9B
	 yvhUXE+SeHAUS5p6TdXTqUFgCMwHM/2ZJeXvVTQDx2MEnKUWj5XJ0ucw81bKde4Dp8MGX
	 frunV0Dwmhk/0wZOaWcntU2zAauL6tpIyijXJZ4kDCcUTGLaBGCLhrQI49Vv5CM3Q/xx2
	 of1h4b6IJgkNVQFLj6BVHcYgHGQG5tlQMItsyb/5N2kjti2q0r9ohyU8hrPgmqP6dO8+/
	 rqjrV87TBJPJiVqNb7XQiimy/xQZ8e15f+lf2Dmhdn82+r1R5Ma7/JO8n1x/hK342lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
	b=OONBk1xew6icwDz5IresvzVEHHPFoxiTiD4U4dJWF/6eW1XXhFUVfy56ALVo5OijiDRB
	 MMmJ+exCtu2Ld7qh401SrWRwdISme6s1XhtEOHBBKN7l82tiOs7xqTPdUYeZvPQ4WGg7u
	 AEhdvUKBT0lx1ZNBT2hIwuDAr/WGODmf7FnUQClHbtxUmonQXwMGmTumuYuTLdwPt5DoT
	 OvbJJuUExrLrFuOnxB5zRwVT2+MkCnvvC3HCiaIQlflSPtH6aWxwlbtFxXyfAuGpGEvzz
	 fXeWTWtjOVLqOjsidjqE8Vqc/k+rDH/kn6YHr5w7qFym1Hp1zzNmGvgiocxLRdQS9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRh758Qg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFfhG5qr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8464C606A321
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 11:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8464C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRh758Qg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFfhG5qr
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA4LPO1465274
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 11:38:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GZ5JSvU37l4
	DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=; b=iRh758Qgn9sY3ErzJTdt0PFxEkZ
	XHaYxSAKCq/UdS83q/srEIXUoSubeIb0c9pt0+kzm34kv2xZMd8aA+GjSKsgkgRl
	N1J/ndVN7v5Fq9U2sjK1Zzah/aKLGwcjikTeDons81n6H8f+ee53bxbQ0wwCiJ/v
	khzozS+VRUkz0chtjcNGyh+lXpUEGn85aLR1E+eOakGnnzAHY8vZA8zRihm3jUBM
	VXpWY4SjFdue/jgPFEfhcV1/ZNGD/jFqXdW0ACHxBZfzU9zZkYMp4bCC7aRAFxg0
	OzjP7M//0Em4HQQNiM1cjkLEA8J0g1eRSv9BxPw3BlU4TCa5g923bwW6V4Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41nxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <damon@lists.linux.dev>; Tue, 15 Dec 2026 11:38:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so696006eec.0
        for <damon@lists.linux.dev>; Tue, 15 Dec 2026 03:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334688; x=1797939488; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
        b=OFfhG5qrKv3+H44SAZx5q6kqddvlmfKngD2GcwSJAdjAyl+gK9AkPKIz0aY3crGKJw
         9L0lBqkuAo0jgVY2gUstl3EZVySbF60ELwjy0zFGFZ5XN9ZYySfIAwQ7NXuFnb6nCnFR
         pMxSapwmO0dWZXBhQL5wPrAsMts+relgV55PEVLNwoVv+tQ2VZvMr8JCjA6EfbUqcgPW
         2zKGojMt329xRLA4q28cZw9Uwdr2uZHF7OWTjzzaJlWucPpu6QseZwhI/kGseKr3CQqj
         UtNSS4DGdssFI5nDBLYj5nkUXvPvP4+y4xCC4Og4oz4zy5/wVZOZGv5MKzZbeaYGRswz
         h6NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334688; x=1797939488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
        b=ncN9RNVj6D0DftEVWvGhEXHIMDlaFhD3QdyFkb+lgHP7TtbioeucL17erHt0cRjJmI
         RYVpwMRhf0YsVsEkOhZfShuAiCuWyNCJz8g5FSr3+0mnx0Q1aTDjwm3t1Qlw6mkJh7I+
         vJMleZshP7SrijIRMLh00VrkqYpdMbxXx026/jS53y5TcBzyzphfWXN1jYGVfoON9uww
         sNnhQp5Qvtf7EWvgILPbRfrBp9mAMWuQpPb7cljVz6tj2nT1AVsTCEpfzlF2Vsm7lGUR
         uR1seTJvyxD9bt/L4AbWbRZ2L6R9MSuBhKRWJaAy/lRpCaeK2ESBHC08IEWux/FHxi5f
         SwVg==
X-Gm-Message-State: AB4q+uFCaTtI0G8boFkjqbs+ukC8ZFI2YrXe6w0QPQQ1VIMehVrpCaSr
	DQw4E2fAxNHJCQt/WN6ySDnxMETJ9HW6oEp8hBpkGhf6Y1qlgjOJrMxBxGMsm+1FtZrTLcAWR5Z
	uAw6hm2qCJQLY6RDThQtL2Xl/JW8FX8AuVfPsI7w17Lxhb4lgVfNn1GOUYg==
X-Gm-Gg: AZFdTZd2F10fMT2RA8ZAMU510K5Ae4djKlsIPZn4mLCRQcIXj4dlsnhkmpvH2saxvdH
	vB3mmAHw9IapoQ/LSlme982DdLosATZU0NYflqep15BB6N196BDCx96C0SMNsTHbdgXuk1/uYSD
	bNzfWO0LXkoAD4/CR2gR0KtJoQ3klm//A84Bg0nCeo0ETqhwarXcWKcuSyN0SvH3Dhn6heFq2/v
	6f3Lc7o2d6JL0PSsJaovqqrJcnTq0v/vDkHfWCh7cJb81J3k4L7WhxedXaYQ51VhARFvl2SmvPW
	DOCqSPz4tn4AVB7vwv65HpUR23qlTB0H6FtJMnmmIgv2hS9lcPm7/E8Ny2vj/kWSP2MnLGafPD8
	CQE5Q8MpBHqNE7fT3KZV60IR4c2qaSdVIOK9J55Wy3/qv9NtP+v7LkfOBJnkzpH+n2ixQD+kr2j
	lWP+hapugLJ4Cwz75Wfxgli0nB3D2y4w==
X-Received: by 2002:a05:7300:2d08:b0:386:b429:fe0 with SMTP id 5a478bee46e88-389fc9490e9mr11530525eec.16.1797334686327;
        Tue, 15 Dec 2026 03:38:06 -0800 (PST)
X-Received: by 2002:a05:7300:2d08:b0:386:b429:fe0 with SMTP id 5a478bee46e88-389fc9490e9mr11530306eec.16.1797334683987;
        Tue, 15 Dec 2026 03:38:03 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:38:03 -0800 (PST)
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
Subject: [RFC PATCH 2/2] mm/damon: support migrating to a specific zone with migrate_{hot,cold}
Date: Tue, 15 Dec 2026 03:37:57 -0800
Message-Id: <20261215113757.1239042-3-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2126a0 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=D52ax0ugHhVoEP9dWsUA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 1iyWGhYVNBWZa4WLKC-5k0Jf6CqqfFZo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXwPp4vycpynEm
 2anx3p5d6PlLlpQZcQgdYDB0DIRDuI6au0omy2MtG5Kv89dYsbM+jDc0/tISBSF+htMmbwYa0a6
 kj1qWgYGFYqty2h+gVY1CGkmrAhsIDVDuW5r0w3q/Z9SMBvwrvnoiWlAEnFkyhNrURPkRnQaYUA
 MWw19mmSKy7IZZB98YHpL/ZVUUfqGrG9FRHXsyfNeubmNfDkJcJ2dnrsAnKGIcGO96dWXtRqCj3
 oDjg9Sd5dor3k8QSNhzNog5bAOfKtRsbIph1Jqkh1LibpK25hfWCXSpL9HZWVbAq6IA+VQh9VGv
 0BDj3ZQVccV9EvNC1DvirTiFtZQF5SXbkx+Gkzb7CMNmYmcQoSB4A8V0Y42sRNLITAelZYjHeIh
 Cyn/e5YmhncRiwEkBWnlHSivWlMwGsd/gKlMibe9VUTkiAWiuZikZNlzp3q504SyhgbVeP7X39P
 7r5XUkOcfq+eGrHWC5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX7rjlFcunB6P5
 /KDjmz7NQMeLMyMCX80MIPJmjOTctZ1aVMWu2J7ncJdCn+RDHZrSGlMePeHVBeU66yv2sJc1x9u
 JUynp1f/OC1Ig6q1mO0J+98BkiGpd8g=
X-Proofpoint-GUID: 1iyWGhYVNBWZa4WLKC-5k0Jf6CqqfFZo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046

DAMOS migrate_hot/migrate_cold can steer folios to a target node, but not
to a specific zone within that node. On a single-node system with
ZONE_NORMAL and ZONE_MOVABLE this means the migrate actions cannot be used
to rebalance occupancy between the two zones: migration to the same node
is a no-op, and the destination zone is whatever the gfp mask prefers.

Add a per-scheme target_zone that, for the migrate actions, caps the
destination zone of the migrated folios. It is plumbed down to
migration_target_control::zone_idx, so the pageallocator places the
destination no higher than the requested zone and falls back to lower
zones if needed.

With target_zone set, the operations layer stops treating same-node
migration as a no-op: a folio is skipped only when it is already on the
target node and in the target zone, and migrated otherwise so that it
lands in that zone. This makes intra-node zone balancing expressible as
an ordinary DAMOS scheme (e.g. physical-address scheme over ZONE_NORMAL,
action migrate_cold, target_zone = ZONE_MOVABLE), which is the capability
needed.

The target_zone defaults to DAMOS_NO_TARGET_ZONE (-1), which preserves
the existing behaviour exactly for all current callers and schemes. The
value is passed straight through to migration_target_control::zone_idx,
so a static_assert keeps the two sentinels in sync. It is exposed via
the scheme sysfs directory as a sibling of target_nid.

Signed-off-by: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
---
 include/linux/damon.h    | 11 +++++++++++
 mm/damon/core.c          |  2 ++
 mm/damon/ops-common.c    | 24 ++++++++++++++++--------
 mm/damon/ops-common.h    |  3 ++-
 mm/damon/paddr.c         | 14 +++++++++++---
 mm/damon/sysfs-schemes.c | 28 ++++++++++++++++++++++++++++
 mm/damon/vaddr.c         |  3 ++-
 7 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99f57add0106..9136d496ad6d 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -532,6 +532,7 @@ struct damos_migrate_dests {
  * @wmarks:		Watermarks for automated (in)activation of this scheme.
  * @migrate_dests:	Destination nodes if @action is "migrate_{hot,cold}".
  * @target_nid:		Destination node if @action is "migrate_{hot,cold}".
+ * @target_zone:	Destination zone ceiling if @action is "migrate_{hot,cold}".
  * @stat:		Statistics of this scheme.
  * @max_nr_snapshots:	Upper limit of nr_snapshots stat.
  *
@@ -553,6 +554,12 @@ struct damos_migrate_dests {
  * @target_nid is used to set the migration target node for migrate_hot or
  * migrate_cold actions, and @migrate_dests is unset.
  *
+ * @target_zone optionally caps the destination zone for migrate_hot or
+ * migrate_cold actions: the destination folio is allocated no higher than
+ * this zone of the target node, which allows migrating pages into a specific
+ * sibling zone of the same node. Set to DAMOS_NO_TARGET_ZONE to leave the
+ * destination zone unconstrained (the default).
+ *
  * Before applying the &action to a memory region, &struct damon_operations
  * implementation could check pages of the region and skip &action to respect
  * &struct damos_filter.
@@ -562,6 +569,9 @@ struct damos_migrate_dests {
  * If &max_nr_snapshots is set as non-zero and &stat.nr_snapshots equals or is
  * greater than it, the scheme is deactivated.
  */
+/* @target_zone value meaning "do not constrain the destination zone". */
+#define DAMOS_NO_TARGET_ZONE (-1)
+
 struct damos {
 	struct damos_access_pattern pattern;
 	enum damos_action action;
@@ -571,6 +581,7 @@ struct damos {
 	union {
 		struct {
 			int target_nid;
+			int target_zone;
 			struct damos_migrate_dests migrate_dests;
 		};
 	};
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 47295ac44408..0ac88a5f434b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -789,6 +789,7 @@ struct damos *damon_new_scheme(struct damos_access_pattern *pattern,
 
 	scheme->migrate_dests = (struct damos_migrate_dests){};
 	scheme->target_nid = target_nid;
+	scheme->target_zone = DAMOS_NO_TARGET_ZONE;
 
 	return scheme;
 }
@@ -1581,6 +1582,7 @@ static int damos_commit(struct damos *dst, struct damos *src)
 	if (dst->wmarks.metric != DAMOS_WMARK_NONE)
 		dst->wmarks.activated = activated;
 	dst->target_nid = src->target_nid;
+	dst->target_zone = src->target_zone;
 
 	err = damos_commit_dests(&dst->migrate_dests, &src->migrate_dests);
 	if (err)
diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index 2b5026ae38e8..2330f641de42 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -15,6 +15,12 @@
 #include "../internal.h"
 #include "ops-common.h"
 
+/*
+ * DAMON's "no destination zone" sentinel is passed straight through to
+ * migration_target_control::zone_idx, so the two must agree.
+ */
+static_assert(DAMOS_NO_TARGET_ZONE == MTC_NO_ZONE_CONSTRAINT);
+
 static bool damon_folio_acceptable(struct folio *folio, bool monitor)
 {
 	return folio_test_lru(folio) ||
@@ -417,7 +423,7 @@ bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 
 static unsigned int __damon_migrate_folio_list(
 		struct list_head *migrate_folios, struct pglist_data *pgdat,
-		int target_nid)
+		int target_nid, int zone_idx)
 {
 	unsigned int nr_succeeded = 0;
 	struct migration_target_control mtc = {
@@ -429,10 +435,11 @@ static unsigned int __damon_migrate_folio_list(
 		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
 			__GFP_NOMEMALLOC | GFP_NOWAIT | __GFP_THISNODE,
 		.nid = target_nid,
-		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
+		.zone_idx = zone_idx,
 	};
 
-	if (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE)
+	if (zone_idx == MTC_NO_ZONE_CONSTRAINT &&
+	    (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE))
 		return 0;
 
 	if (list_empty(migrate_folios))
@@ -461,7 +468,7 @@ static void damon_putback_folio_list(struct list_head *folio_list)
 
 static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 						struct pglist_data *pgdat,
-						int target_nid)
+						int target_nid, int zone_idx)
 {
 	unsigned int nr_migrated = 0;
 	struct folio *folio;
@@ -488,7 +495,7 @@ static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 
 	/* Migrate folios selected for migration */
 	nr_migrated += __damon_migrate_folio_list(
-			&migrate_folios, pgdat, target_nid);
+			&migrate_folios, pgdat, target_nid, zone_idx);
 	/*
 	 * Folios that could not be migrated are still in @migrate_folios.  Add
 	 * those back on @folio_list
@@ -505,7 +512,8 @@ static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 	return nr_migrated;
 }
 
-unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid)
+unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid,
+				  int zone_idx)
 {
 	int nid;
 	unsigned long nr_migrated = 0;
@@ -534,13 +542,13 @@ unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid)
 
 		nr_migrated += damon_migrate_folio_list(&node_folio_list,
 							   NODE_DATA(nid),
-							   target_nid);
+							   target_nid, zone_idx);
 		nid = folio_nid(lru_to_folio(folio_list));
 	} while (!list_empty(folio_list));
 
 	nr_migrated += damon_migrate_folio_list(&node_folio_list,
 						   NODE_DATA(nid),
-						   target_nid);
+						   target_nid, zone_idx);
 
 	memalloc_noreclaim_restore(noreclaim_flag);
 
diff --git a/mm/damon/ops-common.h b/mm/damon/ops-common.h
index aabcf09ff501..6e203f4f6961 100644
--- a/mm/damon/ops-common.h
+++ b/mm/damon/ops-common.h
@@ -28,7 +28,8 @@ int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
 			struct damos *s);
 
 bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio);
-unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid);
+unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid,
+				  int zone_idx);
 
 bool damos_ops_has_filter(struct damos *s);
 
diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 4104b8eb76f6..335ef24c9655 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -379,8 +379,15 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		if (folio_nid(folio) == s->target_nid)
-			goto put_folio;
+		if (s->target_zone == DAMOS_NO_TARGET_ZONE) {
+			if (folio_nid(folio) == s->target_nid)
+				goto put_folio;
+		} else {
+			if ((s->target_nid == NUMA_NO_NODE ||
+			     folio_nid(folio) == s->target_nid) &&
+			    folio_zonenum(folio) == s->target_zone)
+				goto put_folio;
+		}
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		node_stat_add_folio(folio, NR_ISOLATED_ANON +
@@ -390,7 +397,8 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
 		folio_put(folio);
 	}
-	applied = damon_migrate_pages(&folio_list, s->target_nid);
+	applied = damon_migrate_pages(&folio_list, s->target_nid,
+				      s->target_zone);
 	cond_resched();
 	s->last_applied = folio;
 	return damon_pa_core_addr(applied * PAGE_SIZE, addr_unit);
diff --git a/mm/damon/sysfs-schemes.c b/mm/damon/sysfs-schemes.c
index b0d07994f6c0..053a53079199 100644
--- a/mm/damon/sysfs-schemes.c
+++ b/mm/damon/sysfs-schemes.c
@@ -2319,6 +2319,7 @@ struct damon_sysfs_scheme {
 	struct damon_sysfs_stats *stats;
 	struct damon_sysfs_scheme_regions *tried_regions;
 	int target_nid;
+	int target_zone;
 	struct damos_sysfs_dests *dests;
 };
 
@@ -2385,6 +2386,7 @@ static struct damon_sysfs_scheme *damon_sysfs_scheme_alloc(
 	scheme->action = action;
 	scheme->apply_interval_us = apply_interval_us;
 	scheme->target_nid = NUMA_NO_NODE;
+	scheme->target_zone = DAMOS_NO_TARGET_ZONE;
 	return scheme;
 }
 
@@ -2704,6 +2706,27 @@ static ssize_t target_nid_store(struct kobject *kobj,
 	return err ? err : count;
 }
 
+static ssize_t target_zone_show(struct kobject *kobj,
+		struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_scheme *scheme = container_of(kobj,
+			struct damon_sysfs_scheme, kobj);
+
+	return sysfs_emit(buf, "%d\n", scheme->target_zone);
+}
+
+static ssize_t target_zone_store(struct kobject *kobj,
+		struct kobj_attribute *attr, const char *buf, size_t count)
+{
+	struct damon_sysfs_scheme *scheme = container_of(kobj,
+			struct damon_sysfs_scheme, kobj);
+	int err = 0;
+
+	err = kstrtoint(buf, 0, &scheme->target_zone);
+
+	return err ? err : count;
+}
+
 static void damon_sysfs_scheme_release(struct kobject *kobj)
 {
 	kfree(container_of(kobj, struct damon_sysfs_scheme, kobj));
@@ -2718,10 +2741,14 @@ static struct kobj_attribute damon_sysfs_scheme_apply_interval_us_attr =
 static struct kobj_attribute damon_sysfs_scheme_target_nid_attr =
 		__ATTR_RW_MODE(target_nid, 0600);
 
+static struct kobj_attribute damon_sysfs_scheme_target_zone_attr =
+		__ATTR_RW_MODE(target_zone, 0600);
+
 static struct attribute *damon_sysfs_scheme_attrs[] = {
 	&damon_sysfs_scheme_action_attr.attr,
 	&damon_sysfs_scheme_apply_interval_us_attr.attr,
 	&damon_sysfs_scheme_target_nid_attr.attr,
+	&damon_sysfs_scheme_target_zone_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_scheme);
@@ -3070,6 +3097,7 @@ static struct damos *damon_sysfs_mk_scheme(
 			sysfs_scheme->target_nid);
 	if (!scheme)
 		return NULL;
+	scheme->target_zone = sysfs_scheme->target_zone;
 
 	err = damos_sysfs_add_quota_score(sysfs_quotas->goals, &scheme->quota);
 	if (err) {
diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 170f77f74e84..0d2aee993bac 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -994,7 +994,8 @@ static unsigned long damos_va_migrate(struct damon_target *target,
 
 	for (int i = 0; i < nr_dests; i++) {
 		nid = use_target_nid ? s->target_nid : dests->node_id_arr[i];
-		applied += damon_migrate_pages(&priv.migration_lists[i], nid);
+		applied += damon_migrate_pages(&priv.migration_lists[i], nid,
+					       DAMOS_NO_TARGET_ZONE);
 		cond_resched();
 	}
 
