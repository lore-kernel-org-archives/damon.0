Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797870640;
	b=dzvWnAXufWRmz0TQ8Fz8rPtIvp2HWn7sVsHiH4ssmTwazLdS0x+32hpwK83LqfVucmHv
	 tqUEjuliq8CNG/xlCO3YtfQu3TyjjzY7pxHPNn+fnF0rw6TX7vV8BDBABHGBY/JW5je0H
	 AVJmm0mysknCu8LJST1v+xaxzp9/SuMszqe0TevNA6mm7wlX9Wy37ENWD6SfL/MsDIfJp
	 c5yhVwoE4hcxB1k7Y4Ixc9cNzMDkA73Ez5g/OH2mO5qx4/CfJ0/sPJNMvF9aKl9v6YrrW
	 PzpBWeCp5DpMBCwemTb8PLMld3OCDwRNFbxi977v14eAl4onXJz/KD/3HL6z0IPhGNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870640;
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
	bh=4lwm8Nk9qa22PaA3WIVIR/wKSs5ICIq4nRE3mplGPKQ=;
	b=enA+2GhCht6RgOKnLTvdddTJ+GSZmPxTZa+LYamKfndE3L0pIvKkV5SiVccQJQ/xD04r
	 IR2kVCKs01uRv4pSdrYGj553jzxyJeO5dusHtmIQ5tYCWDUAP+zdRQ5bPabtWVM8uWF4e
	 pUflCPyE6EUnr+FWKb9spEjH/e3mfsnQTkxFOqDAJz7Dk6dXk8cCOmK88aR+6TpyLkQVG
	 Q4OcR3ENvAS3sde24cZ9ffwIa1aU+//dqi5LskRylh/45pWFxh+ZBcLmRxPNBU2zoj5rl
	 S1hrya0D7Kn+gK+Sg/1nIqRo7BBs9RcCr0nXiF286GTjSboNnl4gG/bKpi9v8oX+quA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lnu.edu.ua;
	spf=pass smtp.mailfrom=lnu.edu.ua;
	dkim=pass header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=pzwZaok5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.78
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023078.outbound.protection.outlook.com [40.107.159.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9715606A31A
	for <damon@lists.linux.dev>; Mon, 21 Dec 2026 16:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9715606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lnu.edu.ua
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lnueduua.onmicrosoft.com header.i=@lnueduua.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-lnueduua-onmicrosoft-com header.b=pzwZaok5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rhm5tdGC7pMPft04AOFn8o19lwDOWWEASrxxB1CcJjWy+Yt+3bpeLyHVRpj5XrRskRiio7zHByWhpQJNGSWqTBN58xPPAhON887rLqQ3ghUufEsahMTcQk/eTfUAqbdXLFd5Pc8mf6uGWBqBAV/mNI7AW50ACrkPPg3F+6xNqQ32Ob5fm14orjxJ6IKGp4XPTyXx4yvs58sQhkLfhJbUzCENUiNRL/KXUTyFysXSQqxcOUBA6/Dfx9aWVR3NC964Ay0yIz/xNpLW2+MKGsl4gTXC72SuwNkzfTFgiJDPTIKYVgwdzxiaMWehnPSRAyvDC8tuxLjiEC6o9+Nc9nnjHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4lwm8Nk9qa22PaA3WIVIR/wKSs5ICIq4nRE3mplGPKQ=;
 b=b3/jRYl10CY6mVKLDjmZkIooDFvyAwPuObCWusP09STXbja2ojCP0lcvsQ6mMqbZLAXVdaBSB1O+M1BHvIGB/1Kyf6zzkqYo6e1lGo0U0N0GkGZ+x0xVnT5ptSdLpg/5fry9nAuH99elj9VcaShOPd5WlZ2SZouQFuO7A1eOht1DfK9D2E3PayveSzeAYR+fE5YJkbmIrIKfvMVPu53nsVhHHxQEqhmpP36pKMmFMe/mu11VVRHt1Rtgd4LaLI0OUbFEZo8GYv979Pl0sLSnsnvldegAuhWvPyM0FsdlXAjoPF6C/Y9/mdTiDfZkohwpVK94MCuu4JebwOFgomAnig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lnu.edu.ua; dmarc=pass action=none header.from=lnu.edu.ua;
 dkim=pass header.d=lnu.edu.ua; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lnueduua.onmicrosoft.com; s=selector2-lnueduua-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4lwm8Nk9qa22PaA3WIVIR/wKSs5ICIq4nRE3mplGPKQ=;
 b=pzwZaok5L7ryUaFjhDD7jsXGIckByrFm79Ta32NjZscLvW1rS97qdguHsj5pXTlkOx1txmahz0z3T0zK2cXlvnhI4MEFUhFJQyv3dLxZsP9ARlUFtrT3yX9Z8kcMedN7OBdnx65vYdrQMhdAOIlFqXA3j8ZzrRSJv8Xc1H4o5L4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lnu.edu.ua;
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4df::17)
 by PRAP190MB1713.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec 2026
 16:30:36 +0000
