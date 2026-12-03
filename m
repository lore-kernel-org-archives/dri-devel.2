Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A38606A333
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiYOwwzt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D368112706;
	Thu,  3 Dec 2026 01:33:39 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71EA51121F2
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 01:33:33 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so8240292f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 17:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796261612; x=1796866412; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
 b=EiYOwwztiF6JkWwFbY44VTrVj+VBkf9fkpng3AQheoFKMj5cILa17ZOOnELjOGpM3n
 1Y5ws2DbRt2DRZvYeBk3ZN3sUkL/eH9aCHN7rZQhOHirDgyQaBVgeEPVVHRqM78mGBQP
 8vO+z9CIbKOJhPCGPiDh0ScZOBXolSs9wgF6rvIGcKY4PjMui2GURnH3RvzYAugGOoN7
 TwPTCQLeHqmyLzqUmiRhJ6DMZ+JkSeaIX4nsP6tBu7c39fRkU/0GhGzEfBACdAp+CkM0
 eI0nuCa76/xBhYFMzPxxOWiecrYZEUuyT8TzxLvOgDQby4Zj/GLS9qIhn8Tx8FsG5+n0
 +y0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796261612; x=1796866412;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LpY/78TCyANwdnOitGQIpsrWsiYRyOThXWOPPSvpLow=;
 b=inHM9uR9Jw5ntZSY49I82jOOK+RkDo/2Awj34IyKyU8FYBY/8m+epJ4/TUZ4LE6KTP
 zDITON79lq1W/wbztvTa4QUOy5hjoHWViU5PcjsJ303dOuf6Uk5xm3MKuHTQvUduTVb4
 zZ1yVxC9IYw4gLejlPd+LmqZCLyXbzjtpYeS5u4ay/NV3MJ0UKCgDF4PnJDTGrYXpc48
 D6PhvLa6W3+osdEgow2uhYoCHsUipmZtz47yMHR+ytL2sL6wemew8aUO4zXRG4i7CRJo
 KeI7TvkBtMz4RprVubUx4Cg2yr3cU1HR5v4uXA07WHPo0/fC07BMM2ZJIDw5pqMKYUQ0
 /XFg==
X-Forwarded-Encrypted: i=1;
 AL+hErFyVJVkGaouVbmTVJ7+ruPukTH7za4KsqXkfUuVEyihC7JXVRzgkgj4Jr3+77TKliG5FMwWFDU12VI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9nSFW73uGAbppxSARlTtoHsa5y7GCaeMOxB9UpsiuHoSoEHp6v
 1MYtvsnPLRIdqZUPI1zOnCi2wXUG5W69gsbo0ArrinaqJ1tkPR7Aq0U=
X-Gm-Gg: AZFdTZe19d1Zh6fG8KCBcinUnvIgIZ04OgGiB2vzhMXmWbL7oIpI6oAPHzX3LPsXpO8
 esvV3+4JkUCawYoKnQGdO8o5abxN5mBkeP7G1lFj/RNThxga6l9tE7s1Ygo0yhVmH1046nFQsoF
 vV4RYIXdYdQuo2haDeaeW6uX6TO36quk+sRAnUtsI//wcNvn4j8ylsuyIxGBsE6uji5CLuWtenY
 pbFK9szsQa1goX1+fFTjmfGBclFL+u5g2KdN7KX/H9Yz2eJ3gUGgpsSyyXQi03TMATbTje3Qlg2
 XnsXBbE/ESeQKcYvNtvo+YUQOTpONOqYybCoR/uQ1rwsChX5mXXT2NGUtJnzMHspvWb2ZeEVR5Z
 o8NfYTfVML8rNK/BVTrz+gLWz34Mgg54iSpf/yiTujetZjgFm0ilWO3h9FzxE/ce0EVoiq4hBsb
 vRizLJSZNoaUuuuvJnGIWWiyGrHueA8vlR7B2r4s3r22Sj9W9wEnCeFa93DVEDiuhP3V8xzCvZF
 YKU4853teD1CbQOQF+Eb2bQqBuTl7ziK2duHnNORxP+T/+jKknDMERNIyRykKekswIjQOaEAV1M
 ktD8kIxbDatWTZuOK0ZwxCaZGAeSq/liZ1s3vPQVKwNX9Aikgswn99nPU/tzfDb/rbDVdgQse2a
 sbEVuDhDalET2eJmj1eywhHVeW7TztTtGK3/Hyg==
X-Received: by 2002:a05:6000:26c1:b0:48e:5e20:1371 with SMTP id
 ffacd0b85a97d-4abacfea2c9mr85870834f8f.4.1796261611616; 
 Wed, 02 Dec 2026 17:33:31 -0800 (PST)
Received: from localhost.localdomain ([193.207.118.159])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b2050f1sm78226989f8f.38.2026.12.02.17.33.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 17:33:31 -0800 (PST)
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
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/bridge: Add Rockchip RK628 video interface bridge
 support
Date: Thu,  3 Dec 2026 02:33:22 +0100
Message-Id: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1907 +++++++++++++++++
 5 files changed, 2186 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1

