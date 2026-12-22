Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929787;
	b=WHDiSk60miNJWJZes/tXl06sLu3IkiCZ2Hfh0pwsdVlpr6wRBN0JOQy+bQvhPkX6NdQY
	 P1yxgaAHKpsk1dJAxu+iamiWPNX6jODqzEKfN0gcavaxyU0SF00lO9H0msNBPlYq8q/ki
	 GE33oWMF49WSdF0Cm4+XAEu6vlZFfPwtjmcaWORDjSZhqAI/m7C5aH1/cMA73zY6wEArV
	 gDMX49t4IT0zf3+Jkc/AIzivQarf47RsXj/HvP659fusKUZXAUB6ZLaMMkYB1O3AWZeV5
	 hVN1/tVU4OcfVQL8Pg7etWE3ly5w9NsstCcDWNuPRl8UMZUcNWhRi9hgraZQ1hREbTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929787;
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
	bh=WRQ5nxDiQbldH9cfhKsiP+Oc1K2vGOCS7TxGGZim2Xg=;
	b=JtYGXRi9z5YPCsEYopeLs1lYBm0Ok4/hxD6RuWw15WPxg1WQoH6p0GiU1tSYFpEUVjgF
	 q20tBth7JYVP3VEcLiQx9uh7YdZMjW6nQHTvsR/NwUxdh1zU7sPNhQ/fLhNkxEbblFNQg
	 5GjsarSkk6Tmw3a3eaeTrQ7yhtaoIn4g31awR346fQSPbYg8HfiC6VYxrRfQ1Z9hEvkdw
	 L1rPHpFBmGxUA5vVVZZkXTZToKwJQUylpXYSEwG3AWZluuAoc4N8ary2iGcYDcP8e7mlt
	 VynXnXb6/CBh7lLnQE5ZUgJzs4n4F1QM1w2nBxTXsyNsnoPexbk9O22CvPyKFXfE0NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lnu.edu.ua;
	spf=pass smtp.mailfrom=lnu.edu.ua;
	dkim=pass header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=Zm0I+TIS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.127
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022127.outbound.protection.outlook.com [52.101.66.127])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C682A606A31A
	for <damon@lists.linux.dev>; Tue, 22 Dec 2026 08:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C682A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=Zm0I+TIS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p0+aKxr6sw1la5Rg0y6xjQ++7mBgi4pNMBwpR3kba+u6luEKa4/rLVqAUsNj3+00564d/PNuxyaAOnOjzHZBRaY7KrLB8pXA8QUUXUELiBig24sCH5j9rlErHv9goqzxXgtzIxXy5XY70Mh6t80EchzU5BECRuxaiWHiSMSYiZkWahzrc6YpLVxJq5lYmGsZZgQQ5Pbju+AGNqhi71Q3N6gETOgetOGGtBp+53AeC9UNLbXjlMMcxsDtA4Qf37q8AMm3v+Q1jxg6SmpaVVNPqFXvNdDsyZlqxMN1XUprE1muZ7ehHZ051XUef8OHcMkLYXM+L4CH2lvwAKJxVrqAyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WRQ5nxDiQbldH9cfhKsiP+Oc1K2vGOCS7TxGGZim2Xg=;
 b=ryuAUulXKsFtHw2b2exREfBlGKYHUKBp76ttVW5yOz9soiAOVlx+rCFYzGzOrQVyYIE/5WEnISy73cUBSBEJ2X2SVvsEYBWQNmYQzAxdaWTuI5Du2dj+KLZVljVnlOMo7jKmWl6GJv0bAneHiJrR/v4/66dYDb6/x13CIMaeHsvDiC4E10R6Ih+v1e74ZYHYEb7RAZVB+cojb4jDzzsOHYGUqsZk/kBeaknLIuPUTJ8+6LwONZwPJmoaStePeKAJJ0oJUFz2kYiKYUboPfP0Q4sdxKDAB0NGvgHD7zryMK8KKkZ5BG4HpCeXap1KrmPEjLXvX/XMxJ4GJyIYPfkLfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lnu.edu.ua; dmarc=pass action=none header.from=lnu.edu.ua;
 dkim=pass header.d=lnu.edu.ua; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lnueduua.onmicrosoft.com; s=selector2-lnueduua-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WRQ5nxDiQbldH9cfhKsiP+Oc1K2vGOCS7TxGGZim2Xg=;
 b=Zm0I+TISarFiKLr7ZkwGQ2mn7LzxMtUVkUVuMdNDcXHtiFkfH6oA3E0rpDObVqd7eJ/XX59p/D13Ga1RK8idKZviMJOit/TT0IupqijZBDc3FQlmz8ppIF8CIWLuiTFavXwh8jRYJjNtk2RNUrZmkyYLO8QlNy8YUl30LC7lc20=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lnu.edu.ua;
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4df::17)
 by GV2P190MB2729.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec 2026
 08:56:21 +0000
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d]) by PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:56:21 +0000
From: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
To: sj@kernel.org
Cc: damon@lists.linux.dev
Subject: [PATCH damo 1/3] _damon: do not overwrite ctx in add_commit_vaddr_child_targets()
Date: Tue, 22 Dec 2026 10:55:42 +0200
Message-Id: <20261222085544.12172-2-maksym.shcherba@lnu.edu.ua>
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
X-MS-TrafficTypeDiagnostic: PA1P190MB2530:EE_|GV2P190MB2729:EE_
X-MS-PublicTrafficType: Email
client-request-id: a37231a1-46f4-4556-b22f-fde9a4500044
request-id: d423e858-e8e0-456b-be8c-08df6009733c
X-MS-Office365-Filtering-Correlation-Id: d423e858-e8e0-456b-be8c-08df6009733c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|786006|19092799006|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|261022075727099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ad9U2NNlPkDTYfKhUiHMaROd6y3yaoFpzC/K4nFeTTjA0fVdJWaGjv6QEY+xUiHTRbOv3VoZgxsedRO1NmEYhkre4pw8LGX60C7SFcEp69bnZP+zDgVSxdsYgfOxFWEI+3QSJnq30YQ/3x1rmfqDTsmru/R1pJSXMJb5iDtZg7i08X/HOgh9V2tt2TZFmXU+7TyH0fY7upc7tBY7Pheve3QVNmQ2BaibByikKvhkpZxCU7z8IIVtAbeLcDxx1AC2748SogSDfkn3yMefzIa3i9pwTzatGNhKa9ggYyAYv9CG2o3LrMEyCssniNCYvKAgEMEyCco9MkN9YwcYXDG6Y26zo09rYqACbDcJ/zxlS66q0GJQm3nqkzrjUFkQeoXXh3AoM+VPJuYVdNx4YAiDjRQXK8tvUx0+++wcY7InXHQk8cw6dzGfRejAxIFqCP1gAWcFod12HfngIa70HCE9ny43Zi8BQVn0yJlnlFQxHokJenv2ia6cDpUZE96QIelPCxAOqiDwMVygS3b5hnbVqyR3GbhaDcyQhAzA5JXux8lfAeA6+oqAYRuYNWpXETCNPK4LDclptyoAc+5yK6VJxZUxqurplFFmVUKl66ZXlYuF/rOTCB9kthbwedcqfgHn3dBN+BFtgiswwjif/o+K6MNDNfh00yMdL0CpWLWNpjFQsyUIFHDIM8fCo+TCljvRdsKn1TYtK0FP8ay8/vV9RgiWiYg9Qy3Rmw/5vw75MZA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(786006)(19092799006)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(261022075727099003)(261009223027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3Ah1rl/eG2Lv/N8OaaNX275FxvyZCYVo1REYrJkJu7bz8nsBEgLr9d5unZfQ?=
 =?us-ascii?Q?uKFzFZXgBcLMO26uo7LDUjDKTWbDPAtIVd4aQsYasj7/BB2iDQum73T7p6qX?=
 =?us-ascii?Q?TwOkAhNGzBBoMm9NW+S+hLvS0kIfocPLQcdLypgoiBM0vb4kAy8ZrqTIe9VL?=
 =?us-ascii?Q?lAlvDhxGlW9UrfaSlnwSHoz952MGQ0TfzpE3Lu4mahdqR4suh0DBg1HfWZUT?=
 =?us-ascii?Q?5HA/KnwAWLWjGXnfkx61LaSKHM5WpvNUQvGG5JAznU6J7YLL2uvbKwAevQ8S?=
 =?us-ascii?Q?pbYDEg79sTSW3f4EwIq7mtJAb5itdMKKHeaF3d0fAo2j4FnSfzI0rMJL8/Mh?=
 =?us-ascii?Q?HW+Qq5P9kVoVdOak9i7rMnwANU9amAFFGtM3OHpKojyxJzdfIE5CH48l8CiW?=
 =?us-ascii?Q?hteDxIFWZhKma8iZVJ7CaVmKANPoeTVJcfYaAWmONC9SfTyg414AcdOa4Z5P?=
 =?us-ascii?Q?bR6o4UTm5QAzb/qjQ/ka76u/VHHPKK0fHyW91jHRmlJRC1z7YlGS3AMpx9kj?=
 =?us-ascii?Q?dy1/uR2NgQcIFn6W1W0Q50gvMcz+8sMDhSY0U1x5c5RqMo/Ps+s70CoicRXg?=
 =?us-ascii?Q?Xs+MZDuFc9nzz1wHGwLg7BP80cUTGgQ6yE4361sauAFOzccgsS7QQrFI0PbK?=
 =?us-ascii?Q?5Sx0QZXuaTN5vOFYAcsZMRIZCTdKEsjM0sHSK0HaLH1VOfOGQ6mRbSXjclRn?=
 =?us-ascii?Q?aRMvsLuVSAU+dQlq2M+YfYyILKbHPKYcIEhrtVivCg0X3Nj152kM4XhWU9Z+?=
 =?us-ascii?Q?NSCw9biskCZk1JS8RRkwi3bCJ1W0wGkEeBDfoMkifPoKhfJ6RZ6CIbOETDjq?=
 =?us-ascii?Q?FNGve/3JYF2/RRo4xmTDYQJNDou3YgzUcchBp8DkCdkkIzDfxQfPV+2Jxv3X?=
 =?us-ascii?Q?Vs7WHdLYEe21BIl5MWU9QCcP/FcSsav4/3Mw1H8NjXct9TLBb6erlbPeKboU?=
 =?us-ascii?Q?anQ7i4xT51s8OgNCvh08UVhI4q8YU4CnTJMtbh+sedOcF2SyJ5JQtZ6lDO5W?=
 =?us-ascii?Q?S0IY082Avu/SHZ0+KuoyBeJBGHfCaZLLbO7OmwFZ7IAD1/ws0ZPpu7HpVRhX?=
 =?us-ascii?Q?m19+EgOGJ2dNPptaCfxCxovJBkQ3ww7p5fqq4VzBdkXayaOES+mpN70M9mIF?=
 =?us-ascii?Q?gzXEFnX79cN+ng91IYladf/W/iOcgFqeAybHaeETLMw1ef1Rp8gjXgTRTCHU?=
 =?us-ascii?Q?MtjwXmmAz9YBBGHtIQJ1S7R5RVvdA3Ui2Thy6gj/4PZqSBdc8EwKQI1fVEGG?=
 =?us-ascii?Q?CUvc5Fvo9LHC67z5137vJIlENy5hftfzAwS54ALnabaVLKPVvlOiTQCDJ3wf?=
 =?us-ascii?Q?IY7g5K5B+Xk8W1/8jd4JpXAtEjmpShb4Bme+wCET7TWBWLFf2Yl/H05gu6sJ?=
 =?us-ascii?Q?k4mTKLfYGX/tqHZW73YOV3+3hWftrYj65MjSA0ojqNAwwVWe5aJ5jOdtpEBn?=
 =?us-ascii?Q?rZ7N1YFAGZkL2V93KN59ZNSOO62+uCwTtwMXcNokby99InD5x1AmgwyJCBE2?=
 =?us-ascii?Q?HEo1HZQGRSSAJJl/DYENwPpj2E3j4r4kj6IxobNjEZT9UMJiodjbqoPdzhZT?=
 =?us-ascii?Q?kAWvmSllE+1wzigbhvnMm2nPITbzcTH5oYMCHAtHBtfA4FY3o0gDZtK5q2jU?=
 =?us-ascii?Q?xEBQonH7CMbDA+dj28leAaTYwfwkTvK1BfT4VKnVKKBKNkBYbZFWApY6TjgZ?=
 =?us-ascii?Q?RHhRUuC7zBdGfCSTZIEXeSUe4IVtNYOlASQ3I2Gc0lzCuPdNrPMOUiYY7P9S?=
 =?us-ascii?Q?nt0iJCgJ/iNyef0JBbkQaPCl9DFXT04=3D?=
X-OriginatorOrg: lnu.edu.ua
X-MS-Exchange-CrossTenant-Network-Message-Id: d423e858-e8e0-456b-be8c-08df6009733c
X-MS-Exchange-CrossTenant-AuthSource: PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:56:21.6073
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 70a28522-969b-451f-bdb2-abfea3aaa5bf
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jj5br3Uqtkum40nRbXtQpytIwoj0IwmW/D8JwP0CCQ+hs40zsMs2FfXbB61NMnnGWkxSIkLu6psHGLqI6tTINLOjHNziI6uqclgJ5xnrM9E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P190MB2729

add_commit_vaddr_child_targets() overwrites the loop variable 'ctx'
with 'kdamonds[0].contexts[0]' on every iteration, skipping other
contexts.

Remove the leftover assignment.

Fixes: ac1376bffb73 ("_damon: let add_commit_vaddr_child_targets() handle multiple kdamonds and contexts")
Signed-off-by: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
---
 src/_damon.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/src/_damon.py b/src/_damon.py
index 4150cef2..88e6ad4b 100644
--- a/src/_damon.py
+++ b/src/_damon.py
@@ -2201,7 +2201,6 @@ def add_commit_vaddr_child_targets(kdamonds):
     old_targets_list = []
     for kd in kdamonds:
         for ctx in kd.contexts:
-            ctx = kdamonds[0].contexts[0]
             need_commit_, old_targets = add_vaddr_child_targets(ctx)
             if need_commit_ is True:
                 need_commit = True
-- 
2.34.1

