Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31507606A6A7
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFtNVReP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 881B010E673;
	Tue, 29 Dec 2026 16:15:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4E2010F645;
 Tue, 29 Dec 2026 16:14:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C907F60D2B;
 Tue, 29 Dec 2026 16:14:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798560893;
 b=hhr9wARI7au9mkvPrdgr0OPs4Y6Fq866UMnTrOF90Iju1CtZMllMrv27B9SsA9QDA+Te
 57AzogXl6gQGEqsG40Y8ez90726h2KUAgPV6GwD+IvfBvtvlluchCPDAVlVXtJroh2U6C
 zelCVNGjc7r3xc1XuhpgD5a2UTXYcKz4VONFR6Ncc4oRgHJA+k76CwC3DvKujiKLhfMhc
 kHNgfPjZvT671kKJmMkNTjhmaMiE8V//oJ2REpkrxt8u3xG0rpX5bBZhFkicFaeUTl4jb
 dgTG+TcKI5PGXZicF5HeryFKkkJf/90mPXYfvB0MzglxlileeaiOD2xmmQglE18cAFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798560893;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=uXfey0O/m7VsNUj7ODLb7qal/8IHPM3VirfnBuifREU=;
 b=JXcN/EQs9KiSLmtBxXu9yJORvLex9wDdKpZrV+hce6p7simx4LdN90VuMMa/6QOaL75/
 xwI7fxrIcMan3xKZxmI6azaJ4szveggvYY7XEwcoQaTGYwTmn3mTEKYO+7WM9GUhQ7DCM
 AsJbuwLYabHG5JWoDhhXyHTzOp2mpIzm0OD5UqVtWVQaTCUn6CrPW3pzg1jssU7ohxm/a
 8EP76VVXrntRNL4gSVTdG+qaALy0pCGsp+33teC8/Kk8lQXmp8UwOcVp1A1Pam21dXrtx
 uDHoKXLcg86I1t2NE9GaVsQrru4jB76SAOP+vuR1v868kCqZIhsL084cwdgS9M6bRbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C75121F000D9;
 Tue, 29 Dec 2026 16:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798560893;
 bh=uXfey0O/m7VsNUj7ODLb7qal/8IHPM3VirfnBuifREU=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=WFtNVRePTTi1bOfzsSpJoDXeyyeDCQ3te88EpfP8JRUhqX1ZCqhyOS+t3Kq7oIci3
 RyP/9qpllVzl0jijzaniwc1PTx/apgAXE57LntHyIB60yfTTnddhn1fPiD57LQ1VVc
 Ag8mpLUO2UYBikpmD+aKel849rtDxg122vgp6DWSjUnm7zYFeb5wQcroDtkcRlslkY
 Jl9uMq+Tbp5IPMkB1xWp+7prjxy9vUuePuF5lVNmugNNPZC5Wqze9IOEn9jhRnTL3J
 CTapcMmrpKzv9S9nRW8BeAX2ZO1jAA4bUeplwcPLVeEHg9oSHuZGq9hSbr+XelOhCR
 sPhhgrrl8QtCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 25DCE58731;
 Tue, 29 Dec 2026 16:14:52 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Subject: [PATCH v2 00/10] drm/msm: create the connectors from common code
Date: Tue, 29 Dec 2026 18:14:25 +0200
Message-Id: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGHcM2sC/0WOwQ6CMBBEf8X07BpaCIon/8NwwHara2wLXSAaw
 r9b0Ohlk9mdnTeTYIyELI6bSUQciSn4JNR2I/St8VcEMkkLlalSKlWBiQ4cO7hEMumqg/eo+xA
 ZbF7JoihkbrAS6b+NaOm5Zp/rj+bhck/uJfDriNgNCdr/bTfiFPdaG41y2a7wbK/UD26I20fzA
 vI9RttohFFCBnl50DKzWCprToF51w3NQwfndmmIep7nN8Y7HOvwAAAA