Received: from PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d]) by PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
 ([fe80::ea40:e3a1:631:4d8d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:30:36 +0000
From: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
To: sj@kernel.org
Cc: damon@lists.linux.dev,
	Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
Subject: [PATCH damo] damo_report_trace: disallow using --input and --output together
Date: Mon, 21 Dec 2026 18:30:07 +0200
Message-Id: <20261221163007.25084-1-maksym.shcherba@lnu.edu.ua>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA3PEPF00000852.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6e6) To PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: PA1P190MB2530:EE_|PRAP190MB1713:EE_
X-MS-PublicTrafficType: Email
client-request-id: db2cc1a4-b3a9-4f3f-9c9a-72cdddf723ad
request-id: 6bf755d6-2ace-4300-d6eb-08df5f7fbdfd
X-MS-Office365-Filtering-Correlation-Id: 6bf755d6-2ace-4300-d6eb-08df5f7fbdfd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|786006|19092799006|10067099003|3023799007|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261102123227099003|11063799006|5023799004|56012099006|38350700014|18002099003;
X-Microsoft-Antispam-Message-Info:
	9hvmWLt9I33FORkoh1b3xmYu2kYTWU0SwI3O/XpjlLZ4oqQ66SDevSCABnUgqpAP7JfQDuntv5z/wEpWiJ+GokfWjrDv9MfixRTsLMzc+pSWjHrypWpBG0IlFcKfvXJX6i1710EXKmM7xOAZcYGIX4YriNZ9X0re58Y1IjtvD/M18XQSinyRUOf6JfyQB79Dl7ovwxpqXnuJF5NDYXxEN8XvOj+gf5Kl9aAvM5lCQNtq/kJKq8ZHhX+675WO55ase2WSKj8SQTrPouRXQ105TUDcFgOXAcDugu9lJ5BY62ZKoANNUR/vGnQPgzOOU336htIiDbwCAGpvMLQAsjCevo1dtCidGWeweFfEqRKsHUaF+qGxpRDuR9qzB67SC64smio1Y1MaYL31ekXISfmpRORqtrB3TGWn+dnRKoZxhIPLIlJERRVskPuRByWUlRjlTl0GoaSrr2sONFY1GShJZPt6Y03jpbFbUwhJrt+N+nmnQHVb3qhNpPP0jpDtKK+lmT2/g5gOwMdyp5lF42trDdkviviGTDjLT4HDEn6xfK/dRti/T76PAFrNEeDY07XotOIqAZnzWaSfhVd9QesEWferKd7qua7k5bPp0KoEeZGDFGsvkC22HbQjIgBw2j9Le+S04uPyN6ddiaaclZQgDfgAnwSnauLAERPzcpYbq8luv/Xp8thy9raxIuMVi5IQIgDNUaotlwVSo4iVsdXQeMdfFCuyB3dTN2QZrdzq/eg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(786006)(19092799006)(10067099003)(3023799007)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261102123227099003)(11063799006)(5023799004)(56012099006)(38350700014)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?i72tFpV26qIkvKmRRDbBtduIKRnexOZHSfliCbd2iruz0DDyitA4O5PXJrLc?=
 =?us-ascii?Q?PJz6miuqamxmmF2tCPdgRIX3syjjEM1beijxgdXUoAUl6jdVewkB87lEjQFZ?=
 =?us-ascii?Q?qWlCFFz8A3C5U6Lrt0xdfRGx1PLEi3lMjJS2V1CXfopoM798aANMSWlTcugC?=
 =?us-ascii?Q?5sX8QIfUFMw7uhB2Sp/HB+VpsGAaUnyA+4qcdGU4GD7TsinNP35fBR3V6U40?=
 =?us-ascii?Q?U6RbUikN6tCpi4OqmASTg9pDPVVlD/r5i6chjcg5hif6i0Uq0Z1C3F9rbks5?=
 =?us-ascii?Q?9naguxwdg6AlCtqwSB9dOE9khPIWO8xFLSwABFpkWK85J6dJnMSPlNCqyM3Q?=
 =?us-ascii?Q?/ODOC65igFZeR+2c1mBE4FIjyu03M1nXNgEymDY04jOUOFM7fLFs1erueCI0?=
 =?us-ascii?Q?6v6XLZETR7s2NJaLXcLQLw3dOMAW+c1tTXjgON7F3HG39OZwfewAV6NM4S5i?=
 =?us-ascii?Q?bTK8M56COp6214wuo+rTkmnAdOwvR8/WtM9/ncIeEpUiRNMASFYVPm1KNS43?=
 =?us-ascii?Q?iC9eLv9T2utnpCI3kzmTonxdejEO7U0hwMCk9WFCjFsED/vLArlp4cVwEbO+?=
 =?us-ascii?Q?ABfqnuifRPqWclOC0dsMMMexDL0UJr5Hfnj74tJ8r4KrqvMATH9BpdUyF68e?=
 =?us-ascii?Q?3+4GyQ/AF8/QZlFKC28F7sFYaxXLiEaYXFurx9/qJ+LgSlAxrSafYQYECs8Z?=
 =?us-ascii?Q?zjFzyPjmoD4jTSFPBZfVyrzH4P8yfBCXkQAetJxVcvHEo2sd5aWXIYUOO84y?=
 =?us-ascii?Q?PmSKihi13qZdoedkbvFnQE4b3VJICc6q3lmwNWkUfi/JMCp8EwT5D0SFERyV?=
 =?us-ascii?Q?NXLhxKUXYQckGFsip13OkD1JBTxFb5vdCwPFRmU3ZezWCor6RcwqG6DztNkM?=
 =?us-ascii?Q?M9neGKK77xDIkvPsLbprYWiK+18/PvEmLKSCyq/1K7ZtBCdOzZ7gqBgd+CiH?=
 =?us-ascii?Q?8KCVX5wUgZGq8awxTbGNiW5uZ0LSCTy3A0ktYxSdRNOSzkOUVH0WHanX5OHX?=
 =?us-ascii?Q?UdrOLT9BCMBh6iRVWNSSQ8rt8akNEZNtS6FjNpcxn8c0bNZSQalGIyVDPFmT?=
 =?us-ascii?Q?U768arwz/C2jROgJJiEp6mtrEOn9QQKjomLm7thi/a68/NxSxZfBQK51bu70?=
 =?us-ascii?Q?9IZKtYQ5iDMmWslkB8bh9Ptg4mBYMWxboFRhZIgQWFHLCjBrc49jQfRLbehd?=
 =?us-ascii?Q?5inXOQoaU1u0X1GYApmXyTy0PeWhxuDb2HyYobnq08muPUm3xvX0U2cdbQwV?=
 =?us-ascii?Q?e/Sy2ABzm0k3zPDF2i/Y5cmUIfaPfcLW7Vred/174UkLHJDUV3iM692eqq+4?=
 =?us-ascii?Q?7BJik2EnWJW9aA9a4G80M//NAiR31Dc4bGXa6JuEBcWCnvV4uDipxKEEC4rW?=
 =?us-ascii?Q?Z2NsJfmMo10NwcBH/wmIdtymyH6r2m9psieYRkkqgPAZlU05LLSRGBU1k9sF?=
 =?us-ascii?Q?QuJ0rNToswKIVtNEOjxOt4/0JBUAsA2eb0oyUHCkJd5ZOgY0fv16LzrQb/3t?=
 =?us-ascii?Q?AhOan1BrBV8153rhAmhCkR3VCjRaWMqdlPglI5r80agHza8785UCC4HMbzD/?=
 =?us-ascii?Q?0Vi6v09ybUjzJ+nOL+J2E2NOB67LpWWeeucn5KEYGbd5eIcOHyqQJC55G+lJ?=
 =?us-ascii?Q?1CJa2u2brXaF6FQklZgWM9PcOEK2xFBkQFV7rfF2+YyFnHOciCrNtXFWtq9m?=
 =?us-ascii?Q?+HYz+Fluu4U9exf97aOps2XEn2EMbp7dqy7ylbG10zSOhnHThTR7MRlwTUVm?=
 =?us-ascii?Q?VhguQa2RjINAVbzKcs7ecbH0jZY/zpM=3D?=
