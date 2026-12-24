Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DA2606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o27U798B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 129E610FE18;
	Thu, 24 Dec 2026 10:01:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 525AA10FE18;
 Thu, 24 Dec 2026 10:00:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3A7D2435E1;
 Thu, 24 Dec 2026 10:00:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798106444;
 b=U05u2YzyTatFuRt8uPZK4I0LbRLPvORUFnXQJj9rOg4QoIdhHXml/hJQa0wthITX3NOb
 gUnFCi2Vd58P+GnRdVXI1+hBMSnkj66SP0RFTrQUDb+DXSKGAc4zqTdiakne6IFURSqgF
 uCKDgSUD5Oah+OKJvbWLxBq/ZxN1G/GuAJeyhClw9B6WW3RLdbW//6zAiWWBB1H6LK6GN
 aR7D94Gi8R0dmPgXyltVaDH9FhXq2F9TiNImFsJLVDwmcg0tC1sE57XJs58sGU1qwV82g
 womjrgj+KcYl7CajwQxZcKyEC8mGL+cNFRaInEUd6nNGdNGNFaoq9TrdUFqC+9rct7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798106444;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=bCjdaKN5nAlcAND8L8+0+t+k0+r9DHyoxLaj6CEeqz0=;
 b=Rt3/fxayjs+sY0K6ANEIGfcwTLP5GF9/fWmY3WZiKfpzhLozZxNNfjZoshMz79nKn+VH
 IjTKUKatIOO03Ic/kzVMoVzK2SJy8UCa4iId9cEiJqICZgYFhGTspKw+Ui2dmrWSUKv2r
 4HXDS/zz3m5pHPZKEg1VHvMJh0o7v6fW6MSimjP+uWOmHW/fU17gZj3i7TIbXDzY1D8bQ
 d5KnJ7L9JDvaecDtaLoRg5oLSLOew6psDQ+FGHGCKRRoVgWg4Vf4fRU0JJMigKSoW3+pK
 V65Kju45mRAKBmmFvpiJ9v7yliNHu8Lf07ogBjO/Y5pcDjIVKbIqKp6+KSvhO0PBwEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8B3D31F000DE;
 Thu, 24 Dec 2026 10:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798106444;
 bh=bCjdaKN5nAlcAND8L8+0+t+k0+r9DHyoxLaj6CEeqz0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=o27U798BpxFgPptRBEw0FMmfssJjQxdK48LE4assdn0Ozk01sNayCxUH1o50BAmi7
 v3VFwuG0G5Jc7thOZ88zDacJIiLLWYcAOybIWGe3N+Lc410PnUcx48q9kqciauowxw
 +o0YtYrhhr9SH9vrLzPVHTTxjIYDbRjhmUj7MKh9M89Q2WBLIHP1i0flNCwz8MkhLW
 8PNlUgyW8jLGPaWEpWUZq49gf+hVX+10LWZQrFvCmHQXLVrdi1H6LQCFg8XdB3yPGv
 xdvQKCMSGuemkDR1PovenNSI7b/H4RGDKtFevjjXsij2wwu2JgqAqyWC/706YgHzhG
 gTc2L3Qo+a1nQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1B3DA57491;
 Thu, 24 Dec 2026 10:00:43 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 24 Dec 2026 11:00:37 +0100
Subject: [PATCH 2/2] drm/msm/dpu: stop the timing engines the bootloader
 left running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-beryllium-dpu-v1-2-0b1ce731df8f@protonmail.com>
References: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
In-Reply-To: <20261224-beryllium-dpu-v1-0-0b1ce731df8f@protonmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 David Heidelberg <david@ixit.cz>, Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798106441; l=2452;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=5GMWcteQa3dZ76qTlOuwgDmaPCb6whzLpxDmyRpaMOk=;
 b=6v2QLko5aWHlITmZQTgc4pSXBPC4bsM783t09Un0+/RXpGEKFsOJaZShUQMuQgLQr6T0HfIeP
 Cl3ya2rFAVxBNcfW8u+L8mVW4tRXVoiSuYhO99aJ7r0849VXfXMb0e5
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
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
Reply-To: petr.hodina@protonmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Some bootloaders, e.g. the one on the Xiaomi Poco F1 (SDM845), hand
over with an INTF timing engine still sending frames to the DSI host.
The host and PHY are then set up under a running stream, so panel reads
fail and the link collects FIFO errors.

Stop every running timing engine when the DPU initialises, before any
modeset touches the interfaces, and wait for it to finish the frame it
is sending.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 36 +++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 63ced16ff436..71272079a62f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -11,6 +11,7 @@
 
 #include <linux/debugfs.h>
 #include <linux/dma-buf.h>
+#include <linux/iopoll.h>
 #include <linux/of_irq.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
@@ -1168,6 +1169,39 @@ static void dpu_kms_setup_dp_phy_intf_sel(struct dpu_kms *dpu_kms)
 						     (unsigned int[]){ 1, 2, });
 }
 
+static bool dpu_kms_intf_is_running(struct dpu_hw_intf *intf)
+{
+	struct dpu_hw_intf_status status = {};
+
+	intf->ops.get_status(intf, &status);
+
+	return status.is_en;
+}
+
+static void dpu_kms_stop_running_intfs(struct dpu_kms *dpu_kms)
+{
+	for (int i = INTF_0; i < INTF_MAX; i++) {
+		struct dpu_hw_intf *intf = dpu_rm_get_intf(&dpu_kms->rm, i);
+		bool running;
+
+		if (!intf || !intf->ops.get_status || !intf->ops.enable_timing)
+			continue;
+
+		if (!dpu_kms_intf_is_running(intf))
+			continue;
+
+		drm_dbg_kms(dpu_kms->dev, "stopping INTF_%d left running by the bootloader\n",
+			    i - INTF_0);
+		intf->ops.enable_timing(intf, 0);
+
+		/* the engine stops at the end of the frame it is sending */
+		if (read_poll_timeout(dpu_kms_intf_is_running, running, !running,
+				      1000, 100 * USEC_PER_MSEC, false, intf))
+			drm_warn(dpu_kms->dev, "INTF_%d did not stop\n",
+				 i - INTF_0);
+	}
+}
+
 static int dpu_kms_hw_init(struct dpu_kms *dpu_kms)
 {
 	struct drm_device *dev = dpu_kms->dev;
@@ -1279,6 +1313,8 @@ static int dpu_kms_hw_init(struct dpu_kms *dpu_kms)
 		goto err_mmu_destroy;
 	}
 
+	dpu_kms_stop_running_intfs(dpu_kms);
+
 	dev->mode_config.min_width = 0;
 	dev->mode_config.min_height = 0;
 

-- 
2.56.1