X-Change-ID: 20261229-drm-msm-bridge-connectors-f39144413de9
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: Phong LE <ple@baylibre.com>, Francesco Dolcini <francesco@dolcini.it>, 
 Russell King <linux@armlinux.org.uk>, 
 Douglas Anderson <dianders@chromium.org>, 
 Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, platform-driver-x86@vger.kernel.org, 
 linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6002;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mRNJ6YhJSnQIIsV3JaFDLSsyl5nGebzdH/zATAjxPao=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bxnZQduSK+Qcf/bZSRX2vy24/JkVXdvZ+T0fLC5Yz+S
 XKPAlw6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjARmyvs/5MdHC8n8JU9n/Jk
 zuxNX2p3TlUJbTi55eTa254MHx7M3LjbXTJpRuzbBX1b11/MqL6yRKJtufbpLcWuVyU4E9jSDQO
 v8s7K1a6/fPDCca0riROjj2uEt5YlZIaze/Dvn/JdpCWpKuICg/JzBb9+nj8mQRUf1Osey7FliP
 LmcV6WEqli7/DxvLo4xnN/G/P9rnWzNBZ/4PyReaDvY0/S34izzM01+7++vGalG522L4JxXtP93
 CPWZ+crJTssXvm/dvk6sVa2xIs7vp+84/5rxocVbm03vzaI67Ts7f3dERklHpp71WmW5GNJSeYu
 ptS5idxGzuqi82+UxU/Z6hBYOfuE/fPeZZzReytMFd3LAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Connector creation in drm/msm is open-coded in each backend (DPU, MDP5,
MDP4) and in each display sub-block (DSI, DP, HDMI). The DP and HDMI
blocks also store the drm_connector they created and look at it later,
coupling each of them to a connector it does not own. This is in the way
of DP MST, where the main DP connector created by drm_bridge_connector
has to go and only the per-stream connectors are kept.

Move the connector creation into common code. The backends only create
the encoders, the sub-blocks only attach their bridge chains, and
msm_kms_init_connectors() creates a bridge connector for each encoder
with a bridge chain. The HDMI and DP blocks stop storing the connector
and take it from the atomic state or from the callback arguments. The
DP subconnector property is attached by drm_bridge_connector_init() to
any DisplayPort bridge connector instead of being open-coded in msm.

These patches were part of v1 of the "drm/msm: introduce the struct
msm_display interface" series [1]. They don't need that interface, so
they are now sent as a separate series, keeping the revision number.

The DP patches follow the stream helpers that the DP MST preparation
added to msm-next. The MST series itself needs a small update on top of
this one, see the notes in "drm/msm/dp: stop storing the connector in
struct msm_dp".

The series is based on msm-next merged with drm-misc-next, so that the
drm_bridge patch also covers the HPD callbacks of the bridges pending in
drm-misc-next.

[1] https://lore.kernel.org/r/20260722-drm-msm-display-interface-v1-0-368c10fe62fd@oss.qualcomm.com

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Split from the "drm/msm: introduce the struct msm_display interface"
  series and moved before the interface patches
- Rebased onto msm-next, reworked the DP connector patches for the
  stream helpers added by the MST preparation
- Pass the connector to the DP enable and post_disable helpers
- Skip encoders without a bridge chain when creating the bridge
  connectors (Sashiko)
- HDMI: pass the connector to msm_hdmi_audio_update() and the sink type
  to msm_hdmi_set_mode() instead of caching is_hdmi in .hpd_notify,
  which missed forced connectors (Sashiko), renamed the patch
- Pass the connector to the bridge .hpd_enable and .hpd_disable
  callbacks, so that the HDMI HPD code gets the sink type from it
- Moved the drm_bridge patches to the beginning of the series
- Based on msm-next merged with drm-misc-next
- Call drm_edid_connector_add_modes() from the DP .get_modes callback
  instead of msm_dp_display_get_modes()
