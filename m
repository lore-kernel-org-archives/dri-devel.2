Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF7E606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=dO3wPyNR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8747D10EA30;
	Fri,  1 Jan 2027 22:07:46 +0000 (UTC)
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3820F10EA27
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 22:07:40 +0000 (UTC)
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de
 [87.189.144.87])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id ADF8E4C442F958;
 Fri, 01 Jan 2027 23:06:18 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Dafna Hirschfeld <dafna.hirschfeld@collabora.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>, Chen-Yu Tsai <wenst@chromium.org>,
 Ryan Brue <ryanbrue.dev@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] drm/mediatek: mtk_hdmi: Signal plug-in again once the
 bridge is enabled
Date: Fri,  1 Jan 2027 23:06:00 +0100
Message-ID: <20270101220602.159297-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101220602.159297-1-pmenzel@molgen.mpg.de>
References: <20270101220602.159297-1-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de;
 s=20260906; t=1798841179; 
 h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding;
 bh=FMSekXGEOL/58YhdZpri2L165rFwW/zmaSZstXYfHj0=; 
 b=dO3wPyNRAjKkhpW+nPUQUXoQte4EXdbT+frc5BW+KBY88hWVITW/AIyrQNAXWB/XqDGXdqEWykeq
 tcUbQ79ZNn+xHYT+kcTu+DJGnwvwz2bF77t/JZqV9Xn+l3t7rrVJaIh3weyuT+8V4lB0tX1WL+luSv
 M+YV+jW46vBjmcdCwxlSGRzV2gTeHAxGy+HZ4v11phIWe/Rn8uswQ+hWabkNVfgh7KopEFZGh2xZaI
 PaXnR1j7LnCadMjPa/+DdVWFfKi2FriDGDVGxW+n0rrTfknEs+lnzEbBJUji0/JnuDMJUckJZDx3U9
 UYXL+wOFId0mmsDxFR07YT3YOGLSbqVg==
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi-codec reads the ELD in its plugged callback, but
mtk_hdmi_audio_get_eld() returns zeros until the bridge is enabled. The
callback is only called on detection, which comes before the modeset. So,
after plugging in a display, `/proc/asound/card*/eld*` and the ELD control
stay empty until a stream is opened.

Update the plugged status at the end of mtk_hdmi_bridge_atomic_enable(),
too, so that the codec reads the now available ELD.

Tested on the Acer Chromebook R13 (MT8173) with an emulated display: a
test module signals the hotplug, and the EDID is overridden through
debugfs. After plugging in the display and enabling the output, with no
stream opened, `/proc/asound/card0/eld*` contains without the patch:

    monitor_name
    eld_version       [0x0] reserved

and with it:

    monitor_name      EMULATED-TV
    eld_version       [0x2] CEA-861D or below

For reference, this is the full content with the TV Samsung UE32F6470SS,
read without the patch after a stream had been opened. The patch has not
been tested with a real display yet.

    monitor_name      SAMSUNG
    connection_type   HDMI
    eld_version       [0x2] CEA-861D or below
    edid_version      [0x3] CEA-861-B, C or D
    manufacture_id    0x2d4c
    product_id        0xa7d
    port_id           0x0
    support_hdcp      0
    support_ai        1
    audio_sync_delay  0
    speakers          [0x1] FL/FR
    sad_count         1
    sad0_coding_type  [0x1] LPCM
    sad0_channels     2
    sad0_rates        [0xe0] 32000 44100 48000
    sad0_bits         [0xe] 16 20 24

Fixes: 2e4773915223 ("drm/mediatek: Don't support hdmi connector creation")
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Developed with the help of an LLM coding assistant (Claude Code, claude-opus-5-6).
    
    The test kernels were based on v7.4-23034-g4282ca8931bb with unrelated device patches. The patched one also contained patch 1 and an ASoC hdmi-codec patch, which I send separately.
    
    The test module points the MediaTek CEC driver at a fake register page with the hotplug bits set, and calls its hotplug callback.
    
    The same problem in mtk_hdmi_v2 is addressed by https://lore.kernel.org/r/20261216-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-v1-1-d42e1a982933@gmail.com

 drivers/gpu/drm/mediatek/mtk_hdmi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 0001542f42027..4ce7992f1dd32 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1067,6 +1067,9 @@ static void mtk_hdmi_bridge_atomic_enable(struct drm_bridge *bridge,
 	mtk_hdmi_send_infoframe(hdmi, &hdmi->mode);
 
 	hdmi->enabled = true;
+
+	/* The ELD is only available from now on, so let the codec read it. */
+	mtk_hdmi_update_plugged_status(hdmi);
 }
 
 static const struct drm_bridge_funcs mtk_hdmi_bridge_funcs = {
-- 
2.56.1

