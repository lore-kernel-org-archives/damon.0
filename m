Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514399;
	b=SwVXa08gPdXnNt1awGpjr1UZREyivOhbDu9miNoGcj8nfz6teont71JdKhfwHjAAC9fg
	 qBuHgT2Si3E1Rrk69AEby7p1W7K/A+OqLbPJykZrweeSqFI2D5cRT+Aom89UWh9A0I5WR
	 m5zS363GF+MIfT/ykWSAGCjunBUKQy4dVVaNnCV02/U3LooLF6W+PBKR6Qi0NakawMtvl
	 jmQ6kC2AbNuVd6F/7dyr0RDKfXdOw8Pp0wXeOj/5uGDzAqkIduVnhgkBTjX4pwhO/O81s
	 caCg+2TOdSVk/BlAwNJuLQwRz7pf5yodlXjasEMSl1fCgQi97o33fk1/bY2udd8Awog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514399;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cbu+QkvFOBDnxOZNcM6yCWFjnO0upz6pvJjE7WHzp7I=;
	b=lwO5PG78zZBoUTgCDzEc3NEbDlBjcUBekCGVRStosjUg2k0Wkr4+Z2CjsVoVSTf6G+Ar
	 MqaOPJEukiCUGjjS621v9qESxKMUIBgV4INfwqj59UxcmHvEi/oAyEjvT75eIviyLl6IQ
	 xboHXJ1JTbHmddM9qOTUQUa9lsgH7jJoLAnvdhKMYRTsUM57+2Njhf5/IxORkhK6ZFizQ
	 bmitO1NwisYwOSvFYQURoVZz8S+LhCnzhc5XqHQWSTjE/ITkRHCopgPrGs0HLj9058j6A
	 OsWUXpvWklbr/YXyjHFsfHt3WSOg73V7B7flLz9U1r3voWGLBh/Fs8YlAUt3pSxZpYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14236606A323
	for <damon@lists.linux.dev>; Thu, 17 Dec 2026 13:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14236606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6506aeacfa1e11f19a56ed5b684f684d-20261217
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_7B, HR_CTT_TXT
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_LANG
	HR_MAILER_MTBG, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a65e18f5-48ad-4c48-96e3-69bad4bf9705,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:a65e18f5-48ad-4c48-96e3-69bad4bf9705,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:f90f9a8450d06d78ca7c6b42b90077a4,BulkI
	D:261215171216SDZEQX7Z,BulkQuantity:7,SF:17|19|38|66|78|81|82|83|102|127|1
	53|865|898|1209,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:n
	il,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6506aeacfa1e11f19a56ed5b684f684d-20261217
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 2034042531; Thu, 17 Dec 2026 21:33:07 +0800
Message-ID: <4f8eb47e-e019-49aa-a707-f5954dc86481@kylinos.cn>
Date: Thu, 17 Dec 2026 21:33:03 +0800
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
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is
 missing
To: SJ Park <sj@kernel.org>, Enze Li <lienze@kylinos.cn>
Cc: shuah@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261215145821.84722-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261215145821.84722-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On Tue, Dec 15 2026 at 6:58:20 AM -0800, SJ Park wrote:
> On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
[...]
> 
> Why move the code?  It seems an unnecessary big change to me.  Can't we just
> skip instead of failing for any drgn execution failures?

It's a long story.  My initial local version did what you suggest:
used the status return value to signal the ksft_skip, and stopped the
kdamonds at the call site, like this,

8<------------------------------------------------------
--- a/tools/testing/selftests/damon/sysfs.py
+++ b/tools/testing/selftests/damon/sysfs.py
@@ -11,7 +11,7 @@ def dump_damon_status_dict(pid):
     try:
         subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
     except:
-        return None, 'drgn not found'
+        return _damon_sysfs.ksft_skip, 'drgn not found'
     file_dir = os.path.dirname(os.path.abspath(__file__))
     dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
     rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
@@ -238,6 +238,11 @@ def assert_ctxs_committed(kdamonds):
                 exit(1)

     status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
+    if status == _damon_sysfs.ksft_skip:
+        print(err)
+        kdamonds.stop()
+        exit(status)
+
     if err is not None:
         print(err)
         kdamonds.stop()
------------------------------------------------------>8

There's also an almost identical block in sysfs_no_op_commit_break.py.
So I factored that block out so both could use it, and put it in
_damon_sysfs.py, like this,

8<------------------------------------------------------
--- a/tools/testing/selftests/damon/_damon_sysfs.py
+++ b/tools/testing/selftests/damon/_damon_sysfs.py
@@ -19,6 +19,14 @@ if not os.path.exists(sysfs_root):
     print('Seems DAMON disabled?')
     exit(ksft_skip)

+def drgn_available():
+    try:
+        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
+    except:
+        print('drgn not found')
+        kdamonds.stop()
+        exit(ksft_skip)
+
 def write_file(path, string):
     "Returns error string if failed, or None otherwise"
     string = '%s' % string

--- a/tools/testing/selftests/damon/sysfs.py
+++ b/tools/testing/selftests/damon/sysfs.py
@@ -8,10 +8,6 @@ import subprocess
 import _damon_sysfs

 def dump_damon_status_dict(pid):
-    try:
-        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
-    except:
-        return None, 'drgn not found'
     file_dir = os.path.dirname(os.path.abspath(__file__))
     dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
     rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
@@ -237,6 +233,8 @@ def assert_ctxs_committed(kdamonds):
                 kdamonds.stop()
                 exit(1)

+    _damon_sysfs.drgn_available()
+
     status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
     if err is not None:
         print(err)
------------------------------------------------------>8

But, there's still a problem you see.  drgn_available() can't stop the
kdamonds, so I had to call kdamonds.stop() outside it anyway.  That's
how the patch ended up the way I sent it.

So if we exit(_damon_sysfs.ksft_skip) on any drgn execution failure,
the kdamonds.stop() has to happen inside dump_damon_status_dict(),
which feels a bit out of its scope.  I'm okay with either way, though
-- happy to go with yours.

Thanks,
Enze
