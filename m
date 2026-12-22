Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929798;
	b=oGZ/hiKp4VeUv67DsCb7dVoxvfB9/mBiJWtxAVdj5unoAGrta58ZohiOqJC5vTywssxB
	 3ueoVkJK2kJCAVbneKTvatnj6CT8ZgrNBlbhlXgwda8z586cbQwnf9gjdjeguxjeiDT0I
	 fCqjH3+CRnvvtv4KUIu+2zUY/zrZhCs3zs/OAjenP6l5nw+yobakjygA46RK6zyZ8+UOQ
	 mMgd2PBjr3Ytle+uad3C3J6vDneRaGcQMQ/9QEKcXW2mWS5qFJJh4Wvt+Vo6Loo1e3pzv
	 Buod0VOIL5Yew2yLTewD7b4/D9+av0HoGDb5MmTFG4cx2duzb39vta5IfZO88lx3/gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929798;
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
	bh=Y5wLaNFuwI6ed5gLToKl79uZHo72gAoLhUyqz+NAQxE=;
	b=ncwkrs+2VJqF0zX4PTKkYa0nx0loq93DnhVaLwdHOXI4K96fsT258+3ltmEGAga6NhEu
	 OnZ9+zWqvay7mhgfXSM4yi3UO0js+MIN/NsgxzzlhPFFm0mP9eJUAQjdxRfaEdTvQ3G7S
	 Es3ZEs8wptMQfMRvPhgu7JeA5UQRvu4F5gAImWjzm01bQ7UG9jH8406B5w9Iffih7VB1X
	 +8Z8aqIBCv1ZdL6INhBIWUV3eYYwYpvQ9H5KhyK1QT+eItZz/xy2pI+KQ9rcO0tz/6O78
	 uJMe00zAQqbyZw4xaAav7XYqhJxGFGExhpD0vBVwlulVAspI3RhmW76AOlSnnLUMHjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lnu.edu.ua;
	spf=pass smtp.mailfrom=lnu.edu.ua;
	dkim=pass header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=q3jyiF1G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.137
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023137.outbound.protection.outlook.com [40.107.159.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46A7606A31A
	for <damon@lists.linux.dev>; Tue, 22 Dec 2026 08:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=q3jyiF1G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oSHejDfnSLOpVLjlxriEPf3a/VqgEduOzEWwQI6lRHmKSMMuO1eqmTTogL4LrgX+CG/eZR/9iglX3veMw5N1gr9kFvfiLvc7ueTtrMA3BONSPTsBMm+PsoswShX2+ps3vY4Yhe5icmcd+0hiZLvV1nG1hb1hLdilImkQk2cNqrZjXVRNNMMf4HPSF/Tj8AkGTgqa91/z5WwKYsSMgaSdHJU0bmN9I8kN/MD/EOlZKNYd0rNN/ud5r1EIE57aVimVrn5hcM4tdegWAKr/eQrzRLFcY42Nq7Qdp32DfGVJLCtCK0R32QQFMvWgsQIh7BVPuAjSFG3N4N7CPvPSgpCBxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y5wLaNFuwI6ed5gLToKl79uZHo72gAoLhUyqz+NAQxE=;
 b=noLLv3XnltZ7mkE4zZR4eZVlxHwajy5psvjBOesZfjmTWSQEDbckEFynEMIV3OKVHMb17P8yWDiEkVfBu6INivnvkbP7TUrALUQ6bJ93ehBTT07AKOoxk62x7Lh/b0kixEtXSvD8dinGiumfPXBEmeQtEnvlclYpt1x1R1GXj4WI7YQ73apGtpVakYZilSV+49pXvReNTsmZm+qGuDormUkgZ+ESHyzxG/sb80t4DZ64r+SpERjMOXGoN5Yssgzh6cy7Av48CYzymnqM/N3VT9Zp5HQVH2+JhB7VsyljRt/uDabDQH+7cQ0UkqwTUSnuUjN5guwDrfx7cyhLoBCcIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lnu.edu.ua; dmarc=pass action=none header.from=lnu.edu.ua;
 dkim=pass header.d=lnu.edu.ua; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lnueduua.onmicrosoft.com; s=selector2-lnueduua-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y5wLaNFuwI6ed5gLToKl79uZHo72gAoLhUyqz+NAQxE=;
 b=q3jyiF1GS8OsnqXZEoM7XYw10H9DfjR2PxFIsEmIdtqawQN2oal6tlAanfIklbdULITr40flgtWOFf+fbMTMCOG4Uq01dzpLAWN9u4RIVcHxkxmTDww1Mxfz3U6+N1lWajL19VSn49Ej8tSyeHx9pdOEqA6ZaqfVf4wSn7EYESY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lnu.edu.ua;
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4df::17)
 by PA2P190MB2126.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec 2026
 08:56:28 +0000
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d]) by PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:56:28 +0000
From: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
To: sj@kernel.org
Cc: damon@lists.linux.dev
Subject: [PATCH damo 3/3] tests/unit/test_damon: add test for add_commit_vaddr_child_targets()
Date: Tue, 22 Dec 2026 10:55:44 +0200
Message-Id: <20261222085544.12172-4-maksym.shcherba@lnu.edu.ua>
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
X-MS-TrafficTypeDiagnostic: PA1P190MB2530:EE_|PA2P190MB2126:EE_
X-MS-PublicTrafficType: Email
client-request-id: e62173de-c577-4bcb-bf80-c53caa357bba
request-id: dbc9244e-ab66-4bb3-1fad-08df60097765
X-MS-Office365-Filtering-Correlation-Id: dbc9244e-ab66-4bb3-1fad-08df60097765
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|786006|19092799006|366016|23010399003|1800799024|52116014|376014|11063799006|56012099006|38350700014|18002099003|22082099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cRyCLL8j5pXn03EfulLAV34NSzweTv1tIV3sS/Weg0KbE+VVS2Bevq75lrc5iyrhP3g1f3YYkPXskN4yp/+Ly3LBP5vXx5OtGv+oe83KWo0B3bE9hvT6NzoXjn2rJYJ7fc/hFJaFueTTB/BNkmLE7CJ+KHs47UBnMROmdhg8a2U2EBUdYIBs04p4EyT4HNuAXYzKhj8bD1WbCa6nSen7Actg2SvPrIOSQ9ygUFMZDtIiywm+A3rjXCN1z6Arc9UWrKuxyTSKm8LeJw8wcvbHPOc0zWqI2Hr2mg8Mar7QtuFFKT2zkXBF1rcVK5JvDWAtudRU6DofqzbIZoFcwGrJcpCRFnjQpuuc4vlJWFENUl4gV5cOehIEBrac5oglCflARh84yk35ioBsIxuhuCwAbevz94aOPhncJwZe9HZQqv+BNx1pC+YV9E+cvdZclE3LHRjboFWwgZGVXvQI3//bpokmblXbWtfOZohP22GVgOnT3J8c4sM1BkPA2fsz8nLyVP1RcrHVqRHEOFP5idlqqQJtLOI0KBVcKpSdjD7dmXokRTuzkKNxDnFy7O3rNTv2v8wVEbcJNTX3HZnISb3JAaUMLD5WtSywK5QB6kslqBfaKLsNrEroViE3Lu+MxMgRPg8kJgb0WxCo/p0IDtqkIJT+ZigEhDjlNekF8yjaKqpPVh1gUsAznV8yhWm+a3u7BsY3yMS1ArTBYbmFUz5NoQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(786006)(19092799006)(366016)(23010399003)(1800799024)(52116014)(376014)(11063799006)(56012099006)(38350700014)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GmOHrB1xNs5FxSb1sQnPVnLOHSTq/sSe8GXe37u9TGJeJ37sjOA2mtNXtZCp?=
 =?us-ascii?Q?LplkZcDWdJQT7MuE4B6Afqfthv0axu3wHEUvm25cxzft7nLUjwGgIRGMO1fW?=
 =?us-ascii?Q?USytwHIQKxO1nZG2etvOR2eryCT9Qtoon6xGt3vYqvQ9/qFs3VZa0Gaphh0X?=
 =?us-ascii?Q?9SGY6KqKL85it09u3fazz52MpktPty+l3DZMsNytcIrrOAZTBpUY0/Q8jCRR?=
 =?us-ascii?Q?z2OMpU57Ro6oFSOfTVPNC/NnSjojiwDW/BMSgC9PN/lXPwfNzIFueaOQyPUJ?=
 =?us-ascii?Q?WHbht8cATxyCLFdfPRuNs7Naw8Iqiif5QIlk6be2DD8oPAWyjMQjDadhGsid?=
 =?us-ascii?Q?FHiqop5TunOOrMaX/sPDbgLWvqcn9LXtJ0mz+s3dezM6JcsgBo1JzwLOerWO?=
 =?us-ascii?Q?D4ONLsrj3SH2U/jx2MdMN+5RtdJ+gyhMb9W1F48bKiyh8THZBn3wTS8Vd2oQ?=
 =?us-ascii?Q?ZmKGeYQUaAjZrJ2mAghYA3wiydwVnU6n+//XZ0whQP6Cm1/233ETNttSTa5P?=
 =?us-ascii?Q?AbFSw8nc87VFJrJdhwD1VElCmyoGVpUmohiKo7M8/3SKoT3eg67j8vEGeg2h?=
 =?us-ascii?Q?J9lSpkpUTaGQVRJ16RlXW0Vpxnb/kKSketPxRlRnQS/qAfWkis6fQxXYyxor?=
 =?us-ascii?Q?jQY0PCh5IE1Ti20QM7Gi5mW29DaSP325hbEUXDX6ba0bTKuXoE+PSp7y8ZYB?=
 =?us-ascii?Q?V11ke+OfpNAHZc3aOmbMi0IT3N8qlcvJvRdk9I71zdccMpkwGXXNEHDy6qaB?=
 =?us-ascii?Q?b3AMRFWX5vy/a9oirJXHtv8YMiPUCq/prCLRrA5Ev60BC85Irulz8RWWlbwM?=
 =?us-ascii?Q?95nbHL2dsbudto+oAxpPjaVyrIh0GMVWhsEF5fb+3fx3LxoEZnEohTPn5wce?=
 =?us-ascii?Q?HENqxaIUckcD9MjJEiyEZMu85L0xffLXlYfmFr422LSX9PgQnfUyvDdKp5G6?=
 =?us-ascii?Q?SukEd2xZM8HnOWpCkUzZD01UhFJ9oxYYBocKmc2VTHEpM/CVj60C5JrwV861?=
 =?us-ascii?Q?lfJsjS0QVd3kIIQS3hDGY9Km/eOl0tZTYepoNDlivot84CRyZVTBwDz8WGGr?=
 =?us-ascii?Q?i+In5UVYyzk6+YG18Ak/NBio/PLMLM89pD+sQKJ8UHuRLaUZuAErr3hDqgSM?=
 =?us-ascii?Q?sD9BgpkjiqUWPmxZ8TR8eEw7QdtKOshNMqygSksoyoGMhUF6iJ09Kt0HdPfb?=
 =?us-ascii?Q?8/PK2knBxkFTwCEiBig0u+vIllmKAirgp5fsizcZRMzYWqW9BlZ9ULIk8gNp?=
 =?us-ascii?Q?7AU8V+Pg1Ji5GP71RTHWgGCtD02t0i75fw09MqW00QKYMX23q03LYZ6FPgO6?=
 =?us-ascii?Q?uz8Golp6u1zraL+C9KlzbogeIH4ZarpheLOK2ehN5oC8OmwgHDeTV2BPI1xA?=
 =?us-ascii?Q?lsyZkbwALwJQj6wlm2CuOQagfu69qLssr4meMXm+8SGacVGnyurQgCsxmzvo?=
 =?us-ascii?Q?J3Y7dgTazZv++U7cBdSS0iMxJWKgkuJAslu1Ys40HTD7pp/+bxI6AfrimcCg?=
 =?us-ascii?Q?AItN/WeX/O+B4+6hTwFFsUdVlQHV1ZEjajX/1zjAHUvEeLnIptgy/AfbEzWc?=
 =?us-ascii?Q?JxJfuSjDnLt/Glhd29+05nqqWoxTw6aw26aR5Wq04FQM87m+AvLgFUJmpWPa?=
 =?us-ascii?Q?TKIalRxfIvV9qwTFHaksOKlxj3wY3Y5vCKVZOtGhlKBnwk+t+MwYFazh2wr9?=
 =?us-ascii?Q?ucdhuJdo1Agwpt29FUCitqDDmrZ+5yzsmA3ci/BCQViRIdhStvM1q3x1JE1w?=
 =?us-ascii?Q?0CXUvfEnMIYc0FEhUFCAXzu3+GCgVsg=3D?=
