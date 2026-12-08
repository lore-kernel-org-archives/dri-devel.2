Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697FA606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d86MPh1l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DBCF10FBB8;
	Tue,  8 Dec 2026 15:43:27 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F277B10E970
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:10:59 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f03f3631b2so25863585ad.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 21:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796706659; x=1797311459; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=STnALbWCAdys8HSdHbZsiaPOiQNAqmwgLRev5ZcTOD4=;
 b=d86MPh1lk9odF+J/jvkSyIl3OmT/ALyO9LyLOw1DxFaViv+gLXFgM+uLrP8/x1eQu3
 Skn37zUfy5kYwYeUPDTQ3je0+cgz9qN7kcfXrxuDa5LsdI3L44UzY3CSzUIa+fSyC4+P
 avl1eS0XUa54zBiS/QLHXLf8dTdsmyhiFfdMFxZ93A24DuxCY2aoJw2rbt9vNf8uXfNH
 20CMonbG+de7UjDMgvXGOWFe/39gq0tDy78nrY9MzvkEKQbmuYL1ZaDZxOde35m3N810
 HuG3yZ4DjAuENsqPrk/sBAP2saecZSdDm29WSq6nMUlcjVS6upMU+Jvpt+Uu9/BhRZuV
 J0/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796706659; x=1797311459;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=STnALbWCAdys8HSdHbZsiaPOiQNAqmwgLRev5ZcTOD4=;
 b=E49vKQPtrggxUXKT7IiLu94gjJdgurndx+jfqKgD3KAWRhREH43wR2GQf/SdTrZrEO
 gB/OMjBtd/xYrpHd0cjaGsHEgYMae1xMW8NNfqpTCIWDlboSB4Ma2CyMjUyzUi1R8rKL
 uWuVfVwxdc64KUdRN+b3GxW3JeukNY1c4Wxoi87LAzMpKKYQZPGU7wtINqfl3Z7NlDw4
 GgC++XYl2SAu9MZHIFtWdk6TUChZRblVOb2u1pMygK+nj+52qPrIFJsad9Ucndn2LgCU
 +l7LKvHoj6CRXUr96BcQq1kGjh2qpVJJ56NVmyLvVmKWxAPSLMpHTgw+qvoWHdxPq4jC
 n3GA==
X-Forwarded-Encrypted: i=1;
 AL+hErGMNdraiFlIXmOK3MZJLgo1LyEV4pJPSaOJvghJWrggTQGwMLish5r67xOeD36mU05LlbDn25+4gwo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFihMlBkFIovgozDY+rQ9WA9oLM1xAcZsSNIFqZYJ1RGUcMYEL0
 r6fKeqFpWiHCzrhHUlFjSAdoR1bbdPmA6hHBBYKPEOcCY0PcwC93fdw=
X-Gm-Gg: AZFdTZdRyNgpGcGYuCIUYJlvGa7PXRhOC15MzoxuNCfOf2HtVBx/JDwkVR/T8r9xpN6
 Fb+MuxXyztm5826MhK6jnJG3UqIJvuEJpscCQMCzyXxKL75gO3iDo4GsLCR3+wRA/Th59gUK9Dd
 vQdUHz1ywrR7wbcuScUPxX9qdPvN93gKnpARKPdNmU7fO6Lhp9XHumtQycpejLn+SNXi1zPUbrb
 69sZXhSz8+qCgAOAh96R/emSO7yl2yKqth7hJuxqyCCdEg3dXMJyCYrtqKNPEEWk2/JptUSy095
 CijU/mPkTl6R7ielTayCsvi4mOg2/Jqf7uLEHwFYEaMBKHze9Hudwl8MMHzxcmu/gLkR8Pb+uF3
 zl7K3X9rOacCMyl2ei1yj2S9FXEAOqg2nPg2ciMgRlDwH6S4F82cTQyNK7BIbS7o2h5twVkAdVj
 TsHd6vZOKG3+JuXkBnHDusbMXdXgF276fEgPzNSPEJQgzzS0cjmomWcONza9/dXbQdvALPhi8tr
 4VBwh1qQH3Oe85997w5erp6m2HTYRwZrrmiUFKfeCVXho/Ii27QSywVcE4YZLTZpH1AMCrIWFuL
 QAEhOFEPgFRwtUupAVuEbtE3mnqZP+zLzMH2YzFsJo/PGV5X+Hjo/F/YyR03DwvfRggb
X-Received: by 2002:a17:902:c94f:b0:2ef:e5a3:e5b9 with SMTP id
 d9443c01a7336-2f1b9beee5fmr117670255ad.0.1796706659439; 
 Mon, 07 Dec 2026 21:10:59 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791c626sm58129705ad.35.2026.12.07.21.10.55
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 21:10:58 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Xuanzhe Yu <xuanzheyu6@gmail.com>, Yige Jiang <yigejiang86@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix map leak when copying the MEM_MAP result
 fails
Date: Tue,  8 Dec 2026 13:10:52 +0800
Message-ID: <20261208051052.18332-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When copy_to_user() fails at the end of fastrpc_req_mem_map(), the
mapping just created on the DSP is meant to be undone with
fastrpc_req_mem_unmap_impl(). req_unmap is zero-initialised and only its
vaddr and length are filled in, but fastrpc_req_mem_unmap_impl() looks
the map up by fd and remote address, so it searches for fd 0, logs "map
not in list" and returns. The DSP mapping is left in place, and the
fastrpc_map, with its dma-buf reference, stays on the list until the
device file is closed.

Set req_unmap.fd to the fd of the mapping being undone.

This was found by an LLM-assisted static analysis tool under
development. It was not reproduced, as no hardware with a FastRPC DSP
was available; the change was only compile-tested.

Fixes: 5c1b97c7d7b7 ("misc: fastrpc: add support for FASTRPC_IOCTL_MEM_MAP/UNMAP")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.
    
    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. Not run on hardware.

 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627bdaf2..7922025ef85b 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2260,6 +2260,7 @@ static int fastrpc_req_mem_map(struct fastrpc_user *fl, char __user *argp)
 
 	if (copy_to_user((void __user *)argp, &req, sizeof(req))) {
 		/* unmap the memory and release the buffer */
+		req_unmap.fd = req.fd;
 		req_unmap.vaddr = (uintptr_t) rsp_msg.vaddr;
 		req_unmap.length = map->len;
 		fastrpc_req_mem_unmap_impl(fl, &req_unmap);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

