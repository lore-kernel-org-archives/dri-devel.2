Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB9F606A339
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZ0dbyoz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75C6510FF95;
	Tue, 15 Dec 2026 14:53:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C1A010E5F3;
 Tue, 15 Dec 2026 14:53:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 447FB4521E;
 Tue, 15 Dec 2026 14:53:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797346428;
 b=QrV/SP7v0NnxoxucyirsdMYShUMgUM4gD/VfGhffe8jGmxW+if5uMRF++f0t5T6s8XCb
 QaNgq6+CFkgKzMWLA7nv7MAyspCPVKUMiXciccr4oDo8XTtT6AIh48uTnOaHkY4m/6vFf
 rHjmFuL/w+nzHGVyPmvK0oGpLKGEJYckDe7skXagq00Dc9dzbRcV+zS8EOZ/Bpn+hE/Rl
 Ki9D/RcaQtRcP7ccXLlEHxGpiIgrPCNo78+ZLADrj3aHiZtxS0wkXRzqNiMNe1Qt00XPl
 MOPX8Yu0eVV2BV3OlAy0jl4u8J6kev5QhJaX1bGHm2iolw0tL5tyXEZ66ayi+y59ySA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797346428;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=iXgXMBi0vlxywD/4twaWPSnQ4nYqQjtizg4jXlbjHXI=;
 b=a+2swd6VG9OkNsbJJyCFYl0YwL0PkyWOHbBmM6hDDhTEOW0wED0mh2FEXL0CAG3CCHhx
 BwmzcD56SxjPIGDWBwlwgnl9FxlX+1bNMEQp2TlndgvqJv8cJQCHa3Ve08EtPK4dJH3x/
 fa6B1X45LReq76c1vmWmtnpoxKYGLUtgzsBMfesqqNB2uUxEsi0G+2Mi2RbuSleDZ/vvq
 94U9Y5DLdFNCqpInv3bSlZSA93UMxyqUcn2HIOPOGOPa6wnl5WyYUBcyWF7F3WlR4YQrR
 u3IJ6AgxYVv9BDv/IQmy9L1kMX9wzaylpfjq9Dqk0Qxq0sG/+OMU3OIG92zINmXcHbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 52DD81F00936;
 Tue, 15 Dec 2026 14:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797346428;
 bh=iXgXMBi0vlxywD/4twaWPSnQ4nYqQjtizg4jXlbjHXI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=lZ0dbyoz8fhPzduu1ib1FBksl5HI2xiTwCvvfSFMongX/gmSTXh/3cXEABJagR9zB
 MCwsRdUkF6dzYm0DMFB38PUmhkyoFikTlUv8ihwAdcohy8dEDBGbkFh/NpxBdOfOAV
 ptZNNntjtKTANLmokkGzChReI9AcJBLWD+5V+88asBQ4B7KZVBGTGyEdvQciLHd2Hv
 0jrilnOFjEyLfDfSQGg8OciLHUZCJkvUizr6BdquIMrI8q3lqJmxyiLvdCLFs+2ZP8
 wTzB7NYjVG8tx9D6d2vioM9cllJHyYGHiARO8g7zOhcRkQBdteHVC+RozJVx2JzGTP
 gDMYdhheB94hQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D9798541EB;
 Tue, 15 Dec 2026 14:53:46 +0000 (UTC)
From: Bagus Hanindhito via B4 Relay <devnull+hanindhito.bagus.my.id@kernel.org>
Date: Tue, 15 Dec 2026 14:53:47 +0000
Subject: [PATCH v2 2/2] drm/xe: Return the mapping error from xe_dma_buf_map()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-xe-dmabuf-segsize-v2-2-bfeb50d8494d@bagus.my.id>
References: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
In-Reply-To: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Bagus Hanindhito <hanindhito@bagus.my.id>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797346426; l=1610;
 i=hanindhito@bagus.my.id; s=20261208; h=from:subject:message-id;
 bh=UfUUSMtQpHBVd6/7HYybkFjtdz3BtnwzBdxrdjDcXEI=;
 b=TnqSaM6bptFjrybzH0cAbph6UbDhZt4fORe8vMI01CtLf526Yu0Ii54wCm7doKxKN2yBskdGA
 U/RmRpjveNIDbXBKtqa+0wBI8SoSDwOd3aYFg4bxEAx0ucuj2ar6Ja/
X-Developer-Key: i=hanindhito@bagus.my.id; a=ed25519;
 pk=0+Cz2ZVMrTO0M0BA4K5O3pTzRtODR/t9e15u1KX/sz4=
X-Endpoint-Received: by B4 Relay for hanindhito@bagus.my.id/20261208 with
 auth_id=1807
X-Original-From: Bagus Hanindhito <hanindhito@bagus.my.id>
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
Reply-To: hanindhito@bagus.my.id
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bagus Hanindhito <hanindhito@bagus.my.id>

xe_dma_buf_map() returns -EBUSY when dma_map_sgtable() fails. The error
reaches userspace from DRM_IOCTL_XE_VM_BIND when the BO being bound is
an imported dma-buf whose attachment gets mapped during validation.
For VM_BIND, -EBUSY means that a user fence is still busy, and
userspace drivers retry the ioctl on it: Intel's compute runtime
retries without limit, so a mapping that cannot succeed leaves the
process stuck in the retry loop.

Return the error from dma_map_sgtable() instead.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_dma_buf.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 25961d8ee7a..3afeb3c4889 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -168,8 +168,9 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 			return ERR_PTR(r);
 		}
 
-		if (dma_map_sgtable(attach->dev, sgt, dir,
-				    DMA_ATTR_SKIP_CPU_SYNC))
+		r = dma_map_sgtable(attach->dev, sgt, dir,
+				    DMA_ATTR_SKIP_CPU_SYNC);
+		if (r)
 			goto error_free;
 		break;
 
@@ -191,7 +192,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 error_free:
 	sg_free_table(sgt);
 	kfree(sgt);
-	return ERR_PTR(-EBUSY);
+	return ERR_PTR(r);
 }
 
 static void xe_dma_buf_unmap(struct dma_buf_attachment *attach,

-- 
2.51.0


