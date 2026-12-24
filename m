Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.142
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798142081;
	b=Gfb6n9BZenLwW7gwIMxD+FxSnRAeoo8VZybSE4Pv4uz/qb+M242m5k9zmpr2SPLymWBJ
	 Zi9rOWpNV+MCgb4GDhHvDz2xKl4lGjEK+gZTfEGUZSw4g5TL9RPxrZjY6AQgGvgJw3hzf
	 DKmPKVbQclNf94vTeJlF6sUJsfh24sk4Aif6SrDO5yVSYLLZ0ADq1bxuyHljZqRh3FdCi
	 2Dk1hIHZ6lg49AhrhGJObHRw3Pz9D7mu9qmH8luretFohfnzYkJJed1sE0cAUFPrYN7EL
	 y+1RQ2sAtSO2sSVufqPaBUKYKMjoSNgiopmH5BY9qmbHpTTD1SbXgnPkigZcJDeCGWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142081;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CDtRRHwMdNz10wbZC3jQHg2MGtz3+7V7SAe6GC8rteQ=;
	b=3k/tR1mtrChDFU09e2UlQvbX5hbvTVUtjnPD2FKFvrGTCRA2j3YVB8+2RXL0/9bWRebJ
	 DUCy3owBHra/iQ2Ouu9IvWV8KIr+N1A9b1NLeWa18/rONBJqQqUGIKAdNhUbUFL+WGOsL
	 Sg3XZ71EVwmZngVfSnxeCDg1fuxZ38bOmPGz2gZIjWDExt85EPcr6+na/lmx4y99wnMT4
	 6gqRCD/cQb/9qOokgxUqxTZuvtZqZw/6p/lBd7uLKOY29rq1MEHeri3kSp1tyk7TqJbuv
	 c4lfzGson1payJZbq7ewLcuCZncNcsCiNHrFMVWEi8C1aEMxHay1b80JzycAUs+0wSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lnu.edu.ua;
	spf=pass smtp.mailfrom=lnu.edu.ua;
	dkim=pass header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b="WtGjhJ6/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.142
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020142.outbound.protection.outlook.com [52.101.69.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC52606A31A
	for <damon@lists.linux.dev>; Thu, 24 Dec 2026 19:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=WtGjhJ6/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oIqcmn8JxE8FAARzYSVCMe0Efq0xmcTITpOSAij7fPj4yW7p34haLWHcK9SyxnNs96bCmzYLobpTs/jFQbOWrwN5/Igh3jwckdUmiHz//S8KgjfSM6oFk/rjV+m8mbEU2lEvKa6y8RAoxJ4lnNAmJ1zqkOmymdTc+76qweGVQ0+2dwKvO2LZIN+9XH7BsdsF8DL66babc332MAZvSkrBW6usGGbn4FEeEhgmCmCKe50aKEh9adldhliDBNcgQ2vN5hx3XlT5YaT8NFDWRCSRZ68eiix5gOdKmTnqE6a4URkAL8sGLHOiW5sSZgkJECvnCP/qIGAF4X4LMLA76yuogA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CDtRRHwMdNz10wbZC3jQHg2MGtz3+7V7SAe6GC8rteQ=;
 b=EsxS3/OB2wt77nK6Vn+27WXQE/4Fw7E6tFouowEth3Q4mWstqr2SYuh/pJaG1xwtXgHQU5eLUKEfu8jp6pSzvgEE1Btj9nD8hIxIID7fOaiRJcBK7c8wV029hM1HfRoXQIRmMecw8x4IHfutT1gASDdR7t8sipYSYgQ08SAaFecphMhvUNfFaq2hoDR1g6yTdbLS7rHjKlwhA1MkT72ew7Pu4ONViqZ4LH8UNbicqWxfHcY9/a30yci94VUswoHlmoK+1smoJzOjVLPRXKl6LIw8bCVy7rgCMTMeRrz9lklyScNhnERVO0Ci4EaAICb1jSHGRZH+RPFVXG+d4xd6rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lnu.edu.ua; dmarc=pass action=none header.from=lnu.edu.ua;
 dkim=pass header.d=lnu.edu.ua; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lnueduua.onmicrosoft.com; s=selector2-lnueduua-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CDtRRHwMdNz10wbZC3jQHg2MGtz3+7V7SAe6GC8rteQ=;
 b=WtGjhJ6/jF6tIEUnfrXO2vCMs9ESFSCqKHs4ZF2+QEYpBVXU9/x9xwUUiz10UqrmFtTM5etlVaSLplKsjcgXqAo073P2bE4ve8Kk+x0CR/1X+fJdK3BAY6YWuxesQKxyaPFVb20G2EH0sEbpR9wEhtXhG9MwCpJ9AbjCE2VeFgY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lnu.edu.ua;
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4df::17)
 by AS8P190MB1111.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 19:54:37 +0000
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d]) by PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 19:54:37 +0000
From: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
To: sj@kernel.org
Cc: damon@lists.linux.dev
Subject: [PATCH damo] damo_report_{access,attrs}: avoid duplicate fmt_records() call
Date: Thu, 24 Dec 2026 21:54:15 +0200
Message-Id: <20261224195415.10166-1-maksym.shcherba@lnu.edu.ua>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA0P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::13) To PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PA1P190MB2530:EE_|AS8P190MB1111:EE_
X-MS-PublicTrafficType: Email
client-request-id: 639cbfff-359c-4d11-8745-083f87d31bcb
request-id: 113bb214-8f11-4250-e62e-08df61f7bd78
X-MS-Office365-Filtering-Correlation-Id: 113bb214-8f11-4250-e62e-08df61f7bd78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|261223233116899003|366016|1800799024|786006|52116014|376014|18002099003|38350700014|10067099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	1MS4xHA/pk/PdyHcEdnYih6rGfMku/yN8Cb/f6MCvVzhC9Vk4qVk4iDcdyvIqbqqW60Jm7W3L94d5sqy1ehDEwja73jCOw8BON4wEr2fha8NWNGWtNcgpERaJ4wY4KzRU5xJkmz1jvxfKtuotBzFpoWGmd0AV+rXaHPqhL6uKRgOmBG/JQcAuoVNviL8st+C561ouRWz9jp0rLldTKp3ceQvg+Dl0/i5H+ef1DJ4sX5MSdO9ebXyJynxlGnCnZr0fffmi8j4l7zAzQAJLII36VqqqHSC8QURsCP3COWTZhZcNXnVZoSLdgaSTWdXsavKH8Hh7Al+YrKPZ8U8XMpwPGBGefLWajtt/656guNTwUYf5VhtHL1/mD2q42trpHWBbqwOVBcWf4cSIAqhKp2XBjK2CMlEI9uQdQ30H4vIYysXDTNrsrbmT0Dcn6wx6+bwuGxIDtxeI6RulnydiFBJnd/8Dt+2GioKjx7Fwxvh8pk1dOCsqvdjasSk20jVGtGigAzS+sDKVMsrw98DgQGHmz4StA7ruT/ct7DUOKv5Lx6BgOw+7h1XmaUPIi7n7X3YGuxat+WU7ctPFXz1vYaY0QQq2ylT/Bf0VWnh9hRDclwT1AkgKy5Lfmz6YzrwjFwBNgk/7QMukWobslt+/16gqkFqeUL8AGo3l2VbEq1hl1vbG8kf/Ltvo9f/lZkz3441w6WCItDsiy3lmV1KzavkZu9IwU+O+MIiPM+JsB0AI1E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(261223233116899003)(366016)(1800799024)(786006)(52116014)(376014)(18002099003)(38350700014)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HcY9SxmvbN1Nxdn23f0hRNrbgVRmjXCKS5zxaY9Y5FzbIY1nFHUcQPorXm0q?=
 =?us-ascii?Q?1risBGlVnpl41tEZRgGqckRac4DtR5PtkEKhy4YwcBK+r65BgSTFMsK76AD2?=
 =?us-ascii?Q?p49qMwmi4m5pWI/8irarGBbMlBfcjf9fnRMuOK2WgW3wLB2K/YtbfFGSC/2n?=
 =?us-ascii?Q?1lVx0ge0U/RSQ6MwE1mcqozrD/wr2JlX2UwIQhLEBZruwYE01bBxQX9FpBtm?=
 =?us-ascii?Q?ZifmcHO3aZD4wpMGAHsfgtnHNQFRP1/KjlOdAkvU3fuiKzEMJpE0mwyQH/cS?=
 =?us-ascii?Q?S0p1jx9JNqJlx+AgKSVLYKo/ubuWOCE0Cd6oKSzkRNg0vyCshKql6uforGxb?=
 =?us-ascii?Q?CqrvVReH49Lcg6ewjBd29bw9X5YcwZtbF+Cteu3QfJoVuyf9WMOzTxIdBsRC?=
 =?us-ascii?Q?VobpphUDnJaifchnKLdLu/8cfAoSu2l4WKx/I5UDsHMjqEWiCgJOEJmV/sFO?=
 =?us-ascii?Q?VyO6Y6IDfpFt8K+2bvKzaHF8XTgzcGjwqGKOy7QcHz81pnUtWYVR6CqZiEud?=
 =?us-ascii?Q?xnHpgtLK0qgFe4aDvj5ygMEP/33PIUFg7BMxsnYM+LIF354HkAwDwJ0Q3C5m?=
 =?us-ascii?Q?OmJe81vuHQFGPigGh85eHpVZLnr6KHVZipjKz2mpPRDRslKTpBIofmJYCkha?=
 =?us-ascii?Q?otKyjiG/YcgvJxp9ciUEdJGgrGjDg1tv4NSqClXg2tSqeldF32vVickUVC1T?=
 =?us-ascii?Q?hNJQzyPBpUDsOcKP+5w7sYaIj/Enxj8RSPgAaAybpT7JhPGrNmPXl3MvNG4D?=
 =?us-ascii?Q?QrQGB1MzvfBML0eBVOdhh0Nweh4lQ2+kTGDNqOy/kXftexE2I8mk3dPpI5E9?=
 =?us-ascii?Q?RYdDCbWaD+PdJBRtnZyVpJ+c+h6NRZleyMk6VONRmfjniA1V2c5hDw7XFDrZ?=
 =?us-ascii?Q?hdZqktsFLunYTkV8MNY6Osvpt6P08deJCx+J7mUyQsPbdsUKBUSpYtPKj7J/?=
 =?us-ascii?Q?M/xkVpzA52ZqcSmUyj76oXHidn38Ct+w7TVGuxXdf+KpIF++WA5jRCGs7HuC?=
 =?us-ascii?Q?IWcze2EQgKNXjkxgx1I0FP2XYjGr5je2bXmORzNmGTwu66fV/KC7GCorZeBK?=
 =?us-ascii?Q?Z2eW4t7USOc4j60zl4OxudX4fXzfCqBzckCfdlTqJtiWiXQTVHJEY0rDKEWN?=
 =?us-ascii?Q?VJ7uHEpE82nHrMf1AW/mvkVBqxxIhfZHhx+8kh3SsAEpdP4fH7RiSpGYxO90?=
 =?us-ascii?Q?mnLm6epu/2SUkpjWpVWz1stPv7CKBPbU0KcSBgjuUmANbYMxCZjUD3kB+Vo4?=
 =?us-ascii?Q?jX7mYgxAt49KI/nRkBA/gdBzyW/DNfbPft29KezMXbeqTdXMfrguWKmfW+Mb?=
 =?us-ascii?Q?yTIsvOzLpun6Quce3bXRjqAaNERs5oLmLPuyY0mA4wBa5a7OSgbc8AGSpHN7?=
 =?us-ascii?Q?OydnDkOthV8VsVk0pPd4L5Ppeg7soRbl/W02qUnnczPLFnGKjxjkTbl5OKnJ?=
 =?us-ascii?Q?bZnwxyKgavbZfdSzGOP1fV/xuW1dEQtKcJcsvgk3uBcsjVyy7K+V1bpI9EqT?=
 =?us-ascii?Q?bmw+fM7PkKviHjL8LJLsUPmC6ANAUigUsHd9bl/MZLFLEU8xcitJrBMbuWGP?=
 =?us-ascii?Q?BlMXdYiU2DygBcT8ihhiGF2hGCksxWLY4rre/ayW5+PwiO13uBnBalYfeKCu?=
 =?us-ascii?Q?g+drzZiBb3MVKUASOIwUvB1AZU0fQ89b8L+pw7CykG2armnS9mYkuTDesOHm?=
 =?us-ascii?Q?qIHAQse5hU+oJBTis65dce3XGo5O9ZqvrgJO1ex3exfVNHTnTROu5T09t6qO?=
 =?us-ascii?Q?2QU8Ym04kqVTMurSoZAR5STLhCRRInw=3D?=