- Link to v1: https://patch.msgid.link/20260722-drm-msm-display-interface-v1-0-368c10fe62fd@oss.qualcomm.com

---
Dmitry Baryshkov (10):
      drm/bridge: pass the connector to the HPD enable and disable callbacks
      drm/bridge-connector: attach the DP subconnector property
      drm/msm/dp: drop the always-true yuv_supported argument
      drm/msm: create the display connectors from common code
      drm/msm/hdmi: stop storing the connector in struct hdmi
      drm/msm/dp: drop redundant panel->connector
      drm/msm/dp: use drm_display_info in mode_valid callbacks
      drm/msm/dp: guard subconnector setup on the connector type
      drm/msm/dp: stop storing the connector in struct msm_dp
      drm/msm: create the bridge connectors from common code

 drivers/gpu/drm/bridge/analogix/anx7625.c          |   4 +-
 .../gpu/drm/bridge/cadence/cdns-mhdp8546-core.c    |  19 ++-
 drivers/gpu/drm/bridge/chrontel-ch7033.c           |   6 +-
 drivers/gpu/drm/bridge/display-connector.c         |   5 +-
 drivers/gpu/drm/bridge/ite-it66121.c               |   4 +-
 drivers/gpu/drm/bridge/lontium-lt8912b.c           |   5 +-
 drivers/gpu/drm/bridge/lontium-lt9611.c            |   2 +-
 drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c       |   6 +-
 drivers/gpu/drm/bridge/tda998x_drv.c               |   4 +-
 drivers/gpu/drm/bridge/ti-sn65dsi86.c              |   4 +-
 drivers/gpu/drm/bridge/ti-tfp410.c                 |   6 +-
 drivers/gpu/drm/bridge/ti-tpd12s015.c              |   4 +-
 drivers/gpu/drm/display/drm_bridge_connector.c     |   8 +-
 drivers/gpu/drm/drm_bridge.c                       |  10 +-
 drivers/gpu/drm/mediatek/mtk_hdmi_v2.c             |   4 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |  36 +----
 drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c           |  25 +--
 drivers/gpu/drm/msm/disp/mdp5/mdp5_kms.c           |   9 +-
 drivers/gpu/drm/msm/dp/dp_display.c                | 171 ++++++++++++---------
 drivers/gpu/drm/msm/dp/dp_display.h                |  11 +-
 drivers/gpu/drm/msm/dp/dp_drm.c                    |  30 +---
 drivers/gpu/drm/msm/dp/dp_drm.h                    |  11 +-
 drivers/gpu/drm/msm/dp/dp_panel.c                  |   9 +-
 drivers/gpu/drm/msm/dp/dp_panel.h                  |   6 +-
 drivers/gpu/drm/msm/dsi/dsi.c                      |   6 +-
 drivers/gpu/drm/msm/dsi/dsi.h                      |   4 +-
 drivers/gpu/drm/msm/dsi/dsi_manager.c              |  13 +-
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |  27 +---
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  11 +-
 drivers/gpu/drm/msm/hdmi/hdmi_audio.c              |   8 +-
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             |  15 +-
 drivers/gpu/drm/msm/hdmi/hdmi_hpd.c                |  12 +-
 drivers/gpu/drm/msm/msm_drv.h                      |   5 +-
 drivers/gpu/drm/msm/msm_kms.c                      |  88 +++++++++++
 drivers/gpu/drm/msm/msm_kms.h                      |   3 +
 drivers/platform/arm64/acer-aspire1-ec.c           |   2 +-
 include/drm/drm_bridge.h                           |  13 +-
 37 files changed, 330 insertions(+), 276 deletions(-)
---
base-commit: 4a0685389856f58d1c046ba2b81d60054d1aa567
change-id: 20261229-drm-msm-bridge-connectors-f39144413de9

Best regards,
--  
With best wishes
Dmitry


