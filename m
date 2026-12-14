Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67B6606A331
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+NNC9Wv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F2D510EA2A;
	Mon, 14 Dec 2026 18:33:48 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEF9F10EA2A
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:33:42 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so24226165e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273221; x=1797878021; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
 b=h+NNC9WvhxtyyjeVmLnDQ7rKG8OPhLx02rDvEQvv2j72OHqqBCyMJW/ZKsGdZxtbJn
 XK+VgTY85MkvbepGsTjnSoOSvN5APxXjWrjGs2W5itePV+RCFwH6GYIfGXibLB1/rcii
 wdSUcTHHjUWPbrLY7UiQoQvLzBDMiggvppYlfKgNlR8a5v/B5nq4iVCizDpB/VREnXAL
 eonIhvmFoJDOO3dvyeEJ9ZEXHx1bBo8QB2JV2GCZtkWKhltm1fArA7UP+e/une3+J1vt
 Sv1mIb4113o5PhhY0c5MJI9Mkz5wEvErcsxXA6mjEM7DSiN12tqOpmnbm0IbJCPLGD5N
 PmOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273221; x=1797878021;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
 b=jTHVMzUeSU/wWPoje0MPAMFiJwFJs4qfNWSzZLEKnekKBP/PVGT6ssVLKFhJGMBBTQ
 eb9XIX0Q851gByQoeyeovgUynvxmhH+J9Kcsz/muu0Ub/M7eBKD2JLA/q1DfzY7X+eT+
 +tabIoHgq8Ky/IeLRGnlgd1lOgClrG+TSkfzqR/rIJAZGCDkxEkUaiZAeahEXyulWX4J
 3rQea3jpWFci0w8KU3FljPVBH6Mn9WYzZ0Jy41Qq3Slsi/7e1+EdaJsrIoLDgj2rq/bY
 p1DaUNp1VhO1XlXuubgPmESHSObdCNycBf/qDYC22yHZrm6sollPmWXN0Hy5BMwPz2EG
 /C9g==
X-Forwarded-Encrypted: i=1;
 AL+hErFt6TKCv5STZATwjPl7Y8s1VXCiTf8oduoonZYAePjbbiYA+amrATOcd3y74V7lmVj+3Q3Qf4gmoOE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Z3h8zFzaVs09KMhPeOl3hzpV+2jIN9rloq7DeUSk+tq/UlCNG
 jjoY7pPCYoh1dKNUayTpq9U6A5SAdTrOvdAa/smaCynJsS91nHd66iA=
X-Gm-Gg: AZFdTZebvhoQwdDSkGr9eAmzr8TeIzKmHw4TN58U+1J/0R7o75AFnVxrdk4hcUXkawr
 Bhqdua0sYbSpUqYwb4q0AQDvSmSWOtdxoJomNIQZb+6BLeygjJmSzljUwBFJj0yTGz5R2N/QR2b
 ZWC9qK+w5bdiZ9odUnAbqCN17eZqwouE2qTF7tY/hL87zChuPj6YDU41Y4zTlSA90f/7bVJmLUz
 IwZF4x1NrAtlUKBgO0eP8qsuEMnJdve1yRtdk5gyqgAjRsn5X5R9Pba99A3JzbgWsMMnTpcTL57
 A2QNMg8jzZU+hrAmq8Dz8we+rjypI1vQNvZdPS1NgdGD/uq/yCFWIKl43tSzrLeF90dhjnrNGvb
 o9ruml0rQe68J2cA/Fi4H1yOdgeOynJHIEfKBqMM0dSy5KKBZ7OuPVmKz3iWI7q5NVoqlHDDoTO
 kqwmI1/QqDGJo1UkhqFDwrwedcqZuBT4XKOSmVV1Ee4D/s+rrKr/nTi7xBKsQauF21SZa3GpNCT
 Lb9ViA7/QupD2fCOLs5uxZjOMx4/T8u81gPLGItF5hYP3ZNmPL3pKalmkscfC5s8P/e892xLK7e
 iWjI3YpZFRsPpbSqSLK9syiCwrmJFluGl5rlUccV653LgJe2z8kuAPNT4EyVXbRwtogq2I3wChU
 M5gNlf3xaET/cIbhwMQ==
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id
 5b1f17b1804b1-4bcc059a49bmr101171785e9.7.1797273220934; 
 Mon, 14 Dec 2026 10:33:40 -0800 (PST)