X-OriginatorOrg: lnu.edu.ua
X-MS-Exchange-CrossTenant-Network-Message-Id: dbc9244e-ab66-4bb3-1fad-08df60097765
X-MS-Exchange-CrossTenant-AuthSource: PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:56:28.4995
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 70a28522-969b-451f-bdb2-abfea3aaa5bf
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rfhFHDahwRVuyiFPgVHYgTGRF/RPjaNrlDEZgzHYDCeVlW9w/b1L0cx7pYQxHS8Wk8+xVda0gkXI7ZbvHTi/aNODxiBosgVPgIRwuc6iylk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2P190MB2126

Add a unit test for _damon.add_commit_vaddr_child_targets() covering
child target addition across multiple kdamonds and rollback on commit
failure with mixed paddr and vaddr contexts.

Signed-off-by: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
---
 tests/unit/test_damon.py | 55 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/tests/unit/test_damon.py b/tests/unit/test_damon.py
index bfaa309f..cb1a1a37 100644
--- a/tests/unit/test_damon.py
+++ b/tests/unit/test_damon.py
@@ -5,6 +5,7 @@ import collections
 import copy
 import json
 import unittest
+import unittest.mock
 
 import _test_damo_common
 
@@ -364,5 +365,59 @@ class TestDamon(unittest.TestCase):
                 updated_targets, new_targets)
         self.assertEqual(result_targets, expect_targets)
 
