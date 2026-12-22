Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929771;
	b=j1yyuQpmx++t8wBZKQO9mZxmsdFztELqtGpuw2Yn+Bd3/JVlzRJ6dUUJeVPYOqGFdxBc
	 3bfx5zvtkHoe72w9EKcXxQXkOuWzyO7CosKLyQ9XqwPnqMdI3HVlQ39Mm4m9XBLsgs6sB
	 DVtealLU8Q1zPDXVtE9JvyAVRAWGlJE91GWt1W+YluJoXZUMRzTsOnGN7tJvXUIf5Td59
	 iHJML6jrIRIXkQHx1yUvbADrQf4jCDFh+vA5BbcZowDaUe5Icnz7YtVYs8iKN2OJhRWLI
	 J4fHBrUuIahWkonpTko4SP8OC+G+G3lmvsHHHHKR/yAQqLxRjub1GH6YiGuSElIFv0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929771;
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
	bh=9j81YkwvyUigwHecJOvN3t2uZ+BHLuaFpOeWTpd3988=;
	b=AV9ajXUJb3Tf6H+tvdtAfsUe9OHBQw4rogGCGCHBC+Q8nJ/X+CP/zW2IzLkdvlVw0L/g
	 hCh/XyBSoaj9ptjjrHBMadl0Ab7zrBbFNRry4+QJYelk27KIC/mSehAnZhK0YddAjTc38
	 wppmyc5usKZBW/GGU1eka+QeTcMTm2tfEe6xK96qMEmQwoi6sH0nU4pAjmoVjp6Ko/ToK
	 0TVRpqaGkqhpIhxUAzD32I7fIwyuozXbkJfrG23wO/vNK1mKZK0L6qhho/7/z3KHBkBSt
	 AzKJK1bmE8MnV/QURPyM+5Xbp8VsQZOeS2z9HKYjJ1LXrfoyeK4LFpZDWAYpDeuAjfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lnu.edu.ua;
	spf=pass smtp.mailfrom=lnu.edu.ua;
	dkim=pass header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b="C1cEOq/H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.76
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023076.outbound.protection.outlook.com [40.107.162.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3CF606A31A
	for <damon@lists.linux.dev>; Tue, 22 Dec 2026 08:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=C1cEOq/H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lEjOX7YlyVqv8z1j6rLrA2XOGB/BNGfrIyL60l8Sgyy1oyhCZdp+WZkf1iU1bI8g6Wpeq5/uytUygf+E6D+akkAV07DhT1cWQsL+5sp2m+DqVxblztF2fRvyRIWGPuOktH3oWzjeO9lJhkxLWzFTRO5LjnVsrGZY4pBO6z+Hxy77LmFUKhkn9ZsIavymY2ynvZPIWCdJVNKrnqYzRWMSsm2QmxVEPW1CVXZLIkLYu6a+bcDcJi8mKN/GA6rmSk1SNmUTQkzhQtgTOoyo/o9ekDvspgymTB998/htPFs7oNCF2uzR5bv2TQOTXTMcXXWaq06mp5d4B/nQdbjgzlF9UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9j81YkwvyUigwHecJOvN3t2uZ+BHLuaFpOeWTpd3988=;
 b=ICR0bmZHhX6Ei05mM94lcmi+31jBsevgRYykMZTSlDZi7/MYTQLjLxu5QQUwAvzs1sfmyg65UL6wwGJaOy9Oa748OacD1dw97qVzSIkShi90gOrrokPpN2EZYgLFjhPwnMqKIgTUQF7/CX12gzcfY/UBwW638kCYC43FA4XdRWup0ShH8o6FdkNOA5Amre856AhI1YUewlLLtVJ4Ae3PXMLJ7XQzYJi9BPYahpLHQVp0PyesKjLdKfgTs2FW68JObL9rWDFSMCRkklD42nwkeU9CdWoCMI4/mXQJ5Ik1X6Vo+Jx+irl9gyyGF08vx1Ydz5mOZ348zqdak+PgUVYpPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lnu.edu.ua; dmarc=pass action=none header.from=lnu.edu.ua;
 dkim=pass header.d=lnu.edu.ua; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lnueduua.onmicrosoft.com; s=selector2-lnueduua-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9j81YkwvyUigwHecJOvN3t2uZ+BHLuaFpOeWTpd3988=;
 b=C1cEOq/HTqqY1N0j/5qnlZzYAMlsPVnhG5rquiM8knyuIhW5gfpLLV1gfjkmvIt2X+NH23nKFoAYbVD17LeSz7zN82PefYbfAZQmFb30oGKgqgIh+X9OrqJ//iryGF0Re5XIjR0p2B7B9tzuZMd0U2sXNaQGBcxPWV5tYs1DZzo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lnu.edu.ua;
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4df::17)
 by DU4P190MB2150.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec 2026
 08:56:06 +0000
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d]) by PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:56:06 +0000
From: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
To: sj@kernel.org
Cc: damon@lists.linux.dev
Subject: [PATCH damo 0/3] _damon: fix multi-context bugs in add_commit_vaddr_child_targets()
Date: Tue, 22 Dec 2026 10:55:41 +0200
Message-Id: <20261222085544.12172-1-maksym.shcherba@lnu.edu.ua>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: PA1P190MB2530:EE_|DU4P190MB2150:EE_
X-MS-PublicTrafficType: Email
client-request-id: c53befc9-115d-4e58-a4ba-3044789f4383
request-id: 056c4676-d701-4975-c57d-08df60096a3d
X-MS-Office365-Filtering-Correlation-Id: 056c4676-d701-4975-c57d-08df60096a3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|23010399003|786006|52116014|376014|366016|11063799006|5023799004|56012099006|38350700014|18002099003|10067099003|261022105027099003|261009223027099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	FVeMesY8aIJMMz84YqKm46WwJwa/p0ItTX0wtpARancyRIaUix/6rA7EKF9zgQqx60A67eT3yumGYfssP0MYf43qJaohbkFwEQKfliTfkMZgiTETDY5KZBMywQcA+V2Q69QN7V2I//+qfYxgqkLyd0Fao+/O2EgUSDZCdxjZ3HlkT/VGCNyLUJBsbOqozLHKNCW0JHPlGuMHqbp272PUsx33AsqRvSERRy2lXJf6WPeKnIXVAs30VnhCwcAXhgCTmgOTnRkH4CWspqX2WjsSihClHxcRI1MikytSbHa2Z2Zx8bWN2jeTuYD3gparUMoyYm1NQV2vTcknW7qcMPAA4FKbnDBfnVBdeKDe+QdscpE5Me9HtL6LmZ8zF1z/3WySNn0Lzx0K5XjTM7j1bcrnFox9Bfa6oZpZQoYHhjLx6aHkznYfACtqZleAGRD4sNqvisiKMdeP5RRY5/wddur5cScr85ed87morXcdHYQKERjE/fNtgKx6KMynDqLgAHILcSAoB+1Tz3rRUYIGj2abY81jgWarOJ5Iqa0KBP4MZkAjU5yekj+9aavKTya3bANThyW4JVK5E3r5PZmoqm7PoQJfAZWDmK5KmS3HaO/Yf9w9YZ0aG9yQfkFfLIYGFmWw3VjehCuq3tB5xeoT6/gHoC3KhcQIfXerP8sc2R39ETwuFfHjOTnsUVlgxhS6TIhqqvEF/+LZzcW4X3ImWVGqXg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(23010399003)(786006)(52116014)(376014)(366016)(11063799006)(5023799004)(56012099006)(38350700014)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FTi+L9R9DUY9ea2PTVJKzVYDRsXm5rGyUqAi4BA92iY46WXkUwmTxCpNyhLN?=
 =?us-ascii?Q?1buDJtDU6yF6bVZTpZFN0luCxiShF0Ei5Y0hJszoVsYPsW1PzJ1NQLkWJzLh?=
 =?us-ascii?Q?snRheJjpfFQfJXXGMeKlGWEFkdJ+jtlw6JuswuSAyF110Q30J9V8ru+jSHBp?=
 =?us-ascii?Q?dUDpx/J+yTh9q4mvqyaTVm05llHoby24abp12BBGOxkbzaCbDwIC+xRpZcXy?=
 =?us-ascii?Q?7MGMgNalGaYWlRUky8nktHJvvxLYmgah1zR1ZJuxofPX385sEUnEwA3XgTSE?=
 =?us-ascii?Q?vaIFZ4MQQDhbVrfj+e2rAWWe+SGlG5Z6g7BNF03AxpZ3nm3D9H+kvdcG1OpK?=
 =?us-ascii?Q?/4LjmqYtLNw0BXc+VLYJJPee9P6TTItTgZdrRkIOv3b2Om2Fkex5tT1Tsnq5?=
 =?us-ascii?Q?A8/Uid3RIaA17Xw0sAAZSRBfpaXBVkmbevhNnq3whSKkkCMacIPlYx4OcEkE?=
 =?us-ascii?Q?3RHdqbsYLY03JhaKxlg+h2vNM4+s3Y2DpzKG6GPM5dLN9X4DBqtnQ4tYuUtB?=
 =?us-ascii?Q?BWqQfEVjfzs9SFHA2YelXKouw/hyhOCwnHNi4zezyiS9YJE6NnL4wI7t+CZD?=
 =?us-ascii?Q?7ZMTwXe4/78ZtD4ljQEfbpSFof1djpZJy2rWlaug192sGBsy8Sl4tdCyvId6?=
 =?us-ascii?Q?9hM73MX9wmSnQf83NJtFxsfGha5u8zO8kWb8YtYX/moqkw5gZC6kEkJeIrAy?=
 =?us-ascii?Q?qxgdLUMddn1MEKiYQ24M2+Z0IJh23Yp/FsjLJSsNObxYS0CuH2FpHoZhKmac?=
 =?us-ascii?Q?LgjIuE7ljRRGmuMrWqEnMW9P1PVaxMptyL+4/k7tnv7K35qUGDrYdYwHgxhA?=
 =?us-ascii?Q?ndPowAxVPc6wbr6McSFAWGENlS418MvK8h3oOhuz+SCgFdHSeYjv30skjZ4d?=
 =?us-ascii?Q?NrYTM1hZqHaT2W66n+YAqN5NsyglULrs/gM0cioEqpr4fdIEQzk/AOIFi35w?=
 =?us-ascii?Q?n14NQgE4xmF5nkzXHdEw5fFadrwL0oVY75+9nD32g2MsGnXMpZnteNAMokzP?=
 =?us-ascii?Q?Q/O4DH134Y3CHQONUhSLvZKb93hOYcEDXSYyOiCv/YBmCLj5b9M+CCwo9Ell?=
 =?us-ascii?Q?nXnPniDD9mGPAQTPWLeIjWEeG2ynX8Cz6EdnnDHPQ/dVvb+7P1hNj5aFNnbf?=
 =?us-ascii?Q?AuEbJKLtPkjWN/253V6KtlPhOB2eDmmxsN32Qcx1xA9QaCpDM5WtjgCPJICA?=
 =?us-ascii?Q?J3brIVoTZUlpKhgY/xV89QVwSAxCXQ+O6yyQP/3Ut6yA/+ztFY3DZJpePlTp?=
 =?us-ascii?Q?phTIWI3JPtPGLcFYuKYb+VSRhvlab1TYp63PLtWQLFUM7/5supBTilf27K8d?=
 =?us-ascii?Q?gL5txDmeveA9NdeWVUUHUc6Mv+FMQ6qtOJzF1hBnel4jDwoQ9lwoZv9jDY7g?=
 =?us-ascii?Q?QXX/hTM6LXe/1MxXWHe/9cekenasgOWjr24VuEdAq2No7Hs5GMCAIE9VKaK3?=
 =?us-ascii?Q?KdVmjlwC4fTOfJsB2vQipC7adxUL97JYVTvT4NWWN6tXOCTijhgwqrhyGgE/?=
 =?us-ascii?Q?ZVIWoLldNVzVJC+dR4VB+a4UVK+ORlCk9qDfv6uvMq7RAebo69bkUg0W+Vf1?=
 =?us-ascii?Q?vl5cAE286mZ+nGvDhQPB5fpOr4PArZa2jCYuiG3BJ1m5WVeL+9dej8llpJln?=
 =?us-ascii?Q?HXJvn/CCBGtD8tdWIWmkiQmG9YGS6hyjYHUIMU+v/kkFSgGH655ZIPZiZCIT?=
 =?us-ascii?Q?cdUEjkcXlfU3wvpDdZ3tiYqW0ZflefBwuM9uL22tJwChwTAPqujzFJ4bbbcn?=
 =?us-ascii?Q?EpQC5FuZP0xCit6gqx0ailgPUj9u/EQ=3D?=
