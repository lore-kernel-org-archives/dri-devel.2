Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4340C606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=svUcmIap
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E55710FED8;
	Tue, 15 Dec 2026 13:25:22 +0000 (UTC)
Received: from forward204a.mail.yandex.net (forward204a.mail.yandex.net
 [178.154.239.89])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F4BC10E8AD;
 Tue, 15 Dec 2026 13:25:12 +0000 (UTC)
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net
 [IPv6:2a02:6b8:c0e:500:1:45:d181:d105])
 by forward204a.mail.yandex.net (postfix) with ESMTPS id C780782061;
 Tue, 15 Dec 2026 16:25:09 +0300 (MSK)
Received: from mail-nwsmtp-smtp-production-main-84 (unknown)
 by forward105a.mail.yandex.net (postfix) with ESMTPS id 75C13147E11;
 Tue, 15 Dec 2026 16:25:06 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id
 tOYI4BGXK4Y0-wcXGaqu1; Tue, 15 Dec 2026 16:25:05 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
 t=1797341105; bh=asPuktblQg2FN2HCSxthX04hA8uVEor75UPg8s0htIw=;
 h=Message-ID:Date:Cc:Subject:To:From;
 b=svUcmIapXp2TrDNff6NXacCjgYolkr+yhlMbv4uSwjmkcSgcw3BzoN2aRF775Wkr2
 M8iz9I7OMMuK6fvseVlkVpjRwp32pDVP+l3OicA6G22E+meJX7FcWQy51mbycT9iwN
 WtVEDEvm+aniap/Qhdalbckp494MK817i/Fql2cI=
Authentication-Results: mail-nwsmtp-smtp-production-main-84;
 dkim=pass header.i=@yandex.com
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Francesco Magazzu <postadelmaga@gmail.com>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, xnderv@yandex.com
Subject: [PATCH 1/2] drm/nouveau/pmu: propagate errors sending MEMX_MSG_EXEC
Date: Tue, 15 Dec 2026 16:24:54 +0300
Message-ID: <20261215132447.5f503a90-1-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the PMU command FIFO stays full, gt215_pmu_send() returns -EBUSY
without queuing the request or filling in the reply. nvkm_memx_fini()
ignores the error, may log uninitialized reply data and returns success.

Check the send result before using the reply. Free the script on all
paths and return the error to the caller. Discarding a script without
executing it still returns zero.

Fixes: ff4b42c7532e ("drm/nouveau/pwr: initial implementation")
Signed-off-by: Alex <xnderv@yandex.com>
---
OpenAI Codex helped trace the error and prepare the change and a
standalone C test. The test injected -EBUSY at the PMU send call
with hardware access stubbed out. No GPU fault was induced.

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
index cdbadb5b71d7..f9a9a5954107 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/memx.c
@@ -76,6 +76,7 @@ nvkm_memx_fini(struct nvkm_memx **pmemx, bool exec)
 	struct nvkm_subdev *subdev = &pmu->subdev;
 	struct nvkm_device *device = subdev->device;
 	u32 finish, reply[2];
+	int ret = 0;
 
 	/* flush the cache... */
 	memx_out(memx);
@@ -86,14 +87,18 @@ nvkm_memx_fini(struct nvkm_memx **pmemx, bool exec)
 
 	/* call MEMX process to execute the script, and wait for reply */
 	if (exec) {
-		nvkm_pmu_send(pmu, reply, PROC_MEMX, MEMX_MSG_EXEC,
-			      memx->base, finish);
+		ret = nvkm_pmu_send(pmu, reply, PROC_MEMX, MEMX_MSG_EXEC,
+				    memx->base, finish);
+		if (ret)
+			goto out_free;
+
 		nvkm_debug(subdev, "Exec took %uns, PMU_IN %08x\n",
 			   reply[0], reply[1]);
 	}
 
+out_free:
 	kfree(memx);
-	return 0;
+	return ret;
 }
 
 void
