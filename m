Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21431606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1K06wf/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EB071127E5;
	Wed, 16 Dec 2026 11:40:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D87E51127BF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:40:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F1AD3605CA;
 Wed, 16 Dec 2026 11:40:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797421243;
 b=jRQfC2qXIwK2kRTdFy+xctP3kere27pOS80/EMMnOpfLTk0boxlVmi38LO1JAh/E788r
 8XfuYL/eEoMzekhzs8u3SxFDhPI7GGBpAuiU8Ys+jiJqdyk3Z2HxmOwIyg7WBl8/87cEW
 OaxQPMiZfvmkrlEONcqX5vWCseqpNczZuwCqBCZOtJUMXzedQSKnZf27y05i+LYXUylF9
 uOSCLFnLtqAii4X4qlNBFOiX1o5z0lfxjUxR8QkPufEHHr+2GnEEBAl9H+EhfFXTtv3f8
 wDDb7ipl+QVtFLcgMXNwT4CIxC1jt903DSrJrsShodkJFx6+pxPEwwyscBNnePRwSKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797421243;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=HQczFAJtnqDUUVtuLRGfK4V+UEyw9cwULt/PdqPd6Xw=;
 b=jg3x0vS5DU1xUzZw4q2rDTHFwjSfdsLEKDOlcxBkWTCPX41eLXSjkK11x6Ogeh0uqEwr
 Ex3AqxsP4uHyocpbZSK7GrD2xOUjEPHP+qM3/rIZEE5PiyBdMIf9H8OKkKUI1mJJxTZoF
 GyHbnjwjzxcvkbcXwuCQ0mJOK/J0CnNZj67AF52rJZ9XlnMIswMcy0gGj7p/7CgQaguZq
 vd51GcimmjPNKhnwo8SaZlVLYOK6zQnVrN6xCvxa8z1l6xDxceCcRqh4bTmDaFJVWePCo
 QNbZd3UfRQ6IJXNeisaUdOccFomSNgPq71JXWnpqKYfEpUO0zwFk7io7TYNuzdldDBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3CCD41F00936;
 Wed, 16 Dec 2026 11:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797421243;
 bh=HQczFAJtnqDUUVtuLRGfK4V+UEyw9cwULt/PdqPd6Xw=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=P1K06wf/F27hWkLyCPx+sJ/atBP6D1ND2cGv/2hMlzM5/HpNpqGNgGo3IjnDzTgBm
 qM0HYMAkJSptWrNKDQCkpeng4nttW8YPzE7QH7TTnc11tZOVqauPIpCkN7XfqTbF1k
 LNZp8sQ5bUWUax6UlBNCewbvQArN4BIY/Dmnpq6ewexvg6MYfQ6Z4FX7SNn6AQZnKK
 pE5rbncQREQ4jNZgMY5c4kibnUvEfvOkp0qAz4nCsNAUYO/dJcEj8qRoXM9mUQbzYC
 mvAYsg1D83d6MInjoOCP3M8aDrsA4C3CKT1LAbSPlA4oyrNlFiUNa/CyCOIWnDvg/M
 SvK/XOZ/GE03w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9552354657;
 Wed, 16 Dec 2026 11:40:42 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 11:40:41 +0000
Subject: [PATCH] accel: ethosu: Add read fences for input buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-ethosu-read-fence-v1-1-95025a391d3e@gmail.com>
X-B4-Tracking: v=1; b=H4sIALh4ImsC/yXMQQ6DIBBG4auYWXcSIIaFVzFdUPjRcYGG0aaJ8
 e6ldfkt3jtJUQVKQ3dSxVtU1tJgHx3FOZQJLKmZnHHeOusZ+7zqwRUhcUaJ4BySNei9yaan1m0
 VWT7/5/i8rcdrQdx/I7quLw8VmQV1AAAA
X-Change-ID: 20261216-ethosu-read-fence-fad10e460f04
To: robh@kernel.org, tomeu@tomeuvizoso.net
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 ogabbay@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421241; l=2298;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=IHpXKCW4SdRqRk57WtS74EQ33tAvaV/Z6wosPVohrcM=;
 b=Zsbz6b5X62w7tV8ZbdBsUmFAZu8uoG/GwaxkItC/T2zB31pGLXcH4VTCSevJdkBIU/1XEJMAt
 cmo1n3h08B1BIQQJvO+3fOXbEUn7E8UozSQ00q6NXPUvXfqPs1KtGXA
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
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
Reply-To: shyckless@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

ethosu_acquire_object_fences() collects the implicit dependencies of
every region BO, but ethosu_attach_object_fences() only adds the job's
completion fence to the BOs of output regions:

	for (i = 0; i < job->region_cnt; i++)
		if (info->output_region[job->region_bo_num[i]])
			dma_resv_add_fence(bos[i]->resv, fence, DMA_RESV_USAGE_WRITE);

A BO that is only used as an input gets no fence for the job. So
DRM_IOCTL_ETHOSU_BO_WAIT can return before the job has finished reading
it, and waiting for write access on an exported dma-buf does not wait
for that read either. A later writer that relies on implicit
synchronization can then overwrite the input while the NPU is still
using it.

Add the fence to the other region BOs as well, with
DMA_RESV_USAGE_READ. Space for one fence is already reserved for every
region BO in ethosu_acquire_object_fences().

The same problem was fixed in the Rocket driver by commit 4d8cb7be620e
("accel/rocket: publish read fences for input buffers").

Found with a static analysis tool and checked by hand.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on arm64 (W=1). I don't have Ethos-U hardware.
---
 drivers/accel/ethosu/ethosu_job.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index d4fc71436cae..2a98f6dfd214 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -109,9 +109,13 @@ static void ethosu_attach_object_fences(struct ethosu_job *job)
 	struct drm_gem_object **bos = job->region_bo;
 	struct ethosu_validated_cmdstream_info *info = to_ethosu_bo(job->cmd_bo)->info;
 
-	for (i = 0; i < job->region_cnt; i++)
+	for (i = 0; i < job->region_cnt; i++) {
+		enum dma_resv_usage usage = DMA_RESV_USAGE_READ;
+
 		if (info->output_region[job->region_bo_num[i]])
-			dma_resv_add_fence(bos[i]->resv, fence, DMA_RESV_USAGE_WRITE);
+			usage = DMA_RESV_USAGE_WRITE;
+		dma_resv_add_fence(bos[i]->resv, fence, usage);
+	}
 }
 
 static int ethosu_job_push(struct ethosu_job *job)