Received: from gm-5411 ([193.207.92.227]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897903dasm16172235e9.6.2026.12.14.10.33.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:33:40 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/2] drm/bridge: Add Rockchip RK628 video interface bridge
 support
Date: Mon, 14 Dec 2026 19:33:32 +0100
Message-ID: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds device tree bindings for the Rockchip RK628 (RK628D and
RK628F) multi-interface video bridge IC and an atomic DRM bridge driver
implementing HDMI-to-LVDS mode.

The RK628 integrates an HDMI 1.4/2.0 receiver, a bidirectional parallel
RGB/YUV/BT.1120 interface, an internal clock and reset unit (CRU) with
fractional dividers, a line-buffered post-processor (scaler, timing
generator, and CSC), a dual-channel combo TX PHY (LVDS, MIPI DSI, MIPI
CSI-2 TX, or GVI), and an HDMI 1.4/2.0 transmitter.

Patch 1 documents the complete hardware DT binding (port@0..port@4,
supplies, optional reference clock, interrupt, and reset) for
rockchip,rk628d and rockchip,rk628f so future support for the remaining
input/output interfaces can be added without DT ABI changes.

Patch 2 adds the atomic DRM bridge driver (drivers/gpu/drm/bridge/rockchip-rk628.c)
for the HDMI RX (port@0) to single- or dual-link LVDS TX (port@1,
port@2) pipeline, tested on NXP i.MX8MP hardware driving a 1920x1080
dual-link LVDS panel via RK628D.

Hardware note on HDMI RX vs. DVI framing:
Unlike simpler HDMI 1.4/DVI receivers, the RK628 HDMI receiver requires
true HDMI TMDS framing (preambles and guard bands) to lock symbol
alignment and color depth; raw DVI TMDS signalling is not supported.
When chained directly to an upstream HDMI transmitter bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR (where no HDMI sink EDID/VSDB is read),
the upstream transmitter must emit HDMI framing rather than defaulting
to DVI mode.

Changes in v2:
- Patch 2: Drop redundant <linux/mod_devicetable.h> include (Uwe
  Kleine-Koenig).
- Patch 2: Document the RK628D GPLL/CPLL/pclk_logic bring-up sequence in
  rk628_cru_init() (Chaoyi Chen).
- Patch 2: Check regmap_read_poll_timeout() return value and log an
  error if CPLL fails to lock in rk628_cru_set_cpll_rate() (Chaoyi
  Chen).
- Patch 2: Clarify RK628F 13-bit signed Q3.10 CSC coefficients comment
  in rk628_post_process_csc() (Chaoyi Chen).
- Patch 2: Switch rk628_parse_dt() to scoped __free(device_node) cleanup
  for OF endpoint and port nodes (Chaoyi Chen).
- Patch 2: Add missing 1 ms settle delay after switching CPLL to normal
  mode in rk628_cru_init() and align RK628F y2r_bt709_dc[] rounding with
  rockchip_calc_post_csc(), spotted while cross-checking Rockchip's
  reference driver.
- Patch 2: Add clarifying comments for RK628F CRU_MODE_CON00 reset
  defaults, COMBRXPHY channel alignment, Q2.14 bilinear downscale mode
  0, and unhalved sclk_vop COMBTXPHY PLL reference scaling in dual-link
  LVDS mode.
- Link to v1: https://lore.kernel.org/r/20261203013324.30650-1-gianfranco.mariotti94@gmail.com

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1938 +++++++++++++++++
 5 files changed, 2217 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1