X-OriginatorOrg: lnu.edu.ua
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bf755d6-2ace-4300-d6eb-08df5f7fbdfd
X-MS-Exchange-CrossTenant-AuthSource: PA1P190MB2530.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:30:36.4764
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 70a28522-969b-451f-bdb2-abfea3aaa5bf
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6dhRKuzVujZuSEUgSqoax39c87P+d+nnJ0Fo60I4+qWjCpC89zHHvtmbv7SnVlWMf/INHGj1+c5ZcPzo+DPetZ69xPXzIUg3rADpzDgbXDg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PRAP190MB1713

The '--output' option of 'damo report trace' is meant for saving
realtime trace streams so they can be inspected later with '--input'.
When both '--input' and '--output' are passed together, however,
report_recorded_trace() silently ignores '--output' and exits without
creating the requested output file.

Explicitly reject passing '--input' and '--output' together with an
error message and a non-zero exit code.

An AI assistant helped discuss the design options, draft this commit
message, and run the test suite; I wrote the code change, made the
final design decision, reviewed the patch, and tested it manually.

Signed-off-by: Maksym Shcherba <maksym.shcherba@lnu.edu.ua>
---
 src/damo_report_trace.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/src/damo_report_trace.py b/src/damo_report_trace.py
index 9b210ffc..d146d5cc 100644
--- a/src/damo_report_trace.py
+++ b/src/damo_report_trace.py
@@ -341,6 +341,9 @@ def report_recorded_trace(args):
 
 def main(args):
     if args.input is not None:
+        if args.output is not None:
+            print('--input and --output cannot be used together')
+            exit(1)
         return report_recorded_trace(args)
 
     global tracer_pipe
-- 
2.34.1