X-OriginatorOrg: lnu.edu.ua
X-MS-Exchange-CrossTenant-Network-Message-Id: 113bb214-8f11-4250-e62e-08df61f7bd78
X-MS-Exchange-CrossTenant-AuthSource: PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:54:37.4728
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 70a28522-969b-451f-bdb2-abfea3aaa5bf
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ysIHhRIAUHG6IIKFn+zRZ3Lt/SEwxzDLrRMsZTJp98WObSsjiyfsE9ZghGVO/m6yKtddcwG3GgyDlM7ENAzTEPLu6pZtE02x0N2/ALnjDjQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P190MB1111

When 'dont_use_pager' is False, pr_records() computes
'to_show = fmt_records(...)', ignores it, and calls fmt_records() a
second time when passing it to _damo_print.pr_with_pager_if_needed().

Reuse 'to_show' instead of calling fmt_records() twice.

An AI assistant helped spot the duplicate occurrence in
damo_report_attrs.py, draft this commit message, and run tests; I
reviewed and verified the change.

Signed-off-by: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
---
 src/damo_report_access.py | 2 +-
 src/damo_report_attrs.py  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/src/damo_report_access.py b/src/damo_report_access.py
index 409a13cf..8c8af247 100644
--- a/src/damo_report_access.py
+++ b/src/damo_report_access.py
@@ -1171,7 +1171,7 @@ def pr_records(fmt, records, dont_use_pager):
         if dont_use_pager:
             print(to_show)
         else:
-            _damo_print.pr_with_pager_if_needed(fmt_records(fmt, records))
+            _damo_print.pr_with_pager_if_needed(to_show)
 
 class ReportFormat:
     sort_regions_by = None
diff --git a/src/damo_report_attrs.py b/src/damo_report_attrs.py
index 5f46fc13..2b49dc2e 100644
--- a/src/damo_report_attrs.py
+++ b/src/damo_report_attrs.py
@@ -908,7 +908,7 @@ def pr_records(fmt, damo_records, dont_use_pager):
         if dont_use_pager:
             print(to_show)
         else:
-            _damo_print.pr_with_pager_if_needed(fmt_records(fmt, damo_records))
+            _damo_print.pr_with_pager_if_needed(to_show)
 
 class ReportFormat:
     sort_regions_by = None
-- 
2.34.1