+    def test_add_commit_vaddr_child_targets(self):
+        children_map = {'100': [101], '200': [201]}
+
+        def get_children(pid):
+            return children_map.get(pid, [])
+
+        ctx0 = _damon.DamonCtx(
+                ops='vaddr', targets=[_damon.DamonTarget(pid=100)])
+        ctx1 = _damon.DamonCtx(
+                ops='vaddr', targets=[_damon.DamonTarget(pid=200)])
+        kdamonds = [
+                _damon.Kdamond(state='on', pid=1, contexts=[ctx0]),
+                _damon.Kdamond(state='on', pid=2, contexts=[ctx1]),
+                ]
+        with unittest.mock.patch.object(
+                _damon, 'pid_running', return_value=True), \
+                unittest.mock.patch.object(
+                    _damon, 'get_childs_pids', side_effect=get_children), \
+                unittest.mock.patch.object(
+                    _damon._damo_sysinfo, 'damon_feature_available',
+                    return_value=True), \
+                unittest.mock.patch.object(
+                    _damon, 'commit', return_value=None):
+            err = _damon.add_commit_vaddr_child_targets(kdamonds)
+        self.assertIsNone(err)
+        self.assertEqual([t.pid for t in ctx0.targets], [100, 101])
+        self.assertEqual([t.pid for t in ctx1.targets], [200, 201])
+
+        paddr_targets = [
+                _damon.DamonTarget(
+                    pid=None, regions=[_damon.DamonRegion(0, 4096)]),
+                ]
+        ctx_paddr = _damon.DamonCtx(
+                ops='paddr', targets=list(paddr_targets))
+        ctx_vaddr = _damon.DamonCtx(
+                ops='vaddr', targets=[_damon.DamonTarget(pid=200)])
+        kdamonds = [
+                _damon.Kdamond(state='on', pid=1, contexts=[ctx_paddr]),
+                _damon.Kdamond(state='on', pid=2, contexts=[ctx_vaddr]),
+                ]
+        with unittest.mock.patch.object(
+                _damon, 'pid_running', return_value=True), \
+                unittest.mock.patch.object(
+                    _damon, 'get_childs_pids', side_effect=get_children), \
+                unittest.mock.patch.object(
+                    _damon._damo_sysinfo, 'damon_feature_available',
+                    return_value=True), \
+                unittest.mock.patch.object(
+                    _damon, 'commit', return_value='err'):
+            err = _damon.add_commit_vaddr_child_targets(kdamonds)
+        self.assertEqual(err, 'commit failed (err)')
+        self.assertEqual(ctx_paddr.targets, paddr_targets)
+        self.assertEqual([t.pid for t in ctx_vaddr.targets], [200])
+
 if __name__ == '__main__':
     unittest.main()
-- 
2.34.1