X-OriginatorOrg: lnu.edu.ua
X-MS-Exchange-CrossTenant-Network-Message-Id: 056c4676-d701-4975-c57d-08df60096a3d
X-MS-Exchange-CrossTenant-AuthSource: PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:56:06.6530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 70a28522-969b-451f-bdb2-abfea3aaa5bf
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Zzj+t+vZagP21P7sMP2vRpcjkae42P/afZonfGC23cAS+rXC1F8qlDr7F7V2cKDbff5HXOGBfsDD9BGkdPkf6IlFU/oh3d3kFKspr7h2ZA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P190MB2150

This series fixes two multi-kdamond/multi-context bugs in
_damon.add_commit_vaddr_child_targets() and adds a unit test.

Patch 1 removes the leftover 'ctx = kdamonds[0].contexts[0]' line that
caused other contexts to be skipped.  Patch 2 changes rollback on
commit failure to restore only contexts whose targets were modified,
avoiding overwriting unmodified contexts (e.g., paddr or fvaddr) with
None.  Patch 3 adds a unit test in tests/unit/test_damon.py covering
both cases.

An AI assistant helped identify the bugs in
add_commit_vaddr_child_targets(), draft the code changes, unit test,
and commit messages, and run tests; I reviewed and verified all changes.

Maksym Shcherba (3):
  _damon: do not overwrite ctx in add_commit_vaddr_child_targets()
  _damon: restore only modified contexts on commit failure
  tests/unit/test_damon: add test for add_commit_vaddr_child_targets()

 src/_damon.py            | 20 +++++----------
 tests/unit/test_damon.py | 55 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+), 13 deletions(-)

-- 
2.34.1

