Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A500606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzMAd7SM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DEED10F23E;
	Tue, 29 Dec 2026 12:57:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87C2E10F23D
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 12:57:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C0EA600FF;
 Tue, 29 Dec 2026 12:57:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798549027;
 b=zmigApevAh4xBWhoH+k+i2Bl0weM2iDFvdhMVyCw3sWKxhnIBkIjO5sljUFuZdyx42UU
 bUOHVXZ6tcC3ZSQbLjqOJM5Uw9jKd3saR8aADkzL8NF6gWZkJeFjZR7Ss9tlaGKNNl+QP
 KDlM7ZQmWkz9qrlkio9t3gsceO1lsZzmaZq0MPZcxLKXQ/72pbYEZPmVKWrggTtig7F9Q
 8jSteqjRMevhdnMHkDlyhDXbN+kTFmLF7rC3yDGBYfCs43XUSgYq2RjyKcuURUWJ9NO2z
 99L/lsSnnwieeeKqJUk9PNUZbQ2sSWSx/TfSJZ7ODhzTqxHXgVW++yd2ff9FXRS6C4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798549027;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=dPnrZ8pNEOpcv8K8jlKHHd79aGCX2/ajRWm8PPK0B0Q=;
 b=mDUKoD+kUfQoCbJUuVX7gLi93QGs2FFSRmg2edV2iXCsx7+DuwEYqKz+2UwdTddmzcwC
 0lkRe7GrUoTd1j9z+SOpjr6puUvuP1iK66NMrEnbqOx8+QFFE5JeRoVsMoJxhX3a72Iza
 D+fav3ZVL2+wyT7P67bZLubE4xNX2QU13zidXhNuAw/1ieH+25XYOQan+xMFQIRlY4vhh
 qaUfJhZfIzPia3YuNHKTzpY+UM8if6EE9pDnDKgbT3jr2844q669SJgVQpBvz/1SKPC/j
 PMDgvQwX517tuFe9kVsxCHOas+km7V9bWT4GfY8Jpl6POnlOBZaCR2AghQCfXkSmIPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4D2301F000D9;
 Tue, 29 Dec 2026 12:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798549027;
 bh=dPnrZ8pNEOpcv8K8jlKHHd79aGCX2/ajRWm8PPK0B0Q=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=LzMAd7SMK1D1JRHy91JvZwtUOeojhao/D2Sb7O85vvfUMwQSRcx2oqmzaZ7g4ZLtw
 w/Ez4b8+EKSfZnwBcleZpoyy+VBO7MxllrQYG44SiIdzZ1KIeGEpAwPTptyE+xIkvM
 A3yEMO1CYxVf2VUlLcHvjDht4A/pWGJEn+vNHHrazuGpFkI01t1BIq/P8f187uD+Yi
 Kv21slelpB85zEMpu3lXz88vvNICsfxUPpQh45cgBAWCyUfUOVVtiCEomYeo0h5RS7
 OmmUQQfuv/WuCc4JvaMnXRSctNT1xeV8NH17LGaN8Qh1qFyzGr6LivyVT/YvsLwYTA
 pTImzTqcUaWPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D0D3C5865C;
 Tue, 29 Dec 2026 12:57:06 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:57:07 +0200
Subject: [PATCH] misc: fastrpc: don't leave a freed buffer on fl->mmaps in
 fastrpc_req_mmap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-18-v1-1-563cee266da7@akamai.com>
X-B4-Tracking: v=1; b=H4sIACKuM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdQwtdw5TkpCQzi8RkUzMzJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAG4fFcZoAAAA
X-Change-ID: 20261228-p-18-1dcbb68ac566
To: Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jianping Li <jianping.li@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549026; l=2739;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=6E6Uv8pLofqXhmPQJJ/qq3XYzBJTXJT9CnwetpabC4s=;
 b=AHIVPwTF1Cs7OSHyXSVVxVKfvCRJL0P0vFvvBneWKPGkB6Fm4bmYppRKtdRRGa3Q5JwdfVPul
 erpiMzbINfXCRM9J6Wdah0K6ZjF2mJ+8AWh+Weu4ry5DiZeqweNS58r
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: smorag@akamai.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shahak Morag <smorag@akamai.com>

fastrpc_req_mmap() adds the new buffer to fl->mmaps before it copies the
result back to user space. If copy_to_user() fails, the err_assign path
calls fastrpc_req_munmap_impl(), which unmaps and frees the buffer.

Commit 6102ceb4eab8 ("misc: fastrpc: Remove buffer from list prior to
unmap operation") moved the list_del() out of fastrpc_req_munmap_impl()
and into fastrpc_req_munmap(), but did not update this second caller.
Since then the error path frees the buffer while it is still on
fl->mmaps, so a later FASTRPC_IOCTL_MUNMAP walks freed memory and
fastrpc_user_free() frees the buffer a second time on release.

Only add the buffer to fl->mmaps once copy_to_user() has succeeded, so
no other thread can find it before it is fully set up, and do the debug
print before that. If the unmap in the error path fails, the buffer is
still mapped on the DSP, so put it on fl->mmaps to be freed on release,
as fastrpc_req_munmap() does.

Found with an AI-assisted code review (Claude Code).
Compile-tested only (x86_64, COMPILE_TEST); not tested on hardware with
a FastRPC DSP.

Fixes: 6102ceb4eab8 ("misc: fastrpc: Remove buffer from list prior to unmap operation")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
 drivers/misc/fastrpc.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 717856b602e2..1ed841b03850 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2245,10 +2245,6 @@ static int fastrpc_req_mmap(struct fastrpc_user *fl, char __user *argp)
 	/* let the client know the address to use */
 	req.vaddrout = rsp_msg.vaddr;
 
-	spin_lock(&fl->lock);
-	list_add_tail(&buf->node, &fl->mmaps);
-	spin_unlock(&fl->lock);
-
 	if (copy_to_user((void __user *)argp, &req, sizeof(req))) {
 		err = -EFAULT;
 		goto err_assign;
@@ -2257,10 +2253,19 @@ static int fastrpc_req_mmap(struct fastrpc_user *fl, char __user *argp)
 	dev_dbg(dev, "mmap\t\tpt 0x%09lx OK [len 0x%08llx]\n",
 		buf->raddr, buf->size);
 
+	spin_lock(&fl->lock);
+	list_add_tail(&buf->node, &fl->mmaps);
+	spin_unlock(&fl->lock);
+
 	return 0;
 
 err_assign:
-	fastrpc_req_munmap_impl(fl, buf);
+	if (fastrpc_req_munmap_impl(fl, buf)) {
+		/* still mapped on the DSP: free it on release */
+		spin_lock(&fl->lock);
+		list_add_tail(&buf->node, &fl->mmaps);
+		spin_unlock(&fl->lock);
+	}
 
 	return err;
 }

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-18-1dcbb68ac566

Best regards,
--  
Shahak Morag <smorag@akamai.com>


