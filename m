Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929792;
	b=UVT2WuU6e7IO3t5Z/AL0s8tP5yaguj96a5+u7fKiViIyYUKQQit5NCP6uBG4Pn+L47lq
	 5q+AXEkMRSR3bNdjqgOKHv4SewoGdVV9qX9sV1YbfM+57dpMWpSfUHmgHaG0IsmJ+ZCaT
	 3Jox0zovIBgNmqnmZU2kNmfQ7WG4m7T+vY9KRItWO7eMflVylYcqnefAfeXmjQz/8ecVT
	 fcOy1wWboRbcbSghSK3Xx72rBBUCGWHOgFullxp13DK73ySaCLHCMyuLDeoWZE5N1RNOQ
	 wYIHroOqcfzezUnJ6qAlfDy9nq01iebnYnWyN1EWeACQoMerDunhhkZUOXtARiwkB7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929792;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=AG1UU5/I50RR9TxkqC6Mx7lWC7MGyopjkNiUEbGV8Do=;
	b=qbNEaz9SqHW+Hmv2m2C5d5hWpvxuuzf03YU6+f1lVXZd74LwE6GU0RAEUeGAMwb5g14C
	 YgndAOT3s5+tISPC8FZJ8c4g7vThlbZ3XTCwL4eEkqeC4n77BtUkYxKsEiZbQaOkIzbeR
	 x3DTTELCrMsniKE893CvIBlzS6Sn6kTIpbLbSb4Pw72Vglp4tHTt/QsGp4zAf6Sa1RcsT
	 vWmu3Kiqh9HI0LXo6BMwYGOqYY7qui4gOhGLBNwjti/67nvQoA5McgcYSGjCELar1ImRa
	 JZVlnVsAEK+s8ql64fsfkWkXPDwK1ZuYAZFqO8gy3T0+i2FQVV6bKJsUnmIeqB1rPIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lnu.edu.ua;
	spf=pass smtp.mailfrom=lnu.edu.ua;
	dkim=pass header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=N8nniQVc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.99
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022099.outbound.protection.outlook.com [52.101.66.99])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736DA606A31A
	for <damon@lists.linux.dev>; Tue, 22 Dec 2026 08:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=N8nniQVc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ujhehsSlvmupFsStMv2INdQ+UwZcFz9SkfEPt6ofH5A3EeIRDEq6GYeNJwomvtSWR1DnBBgXcAAt0JTZbZQlSy4AmUdZLaM9b8l6ipV2iO7hZ120TzUddhKQdGO+SFZU7+1HIAdCQR5Kc51LqfcWlGBFzq7C4ypugBVySa5ESb1ISJs+EFKV0gocQ8cLXvAg8YfRu+yWIPkHzwFq6c29HuQs8kZNYH8zUgpkIEXVd/mQOLV34OTDrsasUBqzVQfm10IxlsnFl8ehA/wpEtIvke2m4AbhaD+JPurCxUBbkt84sj4TVimAY9b97mNbHKj3pSmnftpK/9nf+hxmkaV8yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AG1UU5/I50RR9TxkqC6Mx7lWC7MGyopjkNiUEbGV8Do=;
 b=iZu6lyVDteae+I4tU7fhB8kagryubjnJBSiz19DImzq+S2F31lc8cP0o6XsdEs4V+tqncntk2wt+HZeujgPMjlAiDZZnwF/FBJUNJh2aHyccRxz4Ge2GfZDhZxxUYfR8T/7aMT1y4AychZx5EFfohySzFesS627jaaciYFKidBbgyE+U2Zn/8AFUi9HtnXiXWcrKBPxslXyAzSRdkzrL9YNkWnqU4nFLapHmG+KWTsPUk+RWmaGvfmuMLwHkmguiV86xhcUNx/exvc+odxbV0vbDF46lveNarWg7ySyqpuYQte6QT/Z8E3lO2V97y6gTsNEev4ZNEDJ9HR+TV18Jug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lnu.edu.ua; dmarc=pass action=none header.from=lnu.edu.ua;
 dkim=pass header.d=lnu.edu.ua; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lnueduua.onmicrosoft.com; s=selector2-lnueduua-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AG1UU5/I50RR9TxkqC6Mx7lWC7MGyopjkNiUEbGV8Do=;
 b=N8nniQVcrLvZARFvlc7tx5JK9s2Vsn/wGkG+Wh1aeGB//sOdHDRnmzLML66KP+BJwlPZzFH2DlI1tgS/EmbdMZluO7p2b5Qx93AiobX5wNV2LMWx2OptmxpCyCHwUPp6F3LjYVqHop8W+Pd3n4ojWxbums7F4ksxDkHudu1JxTc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lnu.edu.ua;
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4df::17)
 by VI1P190MB0639.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec 2026
 08:56:27 +0000
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d]) by PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:56:27 +0000
From: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
To: sj@kernel.org
Cc: damon@lists.linux.dev
Subject: [PATCH damo 2/3] _damon: restore only modified contexts on commit failure
Date: Tue, 22 Dec 2026 10:55:43 +0200
Message-Id: <20261222085544.12172-3-maksym.shcherba@lnu.edu.ua>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222085544.12172-1-maksym.shcherba@lnu.edu.ua>
References: <20261222085544.12172-1-maksym.shcherba@lnu.edu.ua>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA3PEPF00000864.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6ee) To PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:102:4df::17)
X-Mailing-List: damon@lists.linux.dev
List-Id: <damon.lists.linux.dev>
List-Post: <mailto:damon@lists.linux.dev>
List-Help: <mailto:damon+help@lists.linux.dev>
List-Subscribe: <mailto:damon+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:damon+unsubscribe@lists.linux.dev>
List-Owner: <mailto:damon+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA1P190MB2530:EE_|VI1P190MB0639:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3392152b-6c7e-4b1a-a66d-82c3dad521ab
request-id: 6495246b-4b6c-4b4a-d8e2-08df6009763c
X-MS-Office365-Filtering-Correlation-Id: 6495246b-4b6c-4b4a-d8e2-08df6009763c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|52116014|23010399003|786006|376014|366016|11063799006|56012099006|38350700014|22082099003|18002099003|6133799003|10067099003|261009223027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	i/VnAkJn1crb/E8cRyA3iRXYQnjPClRYA2gptTyzQLgnSTqX6Z/cje/WwubXLdlLhxOSnP4YBp96Yxoikr5qirxAebOj7Fp4GiSgDqtg81Lvha57Rg3944muSiaYLWDxoNmdx4bRiAxmUYG+dcW4VpmtxBrU9/otu+HRdLGENVoXm8CmyYBk/T1QmPM+X+d6Dm4atToiLyr8TBDc5bPElx9+uRbDDrMeZGrQ0T0o4rxNDC3pSexYkTUDJCpmuZt/MaP+cjNIr9hx6Irmaegy+DA31/MXW7bou3pU8XofPJ8bjVjawyBhu7JyBVaAgBZ04Bs2SyBqccDqsnw+PZWU92lRF0dPJuW0BPYBT3CU7gah+IL4yaN/4N0ldaxxJrHSx5+LJPiSscGlxcjeCM5r9P5/DxEoSVyoUzGRgRfslcyWh4h+fyixaHFPunZdC/1CvtUWRtvKETfPBptRVCKzbVjxsAstymt9EmssSr51FzNQfogdKMmPsoXUMiPqE/OgwJ0aCcfdQH1SjY66n4WqVHl2KlhlT+4F8WUtbJGjDQPzfEkLyRCJaABYKlBIbJMHIikMowzPPt54DPx0YujroZp84x942bUKo4tHMt5qBF08TZtNkj+DFKS0lu7fgs1PmxQZL959ASBTVOiV7z5aft7lsRmWEj0n1OHPwxMv/0vXMWeF7Y9dM3zkqSoYXRd5tHvjDEhfsqx6PLSm2vUu9Xk7bLFCR5nrmghNyX7HV6Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(52116014)(23010399003)(786006)(376014)(366016)(11063799006)(56012099006)(38350700014)(22082099003)(18002099003)(6133799003)(10067099003)(261009223027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+ZYjpNTt9dsDUAUl+0GWD4NWiKt+eZ4S/zQQGRrDUBQoyUsLUY3eqF+16c4j?=
 =?us-ascii?Q?45/HVfrz5zCwygUQ8yHNMux6xTRxE/Ob0WbmWIbSeQHKd3WT7Sa74s8aqIse?=
 =?us-ascii?Q?lvtYDlqyh0G0VdrBRQ/AZLZASoCC8LNWT2SqOMvw9strsi2Ymn4dEM0s+UBk?=
 =?us-ascii?Q?hyBPps0lWoMriGiVGzkxYIIJLdiwbSvw4iW80h3eNJzNMi9sHLLbT+wbvV/t?=
 =?us-ascii?Q?wpl0eRiSOYcFWkWDaugjpnPBty5fuCsUC710nFQziUCHs8QZ0Nxztk4vp6UV?=
 =?us-ascii?Q?/74sBE0N8HHhqFzqE0hkvVUcGrSm90LeBAg597wZntBR5cZwaY4pAElaC5JO?=
 =?us-ascii?Q?he7EIOacHYEMWnHUzecbrhPlSdajmdBgkHWJLtemsvhRxFgg7VH64sSHd5H5?=
 =?us-ascii?Q?w83FH+QRGe4w4UgMBuRoArNM3KLEaxjDqhxDLBUfA3uegpPYR6+RweeJYC3+?=
 =?us-ascii?Q?JkV5SsJYapOEp50oC8G4EhpKQf51fM2tmnd0VqFhLM/BRQkp1JzSLuNZveRK?=
 =?us-ascii?Q?MZfL4jvWEAwu9nLT9f1QxIgwsXIEKLCAW14pCLenMmpeNWUfzd/0Pm+UPrYn?=
 =?us-ascii?Q?Dduxrc3LczD6TpD/r1UZVEWcWZI+iBYgWMbvLOS9fUlDN36cVxEY4rHm1TrO?=
 =?us-ascii?Q?Ohszndfp9Jf/1XMuclVmbKLeJ2mDC3wvG8CihltxgWuxD07JatYbVDjvLDXJ?=
 =?us-ascii?Q?q2CiAPAhjvLB40lx6AiKv/C3nTtzy7yb0Rv9MserLKcV0r25A2VblRzOSpOo?=
 =?us-ascii?Q?oT9sqY85YKujEXpYMJr64v78mOYMl0TwsOo42dxWPrE5zh8uUvnikZ07Grhv?=
 =?us-ascii?Q?PKW1f1Sra676AxfE4K3OfkBZQ6IzTuDGUUBr6PEodquBphII5XbKIsrZU0B2?=
 =?us-ascii?Q?qHRi/5G+iAiai+7YRA6wuP4gLPd8jvWCrPp+hWl5C2cw2RFLw0pZb4H4LANB?=
 =?us-ascii?Q?MRXOGmrchaASLIitl8qGZj3QLBE3cQYl/urLjltVg+zk8Zu8/CgU0tubRNaX?=
 =?us-ascii?Q?oSlxhio/+XbGvjamkcm8ySnF6kGKkujPcB5raqLlgw+CR7nifnBAdK6ob86M?=
 =?us-ascii?Q?v1kIy1xjVeTnpGdG2BBywFJFReW5eakhmFTwjn6Gh/HdFBDcXoip7vBqhP9p?=
 =?us-ascii?Q?wERDoEifjmsc87bgqc7fRppI9D6Y68znF7/y78ITaeUSSfIrL9kufb/N8JKw?=
 =?us-ascii?Q?ftDh6+ksabyIsnSGyZntc8rZ+PSC6TA+tTyW/3syRPgV8ZVxkTgJJLxBSnpq?=
 =?us-ascii?Q?QXIY4nKlEb5Ah+DCnTZCntu39B51JSnmg6ZXbCNYzQgBc5Lf1QfhmLkmBKkE?=
 =?us-ascii?Q?3sS+GZCPUSpRz09aEApDBnNqn+lmyvbR5pqRjkDWG0FXBje9U3y1gnNWzggj?=
 =?us-ascii?Q?J3M7zscyIFEowtWisOnl2pt+Bvpm/o0yI7iatPza4Qo1dTohVG+NTD/QcTs9?=
 =?us-ascii?Q?fJ/OmJAkcO6zOOHuvP4PLrxC0r/UgzdEWtXkweLaXpYx5v48oU4havzdCjRG?=
 =?us-ascii?Q?D+e7Ngx7O0SsVeeq+TivOQjG+CMKiWFSOdjxSfXlIUfgyTAq0W92fi+kxZAv?=
 =?us-ascii?Q?FNQKMEwHiLmRKNLvrDEWytDZND6dNPe7EclcqlC7WCS95MJuIl4XYDYwo0KK?=
 =?us-ascii?Q?QUvSkpu3FAwU6LbkDidDiVopDtlOni0HlHJxC0rlWM0nCQtvTvZU2Ea6TPNR?=
 =?us-ascii?Q?iTNjX6CEpk6s2guL4wg73DLIFFr6yQ0vByM1PcL4iD+Zx59ynMccf08+bV+j?=
 =?us-ascii?Q?7HgWtPAma7kG7n+E8KdvV8TPfjFBcd8=3D?=
X-OriginatorOrg: lnu.edu.ua
X-MS-Exchange-CrossTenant-Network-Message-Id: 6495246b-4b6c-4b4a-d8e2-08df6009763c
X-MS-Exchange-CrossTenant-AuthSource: PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:56:26.5398
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 70a28522-969b-451f-bdb2-abfea3aaa5bf
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cMbj1h8fxlw7g63N5Ub79kD2iq2n6l3PvOkMkMJMEZbMgCuQOojjRRK8r5nMQmrMylInZKSwZqnueZ7X67p//sVrS/AF6ZxXi0WIxVqDazs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P190MB0639

When add_vaddr_child_targets() skips a context (e.g., non-vaddr or
fixed-region ops), it returns (False, None).  If another context
triggers a commit that fails, add_commit_vaddr_child_targets()
overwrites the unmodified context's targets with None during rollback.

Track and restore only contexts whose targets were modified.

Fixes: ac1376bffb73 ("_damon: let add_commit_vaddr_child_targets() handle multiple kdamonds and contexts")
Signed-off-by: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
---
 src/_damon.py | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/src/_damon.py b/src/_damon.py
index 88e6ad4b..27dd1010 100644
--- a/src/_damon.py
+++ b/src/_damon.py
@@ -2197,23 +2197,18 @@ def add_vaddr_child_targets(ctx):
     return changes_made, orig_targets
 
 def add_commit_vaddr_child_targets(kdamonds):
-    need_commit = False
-    old_targets_list = []
+    ctx_old_targets = []
     for kd in kdamonds:
         for ctx in kd.contexts:
-            need_commit_, old_targets = add_vaddr_child_targets(ctx)
-            if need_commit_ is True:
-                need_commit = True
-            old_targets_list.append(old_targets)
-    if not need_commit:
+            changes_made, old_targets = add_vaddr_child_targets(ctx)
+            if changes_made:
+                ctx_old_targets.append((ctx, old_targets))
+    if not ctx_old_targets:
         return
     err = commit(kdamonds, commit_targets_only=True)
     if err is not None:
-        idx = 0
-        for kd in kdamonds:
-            for ctx in kd.contexts:
-                ctx.targets = old_targets_list[idx]
-                idx += 1
+        for ctx, old_targets in ctx_old_targets:
+            ctx.targets = old_targets
         return 'commit failed (%s)' % err
 
     return None
-- 
2.34.1

